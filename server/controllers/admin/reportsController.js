import { db } from "../../db.js";

export const getTicketReports = async (req, res) => {
  try {
    // 1. Added assigned_to to destructuring
    const { 
      category, 
      branch, 
      department, 
      is_resolved, 
      dateRange, 
      employee_id, 
      assigned_to, 
      startDate, 
      endDate 
    } = req.query;

    let whereClauses = ["1=1"];
    let params = [];

    // Category Filter
    if (category && category !== "all") {
      whereClauses.push("c.category_name = ?");
      params.push(category);
    }
    // Branch Filter
    if (branch && branch !== "all") {
      whereClauses.push("t.branch_id = ?");
      params.push(branch);
    }
    // Department Filter
    if (department && department !== "all") {
      whereClauses.push("t.department_id = ?");
      params.push(department);
    }
    
    // Employee Filter (Created By)
    if (employee_id && employee_id !== "all") {
      whereClauses.push("t.created_by = ?");
      params.push(employee_id);
    }

    // Supported By Filter (Assigned To)
    if (assigned_to && assigned_to !== "all") {
      whereClauses.push("t.assigned_to = ?");
      params.push(assigned_to);
    }

    // Outcome Filter
    if (is_resolved !== undefined && is_resolved !== "all") {
      whereClauses.push("t.is_resolved = ?");
      params.push(is_resolved === "resolved" ? 1 : 0);
    }

    // Date Range Logic
    if (dateRange === "custom" && startDate && endDate) {
        whereClauses.push("DATE(t.created_at) BETWEEN ? AND ?");
        params.push(startDate, endDate);
    } else if (dateRange && dateRange !== "all") {
      if (dateRange === "today") whereClauses.push("DATE(t.created_at) = CURDATE()");
      else if (dateRange === "week") whereClauses.push("t.created_at >= DATE_SUB(NOW(), INTERVAL 7 DAY)");
      else if (dateRange === "month") whereClauses.push("t.created_at >= DATE_SUB(NOW(), INTERVAL 1 MONTH)");
    }

    const whereSql = `WHERE ${whereClauses.join(" AND ")}`;

    const [chartData] = await db.query(`
      SELECT c.category_name as name, COUNT(t.ticket_id) as total
      FROM categories c
      LEFT JOIN tickets t ON c.category_id = t.category_id
      ${whereSql}
      GROUP BY c.category_name
    `, params);

    const [summary] = await db.query(`
      SELECT 
        COUNT(*) as totalTickets,
        COUNT(CASE WHEN is_resolved = 1 AND status_id = 4 THEN 1 END) as resolved,
        COUNT(CASE WHEN is_resolved = 0 AND status_id = 4 THEN 1 END) as failed,
        COUNT(CASE WHEN status_id IN (1,2,3) THEN 1 END) as open
      FROM tickets t
      LEFT JOIN categories c ON t.category_id = c.category_id
      ${whereSql}
    `, params);

    res.json({ chartData, summary: summary[0] });
  } catch (err) {
    console.error("Reports Error:", err);
    res.status(500).json({ error: "Internal Server Error" });
  }
};

// Get dropdown list with role_id included for frontend filtering
export const getAllEmployees = async (req, res) => {
    try {
        const [users] = await db.query("SELECT employee_id, first_name, last_name, role_id FROM users ORDER BY first_name ASC");
        res.json(users);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

export const exportTicketDetails = async (req, res) => {
  try {
    const { 
      mode, 
      branch, 
      department, 
      employee_id, 
      assigned_to, 
      dateRange, 
      startDate, 
      endDate, 
      is_resolved 
    } = req.query;

    let whereClauses = [];
    let params = [];

    if (mode !== "all") {
      if (branch && branch !== "all") { 
        whereClauses.push("creator.branch_id = ?"); 
        params.push(branch); 
      }
      if (department && department !== "all") { 
        whereClauses.push("creator.department_id = ?"); 
        params.push(department); 
      }
      if (employee_id && employee_id !== "all") { 
        whereClauses.push("t.created_by = ?"); 
        params.push(employee_id); 
      }
      
      // Added Assigned To Filter for Export
      if (assigned_to && assigned_to !== "all") {
        whereClauses.push("t.assigned_to = ?");
        params.push(assigned_to);
      }
      
      if (is_resolved && is_resolved !== "all") {
        const val = is_resolved === "resolved" ? 1 : 2;
        whereClauses.push("t.is_resolved = ?");
        params.push(val);
      } else {
        whereClauses.push("(t.is_resolved = 1 OR t.is_resolved = 2)");
      }

      if (dateRange === "custom" && startDate && endDate) {
        whereClauses.push("t.created_at >= ? AND t.created_at <= ?");
        params.push(`${startDate} 00:00:00`, `${endDate} 23:59:59`);
      } else if (dateRange === "today") {
        whereClauses.push("t.created_at >= CURDATE()");
      } else if (dateRange === "week") {
        whereClauses.push("t.created_at >= DATE_SUB(NOW(), INTERVAL 7 DAY)");
      }
    }

    const whereSql = whereClauses.length > 0 ? `WHERE ${whereClauses.join(" AND ")}` : "";

    const [rows] = await db.query(`
      SELECT
        t.ticket_number AS 'Ticket #',
        t.subject AS 'Subject',
        t.description AS 'Description',
        CONCAT(creator.first_name, ' ', creator.last_name) AS 'Created By',
        CONCAT(assignee.first_name, ' ', assignee.last_name) AS 'Assigned To',
        c.category_name AS 'Category',
        p.priority_name AS 'Priority',
        s.status_name AS 'System Status',
        CASE 
          WHEN t.is_resolved = 1 THEN 'Resolved'
          WHEN t.is_resolved = 2 THEN 'Failed'
          ELSE 'Open'
        END AS 'Outcome',
        t.remarks AS 'Remarks',
        DATE_FORMAT(t.created_at, '%Y-%m-%d %H:%i') AS 'Date Created',
        DATE_FORMAT(t.accepted_at, '%Y-%m-%d %H:%i') AS 'Date Accepted',
        DATE_FORMAT(t.closed_at, '%Y-%m-%d %H:%i') AS 'Date Closed'
      FROM tickets t
      LEFT JOIN users creator ON t.created_by = creator.employee_id
      LEFT JOIN users assignee ON t.assigned_to = assignee.employee_id
      LEFT JOIN ticket_status s ON t.status_id = s.status_id
      LEFT JOIN priorities p ON t.priority_id = p.priority_id
      LEFT JOIN categories c ON t.category_id = c.category_id
      ${whereSql}
      ORDER BY t.created_at DESC
    `, params);

    res.json(rows); 
  } catch (err) {
    console.error("Export Error:", err);
    res.status(500).json({ error: "Internal Server Error" });
  }
};