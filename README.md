# 🛍️ E-Commerce MERN Stack Application

A complete full-stack e-commerce application built with **MERN Stack** (MongoDB, Express, React, Node.js). Features user authentication, product management, shopping cart, order management, and an admin panel.

## 📸 Features

✅ **User Authentication**
- Register & Login system
- Secure password handling
- User profile management

✅ **Product Management**
- Browse all products with search
- Product details and pricing
- Stock management
- Product categories

✅ **Shopping Experience**
- Add products to cart
- View cart items
- Update quantities
- Real-time cart counter
- Checkout process

✅ **Order Management**
- Place orders
- Order tracking
- Order history
- Payment status

✅ **Admin Dashboard**
- Add new products
- Manage inventory
- View all products
- Order management

✅ **Responsive Design**
- Mobile-friendly interface
- Smooth animations
- Modern UI/UX
- Cross-browser compatible

---

## 🛠 Tech Stack

### **Backend**
- **Node.js** - Runtime environment
- **Express.js** - Web framework
- **MongoDB** - NoSQL database
- **Mongoose** - ODM for MongoDB

### **Frontend**
- **React** - UI library
- **React Router** - Client-side routing
- **Axios** - HTTP client
- **CSS3** - Styling with animations

### **Tools & Packages**
- **Nodemon** - Auto-reload during development
- **CORS** - Cross-origin requests
- **Dotenv** - Environment variables
- **bcryptjs** - Password hashing
- **JWT** - Authentication tokens

---

## 📁 Project Structure

```
ecommerce-mern-stack/
│
├── ecommerce-backend/                 # Node.js + Express Backend
│   ├── models/
│   │   ├── Product.js                 # Product schema
│   │   ├── User.js                    # User schema
│   │   └── Order.js                   # Order schema
│   ├── routes/
│   │   ├── productRoutes.js           # Product endpoints
│   │   ├── userRoutes.js              # User/Auth endpoints
│   │   └── orderRoutes.js             # Order endpoints
│   ├── server.js                      # Main server file
│   ├── .env                           # Environment variables
│   ├── package.json
│   └── README.md
│
├── ecommerce-frontend/                # React Frontend
│   ├── src/
│   │   ├── components/
│   │   │   └── Navbar.js              # Navigation component
│   │   ├── pages/
│   │   │   ├── Home.js
│   │   │   ├── Products.js
│   │   │   ├── Cart.js
│   │   │   ├── Login.js
│   │   │   ├── Register.js
│   │   │   └── AdminPanel.js
│   │   ├── services/
│   │   │   └── api.js                 # API calls
│   │   ├── App.js
│   │   └── index.js
│   ├── public/
│   │   └── index.html
│   ├── .env
│   ├── package.json
│   └── README.md
│
├── QUICK_START.md                     # Quick setup guide
├── SETUP_INSTRUCTIONS.md              # Detailed setup
├── API_TESTING_GUIDE.md               # API documentation
├── GITHUB_UPLOAD_GUIDE.md             # GitHub setup
└── README.md                          # This file
```

---

## 🚀 Quick Start

### Prerequisites
- Node.js v18+
- MongoDB (local or cloud)
- npm

### Installation

```bash
# Clone repository
git clone https://github.com/YOUR-USERNAME/ecommerce-mern-stack.git
cd ecommerce-mern-stack

# Backend setup
cd ecommerce-backend
npm install
npm run dev

# Frontend setup (in new terminal)
cd ecommerce-frontend
npm install
npm start
```

---

## 🔌 API Endpoints

### Products
```
GET    /api/products              # Get all products
GET    /api/products/:id          # Get single product
POST   /api/products              # Add product (admin)
PUT    /api/products/:id          # Update product
DELETE /api/products/:id          # Delete product
```

### Users
```
POST   /api/users/register        # Register user
POST   /api/users/login           # Login user
GET    /api/users/:id             # Get user
PUT    /api/users/:id             # Update user
DELETE /api/users/:id             # Delete user
```

### Orders
```
GET    /api/orders                # Get all orders
GET    /api/orders/:id            # Get order
POST   /api/orders                # Create order
PUT    /api/orders/:id            # Update order
DELETE /api/orders/:id            # Delete order
```

---

## 🎯 Getting Started

### 1. Start MongoDB
```bash
brew services start mongodb-community
```

### 2. Start Backend (Terminal 1)
```bash
cd ecommerce-backend
npm run dev
```

### 3. Start Frontend (Terminal 2)
```bash
cd ecommerce-frontend
npm start
```

### 4. Open Application
- Frontend: http://localhost:3000
- Backend API: http://localhost:5000

