const pool = require('../config/database');

exports.create = async (req, res) => {
  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    const { items, total, delivery_type, address } = req.body;
    const orderResult = await client.query(
      'INSERT INTO orders (user_id, total, status, delivery_type, address) VALUES ($1, $2, $3, $4, $5) RETURNING *',
      [req.user.id, total, 'confirmed', delivery_type, address]
    );
    const order = orderResult.rows[0];
    for (const item of items) {
      await client.query(
        'INSERT INTO order_items (order_id, menu_item_id, name, quantity, price) VALUES ($1, $2, $3, $4, $5)',
        [order.id, item.menu_item_id, item.name, item.quantity, item.price]
      );
    }
    await client.query('COMMIT');
    res.status(201).json({ order: { ...order, items } });
  } catch (err) {
    await client.query('ROLLBACK');
    res.status(500).json({ message: err.message });
  } finally {
    client.release();
  }
};

exports.getMyOrders = async (req, res) => {
  try {
    const result = await pool.query('SELECT * FROM orders WHERE user_id = $1 ORDER BY created_at DESC', [req.user.id]);
    res.json({ orders: result.rows });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};

exports.getById = async (req, res) => {
  try {
    const order = await pool.query('SELECT * FROM orders WHERE id = $1 AND user_id = $2', [req.params.id, req.user.id]);
    if (!order.rows[0]) return res.status(404).json({ message: 'Pedido no encontrado' });
    const items = await pool.query('SELECT * FROM order_items WHERE order_id = $1', [req.params.id]);
    res.json({ order: { ...order.rows[0], items: items.rows } });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};
