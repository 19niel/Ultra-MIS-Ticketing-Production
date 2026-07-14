import { db } from './db.js';
async function run() {
  try {
    const [rows] = await db.query('SHOW TABLES LIKE "knowledge_base"');
    console.log("Tables found:", rows.length);
  } catch (err) {
    console.error(err);
  }
  process.exit(0);
}
run();
