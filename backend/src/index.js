require('dotenv').config();
const express = require('express');
const cors = require('cors');
const morgan = require('morgan');

const authRoutes   = require('./routes/auth.routes');
const menuRoutes   = require('./routes/menu.routes');
const orderRoutes  = require('./routes/order.routes');
const userRoutes   = require('./routes/user.routes');

const app = express();

app.use(cors());
app.use(morgan('dev'));
app.use(express.json());

// Rutas
app.use('/api/auth',   authRoutes);
app.use('/api/menu',   menuRoutes);
app.use('/api/orders', orderRoutes);
app.use('/api/users',  userRoutes);

// Health check
app.get('/api/health', (_, res) => res.json({ status: 'ok', app: 'Donde Lucho API' }));

// Error handler global
app.use((err, req, res, next) => {
  console.error(err.stack);
  res.status(500).json({ message: 'Error interno del servidor' });
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => console.log(`🚀 Servidor corriendo en puerto ${PORT}`));
