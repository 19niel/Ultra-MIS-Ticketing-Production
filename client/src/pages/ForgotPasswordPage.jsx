import { useState } from "react";
import { Link, useNavigate } from "react-router-dom";
import { Lock, ArrowLeft, CheckCircle2, Mail, Eye, EyeOff, KeyRound } from "lucide-react";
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
      toast.success("A 6-digit verification code has been sent to your email!", {
        className: "bg-indigo-600 text-white p-6 border-none",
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
      toast.success("Verification code confirmed! You can now change your password.", {
        className: "bg-indigo-600 text-white p-6 border-none",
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
      toast.error("Those passwords don't quite match! Let's try that again.");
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

      toast.success("Password changed successfully! You can now log in.", {
        className: "bg-emerald-600 text-white p-6 border-none",
      });

      // Navigate to login after a short delay
      setTimeout(() => navigate("/"), 2000);
    } catch (err) {
      console.error(err);
      toast.error("Connection error. Please try again later.");
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="min-h-screen flex items-center justify-center bg-gray-100 p-4">
      <div className="w-full max-w-md bg-white p-6 rounded-lg shadow-lg relative z-10 transition-all duration-500">
        <Link to="/" className="inline-flex items-center text-blue-600 hover:underline mb-4 text-sm font-medium">
          <ArrowLeft className="w-4 h-4 mr-1" />
          Back to Login
        </Link>
        <div className="text-center mb-6">
          <img
            src={`${import.meta.env.BASE_URL}/img/UBIX_LOGO.png`}
            alt="Company Logo"
            className="mx-auto w-32 h-32 object-contain mb-2"
          />
          <h1 className="text-2xl font-bold text-gray-900 tracking-tight">
            {step === 3 ? "Change Password" : "Forgot Password?"}
          </h1>
          <p className="text-gray-600 mt-2 text-sm">
            {step === 1 && "Enter your registered email address to receive a 6-digit verification code."}
            {step === 2 && `We sent a 6-digit temporary code to ${email}. Enter it below to verify.`}
            {step === 3 && `Hi ${firstName || "there"}, enter your new password below.`}
          </p>
        </div>

        {/* STEP 1: ENTER EMAIL */}
        {step === 1 && (
          <form onSubmit={handleSendCode} className="space-y-4 animate-fade-in">
            <div>
              <label className="block mb-1 text-sm font-medium text-gray-900">Registered Email Address</label>
              <div className="relative">
                <Mail className="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-gray-400" />
                <input
                  type="email"
                  className="w-full pl-10 p-2 border rounded focus:outline-none focus:ring-2 focus:ring-blue-500 text-gray-900 placeholder-gray-400"
                  placeholder="Enter your Email Address"
                  value={email}
                  onChange={(e) => setEmail(e.target.value)}
                  required
                />
              </div>
            </div>

            <button
              type="submit"
              disabled={loading}
              className={`w-full p-2 rounded font-bold text-white transition ${loading ? "bg-gray-400 cursor-not-allowed" : "bg-blue-600 hover:bg-blue-700 shadow-sm"
                }`}
            >
              {loading ? (
                <span className="flex items-center justify-center">
                  <svg className="animate-spin -ml-1 mr-2 h-4 w-4 text-white" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
                    <circle className="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" strokeWidth="4"></circle>
                    <path className="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                  </svg>
                  Sending Code...
                </span>
              ) : (
                "Send Verification Code"
              )}
            </button>
          </form>
        )}

        {/* STEP 2: ENTER 6-DIGIT CODE */}
        {step === 2 && (
          <form onSubmit={handleVerifyCode} className="space-y-4 animate-fade-in-up">
            <div>
              <label className="block mb-1 text-sm font-medium text-gray-900">6-Digit Verification Code</label>
              <div className="relative">
                <KeyRound className="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-gray-400" />
                <input
                  type="text"
                  maxLength={6}
                  className="w-full pl-10 p-2 border rounded focus:outline-none focus:ring-2 focus:ring-blue-500 text-gray-900 placeholder-gray-400 tracking-widest font-bold text-center text-lg"
                  placeholder="000000"
                  value={code}
                  onChange={(e) => setCode(e.target.value.replace(/\D/g, "").slice(0, 6))}
                  required
                />
              </div>
              <p className="text-xs text-gray-500 mt-1">
                Enter the 6-digit number sent to your email.
              </p>
            </div>

            <button
              type="submit"
              disabled={loading}
              className={`w-full p-2 rounded font-bold text-white transition ${loading ? "bg-gray-400 cursor-not-allowed" : "bg-blue-600 hover:bg-blue-700 shadow-sm"
                }`}
            >
              {loading ? (
                <span className="flex items-center justify-center">
                  <svg className="animate-spin -ml-1 mr-2 h-4 w-4 text-white" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
                    <circle className="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" strokeWidth="4"></circle>
                    <path className="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                  </svg>
                  Verifying...
                </span>
              ) : (
                "Verify Code"
              )}
            </button>

            <div className="flex justify-between items-center pt-2 text-xs">
              <button
                type="button"
                onClick={() => {
                  setCode("");
                  setStep(1);
                }}
                className="text-gray-500 hover:text-gray-700 hover:underline"
              >
                Change Email Address
              </button>
              <button
                type="button"
                disabled={loading}
                onClick={handleSendCode}
                className="text-blue-600 font-semibold hover:underline disabled:text-gray-400"
              >
                Resend Code
              </button>
            </div>
          </form>
        )}

        {/* STEP 3: CHANGE PASSWORD */}
        {step === 3 && (
          <form onSubmit={handleReset} className="space-y-4 animate-fade-in-up">
            <div>
              <label className="block mb-1 text-sm font-medium text-gray-900">New Password</label>
              <div className="relative">
                <Lock className="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-gray-400" />
                <input
                  type={showNewPassword ? "text" : "password"}
                  className="w-full pl-10 pr-10 p-2 border rounded focus:outline-none focus:ring-2 focus:ring-blue-500 text-gray-900 placeholder-gray-400"
                  placeholder="Enter new password (min. 8 characters)"
                  value={newPassword}
                  onChange={(e) => setNewPassword(e.target.value)}
                  required
                />
                <button
                  type="button"
                  className="absolute right-3 top-1/2 -translate-y-1/2 text-gray-400 hover:text-gray-600 focus:outline-none"
                  onClick={() => setShowNewPassword(!showNewPassword)}
                >
                  {showNewPassword ? <EyeOff className="w-4 h-4" /> : <Eye className="w-4 h-4" />}
                </button>
              </div>
              <p className="text-xs text-gray-500 mt-1">
                Must be at least 8 characters long.
              </p>
            </div>

            <div>
              <label className="block mb-1 text-sm font-medium text-gray-900">Confirm Password</label>
              <div className="relative">
                <CheckCircle2 className="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-gray-400" />
                <input
                  type={showConfirmPassword ? "text" : "password"}
                  className="w-full pl-10 pr-10 p-2 border rounded focus:outline-none focus:ring-2 focus:ring-blue-500 text-gray-900 placeholder-gray-400"
                  placeholder="Confirm new password"
                  value={confirmPassword}
                  onChange={(e) => setConfirmPassword(e.target.value)}
                  required
                />
                <button
                  type="button"
                  className="absolute right-3 top-1/2 -translate-y-1/2 text-gray-400 hover:text-gray-600 focus:outline-none"
                  onClick={() => setShowConfirmPassword(!showConfirmPassword)}
                >
                  {showConfirmPassword ? <EyeOff className="w-4 h-4" /> : <Eye className="w-4 h-4" />}
                </button>
              </div>
              <p className="text-xs text-gray-500 mt-1">
                Make sure this matches the password above.
              </p>
            </div>

            <button
              type="submit"
              disabled={loading}
              className={`w-full p-2 rounded font-bold text-white transition ${loading ? "bg-gray-400 cursor-not-allowed" : "bg-blue-600 hover:bg-blue-700 shadow-sm"
                }`}
            >
              {loading ? (
                <span className="flex items-center justify-center">
                  <svg className="animate-spin -ml-1 mr-2 h-4 w-4 text-white" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
                    <circle className="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" strokeWidth="4"></circle>
                    <path className="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                  </svg>
                  Updating...
                </span>
              ) : (
                "Change Password"
              )}
            </button>
          </form>
        )}

        <h3 className="text-xs text-gray-400 mt-8 text-center">
          Powered by U-BIX Corporation MIS Department
        </h3>
      </div>

      <style dangerouslySetInnerHTML={{
        __html: `
        @keyframes fade-in {
          0% { opacity: 0; transform: translateY(-10px); }
          100% { opacity: 1; transform: translateY(0); }
        }
        .animate-fade-in {
          animation: fade-in 0.4s ease-out forwards;
        }
        @keyframes fade-in-up {
          0% { opacity: 0; transform: translateY(20px); }
          100% { opacity: 1; transform: translateY(0); }
        }
        .animate-fade-in-up {
          animation: fade-in-up 0.5s ease-out forwards;
        }
      `}} />
    </div>
  );
}