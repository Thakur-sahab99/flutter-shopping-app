const Wishlist = require('../models/wishlist');

// Get user's wishlist
exports.getWishlist = async (req, res) => {
    try {
        const wishlist = await Wishlist.findOne({ user: req.user.id }).populate('products');
        if (!wishlist) {
            // If no wishlist, create one
            const newWishlist = await Wishlist.create({ user: req.user.id, products: [] });
            return res.json(newWishlist);
        }
        res.json(wishlist);
    } catch (err) {
        console.error(err.message);
        res.status(500).send('Server error');
    }
};

// Add item to wishlist
exports.addToWishlist = async (req, res) => {
    const { productId } = req.body;

    try {
        let wishlist = await Wishlist.findOne({ user: req.user.id });

        if (!wishlist) {
            wishlist = await Wishlist.create({ user: req.user.id, products: [productId] });
            return res.status(201).send(wishlist);
        }

        const productIndex = wishlist.products.indexOf(productId);

        if (productIndex > -1) {
            // Product already in wishlist
            return res.status(400).json({ msg: 'Product already in wishlist' });
        } else {
            // Product not in wishlist, add it
            wishlist.products.push(productId);
        }
        wishlist = await wishlist.save();
        await wishlist.populate('products');
        return res.status(201).send(wishlist);

    } catch (err) {
        console.error(err.message);
        res.status(500).send('Server error');
    }
};

// Remove item from wishlist
exports.removeFromWishlist = async (req, res) => {
    const { productId } = req.params;

    try {
        let wishlist = await Wishlist.findOne({ user: req.user.id });

        if (!wishlist) {
            return res.status(404).json({ msg: 'Wishlist not found' });
        }

        const productIndex = wishlist.products.indexOf(productId);

        if (productIndex > -1) {
            wishlist.products.splice(productIndex, 1);
            wishlist = await wishlist.save();
            await wishlist.populate('products');
            return res.status(200).send(wishlist);
        } else {
            return res.status(404).json({ msg: 'Item not found in wishlist' });
        }
    } catch (err) {
        console.error(err.message);
        res.status(500).send('Server error');
    }
};