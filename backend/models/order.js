const mongoose = require('mongoose');

const orderSchema = new mongoose.Schema({
    user: { type: mongoose.Schema.Types.ObjectId, ref: 'User', required: true },
    items: [{
        product: { type: mongoose.Schema.Types.ObjectId, ref: 'Product', required: true },
        quantity: { type: Number, required: true, default: 1 },
        price: { type: Number, required: true }
    }],
    totalAmount: { type: Number, required: true },
    shippingAddress: {
        street: String,
        city: String,
        state: String,
        zip: String,
        country: String
    },
    paymentDetails: {
        paymentMethod: { type: String, enum: ['UPI', 'Card', 'COD', 'Wallet'], required: true },
        paymentId: { type: String },
        status: { type: String, default: 'Pending' }
    },
    status: { type: String, enum: ['Placed', 'Shipped', 'Out for Delivery', 'Delivered', 'Cancelled'], default: 'Placed' },
}, { timestamps: true });

module.exports = mongoose.model('Order', orderSchema);