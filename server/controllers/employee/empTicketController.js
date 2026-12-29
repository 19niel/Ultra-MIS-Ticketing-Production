import { db } from "../../db.js";
import path from "path";
import fs from "fs";
import { getAttachmentPath } from "../../utils/attachmentUtil.js";
import { sendEmail, getTicketThreadId } from "../../services/EmailService.js";
import { EmailCreateTicket } from "../../services/EmailTemplates.js";
// Get Only the tickets of the user based on their employee ID 
export const getMyTickets = async (req, res) => {
  try {
    const empId = req.query.empId;
    const page = parseInt(req.query.page) || 1;
    const limit = parseInt(req.query.limit) || 10;
    const offset = (page - 1) * limit;

    let whereClauses = ["t.created_by = ?"];
    let params = [empId];

    // 1. Search Logic
    if (req.query.search) {
      whereClauses.push("(t.subject LIKE ? OR t.ticket_number LIKE ?)");
      params.push(`%${req.query.search}%`, `%${req.query.search}%`);
    }

    // 2. Status Filter
    if (req.query.status && req.query.status !== "all") {
      whereClauses.push("s.status_name = ?");
      params.push(req.query.status);
    }

    // 3. Priority Filter
    if (req.query.priority && req.query.priority !== "all") {
      whereClauses.push("p.priority_name = ?");
      params.push(req.query.priority);
    }

    // 4. Date Range Filter
    if (req.query.dateRange && req.query.dateRange !== "all") {
      if (req.query.dateRange === "today") {
        whereClauses.push("DATE(t.created_at) = CURDATE()");
      } else if (req.query.dateRange === "week") {
        whereClauses.push("t.created_at >= DATE_SUB(NOW(), INTERVAL 7 DAY)");
      } else if (req.query.dateRange === "month") {
        whereClauses.push("t.created_at >= DATE_SUB(NOW(), INTERVAL 1 MONTH)");
      }
    }

    const whereSql = `WHERE ${whereClauses.join(" AND ")}`;

    // Main Query - ADDED is_resolved, department_id, and branch_id
    const [rows] = await db.query(`
    SELECT 
      t.ticket_id, 
      t.ticket_number, 
      t.subject, 
      t.description,
      t.is_resolved,
      t.department_id,
      t.is_accepted,      /* Added this */
      t.accepted_at,
      t.branch_id,
      t.remarks,
      CONCAT(creator.first_name, ' ', creator.last_name) AS created_by,
      
      /* ADD THIS LINE TO GET THE ASSIGNEE NAME */
      CONCAT(assignee.first_name, ' ', assignee.last_name) AS assigned_to, 
      
      s.status_name AS status, 
      p.priority_name AS priority,
      c.category_name AS category,
      t.created_at,
      t.closed_at, 
      t.updated_at,
      t.attachment
    FROM tickets t
    LEFT JOIN users creator ON t.created_by = creator.employee_id
    
    /* ADD THIS JOIN */
    LEFT JOIN users assignee ON t.assigned_to = assignee.employee_id 
    
    LEFT JOIN ticket_status s ON t.status_id = s.status_id
    LEFT JOIN priorities p ON t.priority_id = p.priority_id
    LEFT JOIN categories c ON t.category_id = c.category_id
    ${whereSql}
    ORDER BY t.created_at DESC
    LIMIT ? OFFSET ?
  `, [...params, limit, offset]);

    // Count Query
    const [countRows] = await db.query(
      `SELECT COUNT(*) as total 
       FROM tickets t 
       LEFT JOIN ticket_status s ON t.status_id = s.status_id
       ${whereSql}`,
      params
    );

    res.json({
      tickets: rows,
      totalTickets: countRows[0].total,
      totalPages: Math.ceil(countRows[0].total / limit)
    });
  } catch (err) {
    console.error("SQL Error during fetch:", err);
    res.status(500).json({ message: "Failed to fetch tickets" });
  }
};

