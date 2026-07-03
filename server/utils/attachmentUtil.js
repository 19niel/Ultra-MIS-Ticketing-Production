// server/utils/attachmentUtil.js

/**
 * Parses the upload status and formats the DB record path safely.
 * @param {Object} req - The Express request object containing the generated ticket number
 * @param {Object} file - The req.file object populated by Multer
 * @returns {String|null} - The path to store in MySQL, or null if no file was uploaded
 */
export const getAttachmentPath = (req, file) => {
    // If the user didn't attach any file, return null immediately
    if (!file) return null;

    // Grab the pre-calculated ticket number attached by our middleware
    const ticket_number = req.generated_ticket_number;

    // Format the uniform database path: "TKT-0000323/1719912445-screenshot.png"
    return `${ticket_number}/${file.filename}`;
};