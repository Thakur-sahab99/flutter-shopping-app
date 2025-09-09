const Product = require('../models/product');

// Get all products
exports.getProducts = async (req, res) => {
    try {
        const products = await Product.find();
        res.json(products);
    } catch (err) {
        console.error(err.message);
        res.status(500).send('Server error');
    }
};

// Get product by ID
exports.getProductById = async (req, res) => {
    try {
        const product = await Product.findById(req.params.id);
        if (!product) {
            return res.status(404).json({ msg: 'Product not found' });
        }
        res.json(product);
    } catch (err) {
        console.error(err.message);
        if (err.kind === 'ObjectId') {
            return res.status(404).json({ msg: 'Product not found' });
        }
        res.status(500).send('Server error');
    }
};

// Create a product (Admin only)
exports.createProduct = async (req, res) => {
    try {
        const {
            name,
            description,
            price,
            discount,
            category,
            images,
            sizes,
            colors,
            stock
        } = req.body;

        const newProduct = new Product({
            name,
            description,
            price,
            discount,
            category,
            images,
            sizes,
            colors,
            stock
        });

        const product = await newProduct.save();
        res.json(product);
    } catch (err) {
        console.error(err.message);
        res.status(500).send('Server error');
    }
};