import { useState, useEffect } from "react";
import { Tag, Pencil, Upload, FileText, Loader2 } from "lucide-react";
import { toast } from "sonner";
import { playNotifTicketSound } from "../../../utils/playNotification";
import { TicketSubmittedToast } from "../../../components/toast/TicketToasts";
import { useCustomizeData } from "../../../hooks/useCustomizeData";

export default function NewTicket() {
  const { categories } = useCustomizeData();
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [latestTicketNumber, setLatestTicketNumber] = useState("TKT-0000000");
  const [userData, setUserData] = useState(null);
  const [isDragging, setIsDragging] = useState(false);
  const [attachedFile, setAttachedFile] = useState(null); // 📂 Stores the file safely

  const [form, setForm] = useState({
    subject: "",
    category_id: "",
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
      formData.append("department_id", Number(userData.department_id));
      formData.append("branch_id", Number(userData.branch_id));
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

      const text = await res.text();
      let data;
      try {
        data = JSON.parse(text);
      } catch (parseErr) {
        toast.custom(() => (
          <TicketSubmittedToast ticketNumber={newTicketNumber} subject={form.subject} />
        ));
        setForm({ subject: "", category_id: "", description: "" });
        setAttachedFile(null);
        setLatestTicketNumber(newTicketNumber);
        return;
      }

      if (!res.ok) throw new Error(data.error || "Failed to create ticket");

      toast.custom(() => (
        <TicketSubmittedToast ticketNumber={newTicketNumber} subject={form.subject} />
      ));

      // Clean states completely
      setForm({ subject: "", category_id: "", description: "" });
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
    <div className="max-w-3xl mx-auto space-y-6">
      <div className="space-y-1">
        <h1 className="text-2xl font-bold text-slate-900 tracking-tight">Create New Ticket</h1>
        <p className="text-slate-500 text-sm">
          Fill out the details below to submit a support request. Your department and branch are attached automatically.
        </p>
      </div>

      <div className="bg-white rounded-2xl border border-slate-200/80 shadow-sm overflow-hidden">
        <form onSubmit={handleSubmit} className="p-6 lg:p-8 space-y-6">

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

          {/* CATEGORY */}
          <div className="space-y-3">
            <div className="flex items-center gap-2 text-slate-400">
              <Tag size={16} />
              <label className="text-[11px] font-bold uppercase tracking-tighter">Category</label>
            </div>
            <select name="category_id" value={form.category_id} onChange={handleChange} className="w-full px-4 py-3 bg-white border border-gray-200 rounded-xl text-sm font-medium text-gray-700 outline-none focus:border-blue-500 shadow-sm" required>
              <option value="">Select Category</option>
              {categories.map((cat) => (
                <option key={cat.id} value={cat.id}>{cat.name}</option>
              ))}
            </select>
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
            className="w-full flex items-center justify-center gap-2.5 px-6 py-3.5 bg-slate-900 text-white rounded-xl text-sm font-semibold hover:bg-slate-800 transition-all shadow-sm disabled:opacity-50 active:scale-[0.99] cursor-pointer"
          >
            {isSubmitting ? (
              <>
                <Loader2 size={16} className="animate-spin" />
                Submitting Ticket...
              </>
            ) : (
              "Submit Support Ticket"
            )}
          </button>
        </form>
      </div>
    </div>
  );
}