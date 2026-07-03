import express from "express";
import { getTicketReports, getAllEmployees, exportTicketDetails } from "../../controllers/admin/reportsController.js";

const router = express.Router();

// GET /api/reports
router.get("/", getTicketReports);
router.get("/employees", getAllEmployees);
router.get("/export", exportTicketDetails);

export default router;