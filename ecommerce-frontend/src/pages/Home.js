import React from 'react';
import './Home.css';
import { Link } from 'react-router-dom';

function Home() {
  return (
    <div className="home">
      <div className="hero-section">
        <h1>Welcome to E-Commerce Store</h1>
        <p>Discover amazing products at unbeatable prices</p>
        <Link to="/products" className="cta-button">Shop Now</Link>
      </div>

      <div className="features">
        <div className="feature">
          <div className="feature-icon">🚀</div>
          <h3>Fast Delivery</h3>
          <p>Get your orders delivered quickly</p>
        </div>
        <div className="feature">
          <div className="feature-icon">🔒</div>
          <h3>Secure Payment</h3>
          <p>Safe and secure checkout process</p>
        </div>
        <div className="feature">
          <div className="feature-icon">⭐</div>
          <h3>Quality Products</h3>
          <p>Handpicked premium products</p>
        </div>
        <div className="feature">
          <div className="feature-icon">💬</div>
          <h3>24/7 Support</h3>
          <p>Always here to help you</p>
        </div>
      </div>
    </div>
  );
}

export default Home;
