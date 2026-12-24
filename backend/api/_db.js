const { Pool } = require("pg");
const crypto = require("crypto");

const DEFAULT_DATABASE_URL =
  "postgresql://default:1I9sgaDrLdlt@ep-steep-sky-a4ok2e01-pooler.us-east-1.aws.neon.tech/verceldb?sslmode=require&channel_binding=require";

const pool = new Pool({
  connectionString: process.env.DATABASE_URL || DEFAULT_DATABASE_URL,
  ssl: { rejectUnauthorized: false }
});

async function ensureSchema() {
  await pool.query(`
    CREATE TABLE IF NOT EXISTS users (
      id SERIAL PRIMARY KEY,
      username TEXT UNIQUE NOT NULL,
      password_hash TEXT NOT NULL,
      created_at TIMESTAMPTZ DEFAULT NOW()
    );
    CREATE TABLE IF NOT EXISTS saves (
      user_id INTEGER PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
      save_data TEXT NOT NULL,
      updated_at TIMESTAMPTZ DEFAULT NOW()
    );
  `);
}

function hashPassword(password) {
  return crypto.createHash("sha256").update(password).digest("hex");
}

function signToken(payload) {
  const secret = process.env.JWT_SECRET || "zombie-lane-dev-secret";
  const data = Buffer.from(JSON.stringify(payload)).toString("base64url");
  const sig = crypto.createHmac("sha256", secret).update(data).digest("base64url");
  return `${data}.${sig}`;
}

function verifyToken(token) {
  if (!token || !token.includes(".")) return null;
  const secret = process.env.JWT_SECRET || "zombie-lane-dev-secret";
  const [data, sig] = token.split(".");
  const expected = crypto.createHmac("sha256", secret).update(data).digest("base64url");
  if (sig !== expected) return null;
  return JSON.parse(Buffer.from(data, "base64url").toString("utf8"));
}

module.exports = { pool, ensureSchema, hashPassword, signToken, verifyToken };