// 🚀 Create New Ticket (Clean & Isolated)
export const empcreateTicket = async (req, res) => {
  try {
    let { subject, category_id, branch_id, department_id, description, created_by } = req.body;

    // Auto-fill branch_id and department_id from the user's profile if not provided
    if (!branch_id || !department_id) {
      const [userRows] = await db.execute(
        `SELECT branch_id, department_id FROM users WHERE employee_id = ? LIMIT 1`,
        [created_by]
      );
      if (userRows.length > 0) {
        branch_id = branch_id || userRows[0].branch_id;
        department_id = department_id || userRows[0].department_id;
      }
    }

    // 1. Cleanly grab the pre-calculated tracking sequence string from the middleware
    const ticket_number = req.generated_ticket_number;

    // 2. 💡 Hand off all file path string formatting to your isolated utility file
    const attachmentPath = getAttachmentPath(req, req.file);

    // 3. Fire the database placement query (Added priority_id fallback as 1 and attachment column)
    const [result] = await db.execute(
      `INSERT INTO tickets 
       (ticket_number, subject, category_id, branch_id, department_id, description, created_by, status_id, priority_id, attachment) 
       VALUES (?, ?, ?, ?, ?, ?, ?, 1, 1, ?)`,
      [ticket_number, subject, category_id, branch_id, department_id, description, created_by, attachmentPath]
    );

    // 4. Fetch the fully complete data set to handle socket and email configurations
    const [insertedTicket] = await db.execute(
      `SELECT 
          t.ticket_id, t.ticket_number, t.subject, t.description,
          t.created_by AS employee_id,
          CONCAT(u.first_name, ' ', u.last_name) AS created_by,
          u.email AS reporter_email,
          s.status_name AS status,
          p.priority_name AS priority,
          c.category_name AS category,
          d.department_name AS department,
          b.branch_name AS branch,
          t.created_at
       FROM tickets t 
       JOIN users u ON t.created_by = u.employee_id 
       LEFT JOIN ticket_status s ON t.status_id = s.status_id
       LEFT JOIN priorities p ON t.priority_id = p.priority_id
       LEFT JOIN categories c ON t.category_id = c.category_id
       LEFT JOIN departments d ON t.department_id = d.department_id
       LEFT JOIN branches b ON t.branch_id = b.branch_id
       WHERE t.ticket_id = ?`,
      [result.insertId]
    );

    const ticketInfo = insertedTicket[0];

    // 5. Stream real-time dashboard events via Socket.IO
    const io = req.app.get("io");
    if (io) {
      io.emit("ticket:new", ticketInfo);
    }

    // 6. Send Emails
    try {
      const adminEmails = process.env.ADMIN_EMAILS || "";
      
      // Email Admin (with creator on CC)
      await sendEmail({
        to: adminEmails,
        cc: ticketInfo.reporter_email,
        subject: `[${ticketInfo.ticket_number}] ${ticketInfo.subject}`,
        html: EmailCreateTicket(ticketInfo),
        messageId: getTicketThreadId(ticketInfo.ticket_number),
      });
    } catch (emailErr) {
      console.error("Failed to send emails:", emailErr);
    }

    // 7. Return successful message stream to React
    res.status(201).json({
      message: "Ticket created successfully!",
      ticket: ticketInfo
    });

  } catch (error) {
    console.error("Error creating ticket:", error);
    res.status(500).json({ message: "Internal Server Error" });
  }
};


export const getEmployeeDashboardStats = async (req, res) => {
  try {
    const { emp_id } = req.params;

    const [rows] = await db.execute(`
      SELECT 
        -- 1. Changed alias to my_pending to match Frontend state
        COUNT(CASE WHEN created_by = ? AND DATE(created_at) = CURDATE() AND status_id IN (1, 2, 3) THEN 1 END) as my_pending,

        -- 2. Total today
        COUNT(CASE WHEN created_by = ? AND DATE(created_at) = CURDATE() THEN 1 END) as my_today,

        -- 3. Still Open (Backlog)
        COUNT(CASE WHEN created_by = ? AND status_id IN (1, 2, 3) THEN 1 END) as still_open,

        -- 4. Resolved
        COUNT(CASE WHEN created_by = ? AND status_id = 4 AND is_resolved = 1 THEN 1 END) as my_resolved,

        -- 5. Failed
        COUNT(CASE WHEN created_by = ? AND status_id = 4 AND is_resolved = 0 THEN 1 END) as my_failed,

        -- 6. Total History
        COUNT(CASE WHEN created_by = ? THEN 1 END) as my_total
      FROM tickets
    `, [emp_id, emp_id, emp_id, emp_id, emp_id, emp_id]);

    // Ensure we return 0s instead of nulls if the query acts up
    const result = rows[0];
    res.json({
      my_pending: result.my_pending || 0,
      my_today: result.my_today || 0,
      still_open: result.still_open || 0,
      my_resolved: result.my_resolved || 0,
      my_failed: result.my_failed || 0,
      my_total: result.my_total || 0
    });
  } catch (error) {
    console.error("Employee Dashboard Stats Error:", error);
    res.status(500).json({ error: error.message });
  }
};

// Serve attachment file for a ticket
export const getTicketAttachment = async (req, res) => {
  const { ticket_id } = req.params;
  // Filename is passed as a query param: ?file=actualFileName.ext
  const filename = req.query.file;
  if (!filename) {
    return res.status(400).json({ message: "Missing file query parameter" });
  }
  try {
    const [ticketRows] = await db.query(
      `SELECT ticket_number FROM tickets WHERE ticket_id = ?`,
      [ticket_id]
    );
    if (!ticketRows.length)
      return res.status(404).json({ message: "Ticket not found" });

    const ticketNumber = ticketRows[0].ticket_number;
    const filePath = path.join("uploads", ticketNumber, filename);

    if (fs.existsSync(filePath)) {
      return res.sendFile(path.resolve(filePath));
    }
    return res.status(404).json({ message: "Attachment not found" });
  } catch (err) {
    console.error("Attachment fetch error:", err);
    return res.status(500).json({ message: "Server error" });
  }
};