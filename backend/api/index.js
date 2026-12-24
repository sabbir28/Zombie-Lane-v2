const { pool, ensureSchema } = require("./_db");

module.exports = async function handler(req, res) {
  try {
    await ensureSchema();
    const usersRes = await pool.query("SELECT COUNT(*)::int AS count FROM users");
    const savesRes = await pool.query("SELECT COUNT(*)::int AS count, MAX(updated_at) AS last_save_at FROM saves");

    return res.status(200).json({
      ok: true,
      service: "zombie-lane-v2-backend",
      stats: {
        users: usersRes.rows[0].count,
        saves: savesRes.rows[0].count,
        last_save_at: savesRes.rows[0].last_save_at
      },
      endpoints: ["POST /auth/login", "POST /save", "GET /save"]
    });
  } catch (err) {
    return res.status(500).json({ ok: false, error: err.message });
  }
};
