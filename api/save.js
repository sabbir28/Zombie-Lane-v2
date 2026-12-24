const { pool, ensureSchema, verifyToken } = require("./_db");

module.exports = async function handler(req, res) {
  const authHeader = req.headers.authorization || "";
  const token = authHeader.startsWith("Bearer ") ? authHeader.slice(7) : null;
  const user = verifyToken(token);

  if (!user) {
    return res.status(401).json({ error: "Unauthorized" });
  }

  try {
    await ensureSchema();

    if (req.method === "POST") {
      const { save_data } = req.body || {};
      if (!save_data) {
        return res.status(400).json({ error: "save_data is required" });
      }
      await pool.query(
        `INSERT INTO saves (user_id, save_data, updated_at)
         VALUES ($1, $2, NOW())
         ON CONFLICT (user_id) DO UPDATE SET save_data = EXCLUDED.save_data, updated_at = NOW()`,
        [user.userId, save_data]
      );
      return res.status(200).json({ ok: true });
    }

    if (req.method === "GET") {
      const result = await pool.query("SELECT save_data, updated_at FROM saves WHERE user_id = $1", [user.userId]);
      if (result.rows.length === 0) {
        return res.status(404).json({ error: "No cloud save found" });
      }
      return res.status(200).json(result.rows[0]);
    }

    return res.status(405).json({ error: "Method not allowed" });
  } catch (err) {
    return res.status(500).json({ error: err.message });
  }
};
