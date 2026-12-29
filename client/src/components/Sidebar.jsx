import { useState } from "react";
import { NavLink, useLocation } from "react-router-dom";
import {
  LayoutDashboard,
  Ticket,
  Users,
  Settings,
  FileText,
  BarChart3,
  MessageSquare,
  ChevronLeft,
  ChevronRight,
  SlidersHorizontal,
  LifeBuoy,
} from "lucide-react";

export default function Sidebar({ role }) {
  const [isCollapsed, setIsCollapsed] = useState(false);
  const location = useLocation();

  const adminNavItems = [
    { icon: LayoutDashboard, label: "Dashboard", to: "/admin" },
    { icon: Ticket, label: "All Tickets", to: "/admin/tickets" },
    { icon: MessageSquare, label: "New Ticket", to: "/admin/new" },
    { icon: Users, label: "Users", to: "/admin/users" },
    { icon: BarChart3, label: "Reports", to: "/admin/reports" },
    { icon: FileText, label: "Knowledge Base", to: "/admin/kb" },
    { icon: SlidersHorizontal, label: "Customize", to: "/admin/customize" },
    { icon: Settings, label: "Settings", to: "/admin/settings" },
  ];

  const employeeNavItems = [
    { icon: LayoutDashboard, label: "Dashboard", to: "/employee" },
    { icon: Ticket, label: "My Tickets", to: "/employee/mytickets" },
    { icon: MessageSquare, label: "New Ticket", to: "/employee/newtickets" },
    { icon: FileText, label: "Knowledge Base", to: "/employee/kb" },
    { icon: Settings, label: "Settings", to: "/employee/settings" },
  ];

  const navItems =
    role === "admin" || role === "tech_support"
      ? adminNavItems
      : employeeNavItems;

  return (
    <aside
      className={`h-screen border-r border-slate-200/80 bg-white flex flex-col transition-all duration-300 ease-out shrink-0 ${
        isCollapsed ? "w-[72px]" : "w-64"
      }`}
    >
      {/* Brand Header */}
      <div className="h-16 px-4 border-b border-slate-100 flex items-center justify-between">
        {!isCollapsed ? (
          <div className="flex items-center gap-2.5 min-w-0">
            <div className="w-8 h-8 rounded-xl bg-blue-600 text-white flex items-center justify-center shrink-0 shadow-sm shadow-blue-600/20">
              <LifeBuoy className="w-4 h-4" />
            </div>
            <div className="truncate">
              <p className="font-bold text-sm text-slate-900 tracking-tight leading-none">
                Ubix Desk
              </p>
              <p className="text-[11px] text-slate-400 mt-0.5">MIS Ticketing</p>
            </div>
          </div>
        ) : (
          <div className="w-8 h-8 mx-auto rounded-xl bg-blue-600 text-white flex items-center justify-center shadow-sm shadow-blue-600/20">
            <LifeBuoy className="w-4 h-4" />
          </div>
        )}

        {!isCollapsed && (
          <button
            onClick={() => setIsCollapsed(true)}
            title="Collapse sidebar"
            className="p-1.5 text-slate-400 hover:text-slate-700 hover:bg-slate-100 rounded-lg transition-colors cursor-pointer"
          >
            <ChevronLeft className="w-4 h-4" />
          </button>
        )}
      </div>

      {isCollapsed && (
        <div className="px-3 pt-3 flex justify-center">
          <button
            onClick={() => setIsCollapsed(false)}
            title="Expand sidebar"
            className="p-1.5 text-slate-400 hover:text-slate-700 hover:bg-slate-100 rounded-lg transition-colors cursor-pointer"
          >
            <ChevronRight className="w-4 h-4" />
          </button>
        </div>
      )}

      {/* Navigation */}
      <nav className="flex-1 px-3 py-4 space-y-1 overflow-y-auto">
        {navItems.map((item) => {
          const exactMatch = item.label === "Dashboard";
          const isActive = exactMatch
            ? location.pathname === item.to
            : location.pathname.startsWith(item.to);

          return (
            <NavLink
              key={item.to}
              to={item.to}
              title={isCollapsed ? item.label : undefined}
              className={`group flex items-center gap-3 px-3 py-2.5 rounded-xl text-sm font-medium transition-all duration-150 ${
                isActive
                  ? "bg-blue-600 text-white shadow-sm shadow-blue-600/20"
                  : "text-slate-600 hover:bg-blue-50 hover:text-blue-600"
              } ${isCollapsed ? "justify-center px-0" : ""}`}
            >
              <item.icon
                className={`w-[18px] h-[18px] shrink-0 transition-colors ${
                  isActive ? "text-white" : "text-slate-400 group-hover:text-blue-600"
                }`}
              />
              {!isCollapsed && <span className="truncate">{item.label}</span>}
            </NavLink>
          );
        })}
      </nav>

      {/* Footer */}
      <div className="px-4 py-3 border-t border-slate-100">
        {!isCollapsed ? (
          <p className="text-[11px] text-slate-400 text-center">
            © {new Date().getFullYear()} Ubix Help Desk
          </p>
        ) : (
          <p className="text-[10px] text-slate-400 text-center">©</p>
        )}
      </div>
    </aside>
  );
}
