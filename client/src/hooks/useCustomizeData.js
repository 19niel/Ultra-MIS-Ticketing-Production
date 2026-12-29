import { useState, useEffect } from "react";

export function useCustomizeData() {
  const [branches, setBranches] = useState([]);
  const [departments, setDepartments] = useState([]);
  const [categories, setCategories] = useState([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    let active = true;
    const base = import.meta.env.VITE_API_URL;

    Promise.all([
      fetch(`${base}/api/customize/branches`, { credentials: "include" }).then((r) => r.json()),
      fetch(`${base}/api/customize/departments`, { credentials: "include" }).then((r) => r.json()),
      fetch(`${base}/api/customize/categories`, { credentials: "include" }).then((r) => r.json()),
    ])
      .then(([b, d, c]) => {
        if (!active) return;
        setBranches(b.items || []);
        setDepartments(d.items || []);
        setCategories(c.items || []);
      })
      .catch((err) => console.error("Failed to load customize data:", err))
      .finally(() => {
        if (active) setLoading(false);
      });

    return () => {
      active = false;
    };
  }, []);

  const getDepartmentsByBranch = (branchId) => {
    if (!branchId) return [];
    return departments.filter((d) => String(d.branch_id) === String(branchId));
  };

  return { branches, departments, categories, loading, getDepartmentsByBranch };
}
