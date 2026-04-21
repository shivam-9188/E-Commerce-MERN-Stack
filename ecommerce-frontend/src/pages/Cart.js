import React from 'react';
import { createOrder } from '../services/api';
import './Cart.css';

function Cart({ cart, removeFromCart, clearCart }) {
  const [loading, setLoading] = React.useState(false);

  const total = cart.reduce((sum, item) => sum + (item.price * item.quantity), 0);

  const handleCheckout = async () => {
    const user = JSON.parse(localStorage.getItem('user'));
    if (!user) {
      alert('Please login to checkout');
      return;
    }

    try {
      setLoading(true);
      const orderData = {
        userId: user.id,
        products: cart.map(item => ({
          productId: item._id,
          quantity: item.quantity
        })),
        shippingAddress: {
          address: 'Sample Address',
          city: 'Sample City',
          zipCode: '12345',
          country: 'Sample Country'
        },
        paymentMethod: 'cod'
      };

      await createOrder(orderData);
      alert('Order placed successfully!');
      clearCart();
    } catch (err) {
      alert('Failed to place order: ' + err.message);
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="cart-page">
      <h1>Shopping Cart</h1>

      {cart.length === 0 ? (
        <div className="empty-cart">
          <p>Your cart is empty</p>
          <p>🛒</p>
        </div>
      ) : (
        <>
          <div className="cart-items">
            {cart.map(item => (
              <div key={item._id} className="cart-item">
                <div className="item-image">📦</div>
                <div className="item-details">
                  <h3>{item.name}</h3>
                  <p>Price: ${item.price}</p>
                  <p>Quantity: {item.quantity}</p>
                </div>
                <div className="item-subtotal">
                  <p>${(item.price * item.quantity).toFixed(2)}</p>
                </div>
                <button
                  onClick={() => removeFromCart(item._id)}
                  className="remove-btn"
                >
                  Remove
                </button>
              </div>
            ))}
          </div>

          <div className="cart-summary">
            <h2>Order Summary</h2>
            <div className="summary-row">
              <span>Subtotal:</span>
              <span>${total.toFixed(2)}</span>
            </div>
            <div className="summary-row">
              <span>Shipping:</span>
              <span>Free</span>
            </div>
            <div className="summary-row total">
              <span>Total:</span>
              <span>${total.toFixed(2)}</span>
            </div>
            <button
              onClick={handleCheckout}
              disabled={loading}
              className="checkout-btn"
            >
              {loading ? 'Processing...' : 'Proceed to Checkout'}
            </button>
            <button onClick={clearCart} className="clear-cart-btn">
              Clear Cart
            </button>
          </div>
        </>
      )}
    </div>
  );
}

export default Cart;
