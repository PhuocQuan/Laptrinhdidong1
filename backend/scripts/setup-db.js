require('dotenv').config();

const fs = require('fs');
const path = require('path');
const { getPool } = require('../src/db');

function splitBatches(content) {
  return content
    .split(/^\s*GO\s*$/gim)
    .map((batch) => batch.trim())
    .filter(Boolean);
}

async function executeFile(pool, filePath) {
  const content = fs.readFileSync(filePath, 'utf8');
  const batches = splitBatches(content);

  for (const batch of batches) {
    await pool.request().batch(batch);
  }
}

async function main() {
  const pool = await getPool();
  const schemaPath = path.resolve(__dirname, '../../database/fellow4u_schema.sql');
  const seedPath = path.resolve(__dirname, '../../database/fellow4u_seed.sql');

  console.log('Applying schema:', schemaPath);
  await executeFile(pool, schemaPath);

  console.log('Applying seed:', seedPath);
  await executeFile(pool, seedPath);

  console.log('Database setup completed.');
  process.exit(0);
}

main().catch((error) => {
  console.error('Database setup failed:', error);
  process.exit(1);
});
