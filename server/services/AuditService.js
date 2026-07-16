import { db } from "../db.js";

/**
 * AuditService handles writing logs to the audit_logs table.
 */
export const AuditService = {
  /**
   * Logs an action to the audit database.
   * @param {Object} param0 
   * @param {number} param0.user_id 
   * @param {string} param0.employee_id 
   * @param {string} param0.email 
   * @param {string} param0.action 
   * @param {string} param0.ip_address 
   * @param {string} param0.user_agent 
   */
  logAudit: async ({ user_id, employee_id, email, action, ip_address, user_agent }) => {
    try {
      const query = `
        INSERT INTO audit_logs (user_id, employee_id, email, action, ip_address, user_agent)
        VALUES (?, ?, ?, ?, ?, ?)
      `;
      const values = [
        user_id || null, 
        employee_id || null, 
        email || null, 
        action, 
        ip_address || null, 
        user_agent || null
      ];

      await db.query(query, values);
    } catch (error) {
      console.error("Failed to write to audit_logs:", error);
      // We log the error but don't throw, to prevent breaking the main transaction flow
    }
  }
};
