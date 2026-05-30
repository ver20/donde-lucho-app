const router = require('express').Router();
const auth = require('../middlewares/auth.middleware');
const { create, getMyOrders, getById } = require('../controllers/order.controller');
router.post('/', auth, create);
router.get('/', auth, getMyOrders);
router.get('/:id', auth, getById);
module.exports = router;
