import { db } from './db.js';

async function setup() {
  const query = `
    CREATE TABLE IF NOT EXISTS knowledge_base (
        id INT AUTO_INCREMENT PRIMARY KEY,
        title VARCHAR(255) NOT NULL,
        description TEXT,
        category VARCHAR(100),
        tags VARCHAR(255),
        file_name VARCHAR(255) NOT NULL,
        file_path VARCHAR(255) NOT NULL,
        display_order INT DEFAULT 0,
        status ENUM('Published', 'Draft') DEFAULT 'Published',
        created_by INT,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
    );
  `;
  try {
    await db.query(query);
    console.log("knowledge_base table created successfully.");
  } catch (err) {
    console.error("Error creating table:", err);
  }
  process.exit(0);
}

setup();
