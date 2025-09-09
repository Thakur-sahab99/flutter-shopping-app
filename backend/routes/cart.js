const express = require('express');
const router = express.Router();
const { getCart, addToCart, removeFromCart } = require('../controllers/cartController');
const auth = require('../middleware/auth');

// @route   GET api/cart
// @desc    Get user's cart
// @access  Private
router.get('/', auth, getCart);

// @route   POST api/cart
// @desc    Add item to cart
// @access  Private
router.post('/', auth, addToCart);

// @route   DELETE api/cart/:productId
// @desc    Remove item from cart
// @access  Private
router.delete('/:productId', auth, removeFromCart);

module.exports = router;