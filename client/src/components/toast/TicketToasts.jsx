import React from "react";
import { Tag, Building2, CheckCircle2, Sparkles, BellRing } from "lucide-react";

export const NewTicketTemplate = ({ ticket }) => (
  <div className="relative overflow-hidden flex flex-col gap-2 w-full pointer-events-auto">
    <div className="flex items-start justify-between gap-3">
      <div className="flex items-center gap-2.5 min-w-0">
        <div className="p-2 bg-blue-50 text-blue-600 rounded-xl shrink-0 animate-toast-check">
          <BellRing size={16} />
        </div>
        <div className="min-w-0">
          <p className="text-[11px] font-semibold uppercase tracking-wider text-blue-600">
            New Support Ticket
          </p>
          <p className="text-sm font-semibold text-slate-800 truncate">
            {ticket.subject}
          </p>
        </div>
      </div>
      <span className="font-mono bg-slate-100 text-slate-600 text-[11px] px-2 py-0.5 rounded-lg border border-slate-200/80 font-semibold shrink-0">
        {ticket.ticket_number}
      </span>
    </div>

    <div className="flex flex-wrap items-center gap-x-3 gap-y-1 pl-10 text-xs text-slate-500">
      {ticket.reporter && (
        <span className="font-medium text-slate-700 capitalize">{ticket.reporter}</span>
      )}
      {ticket.category && (
        <span className="inline-flex items-center gap-1">
          <Tag size={11} className="text-slate-400" />
          {ticket.category}
        </span>
      )}
      {ticket.department && (
        <span className="inline-flex items-center gap-1">
          <Building2 size={11} className="text-slate-400" />
          {ticket.department}
        </span>
      )}
    </div>

    <div className="h-0.5 w-full bg-slate-100 rounded-full overflow-hidden mt-1">
      <div className="h-full bg-blue-500/70 animate-toast-progress" />
    </div>
  </div>
);

export const TicketSubmittedToast = ({ ticketNumber, subject }) => (
  <div className="relative overflow-hidden flex flex-col gap-2 w-full pointer-events-auto">
    <div className="flex items-start gap-3">
      <div className="p-2 bg-emerald-50 text-emerald-600 rounded-xl shrink-0 animate-toast-check">
        <CheckCircle2 size={18} />
      </div>
      <div className="min-w-0 flex-1">
        <div className="flex items-center justify-between gap-2">
          <p className="text-sm font-semibold text-slate-800 flex items-center gap-1.5">
            Ticket Submitted
            <Sparkles size={13} className="text-emerald-500" />
          </p>
          {ticketNumber && (
            <span className="font-mono text-[11px] font-semibold px-2 py-0.5 rounded-lg bg-emerald-50 text-emerald-700 border border-emerald-200/70 shrink-0">
              {ticketNumber}
            </span>
          )}
        </div>
        {subject && (
          <p className="text-xs text-slate-500 truncate mt-0.5">{subject}</p>
        )}
      </div>
    </div>
    <div className="h-0.5 w-full bg-slate-100 rounded-full overflow-hidden">
      <div className="h-full bg-emerald-500/80 animate-toast-progress" />
    </div>
  </div>
);
