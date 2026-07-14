import { db } from './db.js';
async function run() {
  const [rows] = await db.query('SHOW COLUMNS FROM ticket_messages');
  console.log(rows);
  process.exit(0);
}
run();
