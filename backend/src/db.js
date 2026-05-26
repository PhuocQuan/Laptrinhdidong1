const sql = require('mssql');

const config = {
  server: process.env.DB_SERVER || 'localhost',
  port: Number(process.env.DB_PORT || 1433),
  database: process.env.DB_NAME || 'Fellow4U',
  user: process.env.DB_USER || 'sa',
  password: process.env.DB_PASSWORD || '123123',
  options: {
    trustServerCertificate: String(process.env.DB_TRUST_SERVER_CERTIFICATE || 'true').toLowerCase() === 'true',
    encrypt: false,
  },
  pool: {
    max: 10,
    min: 0,
    idleTimeoutMillis: 30000,
  },
};

let poolPromise;

function getPool() {
  if (!poolPromise) {
    poolPromise = sql.connect(config);
  }
  return poolPromise;
}

async function query(text, bind = {}) {
  const pool = await getPool();
  const request = pool.request();

  Object.entries(bind).forEach(([key, value]) => {
    request.input(key, value);
  });

  return request.query(text);
}

module.exports = {
  sql,
  getPool,
  query,
  config,
};