---

## 📚 Documentation

- **[Quick Start Guide](QUICK_START.md)** - Quick reference commands
- **[Setup Instructions](SETUP_INSTRUCTIONS.md)** - Detailed setup for Mac
- **[API Testing Guide](API_TESTING_GUIDE.md)** - Curl command examples
- **[Backend README](ecommerce-backend/README.md)** - Backend documentation
- **[Frontend README](ecommerce-frontend/README.md)** - Frontend documentation

---

## 🧪 Testing

### Test with Admin Panel
1. Create admin user in MongoDB
2. Login with admin account
3. Click "Admin" in navbar
4. Add/manage products
5. View orders

### Test with curl
```bash
# Get all products
curl http://localhost:5000/api/products

# Add product
curl -X POST http://localhost:5000/api/products \
  -H "Content-Type: application/json" \
  -d '{"name":"Product","price":99.99,"stock":10}'
```

---

## 🔐 Environment Variables

### Backend (.env)
```
MONGODB_URI=mongodb://localhost:27017/ecommerce
PORT=5000
NODE_ENV=development
JWT_SECRET=your_secret_key
```

### Frontend (.env)
```
REACT_APP_API_URL=http://localhost:5000/api
```

---

## 🎨 Features in Detail

### User Authentication
- Secure registration
- Login with email/password
- User data persistence
- Logout functionality

### Product Browsing
- Search functionality
- Product filtering
- Stock availability check
- Product details view

### Shopping Cart
- Add to cart
- Remove from cart
- Quantity management
- Cart persistence
- Order calculation

### Order Processing
- Order creation
- Order status tracking
- Payment method selection
- Order confirmation

### Admin Features
- Product CRUD operations
- Inventory management
- Order management
- User management

---

## 📊 Database Schema

### Product
```javascript
{
  name: String,
  price: Number,
  description: String,
  category: String,
  stock: Number
}
```

### User
```javascript
{
  name: String,
  email: String (unique),
  password: String,
  phone: String,
  address: String,
  role: String (customer/admin),
  createdAt: Date
}
```

### Order
```javascript
{
  userId: ObjectId,
  products: Array,
  totalAmount: Number,
  status: String,
  shippingAddress: Object,
  paymentMethod: String,
  paymentStatus: String,
  createdAt: Date
}
```

---

## 🛠 Development

### Code Quality
- Modular component structure
- Reusable API service
- Clean code organization
- Error handling

### Performance
- Efficient API calls
- Optimized re-renders
- Image optimization
- Lazy loading ready

### Security
- Password handling
- CORS enabled
- Environment variables
- Input validation ready

---

## 🐛 Troubleshooting

### MongoDB Connection Error
```bash
brew services start mongodb-community
```

### Port Already in Use
```bash
# Kill port 5000
lsof -ti:5000 | xargs kill -9

# Kill port 3000
lsof -ti:3000 | xargs kill -9
```

### Dependencies Issues
```bash
# Clear cache and reinstall
npm cache clean --force
rm -rf node_modules package-lock.json
npm install
```

---

## 🚀 Deployment

### Deploy Backend (Heroku)
```bash
# Install Heroku CLI
brew install heroku

# Login and create app
heroku login
heroku create your-app-name

# Push to Heroku
git push heroku main
```

### Deploy Frontend (Vercel)
```bash
# Install Vercel CLI
npm i -g vercel

# Deploy
vercel
```

---

## 🤝 Contributing

Contributions are welcome! 
1. Fork the repository
2. Create feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add AmazingFeature'`)
4. Push to branch (`git push origin feature/AmazingFeature`)
5. Open Pull Request

---

## 📝 License

This project is open source and available under the MIT License.

---

## 🌟 Future Enhancements

- [ ] Payment gateway integration (Stripe/PayPal)
- [ ] Email notifications
- [ ] Product reviews and ratings
- [ ] Wishlist feature
- [ ] Advanced filters and sorting
- [ ] Real-time notifications
- [ ] User dashboard
- [ ] Analytics dashboard
- [ ] Multiple payment methods
- [ ] Inventory alerts

---

## 📞 Support

For support, email your-email@example.com or open an issue on GitHub.

---

## 👨‍💻 Author

**Your Name**
- GitHub: [@yourusername](https://github.com/yourusername)
- Email: your-email@example.com

---

## 🙏 Acknowledgments

- MERN Stack community
- MongoDB documentation
- React ecosystem
- Express.js resources

---

## ⭐ Show Your Support

Give a ⭐️ if you like this project!

---

**Built with ❤️ using MERN Stack**
