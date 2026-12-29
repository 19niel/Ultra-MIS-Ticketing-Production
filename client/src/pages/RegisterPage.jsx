import { useState } from "react";
import { useNavigate, Link } from "react-router-dom";
import {
  User,
  Lock,
  Mail,
  Briefcase,
  Building2,
  MapPin,
  Loader2,
  ArrowRight,
  IdCard,
} from "lucide-react";
import { toast } from "sonner";
import { useCustomizeData } from "../hooks/useCustomizeData";

export default function RegisterPage() {
  const { branches, getDepartmentsByBranch } = useCustomizeData();
  const [formData, setFormData] = useState({
    employee_id: "",
    first_name: "",
    last_name: "",
    position: "",
    department_id: "",
    branch_id: "",
    role_id: "3", // Default to Employee role
    email: "",
    password: "",
    confirmPassword: "",
    is_active: true,
  });

  const [loading, setLoading] = useState(false);
  const navigate = useNavigate();

  const handleChange = (e) => {
    const { name, value } = e.target;
    setFormData((prev) => ({
      ...prev,
      [name]: value,
      ...(name === "branch_id" ? { department_id: "" } : {}),
    }));
  };

  const handleRegister = async (e) => {
    e.preventDefault();

    if (formData.password !== formData.confirmPassword) {
      return toast.error("Passwords do not match");
    }

    setLoading(true);

    try {
      const res = await fetch(`${import.meta.env.VITE_API_URL}/api/users`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(formData),
      });

      const data = await res.json();

      if (!res.ok) {
        toast.error(data.message || "Registration failed");
        return;
      }

      toast.success(`Account created, ${formData.first_name}!`, {
        description: `You can now sign in with ${formData.email}.`,
        duration: 5000,
      });
      navigate("/");
    } catch (err) {
      console.error("Registration Error:", err);
      toast.error("Server error. Please check your connection.");
    } finally {
      setLoading(false);
    }
  };

  const inputClass =
    "w-full pl-10 pr-4 py-2.5 text-sm bg-slate-50/70 border border-slate-200 rounded-xl outline-none focus:bg-white focus:ring-2 focus:ring-blue-600/15 focus:border-blue-500 transition-all text-slate-800 placeholder-slate-400";

  return (
    <div className="min-h-screen flex items-center justify-center bg-slate-50 px-4 py-10">
      <div className="w-full max-w-[480px] bg-white border border-slate-200/80 rounded-3xl shadow-xl shadow-slate-900/5 p-8 animate-fade-in-up">
        <div className="text-center mb-7">
          <img
            src={`${import.meta.env.BASE_URL}/img/UBIX_LOGO.png`}
            alt="Company Logo"
            className="mx-auto w-24 h-24 object-contain mb-3"
          />
          <h1 className="text-xl font-bold text-slate-900 tracking-tight">
            Create Account
          </h1>
          <p className="text-sm text-slate-500 mt-1">
            Join the Ubix Help Desk ticketing workspace
          </p>
        </div>

        <form onSubmit={handleRegister} className="space-y-4">
          {/* Employee ID */}
          <div>
            <label className="block mb-1.5 text-xs font-semibold text-slate-600 uppercase tracking-wider">
              Employee ID
            </label>
            <div className="relative">
              <IdCard className="absolute left-3.5 top-1/2 -translate-y-1/2 w-4 h-4 text-slate-400" />
              <input
                name="employee_id"
                type="text"
                placeholder="e.g. 02-20233-25"
                className={inputClass}
                value={formData.employee_id}
                onChange={handleChange}
                required
              />
            </div>
          </div>

          {/* Name Row */}
          <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
            <div>
              <label className="block mb-1.5 text-xs font-semibold text-slate-600 uppercase tracking-wider">
                First Name
              </label>
              <div className="relative">
                <User className="absolute left-3.5 top-1/2 -translate-y-1/2 w-4 h-4 text-slate-400" />
                <input
                  name="first_name"
                  type="text"
                  placeholder="First name"
                  className={inputClass}
                  value={formData.first_name}
                  onChange={handleChange}
                  required
                />
              </div>
            </div>
            <div>
              <label className="block mb-1.5 text-xs font-semibold text-slate-600 uppercase tracking-wider">
                Last Name
              </label>
              <input
                name="last_name"
                type="text"
                placeholder="Last name"
                className="w-full px-4 py-2.5 text-sm bg-slate-50/70 border border-slate-200 rounded-xl outline-none focus:bg-white focus:ring-2 focus:ring-blue-600/15 focus:border-blue-500 transition-all text-slate-800 placeholder-slate-400"
                value={formData.last_name}
                onChange={handleChange}
                required
              />
            </div>
          </div>

          {/* Position */}
          <div>
            <label className="block mb-1.5 text-xs font-semibold text-slate-600 uppercase tracking-wider">
              Position
            </label>
            <div className="relative">
              <Briefcase className="absolute left-3.5 top-1/2 -translate-y-1/2 w-4 h-4 text-slate-400" />
              <input
                name="position"
                type="text"
                placeholder="e.g. Account Executive"
                className={inputClass}
                value={formData.position}
                onChange={handleChange}
                required
              />
            </div>
          </div>

          {/* Branch & Department Row */}
          <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
            <div>
              <label className="block mb-1.5 text-xs font-semibold text-slate-600 uppercase tracking-wider">
                Branch
              </label>
              <div className="relative">
                <MapPin className="absolute left-3.5 top-1/2 -translate-y-1/2 w-4 h-4 text-slate-400 pointer-events-none" />
                <select
                  name="branch_id"
                  className={`${inputClass} appearance-none cursor-pointer`}
                  value={formData.branch_id}
                  onChange={handleChange}
                  required
                >
                  <option value="">Select Branch</option>
                  {branches.map((b) => (
                    <option key={b.id} value={b.id}>
                      {b.name}
                    </option>
                  ))}
                </select>
              </div>
            </div>

            <div>
              <label className="block mb-1.5 text-xs font-semibold text-slate-600 uppercase tracking-wider">
                Department
              </label>
              <div className="relative">
                <Building2 className="absolute left-3.5 top-1/2 -translate-y-1/2 w-4 h-4 text-slate-400 pointer-events-none" />
                <select
                  name="department_id"
                  disabled={!formData.branch_id}
                  className={`${inputClass} appearance-none cursor-pointer disabled:bg-slate-100 disabled:text-slate-400 disabled:cursor-not-allowed`}
                  value={formData.department_id}
                  onChange={handleChange}
                  required
                >
                  <option value="">
                    {formData.branch_id ? "Select Department" : "Pick branch first"}
                  </option>
                  {getDepartmentsByBranch(formData.branch_id).map((dept) => (
                    <option key={dept.id} value={dept.id}>
                      {dept.name}
                    </option>
                  ))}
                </select>
              </div>
            </div>
          </div>

          {/* Email */}
          <div>
            <label className="block mb-1.5 text-xs font-semibold text-slate-600 uppercase tracking-wider">
              Email
            </label>
            <div className="relative">
              <Mail className="absolute left-3.5 top-1/2 -translate-y-1/2 w-4 h-4 text-slate-400" />
              <input
                type="email"
                name="email"
                placeholder="name@ubix.com.ph"
                className={inputClass}
                value={formData.email}
                onChange={handleChange}
                required
              />
            </div>
          </div>

          {/* Passwords */}
          <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
            <div>
              <label className="block mb-1.5 text-xs font-semibold text-slate-600 uppercase tracking-wider">
                Password
              </label>
              <div className="relative">
                <Lock className="absolute left-3.5 top-1/2 -translate-y-1/2 w-4 h-4 text-slate-400" />
                <input
                  type="password"
                  name="password"
                  placeholder="••••••••"
                  className={inputClass}
                  value={formData.password}
                  onChange={handleChange}
                  required
                />
              </div>
            </div>
            <div>
              <label className="block mb-1.5 text-xs font-semibold text-slate-600 uppercase tracking-wider">
                Confirm
              </label>
              <div className="relative">
                <Lock className="absolute left-3.5 top-1/2 -translate-y-1/2 w-4 h-4 text-slate-400" />
                <input
                  type="password"
                  name="confirmPassword"
                  placeholder="••••••••"
                  className={inputClass}
                  value={formData.confirmPassword}
                  onChange={handleChange}
                  required
                />
              </div>
            </div>
          </div>

          <button
            type="submit"
            disabled={loading}
            className="w-full mt-2 py-2.5 px-4 bg-blue-600 hover:bg-blue-700 text-white text-sm font-semibold rounded-xl shadow-sm shadow-blue-600/20 transition-all flex items-center justify-center gap-2 disabled:opacity-60 cursor-pointer active:scale-[0.99]"
          >
            {loading ? (
              <>
                <Loader2 className="w-4 h-4 animate-spin" />
                Creating account...
              </>
            ) : (
              <>
                Create Account
                <ArrowRight className="w-4 h-4" />
              </>
            )}
          </button>
        </form>

        <p className="mt-6 text-center text-xs text-slate-500">
          Already have an account?{" "}
          <Link to="/" className="font-semibold text-blue-600 hover:underline">
            Sign in
          </Link>
        </p>
      </div>
    </div>
  );
}
