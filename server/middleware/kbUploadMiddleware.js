import multer from 'multer';
import path from 'path';
import fs from 'fs';

const KNOWLEDGE_DIR = 'knowledge';

// Ensure knowledge directory exists
if (!fs.existsSync(KNOWLEDGE_DIR)) {
    fs.mkdirSync(KNOWLEDGE_DIR, { recursive: true });
}

const storage = multer.diskStorage({
    destination: (req, file, cb) => {
        cb(null, KNOWLEDGE_DIR);
    },
    filename: (req, file, cb) => {
        const uniquePrefix = Date.now() + '-';
        // Sanitize original file name
        const cleanName = file.originalname.replace(/[^a-zA-Z0-9.\-_]/g, '_');
        cb(null, uniquePrefix + cleanName);
    }
});

const fileFilter = (req, file, cb) => {
    // Only accept PDF
    if (file.mimetype === 'application/pdf') {
        cb(null, true);
    } else {
        cb(new Error('Only PDF files are allowed'), false);
    }
};

export const kbUpload = multer({ 
    storage: storage,
    fileFilter: fileFilter,
    limits: { fileSize: 20 * 1024 * 1024 } // 20 MB limit
}).single('file');

// Custom wrapper to handle Multer errors gracefully
export const uploadKnowledgeFile = (req, res, next) => {
    kbUpload(req, res, (err) => {
        if (err instanceof multer.MulterError) {
            return res.status(400).json({ success: false, message: `Multer Error: ${err.message}` });
        } else if (err) {
            return res.status(400).json({ success: false, message: err.message });
        }
        next();
    });
};
