import express from "express";
import { 
    createKnowledgeDoc,
    getAllKnowledgeDocs,
    updateKnowledgeDoc,
    deleteKnowledgeDoc,
    reorderKnowledgeDocs,
    streamKnowledgeFile
} from "../../controllers/admin/knowledgeController.js";
import { uploadKnowledgeFile } from "../../middleware/kbUploadMiddleware.js";

const router = express.Router();

router.get("/list", getAllKnowledgeDocs);
router.post("/", uploadKnowledgeFile, createKnowledgeDoc);
router.put("/reorder", reorderKnowledgeDocs);
router.put("/:id", uploadKnowledgeFile, updateKnowledgeDoc);
router.delete("/:id", deleteKnowledgeDoc);

// Stream / View a specific PDF file
router.get("/view", streamKnowledgeFile);

export default router;