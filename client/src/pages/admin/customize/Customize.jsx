import { useState, useEffect, useCallback } from "react";
import {
  Building2,
  MapPin,
  Tag,
  Plus,
  Pencil,
  Trash2,
  Check,
  X,
  Search,
  SlidersHorizontal,
} from "lucide-react";
import { toast } from "sonner";

const TABS = [
  { key: "departments", label: "Departments", singular: "Department", icon: Building2 },
  { key: "branches", label: "Branches", singular: "Branch", icon: MapPin },
  { key: "categories", label: "Categories", singular: "Category", icon: Tag },
];

export default function Customize() {
  const [activeTab, setActiveTab] = useState("departments");
  const [items, setItems] = useState([]);
  const [branches, setBranches] = useState([]);
  const [selectedBranchFilter, setSelectedBranchFilter] = useState("all");
  const [loading, setLoading] = useState(true);
  const [search, setSearch] = useState("");
  const [newName, setNewName] = useState("");
  const [newBranchId, setNewBranchId] = useState("");
  const [isAdding, setIsAdding] = useState(false);

  const [editingId, setEditingId] = useState(null);
  const [editingName, setEditingName] = useState("");

  const currentTab = TABS.find((t) => t.key === activeTab);

  const fetchBranches = useCallback(async () => {
    try {
      const res = await fetch(`${import.meta.env.VITE_API_URL}/api/customize/branches`, {
        credentials: "include",
      });
      const data = await res.json();
      if (res.ok) setBranches(data.items || []);
    } catch (err) {
      console.error("Failed to fetch branches:", err);
    }
  }, []);

  const fetchItems = useCallback(async (type, branchFilter = "all") => {
    setLoading(true);
    try {
      const query =
        type === "departments" && branchFilter !== "all"
          ? `?branch_id=${branchFilter}`
          : "";
      const res = await fetch(`${import.meta.env.VITE_API_URL}/api/customize/${type}${query}`, {
        credentials: "include",
      });
      const data = await res.json();
      if (!res.ok) throw new Error(data.message || "Failed to load items");
      setItems(data.items || []);
    } catch (err) {
      toast.error(err.message);
      setItems([]);
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    fetchBranches();
  }, [fetchBranches]);

  useEffect(() => {
    setEditingId(null);
    setEditingName("");
    setSearch("");
    setNewName("");
    setNewBranchId("");
    fetchItems(activeTab, activeTab === "departments" ? selectedBranchFilter : "all");
  }, [activeTab, selectedBranchFilter, fetchItems]);

  const handleAdd = async (e) => {
    e.preventDefault();
    const trimmed = newName.trim();
    if (!trimmed) return;

    if (activeTab === "departments" && !newBranchId) {
      toast.warning("Please select a branch for this department");
      return;
    }

    setIsAdding(true);
    try {
      const payload =
        activeTab === "departments"
          ? { name: trimmed, branch_id: Number(newBranchId) }
          : { name: trimmed };

      const res = await fetch(`${import.meta.env.VITE_API_URL}/api/customize/${activeTab}`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        credentials: "include",
        body: JSON.stringify(payload),
      });
      const data = await res.json();
      if (!res.ok) throw new Error(data.message || "Failed to add item");

      toast.success(data.message || `${currentTab.singular} added`);
      setNewName("");
      setNewBranchId("");
      fetchItems(activeTab, selectedBranchFilter);
      if (activeTab === "branches") fetchBranches();
    } catch (err) {
      toast.error(err.message);
    } finally {
      setIsAdding(false);
    }
  };

  const startEdit = (item) => {
    setEditingId(item.id);
    setEditingName(item.name);
  };

  const cancelEdit = () => {
    setEditingId(null);
    setEditingName("");
  };

  const handleUpdate = async (id) => {
    const trimmed = editingName.trim();
    if (!trimmed) {
      toast.error(`${currentTab.singular} name cannot be empty`);
      return;
    }

    try {
      const res = await fetch(`${import.meta.env.VITE_API_URL}/api/customize/${activeTab}/${id}`, {
        method: "PUT",
        headers: { "Content-Type": "application/json" },
        credentials: "include",
        body: JSON.stringify({ name: trimmed }),
      });
      const data = await res.json();
      if (!res.ok) throw new Error(data.message || "Failed to update item");

      toast.success(data.message || `${currentTab.singular} updated`);
      cancelEdit();
      fetchItems(activeTab, selectedBranchFilter);
      if (activeTab === "branches") fetchBranches();
    } catch (err) {
      toast.error(err.message);
    }
  };

  const handleReassignBranch = async (dept, newBranch) => {
    const branchIdValue = newBranch === "" ? null : Number(newBranch);
    const branchObj = branches.find((b) => b.id === branchIdValue);

    try {
      const res = await fetch(
        `${import.meta.env.VITE_API_URL}/api/customize/departments/${dept.id}`,
        {
          method: "PUT",
          headers: { "Content-Type": "application/json" },
          credentials: "include",
          body: JSON.stringify({ branch_id: branchIdValue }),
        }
      );
      const data = await res.json();
      if (!res.ok) throw new Error(data.message || "Failed to reassign branch");

      toast.success(`"${dept.name}" reassigned`, {
        description: branchObj ? `Moved to ${branchObj.name}` : "Unassigned from branch",
      });
      fetchItems("departments", selectedBranchFilter);
    } catch (err) {
      toast.error(err.message);
    }
  };

  const handleDelete = async (item) => {
    if (!window.confirm(`Delete ${currentTab.singular.toLowerCase()} "${item.name}"?`)) return;

    try {
      const res = await fetch(`${import.meta.env.VITE_API_URL}/api/customize/${activeTab}/${item.id}`, {
        method: "DELETE",
        credentials: "include",
      });
      const data = await res.json();
      if (!res.ok) throw new Error(data.message || "Failed to delete item");

      toast.success(data.message || `${currentTab.singular} deleted`);
      fetchItems(activeTab, selectedBranchFilter);
      if (activeTab === "branches") fetchBranches();
    } catch (err) {
      toast.error(err.message);
    }
  };

  const filteredItems = items.filter((item) =>
    item.name.toLowerCase().includes(search.toLowerCase())
  );

  return (
    <div className="max-w-5xl mx-auto space-y-6">
      {/* Header */}
      <div className="flex items-center gap-3">
        <div className="p-2.5 bg-slate-900 text-white rounded-xl">
          <SlidersHorizontal size={20} />
        </div>
        <div>
          <h1 className="text-2xl font-bold text-slate-900 tracking-tight">Customize</h1>
          <p className="text-slate-500 text-sm">
            Manage Departments, Branches, and Categories used across the ticketing system.
          </p>
        </div>
      </div>

      {/* Tabs */}
      <div className="flex flex-wrap gap-2 border-b border-slate-200/80 pb-3">
        {TABS.map((tab) => {
          const Icon = tab.icon;
          const isActive = activeTab === tab.key;
          return (
            <button
              key={tab.key}
              onClick={() => setActiveTab(tab.key)}
              className={`flex items-center gap-2 px-4 py-2 rounded-xl text-sm font-semibold transition-all cursor-pointer ${
                isActive
                  ? "bg-slate-900 text-white shadow-sm"
                  : "bg-white text-slate-600 border border-slate-200/80 hover:bg-slate-50"
              }`}
            >
              <Icon size={15} />
              <span>{tab.label}</span>
            </button>
          );
        })}
      </div>

      {/* Card */}
      <div className="bg-white rounded-2xl border border-slate-200/80 shadow-sm p-6 space-y-5">
        {/* Branch Filter Pills (Departments tab only) */}
        {activeTab === "departments" && (
          <div className="flex flex-wrap items-center gap-2 pb-4 border-b border-slate-100">
            <span className="text-xs font-semibold uppercase tracking-wider text-slate-400 mr-1">
              Filter by Branch:
            </span>
            <button
              type="button"
              onClick={() => setSelectedBranchFilter("all")}
              className={`px-3 py-1.5 rounded-lg text-xs font-semibold transition-all cursor-pointer ${
                selectedBranchFilter === "all"
                  ? "bg-slate-900 text-white"
                  : "bg-slate-100 text-slate-600 hover:bg-slate-200/70"
              }`}
            >
              All Branches
            </button>
            {branches.map((b) => (
              <button
                key={b.id}
                type="button"
                onClick={() => setSelectedBranchFilter(String(b.id))}
                className={`px-3 py-1.5 rounded-lg text-xs font-semibold transition-all cursor-pointer ${
                  selectedBranchFilter === String(b.id)
                    ? "bg-slate-900 text-white"
                    : "bg-slate-100 text-slate-600 hover:bg-slate-200/70"
                }`}
              >
                {b.name}
              </button>
            ))}
          </div>
        )}

        {/* Add + Search bar */}
        <div className="flex flex-col lg:flex-row gap-3 justify-between">
          <form onSubmit={handleAdd} className="flex flex-1 flex-col sm:flex-row gap-2">
            <input
              type="text"
              value={newName}
              onChange={(e) => setNewName(e.target.value)}
              placeholder={`Add new ${currentTab.singular.toLowerCase()}...`}
              className="flex-1 px-4 py-2.5 bg-white border border-slate-200 rounded-xl text-sm outline-none focus:ring-2 focus:ring-slate-900/10 focus:border-slate-400"
              required
            />
            {activeTab === "departments" && (
              <select
                value={newBranchId}
                onChange={(e) => setNewBranchId(e.target.value)}
                className="sm:w-52 px-3.5 py-2.5 bg-white border border-slate-200 rounded-xl text-sm text-slate-700 outline-none focus:ring-2 focus:ring-slate-900/10 focus:border-slate-400"
                required
              >
                <option value="">Assign Branch...</option>
                {branches.map((b) => (
                  <option key={b.id} value={b.id}>
                    {b.name}
                  </option>
                ))}
              </select>
            )}
            <button
              type="submit"
              disabled={isAdding || !newName.trim()}
              className="flex items-center justify-center gap-2 px-4 py-2.5 bg-slate-900 text-white rounded-xl text-sm font-semibold hover:bg-slate-800 disabled:opacity-50 transition-all cursor-pointer shrink-0"
            >
              <Plus size={16} />
              <span>Add</span>
            </button>
          </form>

          <div className="relative lg:w-60">
            <Search size={15} className="absolute left-3.5 top-1/2 -translate-y-1/2 text-slate-400" />
            <input
              type="text"
              value={search}
              onChange={(e) => setSearch(e.target.value)}
              placeholder={`Search ${currentTab.label.toLowerCase()}...`}
              className="w-full pl-9 pr-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl text-sm outline-none focus:bg-white focus:border-slate-400"
            />
          </div>
        </div>

        {/* List */}
        <div className="overflow-x-auto border border-slate-100 rounded-xl">
          <table className="w-full text-left text-sm">
            <thead className="bg-slate-50/80 text-slate-500 text-xs uppercase">
              <tr>
                <th className="px-4 py-3 w-20">ID</th>
                <th className="px-4 py-3">{currentTab.singular} Name</th>
                {activeTab === "departments" && (
                  <th className="px-4 py-3 w-60">Assigned Branch</th>
                )}
                <th className="px-4 py-3 text-right w-32">Actions</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-slate-100">
              {loading ? (
                <tr>
                  <td
                    colSpan={activeTab === "departments" ? 4 : 3}
                    className="px-4 py-8 text-center text-slate-400"
                  >
                    Loading {currentTab.label.toLowerCase()}...
                  </td>
                </tr>
              ) : filteredItems.length === 0 ? (
                <tr>
                  <td
                    colSpan={activeTab === "departments" ? 4 : 3}
                    className="px-4 py-8 text-center text-slate-400"
                  >
                    No {currentTab.label.toLowerCase()} found.
                  </td>
                </tr>
              ) : (
                filteredItems.map((item) => {
                  const isEditing = editingId === item.id;
                  return (
                    <tr key={item.id} className="hover:bg-slate-50/70 transition-colors">
                      <td className="px-4 py-3 font-mono text-xs text-slate-400">#{item.id}</td>
                      <td className="px-4 py-3 font-medium text-slate-800">
                        {isEditing ? (
                          <input
                            type="text"
                            value={editingName}
                            onChange={(e) => setEditingName(e.target.value)}
                            onKeyDown={(e) => {
                              if (e.key === "Enter") handleUpdate(item.id);
                              if (e.key === "Escape") cancelEdit();
                            }}
                            autoFocus
                            className="w-full max-w-md px-3 py-1.5 border border-slate-400 rounded-lg text-sm outline-none focus:ring-2 focus:ring-slate-900/10"
                          />
                        ) : (
                          item.name
                        )}
                      </td>
                      {activeTab === "departments" && (
                        <td className="px-4 py-3">
                          <select
                            value={item.branch_id ?? ""}
                            onChange={(e) => handleReassignBranch(item, e.target.value)}
                            className="w-full max-w-[220px] px-3 py-1.5 bg-slate-50 hover:bg-white border border-slate-200 rounded-lg text-xs font-medium text-slate-700 outline-none focus:border-slate-400 cursor-pointer transition-colors"
                          >
                            <option value="">Unassigned</option>
                            {branches.map((b) => (
                              <option key={b.id} value={b.id}>
                                {b.name}
                              </option>
                            ))}
                          </select>
                        </td>
                      )}
                      <td className="px-4 py-3 text-right">
                        <div className="inline-flex items-center gap-1">
                          {isEditing ? (
                            <>
                              <button
                                onClick={() => handleUpdate(item.id)}
                                title="Save"
                                className="p-1.5 text-emerald-600 hover:bg-emerald-50 rounded-lg cursor-pointer"
                              >
                                <Check size={16} />
                              </button>
                              <button
                                onClick={cancelEdit}
                                title="Cancel"
                                className="p-1.5 text-slate-500 hover:bg-slate-100 rounded-lg cursor-pointer"
                              >
                                <X size={16} />
                              </button>
                            </>
                          ) : (
                            <>
                              <button
                                onClick={() => startEdit(item)}
                                title="Edit"
                                className="p-1.5 text-slate-600 hover:text-slate-900 hover:bg-slate-100 rounded-lg cursor-pointer"
                              >
                                <Pencil size={15} />
                              </button>
                              <button
                                onClick={() => handleDelete(item)}
                                title="Delete"
                                className="p-1.5 text-rose-600 hover:bg-rose-50 rounded-lg cursor-pointer"
                              >
                                <Trash2 size={15} />
                              </button>
                            </>
                          )}
                        </div>
                      </td>
                    </tr>
                  );
                })
              )}
            </tbody>
          </table>
        </div>

        <div className="text-xs text-slate-400">
          Showing {filteredItems.length} of {items.length} {currentTab.label.toLowerCase()}
        </div>
      </div>
    </div>
  );
}
