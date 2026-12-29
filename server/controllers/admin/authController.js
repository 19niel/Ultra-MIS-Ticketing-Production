import { db } from "../../db.js";
import bcrypt from "bcryptjs";
import { AuditService } from "../../services/AuditService.js";
import { sendPasswordChangedEmail, sendVerificationCodeEmail } from "../../services/EmailService.js";

// In-memory store for 6-digit password reset codes: email -> { code, expiresAt, verified }
const resetCodeStore = new Map();

// Login controller
export const login = async (req, res) => {
  const { email, password } = req.body;

  if (!email || !password) {
    return res.status(400).json({ message: "Email and password are required" });
  }

  try {
    // 1. Fetch user by email
    const [rows] = await db.query("SELECT * FROM users WHERE email = ?", [email]);

    if (rows.length === 0) {
      return res.status(401).json({ message: "Invalid credentials" });
    }

    const user = rows[0];

    // 2. Compare password with database column 'password_hash'
    // Note: Currently comparing as plain text per your request
    if (password !== user.password_hash) {
      return res.status(401).json({ message: "Invalid credentials" });
    }

  // 3. Set the session cookie
  res.cookie(
    "session",
    JSON.stringify({
      user_id: user.user_id,
      role_id: user.role_id,
      employee_id: user.employee_id,
      first_name: user.first_name,
      last_name: user.last_name,
      email: user.email,
      position: user.position || "", 
      department_id: user.department_id,
      branch_id: user.branch_id
    }),
    {
      httpOnly: true,
      secure: false, // Set to true if using HTTPS
      sameSite: "lax", // Added this
      path: "/",       // Added this: Crucial for subfolder apps
      maxAge: 24 * 60 * 60 * 1000,
    }
  );

    // 4. Send response
    res.json({
      message: "Login successful",
      user: {
        user_id: user.user_id,
        first_name: user.first_name,
        last_name: user.last_name,
        role_id: user.role_id,
        employee_id: user.employee_id,
        email: user.email,
        position: user.position || "",
        department_id: user.department_id,
        branch_id: user.branch_id
      },
    });
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: "Server error" });
  }
};

// 'me' endpoint to check current session
export const me = (req, res) => {
  const session = req.cookies.session;

  if (!session) {
    return res.status(401).json({ message: "Not authenticated" });
  }

  try {
    const user = JSON.parse(session);
    res.json({ user });
  } catch (err) {
    res.status(401).json({ message: "Invalid session" });
  }
};

// Logout controller
export const logout = (req, res) => {
  res.clearCookie("session");
  res.json({ message: "Logged out" });
};

// Step 1: Send 6-digit temporary reset code to user's email
export const sendResetCode = async (req, res) => {
  const { email } = req.body;

  if (!email) {
    return res.status(400).json({ message: "Email address is required" });
  }

  try {
    const normalizedEmail = email.trim().toLowerCase();
    const [rows] = await db.query("SELECT * FROM users WHERE LOWER(email) = ?", [normalizedEmail]);

    if (rows.length === 0) {
      return res.status(404).json({ message: "No account found with that email address." });
    }

    const user = rows[0];
    // Generate random 6-digit number (100000 - 999999)
    const code = Math.floor(100000 + Math.random() * 900000).toString();
    const expiresAt = Date.now() + 10 * 60 * 1000; // 10 minutes

    resetCodeStore.set(normalizedEmail, {
      code,
      expiresAt,
      verified: false,
    });

    // Send 6-digit verification code via email
    await sendVerificationCodeEmail({ user, code });

    res.json({
      message: "A 6-digit verification code has been sent to your email.",
      user: { first_name: user.first_name },
    });
  } catch (err) {
    console.error("Error sending reset code:", err);
    res.status(500).json({ message: "Server error" });
  }
};

// Step 2: Verify the 6-digit temporary code
export const verifyResetCode = async (req, res) => {
  const { email, code } = req.body;

  if (!email || !code) {
    return res.status(400).json({ message: "Email and verification code are required" });
  }

  try {
    const normalizedEmail = email.trim().toLowerCase();
    const record = resetCodeStore.get(normalizedEmail);

    if (!record) {
      return res.status(400).json({ message: "No active verification code found. Please request a new code." });
    }

    if (Date.now() > record.expiresAt) {
      resetCodeStore.delete(normalizedEmail);
      return res.status(400).json({ message: "Verification code has expired. Please request a new code." });
    }

    if (record.code !== code.trim()) {
      return res.status(400).json({ message: "Invalid verification code. Please check your email and try again." });
    }

    record.verified = true;
    resetCodeStore.set(normalizedEmail, record);

    const [rows] = await db.query("SELECT first_name FROM users WHERE LOWER(email) = ?", [normalizedEmail]);
    const firstName = rows.length > 0 ? rows[0].first_name : "";

    res.json({ message: "Verification code confirmed", user: { first_name: firstName } });
  } catch (err) {
    console.error("Error verifying reset code:", err);
    res.status(500).json({ message: "Server error" });
  }
};

// Verify Employee ID for password reset (legacy fallback)
export const verifyEmp = async (req, res) => {
  const { emp_id, email } = req.body;

  if (!emp_id || !email) {
    return res.status(400).json({ message: "Employee ID and Email are required" });
  }

  try {
    const [rows] = await db.query("SELECT * FROM users WHERE employee_id = ? AND email = ?", [emp_id, email]);

    if (rows.length === 0) {
      return res.status(404).json({ message: "Employee ID or Email Address is incorrect." });
    }

    res.json({ message: "Employee verified", user: { first_name: rows[0].first_name } });
  } catch (err) {
    console.error("Error verifying employee:", err);
    res.status(500).json({ message: "Server error" });
  }
};

// Step 3: Reset Password
export const resetPassword = async (req, res) => {
  const { email, code, password } = req.body;

  if (!email || !code || !password) {
    return res.status(400).json({ message: "Email, verification code, and new password are required" });
  }

  if (password.length < 8) {
    return res.status(400).json({ message: "Password must be at least 8 characters long" });
  }

  try {
    const normalizedEmail = email.trim().toLowerCase();
    const record = resetCodeStore.get(normalizedEmail);

    if (!record || !record.verified || record.code !== code.trim() || Date.now() > record.expiresAt) {
      return res.status(400).json({ message: "Invalid or expired verification code. Please verify again." });
    }

    // 1. Verify user exists
    const [rows] = await db.query("SELECT * FROM users WHERE LOWER(email) = ?", [normalizedEmail]);
    if (rows.length === 0) {
      return res.status(404).json({ message: "Account not found." });
    }
    const user = rows[0];

    // 2. Use the plain text password (as per the rest of the application)
    // 3. Update database
    await db.query("UPDATE users SET password_hash = ?, updated_at = CURRENT_TIMESTAMP WHERE user_id = ?", [password, user.user_id]);

    // Clear used code
    resetCodeStore.delete(normalizedEmail);

    // 4. Audit Log
    await AuditService.logAudit({
      user_id: user.user_id,
      employee_id: user.employee_id,
      email: user.email,
      action: "Password Reset",
      ip_address: req.ip || req.connection?.remoteAddress,
      user_agent: req.headers["user-agent"]
    });

    // 5. Mask Password and Send Email
    const maskedPassword = password.charAt(0) + "*".repeat(password.length - 1);
    
    // Fire and forget email sending so it doesn't block response
    sendPasswordChangedEmail({ user, maskedPassword }).catch(err => console.error("Email send error:", err));

    res.json({ message: "Password reset successfully" });
  } catch (err) {
    console.error("Error resetting password:", err);
    res.status(500).json({ message: "Server error" });
  }
};