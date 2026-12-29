import express from "express";
import { login, me, logout, verifyEmp, sendResetCode, verifyResetCode, resetPassword } from "../../controllers/admin/authController.js"

const router = express.Router();

router.post("/login", login);
router.post("/logout", logout); // ✅ add this
router.get("/me", me);
router.post("/verify-emp", verifyEmp);
router.post("/send-reset-code", sendResetCode);
router.post("/verify-reset-code", verifyResetCode);
router.post("/reset-password", resetPassword);

export default router;