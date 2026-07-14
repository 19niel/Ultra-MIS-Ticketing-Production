import express from "express";
import {
    getAllTickets,
    changeTicketStatus,
    updatePriority,
    createTicket,
    acceptTicket,
    deleteTicket,
    getLatestTicketNumber,
    getSupportUsers,
    updateAssignment,
    closeTicket,
    getDashboardStats,
    getAdminTicketAttachment,
} from "../../controllers/admin/ticketController.js";

import {
    getTicketMessages,
    createMessage
} from "../../controllers/admin/messageController.js";
import { uploadAttachment } from "../../middleware/uploadMiddleware.js";

const router = express.Router();

// Order matters! 
router.get("/support-users", getSupportUsers);
router.get("/latest-number", getLatestTicketNumber);

// 2. Add the summary route here
router.get("/stats/summary", getDashboardStats);


router.put("/close/:ticket_id", closeTicket);

router.get("/", getAllTickets);
router.post("/", uploadAttachment, createTicket);
router.delete("/:ticket_id", deleteTicket);
router.put("/status/:ticket_id", changeTicketStatus);
router.put("/priority/:ticket_id", updatePriority);
router.put("/assign/:ticket_id", updateAssignment);
router.put("/accept/:ticket_id", acceptTicket);

// Ticket Messages
router.get("/:ticket_id/messages", getTicketMessages);
router.post("/messages", createMessage);

// Ticket Attachment Fetching Wildcard
router.get("/:ticket_id/attachment", getAdminTicketAttachment);
export default router;