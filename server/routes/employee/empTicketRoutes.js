import express from 'express';
import { getMyTickets, empcreateTicket, getEmployeeDashboardStats, getTicketAttachment } from '../../controllers/employee/empTicketController.js';
import { uploadAttachment } from '../../middleware/uploadMiddleware.js';

const router = express.Router();

router.get("/", getMyTickets);
router.post("/", uploadAttachment, empcreateTicket);
// router.get("/:ticket_id/attachment/:filename*", getTicketAttachment);
router.get("/stats/:emp_id", getEmployeeDashboardStats);
export default router;