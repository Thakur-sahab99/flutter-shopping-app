const Cart = require('../models/cart');

// Get user's cart
exports.getCart = async (req, res) => {
    try {
        const cart = await Cart.findOne({ user: req.user.id }).populate('items.product');
        if (!cart) {
            return res.status(404).json({ msg: 'Cart not found' });
        }
        res.json(cart);
    } catch (err) {
        console.error(err.message);
        res.status(500).send('Server error');
    }
};

// Add item to cart
exports.addToCart = async (req, res) => {
    const { productId, quantity } = req.body;

    try {
        let cart = await Cart.findOne({ user: req.user.id });

        if (cart) {
            // Cart exists, check if product exists
            const itemIndex = cart.items.findIndex(p => p.product == productId);

            if (itemIndex > -1) {
                // Product exists in cart, update quantity
                let productItem = cart.items[itemIndex];
                productItem.quantity += quantity;
                cart.items[itemIndex] = productItem;
            } else {
                // Product not in cart, add new item
                cart.items.push({ product: productId, quantity });
            }
            cart = await cart.save();
            return res.status(201).send(cart);
        } else {
            // No cart for user, create new cart
            const newCart = await Cart.create({
                user: req.user.id,
                items: [{ product: productId, quantity }]
            });
            return res.status(201).send(newCart);
        }
    } catch (err) {
        console.error(err.message);
        res.status(500).send('Server error');
    }
};

// Remove item from cart
exports.removeFromCart = async (req, res) => {
    const { productId } = req.params;

    try {
        let cart = await Cart.findOne({ user: req.user.id });

        const itemIndex = cart.items.findIndex(p => p.product == productId);

        if (itemIndex > -1) {
            cart.items.splice(itemIndex, 1);
            cart = await cart.save();
            return res.status(200).send(cart);
        } else {
            return res.status(404).json({ msg: 'Item not found in cart' });
        }
    } catch (err) {
        console.error(err.message);
        res.status(500).send('Server error');
    }
};