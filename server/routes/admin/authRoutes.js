import express from "express";
import { login, me, logout, verifyEmp, resetPassword } from "../../controllers/admin/authController.js"

const router = express.Router();

router.post("/login", login);
router.post("/logout", logout); // ✅ add this
router.get("/me", me);
router.post("/verify-emp", verifyEmp);
router.post("/reset-password", resetPassword);

export default router;
