import { db } from "../../db.js";

// Search and retrieve published knowledge base documents
export const searchKnowledgeDocs = async (req, res) => {
    try {
        const { query } = req.query; // search query string

        let sql = `
            SELECT id, title, description, category, tags, file_name, file_path, updated_at 
            FROM knowledge_base 
            WHERE status = 'Published'
        `;
        let params = [];

        if (query) {
            sql += ` AND (
                LOWER(title) LIKE LOWER(?) OR 
                LOWER(description) LIKE LOWER(?) OR 
                LOWER(tags) LIKE LOWER(?)
            )`;
            const likeQuery = `%${query}%`;
            params = [likeQuery, likeQuery, likeQuery];
        }

        sql += ` ORDER BY display_order ASC, updated_at DESC`;

        const [rows] = await db.query(sql, params);
        res.json({ success: true, data: rows });
    } catch (error) {
        console.error("Error searching knowledge base:", error);
        res.status(500).json({ success: false, message: "Failed to load knowledge base" });
    }
};
