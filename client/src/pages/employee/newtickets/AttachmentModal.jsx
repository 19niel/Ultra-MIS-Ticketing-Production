import { useState } from "react";
import { Upload, X, FileText, CheckCircle } from "lucide-react";

export default function AttachmentModal({ isOpen, onClose, onSave, initialFile }) {
    const [file, setFile] = useState(initialFile || null);
    const [isDragging, setIsDragging] = useState(false);

    if (!isOpen) return null;

    const handleDragOver = (e) => {
        e.preventDefault();
        setIsDragging(true);
    };

    const handleDragLeave = () => {
        setIsDragging(false);
    };

    const handleDrop = (e) => {
        e.preventDefault();
        setIsDragging(false);
        if (e.dataTransfer.files && e.dataTransfer.files[0]) {
            setFile(e.dataTransfer.files[0]);
        }
    };

    const handleFileChange = (e) => {
        if (e.target.files && e.target.files[0]) {
            setFile(e.target.files[0]);
        }
    };

    const handleApply = () => {
        onSave(file); // Sends file back to parent form block
        onClose();
    };

    return (
        <div className="fixed inset-0 bg-black/50 backdrop-blur-sm z-50 flex items-center justify-center p-4 animate-fade-in">
            <div className="bg-white w-full max-w-md rounded-3xl p-6 shadow-2xl border border-gray-100 flex flex-col gap-4">

                {/* MODAL HEADER */}
                <div className="flex items-center justify-between">
                    <div>
                        <h3 className="text-base font-bold text-slate-800">Add Attachment</h3>
                        <p className="text-xs text-slate-400">Include supporting images or document logs</p>
                    </div>
                    <button
                        type="button"
                        onClick={onClose}
                        className="p-1.5 hover:bg-slate-100 rounded-xl text-slate-400 hover:text-slate-600 transition-all"
                    >
                        <X size={18} />
                    </button>
                </div>

                {/* DRAG & DROP ZONE */}
                <div
                    onDragOver={handleDragOver}
                    onDragLeave={handleDragLeave}
                    onDrop={handleDrop}
                    onClick={() => document.getElementById("modal-file-input").click()}
                    className={`w-full p-8 border-2 border-dashed rounded-2xl flex flex-col items-center justify-center gap-2 cursor-pointer transition-all ${isDragging
                            ? "border-blue-500 bg-blue-50/50 scale-[1.01]"
                            : "border-gray-200 bg-slate-50/50 hover:bg-slate-50 hover:border-gray-300"
                        }`}
                >
                    <input
                        id="modal-file-input"
                        type="file"
                        onChange={handleFileChange}
                        className="hidden"
                        accept="image/*,.pdf,.doc,.docx,.xls,.xlsx"
                    />

                    {!file ? (
                        <>
                            <div className="p-3 bg-white rounded-xl shadow-sm text-blue-500 border border-gray-100">
                                <Upload size={20} />
                            </div>
                            <p className="text-sm font-semibold text-slate-600 text-center">
                                Drag & Drop file here, or <span className="text-blue-600">browse</span>
                            </p>
                            <p className="text-xs text-slate-400">Images, PDFs, Docs up to 10MB</p>
                        </>
                    ) : (
                        <div className="w-full flex items-center gap-3 bg-white border border-emerald-100 p-3 rounded-xl shadow-sm">
                            <div className="p-2.5 bg-emerald-50 text-emerald-600 rounded-lg shrink-0">
                                <FileText size={18} />
                            </div>
                            <div className="text-left overflow-hidden flex-1">
                                <p className="text-sm font-semibold text-slate-700 truncate">{file.name}</p>
                                <p className="text-xs text-slate-400">{(file.size / (1024 * 1024)).toFixed(2)} MB</p>
                            </div>
                            <button
                                type="button"
                                onClick={(e) => { e.stopPropagation(); setFile(null); }}
                                className="text-xs text-red-500 font-semibold px-2 py-1 hover:bg-red-50 rounded-lg transition-all"
                            >
                                Clear
                            </button>
                        </div>
                    )}
                </div>

                {/* ACTIONS */}
                <div className="flex gap-2 justify-end mt-2">
                    <button
                        type="button"
                        onClick={onClose}
                        className="px-4 py-2 text-sm font-semibold text-slate-500 hover:bg-slate-50 rounded-xl transition-all"
                    >
                        Cancel
                    </button>
                    <button
                        type="button"
                        onClick={handleApply}
                        className="px-5 py-2 text-sm font-semibold bg-blue-600 hover:bg-blue-700 text-white rounded-xl transition-all shadow-md shadow-blue-200"
                    >
                        Attach File
                    </button>
                </div>

            </div>
        </div>
    );
}