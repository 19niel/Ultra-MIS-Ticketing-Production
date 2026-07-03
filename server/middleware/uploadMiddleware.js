import multer from 'multer';
import path from 'path';
import fs from 'fs';
import { db } from '../db.js'; // Adjust path to point to your db.js

const storage = multer.diskStorage({
    destination: async (req, file, cb) => {
        try {
            // 1. Always calculate the next ticket number so it's ready for the controller
            const [latestRow] = await db.execute(
                "SELECT ticket_number FROM tickets ORDER BY ticket_id DESC LIMIT 1"
            );

            let nextNumber = 1;
            if (latestRow.length > 0) {
                const lastNumStr = latestRow[0].ticket_number.replace("TKT-", "");
                nextNumber = parseInt(lastNumStr, 10) + 1;
            }
            const ticketNumber = `TKT-${String(nextNumber).padStart(7, "0")}`;

            // 2. Attach the generated ticket number to the request object
            req.generated_ticket_number = ticketNumber;

            // 3. Setup folder directory
            const targetDir = path.join('uploads', ticketNumber);

            // 4. ONLY create the folder if a file is actually being uploaded
            if (file && !fs.existsSync(targetDir)) {
                fs.mkdirSync(targetDir, { recursive: true });
            }

            cb(null, targetDir);
        } catch (error) {
            cb(error, null);
        }
    },
    filename: (req, file, cb) => {
        // Keep a unique timestamp prefix for the file
        const uniquePrefix = Date.now() + '-';
        cb(null, uniquePrefix + file.originalname);
    }
});

// Configure base storage settings
const upload = multer({ storage: storage }).single('attachment');

// Custom wrapper to ensure fallback ticket numbering works if Multer skips executing storage
export const uploadAttachment = (req, res, next) => {
    upload(req, res, async (err) => {
        if (err) return res.status(500).json({ message: "File processing error", error: err.message });

        // Fallback: If no file was sent, Multer's diskStorage might not run.
        // We must manually generate the ticket number right here to guarantee the controller gets it.
        if (!req.generated_ticket_number) {
            try {
                const [latestRow] = await db.execute(
                    "SELECT ticket_number FROM tickets ORDER BY ticket_id DESC LIMIT 1"
                );
                let nextNumber = 1;
                if (latestRow.length > 0) {
                    const lastNumStr = latestRow[0].ticket_number.replace("TKT-", "");
                    nextNumber = parseInt(lastNumStr, 10) + 1;
                }
                req.generated_ticket_number = `TKT-${String(nextNumber).padStart(7, "0")}`;
            } catch (dbErr) {
                return res.status(500).json({ message: "Database sequence failure" });
            }
        }

        next(); // Move forward smoothly to your controller
    });
};