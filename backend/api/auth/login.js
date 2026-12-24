const { pool, ensureSchema, hashPassword, signToken } = require("../_db");

module.exports = async function handler(req, res) {
  if (req.method !== "POST") {
    return res.status(405).json({ error: "Method not allowed" });
  }

  const { username, password } = req.body || {};
  if (!username || !password) {
    return res.status(400).json({ error: "username and password are required" });
  }

  try {
    await ensureSchema();
    const passHash = hashPassword(password);
    const existing = await pool.query("SELECT id, password_hash FROM users WHERE username = $1", [username]);

    let userId;
    if (existing.rows.length === 0) {
      const inserted = await pool.query(
        "INSERT INTO users (username, password_hash) VALUES ($1, $2) RETURNING id",
        [username, passHash]
      );
      userId = inserted.rows[0].id;
    } else {
      if (existing.rows[0].password_hash !== passHash) {
        return res.status(401).json({ error: "Invalid credentials" });
      }
      userId = existing.rows[0].id;
    }

    const token = signToken({ userId, username });
    return res.status(200).json({ token, username });
  } catch (err) {
    return res.status(500).json({ error: err.message });
  }
};
