import React, { useState } from 'react';
import { X, Calendar, Download } from 'lucide-react';

export default function ExcelReportFilter({ isOpen, onClose, onConfirm, isExporting }) {
  const [dates, setDates] = useState({
    startDate: new Date().toISOString().split('T')[0],
    endDate: new Date().toISOString().split('T')[0],
  });

  if (!isOpen) return null;

  const handleSubmit = (e) => {
    e.preventDefault();
    onConfirm(dates.startDate, dates.endDate);
  };

  return (
    <div className="fixed inset-0 z-[1000] flex items-center justify-center bg-black/50 backdrop-blur-sm p-4">
      <div className="bg-white w-full max-w-sm rounded-3xl shadow-2xl overflow-hidden animate-in fade-in zoom-in duration-200">
        <div className="p-6 border-b border-gray-100 flex justify-between items-center bg-emerald-50/50">
          <div className="flex items-center gap-3 text-emerald-600">
            <div className="p-2 bg-emerald-100 rounded-xl">
              <Calendar size={20} />
            </div>
            <h2 className="font-black text-gray-800 tracking-tight">Export Range</h2>
          </div>
          <button onClick={onClose} className="p-2 hover:bg-white rounded-full transition-colors">
            <X size={20} className="text-gray-400" />
          </button>
        </div>

        <form onSubmit={handleSubmit} className="p-6 space-y-4">
          <div className="space-y-1">
            <label className="text-[11px] font-black uppercase text-gray-400 ml-1">From Date</label>
            <input
              type="date"
              required
              className="w-full p-3.5 bg-gray-50 border border-gray-200 rounded-2xl outline-none focus:ring-2 focus:ring-emerald-500/20 focus:border-emerald-500 transition-all font-bold"
              value={dates.startDate}
              onChange={(e) => setDates({ ...dates, startDate: e.target.value })}
            />
          </div>

          <div className="space-y-1">
            <label className="text-[11px] font-black uppercase text-gray-400 ml-1">Up To Date</label>
            <input
              type="date"
              required
              className="w-full p-3.5 bg-gray-50 border border-gray-200 rounded-2xl outline-none focus:ring-2 focus:ring-emerald-500/20 focus:border-emerald-500 transition-all font-bold"
              value={dates.endDate}
              onChange={(e) => setDates({ ...dates, endDate: e.target.value })}
            />
          </div>

          <button 
            type="submit" 
            disabled={isExporting}
            className="w-full bg-emerald-600 text-white p-4 rounded-2xl font-black text-sm hover:bg-emerald-700 transition-all shadow-lg shadow-emerald-200 disabled:opacity-50 flex items-center justify-center gap-2"
          >
            {isExporting ? "Generating..." : <><Download size={18} /> Generate Excel</>}
          </button>
        </form>
      </div>
    </div>
  );
}