import { useState, useEffect, useRef } from "react";
import { useNavigate } from "react-router-dom";
import { Settings, ChevronDown, LogOut, User } from "lucide-react";
import { toast } from "sonner";

export default function Header({ role = "admin" }) {
  const navigate = useNavigate();
  const [menuOpen, setMenuOpen] = useState(false);
  const [username, setUsername] = useState("User");
  const [initials, setInitials] = useState("US");
  const [employeeId, setEmployeeId] = useState("");
  const [position, setPosition] = useState("");
  const menuRef = useRef(null);

  useEffect(() => {
    const fetchUser = async () => {
      try {
        const res = await fetch(`${import.meta.env.VITE_API_URL}/api/auth/me`, {
          method: "GET",
          credentials: "include",
        });

        if (!res.ok) return;

        const data = await res.json();
        const user = data.user;

        if (user) {
          const firstName = user.first_name || "";
          const lastName = user.last_name || "";
          const fullName = `${firstName} ${lastName}`.trim();
          setUsername(fullName || "User");
          setEmployeeId(user.employee_id || "");
          setPosition(user.position || "");

          const names = fullName.split(" ");
          const firstInitial = names[0]?.[0] || "U";
          const lastInitial = names[1]?.[0] || "";
          setInitials((firstInitial + lastInitial).toUpperCase());
        }
      } catch (err) {
        console.error("Failed to fetch user:", err);
      }
    };

    fetchUser();
  }, []);

  useEffect(() => {
    const handleClickOutside = (e) => {
      if (menuRef.current && !menuRef.current.contains(e.target)) {
        setMenuOpen(false);
      }
    };
    document.addEventListener("mousedown", handleClickOutside);
    return () => document.removeEventListener("mousedown", handleClickOutside);
  }, []);

  const handleLogout = async () => {
    try {
      await fetch(`${import.meta.env.VITE_API_URL}/api/auth/logout`, {
        method: "POST",
        credentials: "include",
      });
    } catch (err) {
      console.error("Logout failed", err);
    }

    sessionStorage.removeItem("user");
    toast.info("Signed out successfully");
    navigate("/", { replace: true });
  };

  const basePath = `/${role}`;

  return (
    <header className="h-16 border-b border-slate-200/80 bg-white/85 backdrop-blur-md sticky top-0 z-40">
      <div className="h-full w-full px-6 flex items-center justify-between">
        {/* Left */}
        <div className="flex items-center gap-3 min-w-0">
          <div className="flex items-center justify-center w-9 h-9 rounded-xl bg-slate-100 border border-slate-200/80 font-semibold text-xs text-slate-700 shrink-0">
            {initials}
          </div>
          <div className="min-w-0">
            <h1 className="text-sm font-semibold text-slate-900 truncate leading-tight">
              {employeeId || "Employee"}
            </h1>
            <p className="text-xs text-slate-400 capitalize truncate">
              {role} Portal{position ? ` · ${position}` : ""}
            </p>
          </div>
        </div>

        {/* Right */}
        <div className="flex items-center gap-2">
          <button
            className="p-2 text-slate-500 hover:text-slate-900 hover:bg-slate-100 rounded-xl transition-colors cursor-pointer"
            onClick={() => navigate(`${basePath}/settings`)}
            title="Settings"
          >
            <Settings className="w-[18px] h-[18px]" />
          </button>

          <div className="relative" ref={menuRef}>
            <button
              className="flex items-center gap-2.5 pl-2 pr-3 py-1.5 border border-slate-200/80 bg-white hover:bg-slate-50 rounded-xl transition-colors cursor-pointer"
              onClick={() => setMenuOpen((prev) => !prev)}
            >
              <div className="w-7 h-7 rounded-lg bg-slate-900 text-white flex items-center justify-center text-xs font-semibold">
                {initials}
              </div>
              <span className="hidden sm:inline text-sm font-medium text-slate-700 max-w-[140px] truncate">
                {username}
              </span>
              <ChevronDown
                className={`w-4 h-4 text-slate-400 transition-transform duration-150 ${
                  menuOpen ? "rotate-180" : ""
                }`}
              />
            </button>

            {menuOpen && (
              <div className="absolute right-0 mt-2 w-52 bg-white border border-slate-200/80 rounded-2xl shadow-lg shadow-slate-900/5 py-1.5 z-50 animate-fade-in-up">
                <div className="px-3.5 py-2 border-b border-slate-100">
                  <p className="text-xs font-semibold text-slate-800 truncate">{username}</p>
                  <p className="text-[11px] text-slate-400 capitalize">{role}</p>
                </div>

                <div className="p-1">
                  <button
                    className="w-full text-left px-3 py-2 text-sm text-slate-600 hover:text-slate-900 hover:bg-slate-50 rounded-xl flex items-center gap-2.5 transition-colors cursor-pointer"
                    onClick={() => {
                      setMenuOpen(false);
                      navigate(`${basePath}/profile`);
                    }}
                  >
                    <User className="w-4 h-4 text-slate-400" />
                    Profile
                  </button>

                  <button
                    className="w-full text-left px-3 py-2 text-sm text-slate-600 hover:text-slate-900 hover:bg-slate-50 rounded-xl flex items-center gap-2.5 transition-colors cursor-pointer"
                    onClick={() => {
                      setMenuOpen(false);
                      navigate(`${basePath}/settings`);
                    }}
                  >
                    <Settings className="w-4 h-4 text-slate-400" />
                    Settings
                  </button>
                </div>

                <div className="p-1 border-t border-slate-100">
                  <button
                    className="w-full text-left px-3 py-2 text-sm text-rose-600 hover:bg-rose-50 rounded-xl flex items-center gap-2.5 transition-colors cursor-pointer"
                    onClick={handleLogout}
                  >
                    <LogOut className="w-4 h-4" />
                    Log out
                  </button>
                </div>
              </div>
            )}
          </div>
        </div>
      </div>
    </header>
  );
}
