import { db } from "../../db.js";

const RESOURCE_CONFIG = {
  departments: {
    table: "departments",
    idCol: "department_id",
    nameCol: "department_name",
    label: "Department",
  },
  branches: {
    table: "branches",
    idCol: "branch_id",
    nameCol: "branch_name",
    label: "Branch",
  },
  categories: {
    table: "categories",
    idCol: "category_id",
    nameCol: "category_name",
    label: "Category",
  },
};

const getConfig = (type) => RESOURCE_CONFIG[type] || null;

export const getItems = async (req, res) => {
  const cfg = getConfig(req.params.type);
  if (!cfg) return res.status(400).json({ message: "Invalid resource type" });

  try {
    if (req.params.type === "departments") {
      const branchId = req.query.branch_id;
      const whereSql = branchId && branchId !== "all" ? "WHERE d.branch_id = ?" : "";
      const params = branchId && branchId !== "all" ? [Number(branchId)] : [];

      const [rows] = await db.query(
        `SELECT d.department_id AS id, d.department_name AS name, d.branch_id, b.branch_name, d.created_at
         FROM departments d
         LEFT JOIN branches b ON d.branch_id = b.branch_id
         ${whereSql}
         ORDER BY d.department_id ASC`,
        params
      );
      return res.json({ items: rows });
    }

    const [rows] = await db.query(
      `SELECT ${cfg.idCol} AS id, ${cfg.nameCol} AS name, created_at FROM ${cfg.table} ORDER BY ${cfg.idCol} ASC`
    );
    res.json({ items: rows });
  } catch (err) {
    console.error(`Error fetching ${cfg.table}:`, err);
    res.status(500).json({ message: `Failed to fetch ${cfg.table}` });
  }
};

export const createItem = async (req, res) => {
  const cfg = getConfig(req.params.type);
  if (!cfg) return res.status(400).json({ message: "Invalid resource type" });

  const name = (req.body.name || "").trim();
  if (!name) {
    return res.status(400).json({ message: `${cfg.label} name is required` });
  }

  try {
    const [existing] = await db.query(
      `SELECT ${cfg.idCol} FROM ${cfg.table} WHERE LOWER(${cfg.nameCol}) = LOWER(?) LIMIT 1`,
      [name]
    );
    if (existing.length > 0) {
      return res.status(409).json({ message: `${cfg.label} "${name}" already exists` });
    }

    if (req.params.type === "departments") {
      const branchId = req.body.branch_id ? Number(req.body.branch_id) : null;
      const [result] = await db.execute(
        `INSERT INTO departments (department_name, branch_id) VALUES (?, ?)`,
        [name, branchId]
      );
      return res.status(201).json({
        message: `${cfg.label} added successfully`,
        item: { id: result.insertId, name, branch_id: branchId },
      });
    }

    const [result] = await db.execute(
      `INSERT INTO ${cfg.table} (${cfg.nameCol}) VALUES (?)`,
      [name]
    );

    res.status(201).json({
      message: `${cfg.label} added successfully`,
      item: { id: result.insertId, name },
    });
  } catch (err) {
    console.error(`Error creating ${cfg.label}:`, err);
    res.status(500).json({ message: `Failed to add ${cfg.label.toLowerCase()}` });
  }
};

export const updateItem = async (req, res) => {
  const cfg = getConfig(req.params.type);
  if (!cfg) return res.status(400).json({ message: "Invalid resource type" });

  const { id } = req.params;
  const hasName = req.body.name !== undefined;
  const name = hasName ? String(req.body.name).trim() : null;

  if (hasName && !name) {
    return res.status(400).json({ message: `${cfg.label} name is required` });
  }

  try {
    if (req.params.type === "departments") {
      const hasBranch = req.body.branch_id !== undefined;
      const branchId = hasBranch
        ? req.body.branch_id === "" || req.body.branch_id === null
          ? null
          : Number(req.body.branch_id)
        : undefined;

      if (hasName) {
        const [existing] = await db.query(
          `SELECT department_id FROM departments WHERE LOWER(department_name) = LOWER(?) AND department_id != ? LIMIT 1`,
          [name, id]
        );
        if (existing.length > 0) {
          return res.status(409).json({ message: `Department "${name}" already exists` });
        }
      }

      const updates = [];
      const params = [];
      if (hasName) {
        updates.push("department_name = ?");
        params.push(name);
      }
      if (hasBranch) {
        updates.push("branch_id = ?");
        params.push(branchId);
      }

      if (updates.length === 0) {
        return res.status(400).json({ message: "Nothing to update" });
      }

      params.push(id);
      const [result] = await db.execute(
        `UPDATE departments SET ${updates.join(", ")} WHERE department_id = ?`,
        params
      );

      if (result.affectedRows === 0) {
        return res.status(404).json({ message: "Department not found" });
      }

      return res.json({
        message: hasBranch && !hasName ? "Department branch reassigned" : "Department updated successfully",
        item: { id: Number(id), ...(hasName ? { name } : {}), ...(hasBranch ? { branch_id: branchId } : {}) },
      });
    }

    const [existing] = await db.query(
      `SELECT ${cfg.idCol} FROM ${cfg.table} WHERE LOWER(${cfg.nameCol}) = LOWER(?) AND ${cfg.idCol} != ? LIMIT 1`,
      [name, id]
    );
    if (existing.length > 0) {
      return res.status(409).json({ message: `${cfg.label} "${name}" already exists` });
    }

    const [result] = await db.execute(
      `UPDATE ${cfg.table} SET ${cfg.nameCol} = ? WHERE ${cfg.idCol} = ?`,
      [name, id]
    );

    if (result.affectedRows === 0) {
      return res.status(404).json({ message: `${cfg.label} not found` });
    }

    res.json({
      message: `${cfg.label} updated successfully`,
      item: { id: Number(id), name },
    });
  } catch (err) {
    console.error(`Error updating ${cfg.label}:`, err);
    res.status(500).json({ message: `Failed to update ${cfg.label.toLowerCase()}` });
  }
};

export const deleteItem = async (req, res) => {
  const cfg = getConfig(req.params.type);
  if (!cfg) return res.status(400).json({ message: "Invalid resource type" });

  const { id } = req.params;

  try {
    const [result] = await db.execute(
      `DELETE FROM ${cfg.table} WHERE ${cfg.idCol} = ?`,
      [id]
    );

    if (result.affectedRows === 0) {
      return res.status(404).json({ message: `${cfg.label} not found` });
    }

    res.json({ message: `${cfg.label} deleted successfully` });
  } catch (err) {
    if (err.code === "ER_ROW_IS_REFERENCED_2" || err.errno === 1451) {
      return res.status(409).json({
        message: `Cannot delete this ${cfg.label.toLowerCase()} because it is currently used by existing tickets or users.`,
      });
    }
    console.error(`Error deleting ${cfg.label}:`, err);
    res.status(500).json({ message: `Failed to delete ${cfg.label.toLowerCase()}` });
  }
};
