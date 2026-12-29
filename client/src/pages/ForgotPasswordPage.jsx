import { useState } from "react";
import { Link, useNavigate } from "react-router-dom";
import {
  Lock,
  ArrowLeft,
  CheckCircle2,
  Mail,
  Eye,
  EyeOff,
  KeyRound,
  Loader2,
  ArrowRight,
} from "lucide-react";
import { toast } from "sonner";

export default function ForgotPasswordPage() {
  const [step, setStep] = useState(1); // 1: Enter Email, 2: Verify 6-Digit Code, 3: Change Password
  const [email, setEmail] = useState("");
  const [code, setCode] = useState("");
  const [newPassword, setNewPassword] = useState("");
  const [confirmPassword, setConfirmPassword] = useState("");
  const [loading, setLoading] = useState(false);
  const [firstName, setFirstName] = useState("");
  const [showNewPassword, setShowNewPassword] = useState(false);
  const [showConfirmPassword, setShowConfirmPassword] = useState(false);
  const navigate = useNavigate();

  // Step 1: Send 6-digit temporary code to email
  const handleSendCode = async (e) => {
    e.preventDefault();
    setLoading(true);

    try {
      const res = await fetch(`${import.meta.env.VITE_API_URL}/api/auth/send-reset-code`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ email }),
      });

      const data = await res.json();

      if (!res.ok) {
        toast.error(data.message || "Could not find an account with that email address.");
        setLoading(false);
        return;
      }

      setFirstName(data.user?.first_name || "");
      toast.success("Verification code sent!", {
        description: `Check ${email} for your 6-digit code.`,
      });
      setStep(2);
    } catch (err) {
      console.error(err);
      toast.error("Connection error. Please try again later.");
    } finally {
      setLoading(false);
    }
  };

  // Step 2: Verify the 6-digit temporary code
  const handleVerifyCode = async (e) => {
    e.preventDefault();

    if (code.trim().length !== 6) {
      toast.warning("Please enter the 6-digit verification code.");
      return;
    }

    setLoading(true);

    try {
      const res = await fetch(`${import.meta.env.VITE_API_URL}/api/auth/verify-reset-code`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ email, code }),
      });

      const data = await res.json();

      if (!res.ok) {
        toast.error(data.message || "Invalid or expired verification code.");
        setLoading(false);
        return;
      }

      if (data.user?.first_name) {
        setFirstName(data.user.first_name);
      }
      toast.success("Code verified!", {
        description: "You can now set your new password.",
      });
      setStep(3);
    } catch (err) {
      console.error(err);
      toast.error("Connection error. Please try again later.");
    } finally {
      setLoading(false);
    }
  };

  // Step 3: Change password (minimum 8 characters)
  const handleReset = async (e) => {
    e.preventDefault();

    if (newPassword !== confirmPassword) {
      toast.error("Passwords do not match. Please try again.");
      return;
    }

    if (newPassword.length < 8) {
      toast.warning("Password must be at least 8 characters long.");
      return;
    }

    setLoading(true);

    try {
      const res = await fetch(`${import.meta.env.VITE_API_URL}/api/auth/reset-password`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ email, code, password: newPassword }),
      });

      const data = await res.json();

      if (!res.ok) {
        toast.error(data.message || "Failed to change password. Please try again.");
        setLoading(false);
        return;
      }

      toast.success("Password updated!", {
        description: "Redirecting you back to sign in...",
      });

      setTimeout(() => navigate("/"), 1800);
    } catch (err) {
      console.error(err);
      toast.error("Connection error. Please try again later.");
    } finally {
      setLoading(false);
    }
  };

  const inputClass =
    "w-full pl-10 pr-4 py-2.5 text-sm bg-slate-50/70 border border-slate-200 rounded-xl outline-none focus:bg-white focus:ring-2 focus:ring-blue-600/15 focus:border-blue-500 transition-all text-slate-800 placeholder-slate-400";

  return (
    <div className="min-h-screen flex items-center justify-center bg-slate-50 px-4 py-12">
      <div className="w-full max-w-[420px] bg-white border border-slate-200/80 rounded-3xl shadow-xl shadow-slate-900/5 p-8 animate-fade-in-up">
        <Link
          to="/"
          className="inline-flex items-center gap-1.5 text-xs font-semibold text-slate-500 hover:text-blue-600 transition-colors mb-6"
        >
          <ArrowLeft className="w-3.5 h-3.5" />
          Back to Sign in
        </Link>

        <div className="text-center mb-6">
          <img
            src={`${import.meta.env.BASE_URL}/img/UBIX_LOGO.png`}
            alt="Company Logo"
            className="mx-auto w-24 h-24 object-contain mb-3"
          />
          <h1 className="text-xl font-bold text-slate-900 tracking-tight">
            {step === 3 ? "Set New Password" : "Reset Password"}
          </h1>
          <p className="text-sm text-slate-500 mt-1">
            {step === 1 && "Enter your registered email to receive a 6-digit code."}
            {step === 2 && `Enter the 6-digit code sent to ${email}.`}
            {step === 3 && `Hi ${firstName || "there"}, choose a new password below.`}
          </p>
        </div>

        {/* Minimalist Step Indicator */}
        <div className="flex items-center justify-center gap-2 mb-6">
          {[1, 2, 3].map((s) => (
            <div
              key={s}
              className={`h-1.5 rounded-full transition-all duration-300 ${
                step === s
                  ? "w-8 bg-blue-600"
                  : step > s
                  ? "w-4 bg-blue-300"
                  : "w-4 bg-slate-200"
              }`}
            />
          ))}
        </div>

        {/* STEP 1: ENTER EMAIL */}
        {step === 1 && (
          <form onSubmit={handleSendCode} className="space-y-4 animate-fade-in-up">
            <div>
              <label className="block mb-1.5 text-xs font-semibold text-slate-600 uppercase tracking-wider">
                Registered Email
              </label>
              <div className="relative">
                <Mail className="absolute left-3.5 top-1/2 -translate-y-1/2 w-4 h-4 text-slate-400" />
                <input
                  type="email"
                  className={inputClass}
                  placeholder="name@ubix.com.ph"
                  value={email}
                  onChange={(e) => setEmail(e.target.value)}
                  required
                />
              </div>
            </div>

            <button
              type="submit"
              disabled={loading}
              className="w-full py-2.5 px-4 bg-blue-600 hover:bg-blue-700 text-white text-sm font-semibold rounded-xl shadow-sm shadow-blue-600/20 transition-all flex items-center justify-center gap-2 disabled:opacity-60 cursor-pointer active:scale-[0.99]"
            >
              {loading ? (
                <>
                  <Loader2 className="w-4 h-4 animate-spin" />
                  Sending code...
                </>
              ) : (
                <>
                  Send Verification Code
                  <ArrowRight className="w-4 h-4" />
                </>
              )}
            </button>
          </form>
        )}

        {/* STEP 2: ENTER 6-DIGIT CODE */}
        {step === 2 && (
          <form onSubmit={handleVerifyCode} className="space-y-4 animate-fade-in-up">
            <div>
              <label className="block mb-1.5 text-xs font-semibold text-slate-600 uppercase tracking-wider">
                6-Digit Verification Code
              </label>
              <div className="relative">
                <KeyRound className="absolute left-3.5 top-1/2 -translate-y-1/2 w-4 h-4 text-slate-400" />
                <input
                  type="text"
                  maxLength={6}
                  className="w-full pl-10 pr-4 py-2.5 bg-slate-50/70 border border-slate-200 rounded-xl outline-none focus:bg-white focus:ring-2 focus:ring-blue-600/15 focus:border-blue-500 transition-all text-slate-900 placeholder-slate-300 tracking-[0.35em] font-bold text-center text-lg"
                  placeholder="000000"
                  value={code}
                  onChange={(e) => setCode(e.target.value.replace(/\D/g, "").slice(0, 6))}
                  required
                />
              </div>
            </div>

            <button
              type="submit"
              disabled={loading}
              className="w-full py-2.5 px-4 bg-blue-600 hover:bg-blue-700 text-white text-sm font-semibold rounded-xl shadow-sm shadow-blue-600/20 transition-all flex items-center justify-center gap-2 disabled:opacity-60 cursor-pointer active:scale-[0.99]"
            >
              {loading ? (
                <>
                  <Loader2 className="w-4 h-4 animate-spin" />
                  Verifying...
                </>
              ) : (
                <>
                  Verify Code
                  <ArrowRight className="w-4 h-4" />
                </>
              )}
            </button>

            <div className="flex justify-between items-center pt-1 text-xs">
              <button
                type="button"
                onClick={() => {
                  setCode("");
                  setStep(1);
                }}
                className="text-slate-500 hover:text-slate-800 transition-colors cursor-pointer"
              >
                Change email
              </button>
              <button
                type="button"
                disabled={loading}
                onClick={handleSendCode}
                className="text-blue-600 font-semibold hover:underline disabled:text-slate-400 cursor-pointer"
              >
                Resend code
              </button>
            </div>
          </form>
        )}

        {/* STEP 3: CHANGE PASSWORD */}
        {step === 3 && (
          <form onSubmit={handleReset} className="space-y-4 animate-fade-in-up">
            <div>
              <label className="block mb-1.5 text-xs font-semibold text-slate-600 uppercase tracking-wider">
                New Password
              </label>
              <div className="relative">
                <Lock className="absolute left-3.5 top-1/2 -translate-y-1/2 w-4 h-4 text-slate-400" />
                <input
                  type={showNewPassword ? "text" : "password"}
                  className={`${inputClass} pr-10`}
                  placeholder="Min. 8 characters"
                  value={newPassword}
                  onChange={(e) => setNewPassword(e.target.value)}
                  required
                />
                <button
                  type="button"
                  className="absolute right-3.5 top-1/2 -translate-y-1/2 text-slate-400 hover:text-slate-600 cursor-pointer"
                  onClick={() => setShowNewPassword(!showNewPassword)}
                >
                  {showNewPassword ? <EyeOff className="w-4 h-4" /> : <Eye className="w-4 h-4" />}
                </button>
              </div>
            </div>

            <div>
              <label className="block mb-1.5 text-xs font-semibold text-slate-600 uppercase tracking-wider">
                Confirm Password
              </label>
              <div className="relative">
                <CheckCircle2 className="absolute left-3.5 top-1/2 -translate-y-1/2 w-4 h-4 text-slate-400" />
                <input
                  type={showConfirmPassword ? "text" : "password"}
                  className={`${inputClass} pr-10`}
                  placeholder="Re-enter new password"
                  value={confirmPassword}
                  onChange={(e) => setConfirmPassword(e.target.value)}
                  required
                />
                <button
                  type="button"
                  className="absolute right-3.5 top-1/2 -translate-y-1/2 text-slate-400 hover:text-slate-600 cursor-pointer"
                  onClick={() => setShowConfirmPassword(!showConfirmPassword)}
                >
                  {showConfirmPassword ? <EyeOff className="w-4 h-4" /> : <Eye className="w-4 h-4" />}
                </button>
              </div>
            </div>

            <button
              type="submit"
              disabled={loading}
              className="w-full py-2.5 px-4 bg-blue-600 hover:bg-blue-700 text-white text-sm font-semibold rounded-xl shadow-sm shadow-blue-600/20 transition-all flex items-center justify-center gap-2 disabled:opacity-60 cursor-pointer active:scale-[0.99]"
            >
              {loading ? (
                <>
                  <Loader2 className="w-4 h-4 animate-spin" />
                  Updating password...
                </>
              ) : (
                <>
                  Update Password
                  <ArrowRight className="w-4 h-4" />
                </>
              )}
            </button>
          </form>
        )}

        <p className="text-[11px] text-slate-400 mt-8 text-center">
          Powered by U-BIX Corporation MIS Department
        </p>
      </div>
    </div>
  );
}
