import { useState } from "react";
import { toast } from "sonner";
import { X, UserPlus, Shield, Building2, MapPin } from "lucide-react";
// Import your central mapping logic
import { 
  BRANCH_MAP, 
  DEPARTMENT_MAP, 
  ROLE_MAP, 
  BRANCH_TO_DEPT 
} from "../../../../mapping/userDetailsMapping";

export default function AddUserForm({ isOpen, onClose, onSuccess }) {
  const [formData, setFormData] = useState({
    employee_id: "",
    first_name: "",
    last_name: "",
    position: "",
    department_id: "",
    branch_id: "",
    role_id: "",
    email: "",
    password: "",
    is_active: true,
  });

  const [loading, setLoading] = useState(false);
  const [error, setError] = useState("");

  if (!isOpen) return null;

  const handleChange = (e) => {
    const { name, value, type, checked } = e.target;
    setFormData((prev) => ({
      ...prev,
      [name]: type === "checkbox" ? checked : value,
      // Reset department if branch is changed to prevent invalid data
      ...(name === "branch_id" ? { department_id: "" } : {}),
    }));
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setLoading(true);
    setError("");

    try {
      const res = await fetch(`${import.meta.env.VITE_API_URL}/api/users`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(formData),
      });

      const data = await res.json();

      if (!res.ok) {
        const errorMsg = data.message || "Failed to add user";
        toast.error(errorMsg);
        setError(errorMsg);
        return;
      }

      toast.success("User added successfully");
      if (onSuccess) onSuccess();
      onClose();
      // Reset form after success
      setFormData({
        employee_id: "", first_name: "", last_name: "", position: "",
        department_id: "", branch_id: "", role_id: "", email: "",
        password: "", is_active: true
      });
    } catch (error) {
      console.error("Add User Error:", error);
      toast.error("Server error. Please check your connection.");
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="fixed inset-0 flex justify-center items-center z-50 bg-slate-900/40 backdrop-blur-sm p-4">
      <div className="bg-white rounded-3xl w-full max-w-md shadow-2xl border border-gray-100 overflow-hidden transition-all">
        {/* Header */}
        <div className="px-6 py-4 bg-gray-50/50 border-b border-gray-100 flex justify-between items-center">
          <div className="flex items-center gap-2 text-blue-600">
            <UserPlus size={20} />
            <h2 className="text-lg font-black tracking-tight text-gray-800">Add New User</h2>
          </div>
          <button onClick={onClose} className="text-gray-400 hover:text-gray-600 transition-colors">
            <X size={20} />
          </button>
        </div>

        <form onSubmit={handleSubmit} className="p-6 space-y-4">
          {error && (
            <div className="text-xs font-bold text-red-600 bg-red-50 border border-red-100 p-3 rounded-xl flex items-center gap-2">
              <span className="w-1.5 h-1.5 rounded-full bg-red-600 animate-pulse" />
              {error}
            </div>
          )}

          <div className="space-y-3">
            <input name="employee_id" placeholder="Employee ID" value={formData.employee_id} onChange={handleChange} className="w-full px-4 py-2.5 bg-gray-50 border border-gray-200 rounded-xl outline-none focus:ring-2 focus:ring-blue-500/20 focus:border-blue-500 transition-all text-sm font-medium" required />

            <div className="flex gap-3">
              <input name="first_name" placeholder="First Name" value={formData.first_name} onChange={handleChange} className="w-1/2 px-4 py-2.5 bg-gray-50 border border-gray-200 rounded-xl outline-none focus:border-blue-500 transition-all text-sm font-medium" required />
              <input name="last_name" placeholder="Last Name" value={formData.last_name} onChange={handleChange} className="w-1/2 px-4 py-2.5 bg-gray-50 border border-gray-200 rounded-xl outline-none focus:border-blue-500 transition-all text-sm font-medium" required />
            </div>

            <input name="position" placeholder="Job Position" value={formData.position} onChange={handleChange} className="w-full px-4 py-2.5 bg-gray-50 border border-gray-200 rounded-xl outline-none focus:border-blue-500 transition-all text-sm font-medium" required />

            <div className="grid grid-cols-1 gap-3">
              {/* BRANCH SELECT - Needs to be selected first */}
              <select name="branch_id" value={formData.branch_id} onChange={handleChange} className="w-full px-4 py-2.5 bg-white border border-gray-200 rounded-xl outline-none focus:border-blue-500 text-sm font-bold text-gray-700" required>
                <option value="">Select Branch</option>
                {Object.entries(BRANCH_MAP).map(([id, name]) => (
                  <option key={id} value={id}>{name}</option>
                ))}
              </select>

              {/* DYNAMIC DEPARTMENT SELECT */}
              <select 
                name="department_id" 
                value={formData.department_id} 
                onChange={handleChange} 
                disabled={!formData.branch_id}
                className="w-full px-4 py-2.5 bg-white border border-gray-200 rounded-xl outline-none focus:border-blue-500 text-sm font-bold text-gray-700 disabled:bg-gray-100 disabled:text-gray-400" 
                required
              >
                <option value="">{formData.branch_id ? "Select Department" : "Select Branch First"}</option>
                {formData.branch_id && BRANCH_TO_DEPT[formData.branch_id]?.map((deptId) => (
                  <option key={deptId} value={deptId}>
                    {DEPARTMENT_MAP[deptId]}
                  </option>
                ))}
              </select>

              {/* ROLE SELECT */}
              <select name="role_id" value={formData.role_id} onChange={handleChange} className="w-full px-4 py-2.5 bg-white border border-gray-200 rounded-xl outline-none focus:border-blue-500 text-sm font-bold text-gray-700" required>
                <option value="">Select Role</option>
                {Object.entries(ROLE_MAP).map(([id, name]) => (
                  <option key={id} value={id}>{name}</option>
                ))}
              </select>
            </div>

            <input name="email" type="email" placeholder="Email Address" value={formData.email} onChange={handleChange} className="w-full px-4 py-2.5 bg-gray-50 border border-gray-200 rounded-xl outline-none focus:border-blue-500 transition-all text-sm font-medium" required />
            <input name="password" type="password" placeholder="Password" value={formData.password} onChange={handleChange} className="w-full px-4 py-2.5 bg-gray-50 border border-gray-200 rounded-xl outline-none focus:border-blue-500 transition-all text-sm font-medium" required />
          </div>

          <div className="flex items-center justify-between pt-2">
            <label className="relative flex items-center cursor-pointer group">
              <input type="checkbox" name="is_active" checked={formData.is_active} onChange={handleChange} className="sr-only peer" />
              <div className="w-9 h-5 bg-gray-200 rounded-full peer peer-checked:bg-blue-600 transition-all after:content-[''] after:absolute after:top-[2px] after:left-[2px] after:bg-white after:rounded-full after:h-4 after:w-4 after:transition-all peer-checked:after:translate-x-full"></div>
              <span className="ml-2 text-[10px] font-black uppercase text-gray-500 tracking-widest">Active Account</span>
            </label>
          </div>

          <div className="flex gap-3 pt-4">
            <button type="button" onClick={onClose} className="flex-1 px-4 py-2.5 border border-gray-200 text-gray-600 rounded-xl font-bold text-sm hover:bg-gray-50 transition-all" disabled={loading}>
              Cancel
            </button>
            <button type="submit" disabled={loading} className="flex-1 px-4 py-2.5 bg-blue-600 text-white rounded-xl font-bold text-sm hover:bg-blue-700 transition-all shadow-md shadow-blue-100 disabled:opacity-50">
              {loading ? "Adding..." : "Add User"}
            </button>
          </div>
        </form>
      </div>
    </div>
  );
}