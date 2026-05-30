const router = require('express').Router();
const auth = require('../middlewares/auth.middleware');
const pool = require('../config/database');
router.get('/me', auth, async (req, res) => {
  try {
    const result = await pool.query('SELECT id, name, email, phone, address FROM users WHERE id = $1', [req.user.id]);
    res.json({ user: result.rows[0] });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});
module.exports = router;
