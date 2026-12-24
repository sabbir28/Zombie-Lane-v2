module.exports = async function handler(req, res) {
  return res.status(200).json({
    ok: true,
    service: "zombie-lane-v2-backend",
    endpoints: ["POST /auth/login", "POST /save", "GET /save"]
  });
};
