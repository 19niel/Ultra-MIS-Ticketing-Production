import fs from "fs";
import path from "path";
import { db } from "../../db.js";

const KNOWLEDGE_DIR = "knowledge";

// 1. Create Document
export const createKnowledgeDoc = async (req, res) => {
    try {
        const { title, description, category, tags, status, display_order, created_by } = req.body;
        
        if (!req.file) {
            return res.status(400).json({ success: false, message: "PDF file is required" });
        }

        const fileName = req.file.filename;
        const filePath = path.join(KNOWLEDGE_DIR, fileName).replace(/\\/g, '/');
        
        const order = display_order ? parseInt(display_order) : 0;

        const [result] = await db.query(
            `INSERT INTO knowledge_base (title, description, category, tags, file_name, file_path, status, display_order, created_by)
             VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)`,
            [title, description || null, category || null, tags || null, req.file.originalname, filePath, status || 'Published', order, created_by || null]
        );

        const io = req.app.get("io");
        if (io) io.emit("knowledge:updated");

        res.status(201).json({ success: true, message: "Document created successfully", id: result.insertId });
    } catch (error) {
        console.error("Error creating document:", error);
        res.status(500).json({ success: false, message: "Internal server error" });
    }
};

// 2. Get All Documents (Admin View)
export const getAllKnowledgeDocs = async (req, res) => {
    try {
        const [rows] = await db.query(`
            SELECT kb.*, CONCAT(u.first_name, ' ', u.last_name) AS uploader_name
            FROM knowledge_base kb
            LEFT JOIN users u ON kb.created_by = u.user_id
            ORDER BY kb.display_order ASC, kb.created_at DESC
        `);
        res.json({ success: true, data: rows });
    } catch (error) {
        console.error("Error fetching documents:", error);
        res.status(500).json({ success: false, message: "Failed to fetch documents" });
    }
};

// 3. Update Document
export const updateKnowledgeDoc = async (req, res) => {
    try {
        const { id } = req.params;
        const { title, description, category, tags, status, display_order } = req.body;

        // Fetch existing document to check if we need to replace the file
        const [existingRows] = await db.query("SELECT * FROM knowledge_base WHERE id = ?", [id]);
        if (existingRows.length === 0) {
            return res.status(404).json({ success: false, message: "Document not found" });
        }
        
        const existingDoc = existingRows[0];
        let filePath = existingDoc.file_path;
        let originalName = existingDoc.file_name;

        // If a new file is uploaded, remove the old one and use the new path
        if (req.file) {
            const oldPath = path.resolve(existingDoc.file_path);
            if (fs.existsSync(oldPath)) {
                fs.unlinkSync(oldPath);
            }
            filePath = path.join(KNOWLEDGE_DIR, req.file.filename).replace(/\\/g, '/');
            originalName = req.file.originalname;
        }

        const order = display_order ? parseInt(display_order) : existingDoc.display_order;

        await db.query(
            `UPDATE knowledge_base
             SET title = ?, description = ?, category = ?, tags = ?, file_name = ?, file_path = ?, status = ?, display_order = ?
             WHERE id = ?`,
            [title, description || null, category || null, tags || null, originalName, filePath, status || 'Published', order, id]
        );

        const io = req.app.get("io");
        if (io) io.emit("knowledge:updated");

        res.json({ success: true, message: "Document updated successfully" });
    } catch (error) {
        console.error("Error updating document:", error);
        res.status(500).json({ success: false, message: "Failed to update document" });
    }
};

// 4. Delete Document
export const deleteKnowledgeDoc = async (req, res) => {
    try {
        const { id } = req.params;
        
        const [existingRows] = await db.query("SELECT * FROM knowledge_base WHERE id = ?", [id]);
        if (existingRows.length === 0) {
            return res.status(404).json({ success: false, message: "Document not found" });
        }
        
        const existingDoc = existingRows[0];
        const oldPath = path.resolve(existingDoc.file_path);
        
        // Remove file from disk
        if (fs.existsSync(oldPath)) {
            fs.unlinkSync(oldPath);
        }

        await db.query("DELETE FROM knowledge_base WHERE id = ?", [id]);

        const io = req.app.get("io");
        if (io) io.emit("knowledge:updated");

        res.json({ success: true, message: "Document deleted successfully" });
    } catch (error) {
        console.error("Error deleting document:", error);
        res.status(500).json({ success: false, message: "Failed to delete document" });
    }
};

// 5. Update Display Order (Batch)
export const reorderKnowledgeDocs = async (req, res) => {
    try {
        const { orderedIds } = req.body; // Expecting an array of objects: [{id: 1, order: 1}, {id: 2, order: 2}]
        
        if (!Array.isArray(orderedIds)) {
            return res.status(400).json({ success: false, message: "Invalid request format" });
        }

        // Fast batch update
        const queries = orderedIds.map(item => {
            return db.query("UPDATE knowledge_base SET display_order = ? WHERE id = ?", [item.order, item.id]);
        });

        await Promise.all(queries);

        const io = req.app.get("io");
        if (io) io.emit("knowledge:updated");

        res.json({ success: true, message: "Order updated successfully" });
    } catch (error) {
        console.error("Error reordering documents:", error);
        res.status(500).json({ success: false, message: "Failed to reorder documents" });
    }
};

// 6. Serve / Stream a selected PDF file
export const streamKnowledgeFile = async (req, res) => {
    // filename parameter corresponds to the actual filename on disk, not originalname
    const { filename } = req.query;

    if (!filename) {
        return res.status(400).json({ message: "Missing filename parameter" });
    }

    try {
        const filePath = path.join(KNOWLEDGE_DIR, filename);

        if (fs.existsSync(filePath)) {
            return res.sendFile(path.resolve(filePath));
        } else {
            return res.status(404).json({ message: "Document not found" });
        }
    } catch (error) {
        console.error("Error streaming knowledge file:", error);
        res.status(500).json({ message: "Error loading document" });
    }
};