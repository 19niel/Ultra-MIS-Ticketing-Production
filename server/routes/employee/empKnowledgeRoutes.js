import express from "express";
import { searchKnowledgeDocs } from "../../controllers/employee/empKnowledgeController.js";
// Re-use admin controller for streaming to avoid duplication
import { streamKnowledgeFile } from "../../controllers/admin/knowledgeController.js";

const router = express.Router();

router.get("/search", searchKnowledgeDocs);
router.get("/view", streamKnowledgeFile);

export default router;
