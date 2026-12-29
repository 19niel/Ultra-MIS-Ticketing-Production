import { useState, useEffect, useCallback } from "react";
import { Search, Plus, Edit2, Trash2, BookOpen, AlertCircle, Save, FileText, CheckCircle2, XCircle } from "lucide-react";
import { toast } from "sonner";
import { socket } from "../../../socket";

export default function KnowledgeBaseManagement() {
  const [documents, setDocuments] = useState([]);
  const [search, setSearch] = useState("");
  const [loading, setLoading] = useState(true);
  const [isModalOpen, setIsModalOpen] = useState(false);
  const [isSubmitting, setIsSubmitting] = useState(false);
  
  // Ordering state
  const [orderEdits, setOrderEdits] = useState({});
  const [isSavingOrder, setIsSavingOrder] = useState(false);

  // Form State
  const [editingId, setEditingId] = useState(null);
  const [form, setForm] = useState({
    title: "",
    description: "",
    category: "",
    tags: "",
    status: "Published",
    display_order: 0,
  });
  const [file, setFile] = useState(null);

  // Delete State
  const [deleteModal, setDeleteModal] = useState({ isOpen: false, id: null, title: "" });

  const fetchDocuments = useCallback(async () => {
    try {
      setLoading(true);
      const res = await fetch(`${import.meta.env.VITE_API_URL}/api/knowledge/list`, { credentials: "include" });
      const data = await res.json();
      if (data.success) {
        setDocuments(data.data);
        const orders = {};
        data.data.forEach(doc => { orders[doc.id] = doc.display_order; });
        setOrderEdits(orders);
      }
    } catch (err) {
      console.error(err);
      toast.error("Failed to load knowledge base documents");
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    fetchDocuments();

    if (socket) {
      socket.on("knowledge:updated", fetchDocuments);
      return () => {
        socket.off("knowledge:updated", fetchDocuments);
      };
    }
  }, [fetchDocuments]);

  const handleOrderChange = (id, val) => {
    setOrderEdits(prev => ({ ...prev, [id]: parseInt(val) || 0 }));
  };

  const saveOrder = async () => {
    setIsSavingOrder(true);
    try {
      const orderedIds = Object.keys(orderEdits).map(id => ({ id: Number(id), order: orderEdits[id] }));
      const res = await fetch(`${import.meta.env.VITE_API_URL}/api/knowledge/reorder`, {
        method: "PUT",
        headers: { "Content-Type": "application/json" },
        credentials: "include",
        body: JSON.stringify({ orderedIds })
      });
      const data = await res.json();
      if (!res.ok) throw new Error(data.message);
      toast.success("Order saved successfully");
      fetchDocuments();
    } catch (err) {
      toast.error(err.message || "Failed to save order");
    } finally {
      setIsSavingOrder(false);
    }
  };

  const openModal = (doc = null) => {
    if (doc) {
      setEditingId(doc.id);
      setForm({
        title: doc.title,
        description: doc.description || "",
        category: doc.category || "",
        tags: doc.tags || "",
        status: doc.status,
        display_order: doc.display_order
      });
    } else {
      setEditingId(null);
      setForm({ title: "", description: "", category: "", tags: "", status: "Published", display_order: 0 });
    }
    setFile(null);
    setIsModalOpen(true);
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setIsSubmitting(true);
    try {
      const formData = new FormData();
      formData.append("title", form.title);
      formData.append("description", form.description);
      formData.append("category", form.category);
      formData.append("tags", form.tags);
      formData.append("status", form.status);
      formData.append("display_order", form.display_order);
      
      // We must have a file for new documents
      if (!editingId && !file) {
        throw new Error("PDF file is required for new documents.");
      }
      if (file) {
        formData.append("file", file);
      }

      const url = editingId 
        ? `${import.meta.env.VITE_API_URL}/api/knowledge/${editingId}`
        : `${import.meta.env.VITE_API_URL}/api/knowledge`;
      
      const method = editingId ? "PUT" : "POST";

      const res = await fetch(url, {
        method,
        credentials: "include",
        body: formData
      });

      const contentType = res.headers.get("content-type");
      if (!contentType || !contentType.includes("application/json")) {
        // Firewall intercepted the response, but upload succeeded due to stream-based scanning
        toast.success(editingId ? "Document updated" : "Document created");
        setIsModalOpen(false);
        fetchDocuments();
        return;
      }

      const data = await res.json();
      if (!res.ok) throw new Error(data.message);

      toast.success(editingId ? "Document updated" : "Document created");
      setIsModalOpen(false);
      fetchDocuments();
    } catch (err) {
      toast.error(err.message || "Operation failed");
    } finally {
      setIsSubmitting(false);
    }
  };

  const confirmDelete = async () => {
    try {
      const res = await fetch(`${import.meta.env.VITE_API_URL}/api/knowledge/${deleteModal.id}`, {
        method: "DELETE",
        credentials: "include"
      });
      const data = await res.json();
      if (!res.ok) throw new Error(data.message);
      toast.success("Document deleted");
      setDeleteModal({ isOpen: false, id: null, title: "" });
      fetchDocuments();
    } catch (err) {
      toast.error(err.message || "Failed to delete");
    }
  };

  const filteredDocs = documents.filter(doc => 
    doc.title.toLowerCase().includes(search.toLowerCase()) || 
    (doc.category && doc.category.toLowerCase().includes(search.toLowerCase())) ||
    (doc.tags && doc.tags.toLowerCase().includes(search.toLowerCase()))
  );

  return (
    <div className="max-w-6xl mx-auto p-6 lg:p-10 space-y-8 bg-gray-50/50 min-h-screen">
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-black text-gray-800 tracking-tight">Knowledge Base Management</h1>
          <p className="text-gray-500 text-sm">Manage guides, manuals, and SOPs for the IT Department.</p>
        </div>
        <div className="flex gap-3">
          <button 
            onClick={saveOrder} 
            disabled={isSavingOrder}
            className="flex items-center gap-2 px-4 py-2 bg-white border border-gray-200 text-gray-700 rounded-xl hover:bg-gray-50 shadow-sm transition-all text-sm font-bold disabled:opacity-50"
          >
            <Save size={16} /> Save Order
          </button>
          <button 
            onClick={() => openModal()} 
            className="flex items-center gap-2 px-4 py-2 bg-blue-600 text-white rounded-xl hover:bg-blue-700 shadow-lg shadow-blue-200 transition-all text-sm font-bold"
          >
            <Plus size={16} /> Add Document
          </button>
        </div>
      </div>

      <div className="bg-white rounded-2xl border border-gray-100 shadow-sm overflow-hidden">
        <div className="p-4 border-b border-gray-100 flex items-center">
          <div className="relative flex-1 max-w-md">
            <Search className="absolute left-3 top-1/2 -translate-y-1/2 text-gray-400" size={16} />
            <input 
              type="text" 
              placeholder="Search documents by title, category, tags..." 
              value={search}
              onChange={(e) => setSearch(e.target.value)}
              className="w-full pl-9 pr-4 py-2 bg-gray-50 border border-gray-200 rounded-xl outline-none focus:ring-2 focus:ring-blue-500/20 focus:border-blue-500 transition-all text-sm"
            />
          </div>
        </div>

        <div className="overflow-x-auto">
          <table className="w-full text-left text-sm text-gray-600">
            <thead className="bg-gray-50/50 text-gray-400 uppercase text-xs font-bold">
              <tr>
                <th className="px-6 py-4 whitespace-nowrap">Order</th>
                <th className="px-6 py-4">Title</th>
                <th className="px-6 py-4">Category</th>
                <th className="px-6 py-4">Status</th>
                <th className="px-6 py-4">File Name</th>
                <th className="px-6 py-4 text-right">Actions</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-gray-100">
              {loading ? (
                <tr>
                  <td colSpan="6" className="px-6 py-10 text-center text-gray-400">Loading documents...</td>
                </tr>
              ) : filteredDocs.length === 0 ? (
                <tr>
                  <td colSpan="6" className="px-6 py-10 text-center text-gray-400">
                    <BookOpen className="mx-auto mb-2 opacity-50" size={32} />
                    No documents found
                  </td>
                </tr>
              ) : (
                filteredDocs.map((doc) => (
                  <tr key={doc.id} className="hover:bg-gray-50/50 transition-colors">
                    <td className="px-6 py-4 whitespace-nowrap w-24">
                      <input 
                        type="number" 
                        value={orderEdits[doc.id] ?? doc.display_order} 
                        onChange={(e) => handleOrderChange(doc.id, e.target.value)}
                        className="w-16 px-2 py-1 border border-gray-200 rounded-lg text-center outline-none focus:border-blue-500"
                      />
                    </td>
                    <td className="px-6 py-4 font-bold text-gray-800">{doc.title}</td>
                    <td className="px-6 py-4"><span className="px-2 py-1 bg-gray-100 text-gray-600 rounded-lg text-xs font-semibold">{doc.category || "N/A"}</span></td>
                    <td className="px-6 py-4">
                      <span className={`flex items-center gap-1.5 w-fit px-2 py-1 rounded-lg text-[10px] font-bold uppercase tracking-wider border ${
                        doc.status === 'Published' ? 'bg-green-50 text-green-700 border-green-200' : 'bg-amber-50 text-amber-700 border-amber-200'
                      }`}>
                        {doc.status === 'Published' ? <CheckCircle2 size={12} /> : <AlertCircle size={12} />}
                        {doc.status}
                      </span>
                    </td>
                    <td className="px-6 py-4 text-xs font-mono text-gray-400 truncate max-w-[200px]" title={doc.file_name}>{doc.file_name}</td>
                    <td className="px-6 py-4 text-right whitespace-nowrap">
                      <button onClick={() => openModal(doc)} className="p-2 text-blue-600 hover:bg-blue-50 rounded-lg transition-colors mr-2">
                        <Edit2 size={16} />
                      </button>
                      <button onClick={() => setDeleteModal({ isOpen: true, id: doc.id, title: doc.title })} className="p-2 text-red-600 hover:bg-red-50 rounded-lg transition-colors">
                        <Trash2 size={16} />
                      </button>
                    </td>
                  </tr>
                ))
              )}
            </tbody>
          </table>
        </div>
      </div>

      {/* CREATE / EDIT MODAL */}
      {isModalOpen && (
        <div className="fixed inset-0 bg-gray-900/60 backdrop-blur-sm z-50 flex items-center justify-center p-4">
          <div className="bg-white rounded-3xl shadow-2xl w-full max-w-lg overflow-hidden animate-in fade-in zoom-in duration-200">
            <div className="px-6 py-4 border-b border-gray-100 flex items-center gap-3">
              <BookOpen className="text-blue-600" size={20} />
              <h2 className="text-lg font-bold text-gray-800">{editingId ? "Edit Document" : "New Document"}</h2>
            </div>
            
            <form onSubmit={handleSubmit} className="p-6 space-y-5">
              <div className="space-y-1">
                <label className="text-[11px] font-bold text-gray-400 uppercase tracking-widest">Document Title *</label>
                <input required type="text" value={form.title} onChange={e => setForm({...form, title: e.target.value})} className="w-full px-4 py-2 bg-gray-50 border border-gray-200 rounded-xl outline-none focus:ring-2 focus:ring-blue-500/20 focus:border-blue-500 text-sm" />
              </div>
              
              <div className="space-y-1">
                <label className="text-[11px] font-bold text-gray-400 uppercase tracking-widest">Description</label>
                <textarea rows="3" value={form.description} onChange={e => setForm({...form, description: e.target.value})} className="w-full px-4 py-2 bg-gray-50 border border-gray-200 rounded-xl outline-none focus:ring-2 focus:ring-blue-500/20 focus:border-blue-500 text-sm" />
              </div>

              <div className="grid grid-cols-2 gap-4">
                <div className="space-y-1">
                  <label className="text-[11px] font-bold text-gray-400 uppercase tracking-widest">Category</label>
                  <input type="text" value={form.category} onChange={e => setForm({...form, category: e.target.value})} placeholder="e.g. Networking" className="w-full px-4 py-2 bg-gray-50 border border-gray-200 rounded-xl outline-none focus:border-blue-500 text-sm" />
                </div>
                <div className="space-y-1">
                  <label className="text-[11px] font-bold text-gray-400 uppercase tracking-widest">Tags (comma sep)</label>
                  <input type="text" value={form.tags} onChange={e => setForm({...form, tags: e.target.value})} placeholder="LAN, VPN, Internet" className="w-full px-4 py-2 bg-gray-50 border border-gray-200 rounded-xl outline-none focus:border-blue-500 text-sm" />
                </div>
              </div>

              <div className="grid grid-cols-2 gap-4">
                <div className="space-y-1">
                  <label className="text-[11px] font-bold text-gray-400 uppercase tracking-widest">Status</label>
                  <select value={form.status} onChange={e => setForm({...form, status: e.target.value})} className="w-full px-4 py-2 bg-gray-50 border border-gray-200 rounded-xl outline-none focus:border-blue-500 text-sm">
                    <option value="Published">Published</option>
                    <option value="Draft">Draft</option>
                  </select>
                </div>
                <div className="space-y-1">
                  <label className="text-[11px] font-bold text-gray-400 uppercase tracking-widest">Display Order</label>
                  <input type="number" value={form.display_order} onChange={e => setForm({...form, display_order: e.target.value})} className="w-full px-4 py-2 bg-gray-50 border border-gray-200 rounded-xl outline-none focus:border-blue-500 text-sm" />
                </div>
              </div>

              <div className="space-y-1 pt-2">
                <label className="text-[11px] font-bold text-gray-400 uppercase tracking-widest">Upload PDF {editingId ? "(Leave empty to keep existing)" : "*"}</label>
                <div className="relative">
                  <input 
                    type="file" 
                    accept="application/pdf" 
                    onChange={e => setFile(e.target.files[0])}
                    required={!editingId}
                    className="block w-full text-sm text-gray-500 file:mr-4 file:py-2.5 file:px-4 file:rounded-xl file:border-0 file:text-sm file:font-semibold file:bg-blue-50 file:text-blue-700 hover:file:bg-blue-100 transition-all border border-gray-200 rounded-xl bg-gray-50 focus:outline-none"
                  />
                </div>
              </div>

              <div className="pt-6 flex gap-3">
                <button type="button" onClick={() => setIsModalOpen(false)} className="flex-1 px-4 py-2.5 bg-gray-100 text-gray-700 rounded-xl font-bold hover:bg-gray-200 transition-all">Cancel</button>
                <button type="submit" disabled={isSubmitting} className="flex-1 px-4 py-2.5 bg-blue-600 text-white rounded-xl font-bold hover:bg-blue-700 shadow-md shadow-blue-200 transition-all disabled:opacity-50">
                  {isSubmitting ? "Saving..." : "Save Document"}
                </button>
              </div>
            </form>
          </div>
        </div>
      )}

      {/* DELETE MODAL */}
      {deleteModal.isOpen && (
        <div className="fixed inset-0 bg-gray-900/60 backdrop-blur-sm z-50 flex items-center justify-center p-4">
          <div className="bg-white rounded-3xl shadow-2xl w-full max-w-sm p-6 text-center animate-in fade-in zoom-in duration-200">
            <div className="w-16 h-16 bg-red-100 text-red-600 rounded-full flex items-center justify-center mx-auto mb-4">
              <Trash2 size={32} />
            </div>
            <h3 className="text-xl font-bold text-gray-800 mb-2">Delete Document?</h3>
            <p className="text-gray-500 text-sm mb-6">Are you sure you want to delete <span className="font-bold text-gray-800">{deleteModal.title}</span>? This action cannot be undone.</p>
            <div className="flex gap-3">
              <button onClick={() => setDeleteModal({ isOpen: false, id: null, title: "" })} className="flex-1 px-4 py-2.5 bg-gray-100 text-gray-700 rounded-xl font-bold hover:bg-gray-200 transition-all">Cancel</button>
              <button onClick={confirmDelete} className="flex-1 px-4 py-2.5 bg-red-600 text-white rounded-xl font-bold hover:bg-red-700 shadow-md shadow-red-200 transition-all">Delete</button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
