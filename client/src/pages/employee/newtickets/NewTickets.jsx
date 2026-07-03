import { useState, useEffect } from "react";
import { Send, Building2, Tag, Pencil, MapPin, Upload, FileText } from "lucide-react";
import { toast } from "sonner";
import { playNotifTicketSound } from "../../../utils/playNotification";
// Attachment UI now inline – no modal needed
// Import your mapping logic
import {
  BRANCH_MAP,
  DEPARTMENT_MAP,
  BRANCH_TO_DEPT
} from "../../../mapping/userDetailsMapping";

export default function NewTicket() {
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [latestTicketNumber, setLatestTicketNumber] = useState("TKT-0000000");
  const [userData, setUserData] = useState(null);
  const [isDragging, setIsDragging] = useState(false);
  const [attachedFile, setAttachedFile] = useState(null); // 📂 Stores the file from the Modal safely

  const [form, setForm] = useState({
    subject: "",
    category_id: "",
    branch_id: "",
    department_id: "",
    description: "",
  });

  useEffect(() => {
    // Fetch Ticket Number
    fetch(`${import.meta.env.VITE_API_URL}/api/tickets/latest-number`)
      .then((res) => res.json())
      .then((data) => {
        if (data.latestTicketNumber) setLatestTicketNumber(data.latestTicketNumber);
      })
      .catch((err) => console.error("Error fetching latest number:", err));

    // Fetch User Session
    fetch(`${import.meta.env.VITE_API_URL}/api/auth/me`, { credentials: "include" })
      .then((res) => {
        if (!res.ok) throw new Error("Not authenticated");
        return res.json();
      })
      .then((data) => setUserData(data.user))
      .catch((err) => {
        console.error("Session fetch failed:", err);
        toast.error("Please login to create a ticket");
      });
  }, []);

  const handleChange = (e) => {
    const { name, value } = e.target;
    setForm((prev) => ({
      ...prev,
      [name]: value,
      ...(name === "branch_id" ? { department_id: "" } : {}),
    }));
  };

  const generateNextTicketNumber = (currentLatest) => {
    const parts = currentLatest.split("-");
    const lastNum = parseInt(parts[1], 10);
    const nextNum = lastNum + 1;
    return `TKT-${String(nextNum).padStart(7, "0")}`;
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setIsSubmitting(true);

    try {
      if (!userData?.employee_id) {
        toast.error("User session invalid. Please login again.");
        return;
      }

      const newTicketNumber = generateNextTicketNumber(latestTicketNumber);

      // 💡 CRITICAL CHANGE: Use FormData instead of basic JSON to process multi-part files
      const formData = new FormData();
      formData.append("ticket_number", newTicketNumber);
      formData.append("subject", form.subject);
      formData.append("description", form.description);
      formData.append("category_id", Number(form.category_id));
      formData.append("department_id", Number(form.department_id));
      formData.append("branch_id", Number(form.branch_id));
      formData.append("created_by", userData.employee_id);

      // If a file was picked in the modal, attach it under the key expected by the backend middleware
      if (attachedFile) {
        formData.append("attachment", attachedFile);
      }

      // Send the request to your updated employee route
      const res = await fetch(`${import.meta.env.VITE_API_URL}/api/employee/tickets`, {
        method: "POST",
        credentials: "include",
        body: formData, // ⚠️ Letting the browser handle the body removes standard application/json header structures
      });

      const data = await res.json();
      if (!res.ok) throw new Error(data.error || "Failed to create ticket");

      toast.success(`Ticket ${newTicketNumber} created successfully 🎉`);

      // Clean states completely
      setForm({ subject: "", category_id: "", branch_id: "", department_id: "", description: "" });
      setAttachedFile(null); // Clear the attachment out of memory after submission
      setLatestTicketNumber(newTicketNumber);
      playNotifTicketSound();

    } catch (err) {
      toast.error(err.message);
    } finally {
      setIsSubmitting(false);
    }
  };

  return (
    <div className="max-w-4xl mx-auto p-6 lg:p-10 space-y-8 bg-gray-50/50 min-h-screen">
      <div className="space-y-2">
        <h1 className="text-2xl font-black text-gray-800 tracking-tight">Create New Ticket</h1>
        <p className="text-gray-500 text-sm">Fill out the details below to submit a new support request.</p>
      </div>

      <div className="bg-white rounded-2xl border border-gray-100 shadow-sm overflow-hidden">
        <form onSubmit={handleSubmit} className="p-8 space-y-8">

          {/* SUBJECT */}
          <div className="space-y-3">
            <div className="flex items-center gap-2 text-slate-400">
              <Pencil size={16} />
              <label className="text-[11px] font-bold uppercase tracking-tighter">Title/Subject of Issue</label>
            </div>
            <input
              type="text"
              name="subject"
              value={form.subject}
              onChange={handleChange}
              placeholder="e.g., Cannot access shared drive"
              className="w-full px-4 py-3 bg-white border border-gray-200 rounded-2xl outline-none focus:ring-2 focus:ring-blue-500/20 focus:border-blue-500 transition-all text-sm font-medium shadow-sm"
              required
            />
          </div>

          <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
            {/* CATEGORY */}
            <div className="space-y-3">
              <div className="flex items-center gap-2 text-slate-400">
                <Tag size={16} />
                <label className="text-[11px] font-bold uppercase tracking-tighter">Category</label>
              </div>
              <select name="category_id" value={form.category_id} onChange={handleChange} className="w-full px-4 py-3 bg-white border border-gray-200 rounded-xl text-sm font-medium text-gray-700 outline-none focus:border-blue-500 shadow-sm" required>
                <option value="">Select Category</option>
                <option value="1">Hardware</option>
                <option value="2">Software</option>
                <option value="7">ABSS</option>
                <option value="8">DocuVu</option>
                <option value="3">Network</option>
                <option value="4">NetSuite</option>
                <option value="5">Accounts</option>
                <option value="6">Others</option>
              </select>
            </div>

            {/* BRANCH */}
            <div className="space-y-3">
              <div className="flex items-center gap-2 text-slate-400">
                <MapPin size={16} />
                <label className="text-[11px] font-bold uppercase tracking-tighter">Branch</label>
              </div>
              <select
                name="branch_id"
                value={form.branch_id}
                onChange={handleChange}
                className="w-full px-4 py-3 bg-white border border-gray-200 rounded-xl text-sm font-medium text-gray-700 outline-none focus:border-blue-500 shadow-sm"
                required
              >
                <option value="">Select Branch</option>
                {Object.entries(BRANCH_MAP).map(([id, name]) => (
                  <option key={id} value={id}>{name}</option>
                ))}
              </select>
            </div>

            {/* DYNAMIC DEPARTMENT */}
            <div className="space-y-3">
              <div className="flex items-center gap-2 text-slate-400">
                <Building2 size={16} />
                <label className="text-[11px] font-bold uppercase tracking-tighter">Dept Involved</label>
              </div>
              <select
                name="department_id"
                value={form.department_id}
                onChange={handleChange}
                disabled={!form.branch_id}
                className="w-full px-4 py-3 bg-white border border-gray-200 rounded-xl text-sm font-medium text-gray-700 outline-none focus:border-blue-500 shadow-sm disabled:bg-gray-50 disabled:text-gray-400"
                required
              >
                <option value="">{form.branch_id ? "Select Dept" : "Select Branch First"}</option>
                {form.branch_id && BRANCH_TO_DEPT[form.branch_id]?.map((deptId) => (
                  deptId !== "1" && (
                    <option key={deptId} value={deptId}>
                      {DEPARTMENT_MAP[deptId]}
                    </option>
                  )
                ))}
              </select>
            </div>
          </div>

          {/* DESCRIPTION */}
          <div className="space-y-3">
            <div className="flex items-center gap-2 text-slate-400">
              <Pencil size={16} />
              <label className="text-[11px] font-bold uppercase tracking-tighter">Detailed Description</label>
            </div>
            <textarea
              name="description"
              value={form.description}
              onChange={handleChange}
              placeholder="Please provide as much detail as possible..."
              className="w-full min-h-[180px] px-4 py-3 bg-white border border-gray-200 rounded-2xl outline-none focus:ring-2 focus:ring-blue-500/20 focus:border-blue-500 transition-all text-sm font-medium shadow-sm leading-relaxed"
              required
            />
          </div>

            {/* INLINE DRAG‑AND‑DROP ATTACHMENT AREA */}
            <div
              onDragOver={(e) => { e.preventDefault(); setIsDragging(true); }}
              onDragLeave={() => setIsDragging(false)}
              onDrop={(e) => {
                e.preventDefault();
                setIsDragging(false);
                if (e.dataTransfer.files && e.dataTransfer.files[0]) {
                  setAttachedFile(e.dataTransfer.files[0]);
                }
              }}
              onClick={() => document.getElementById('newticket-file-input').click()}
              className={`w-full p-8 border-2 border-dashed rounded-2xl flex flex-col items-center justify-center gap-2 cursor-pointer transition-all ${isDragging ? 'border-blue-500 bg-blue-50/50 scale-[1.01]' : 'border-gray-200 bg-slate-50/50 hover:bg-slate-50 hover:border-gray-300'}`}
            >
              <input
                id="newticket-file-input"
                type="file"
                onChange={(e) => {
                  if (e.target.files && e.target.files[0]) setAttachedFile(e.target.files[0]);
                }}
                className="hidden"
                accept="image/*,.pdf,.doc,.docx,.xls,.xlsx"
              />
              {!attachedFile ? (
                <>
                  <Upload size={20} />
                  <p className="text-sm font-semibold text-slate-600 text-center">
                    Drag & Drop file here, or <span className="text-blue-600">browse</span>
                  </p>
                  <p className="text-xs text-slate-400">Images, PDFs, Docs up to 10MB</p>
                </>
              ) : (
                <div className="w-full flex items-center gap-3 bg-white border border-emerald-100 p-3 rounded-xl shadow-sm">
                  <FileText size={18} className="text-emerald-600" />
                  <div className="flex-1 overflow-hidden">
                    <p className="text-sm font-semibold truncate" title={attachedFile.name}>{attachedFile.name}</p>
                    <p className="text-xs text-slate-400">{(attachedFile.size / (1024 * 1024)).toFixed(2)} MB</p>
                  </div>
                  <button
                    type="button"
                    onClick={(e) => { e.stopPropagation(); setAttachedFile(null); }}
                    className="text-xs text-red-500 font-semibold px-2 py-1 hover:bg-red-50 rounded-lg transition-all"
                  >
                    Clear
                  </button>
                </div>
              )}
            </div>

          {/* SUBMIT BUTTON */}
          <button
            type="submit"
            disabled={isSubmitting}
            className="w-full group flex items-center justify-center gap-3 px-8 py-4 bg-blue-600 text-white rounded-2xl font-bold hover:bg-blue-700 transition-all shadow-lg shadow-blue-200 disabled:opacity-50 active:scale-[0.98]"
          >
            {isSubmitting ? "Processing..." : "Submit Support Ticket"}
          </button>
        </form>
      </div>
    </div>
  );
}