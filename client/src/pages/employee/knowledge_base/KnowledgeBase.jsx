import React, { useEffect, useState } from 'react';
import { FileText, BookOpen, AlertCircle, Loader2, Search, Tag, Calendar, Folder } from 'lucide-react';
import { toast } from 'sonner';
import { socket } from "../../../socket";

export default function KnowledgeBase() {
  const [documents, setDocuments] = useState([]);
  const [selectedDoc, setSelectedDoc] = useState(null);
  const [loading, setLoading] = useState(true);
  const [searchQuery, setSearchQuery] = useState("");

  const fetchDocuments = async (query = "") => {
    try {
      setLoading(true);
      const res = await fetch(`${import.meta.env.VITE_API_URL}/api/employee/knowledge/search?query=${encodeURIComponent(query)}`, {
        credentials: "include"
      });
      const data = await res.json();
      if (data.success) {
        setDocuments(data.data);
        if (data.data.length > 0 && !selectedDoc) {
          setSelectedDoc(data.data[0]);
        }
      } else {
        toast.error("Failed to load documents");
      }
    } catch (err) {
      console.error(err);
      toast.error("Failed to connect to server");
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    // Debounce search
    const timer = setTimeout(() => {
      fetchDocuments(searchQuery);
    }, 300);

    const handleSocketUpdate = () => fetchDocuments(searchQuery);

    if (socket) {
      socket.on("knowledge:updated", handleSocketUpdate);
    }

    return () => {
      clearTimeout(timer);
      if (socket) {
        socket.off("knowledge:updated", handleSocketUpdate);
      }
    };
  }, [searchQuery]);

  // Generate stream URL for the currently highlighted file
  const activeFileUrl = selectedDoc
    ? `${import.meta.env.VITE_API_URL}/api/employee/knowledge/view?filename=${encodeURIComponent(selectedDoc.file_path.split('/').pop())}`
    : null;

  return (
    <div className="flex bg-slate-50 border border-gray-200 rounded-3xl min-h-[82vh] max-h-[82vh] overflow-hidden shadow-sm">

      {/* LEFT SIDEBAR: LIST OF GUIDES */}
      <div className="w-80 bg-white border-r border-gray-200 flex flex-col p-0">
        <div className="p-5 border-b border-gray-100 bg-white z-10 shadow-sm">
          <div className="flex items-center gap-2 mb-4">
            <BookOpen className="text-blue-600" size={20} />
            <h2 className="text-lg font-bold text-gray-800 tracking-tight">Resource Guides</h2>
          </div>
          
          <div className="relative">
            <Search className="absolute left-3 top-1/2 -translate-y-1/2 text-gray-400" size={16} />
            <input
              type="text"
              placeholder="Search guides..."
              value={searchQuery}
              onChange={(e) => setSearchQuery(e.target.value)}
              className="w-full pl-9 pr-4 py-2.5 bg-gray-50 border border-gray-200 rounded-xl outline-none focus:ring-2 focus:ring-blue-500/20 focus:border-blue-500 text-sm transition-all shadow-inner"
            />
          </div>
        </div>

        <div className="flex-1 overflow-y-auto p-4 space-y-3 custom-scrollbar">
          {loading ? (
            <div className="flex flex-col items-center justify-center h-40">
              <Loader2 className="animate-spin text-blue-600 mb-2" size={24} />
              <p className="text-gray-400 font-medium text-xs">Searching...</p>
            </div>
          ) : documents.length === 0 ? (
            <div className="flex flex-col items-center text-center p-6 bg-gray-50 rounded-xl border border-dashed border-gray-200 mt-4">
              <AlertCircle className="text-gray-400 mb-2" size={24} />
              <p className="text-xs font-semibold text-gray-500">No documents match your search.</p>
            </div>
          ) : (
            documents.map((doc) => (
              <button
                key={doc.id}
                onClick={() => setSelectedDoc(doc)}
                className={`w-full flex flex-col items-start gap-2 p-4 rounded-2xl text-left border transition-all ${
                  selectedDoc?.id === doc.id
                    ? "bg-blue-50/50 border-blue-200 shadow-sm ring-1 ring-blue-500/10"
                    : "bg-white border-gray-100 hover:border-gray-300 hover:shadow-sm"
                }`}
              >
                <div className="flex items-start gap-3 w-full">
                  <div className={`p-2 rounded-xl shrink-0 ${selectedDoc?.id === doc.id ? "bg-blue-100 text-blue-600" : "bg-gray-100 text-gray-500"}`}>
                    <FileText size={16} />
                  </div>
                  <div className="flex-1 overflow-hidden">
                    <h3 className={`text-sm font-bold truncate leading-tight ${selectedDoc?.id === doc.id ? "text-blue-800" : "text-gray-800"}`}>
                      {doc.title}
                    </h3>
                    {doc.description && (
                      <p className="text-xs text-gray-500 line-clamp-2 mt-1 leading-snug">{doc.description}</p>
                    )}
                  </div>
                </div>

                <div className="flex flex-wrap items-center gap-x-3 gap-y-1 mt-1 pl-[44px]">
                  {doc.category && (
                    <span className="flex items-center gap-1 text-[10px] font-semibold text-gray-500 uppercase tracking-wider">
                      <Folder size={10} /> {doc.category}
                    </span>
                  )}
                  {doc.tags && (
                    <span className="flex items-center gap-1 text-[10px] font-semibold text-gray-500 uppercase tracking-wider truncate max-w-[120px]">
                      <Tag size={10} /> {doc.tags}
                    </span>
                  )}
                </div>
              </button>
            ))
          )}
        </div>
      </div>

      {/* RIGHT WORKSPACE: LIVE PREVIEW VIEWPORT */}
      <div className="flex-1 bg-gray-100/50 flex flex-col">
        {selectedDoc ? (
          <div className="flex-1 flex flex-col h-full">
            {/* Header Title bar */}
            <div className="bg-white border-b border-gray-200 px-6 py-4 flex flex-col sm:flex-row sm:items-center justify-between gap-4 shadow-sm z-10">
              <div className="flex-1 min-w-0">
                <h1 className="text-lg font-black text-gray-800 truncate">{selectedDoc.title}</h1>
                <div className="flex items-center gap-4 text-xs text-gray-500 font-medium mt-1">
                  <span className="flex items-center gap-1.5"><Calendar size={12}/> Updated: {new Date(selectedDoc.updated_at).toLocaleDateString()}</span>
                </div>
              </div>
              <a
                href={activeFileUrl}
                target="_blank"
                rel="noreferrer"
                className="shrink-0 text-xs px-5 py-2.5 bg-blue-600 text-white rounded-xl font-bold hover:bg-blue-700 shadow-md shadow-blue-200 transition-all flex items-center gap-2"
              >
                Open Fullscreen
              </a>
            </div>

            {/* Embedded Native PDF Viewer */}
            <div className="flex-1 p-4 h-full bg-gray-200/50">
              <embed
                src={activeFileUrl}
                type="application/pdf"
                className="w-full h-full rounded-2xl border border-gray-300 bg-white shadow-sm"
              />
            </div>
          </div>
        ) : (
          <div className="flex flex-col items-center justify-center flex-1 p-10 text-center">
            <div className="w-24 h-24 bg-white rounded-full flex items-center justify-center mb-6 shadow-sm border border-gray-100">
              <BookOpen size={40} className="text-gray-300" />
            </div>
            <h3 className="text-xl font-bold text-gray-800 mb-2">Knowledge Base</h3>
            <p className="text-gray-500 font-medium text-sm max-w-sm">Select a guide from the sidebar or search for a specific topic to start reading.</p>
          </div>
        )}
      </div>

    </div>
  );
}