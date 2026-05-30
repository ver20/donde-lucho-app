const pool = require('../config/database');

exports.getAll = async (req, res) => {
  try {
    const { category } = req.query;
    let query = 'SELECT * FROM menu_items WHERE available = true';
    const params = [];
    if (category) { query += ' AND category = $1'; params.push(category); }
    query += ' ORDER BY category, name';
    const result = await pool.query(query, params);
    res.json({ items: result.rows });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};

exports.getById = async (req, res) => {
  try {
    const result = await pool.query('SELECT * FROM menu_items WHERE id = $1', [req.params.id]);
    if (!result.rows[0]) return res.status(404).json({ message: 'Plato no encontrado' });
    res.json({ item: result.rows[0] });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};
