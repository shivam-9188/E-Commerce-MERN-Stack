# 🛍️ E-Commerce MERN Stack Project

A complete full-stack e-commerce application built with MERN (MongoDB, Express, React, Node.js) stack. This project includes user authentication, product management, shopping cart, and order management features.

## 📋 Table of Contents

- [Project Structure](#project-structure)
- [Prerequisites](#prerequisites)
- [Installation & Setup](#installation--setup)
- [Running the Project](#running-the-project)
- [API Endpoints](#api-endpoints)
- [Features](#features)
- [Troubleshooting](#troubleshooting)

---

## 📁 Project Structure

```
ecommerce/
├── ecommerce-backend/          # Node.js + Express Backend
│   ├── models/                 # MongoDB Models
│   │   ├── Product.js
│   │   ├── User.js
│   │   └── Order.js
│   ├── routes/                 # API Routes
│   │   ├── productRoutes.js
│   │   ├── userRoutes.js
│   │   └── orderRoutes.js
│   ├── server.js               # Main Express Server
│   ├── package.json
│   ├── .env
│   └── node_modules/
│
└── ecommerce-frontend/         # React Frontend
    ├── src/
    │   ├── components/         # Reusable Components
    │   │   └── Navbar.js
    │   ├── pages/             # Page Components
    │   │   ├── Home.js
    │   │   ├── Products.js
    │   │   ├── Cart.js
    │   │   ├── Login.js
    │   │   ├── Register.js
    │   │   └── AdminPanel.js
    │   ├── services/          # API Service
    │   │   └── api.js
    │   ├── App.js
    │   └── index.js
    ├── public/
    │   └── index.html
    ├── package.json
    ├── .env
    └── node_modules/
```

---

## 📋 Prerequisites

Before setting up the project, ensure you have the following installed on your MacBook:

### 1. **Node.js and npm**
   - Download from: https://nodejs.org/
   - Verify installation:
   ```bash
   node --version  # Should show v18.x.x or higher
   npm --version   # Should show 9.x.x or higher
   ```

### 2. **MongoDB**
   
   **Option A: Using Homebrew (Recommended)**
   ```bash
   # Install Homebrew if not already installed
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   
   # Install MongoDB
   brew tap mongodb/brew
   brew install mongodb-community
   
   # Start MongoDB service
   brew services start mongodb-community
   
   # Verify MongoDB is running
   mongosh  # Should open MongoDB shell
   ```

   **Option B: Using Docker**
   ```bash
   # Install Docker Desktop for Mac from https://www.docker.com/products/docker-desktop
   
   # Run MongoDB in Docker
   docker run -d -p 27017:27017 --name mongodb mongo:latest
   ```

### 3. **Git** (Optional but recommended)
   ```bash
   # Install Git
   brew install git
   ```

---

## 🛠 Installation & Setup

### **Step 1: Clone or Download Project**

```bash
# Navigate to your desired location
cd ~/Desktop

# If you have git
git clone <repository-url>

# Or create project directories manually
mkdir ecommerce-backend ecommerce-frontend
```

### **Step 2: Backend Setup**

```bash
# Navigate to backend directory
cd ~/Desktop/ecommerce-backend

# Install dependencies
npm install

# Create .env file (should already exist)
# Update .env with your MongoDB connection string
cat .env

# File content should look like:
# MONGODB_URI=mongodb://localhost:27017/ecommerce
# PORT=5000
# NODE_ENV=development
# JWT_SECRET=your_jwt_secret_key_here_change_in_production
```

### **Step 3: Frontend Setup**

```bash
# Navigate to frontend directory
cd ~/Desktop/ecommerce-frontend

# Install dependencies
npm install

# The .env file should already be configured
# Verify .env file:
cat .env

# Content:
# REACT_APP_API_URL=http://localhost:5000/api
```

---

## 🚀 Running the Project

### **Terminal 1: Start MongoDB** (if not using Docker)

```bash
# Check if MongoDB is already running
brew services list

# If not running, start it
brew services start mongodb-community

# Verify connection
mongosh
# Type 'exit' to exit MongoDB shell
```

### **Terminal 2: Start Backend Server**

```bash
# Navigate to backend
cd ~/Desktop/ecommerce-backend

# Start development server (with auto-reload)
npm run dev

# Expected output:
# ✅ MongoDB connected successfully
# 🚀 Server running on http://localhost:5000
```

### **Terminal 3: Start Frontend Development Server**

```bash
# Navigate to frontend
cd ~/Desktop/ecommerce-frontend

# Start React development server
npm start

# Browser should automatically open at http://localhost:3000
# If not, manually open http://localhost:3000
```

---

## 🎯 Features & How to Use

### **1. Home Page**
- Navigate to http://localhost:3000
- View featured products and services

### **2. Browse Products**
- Click "Products" in navbar
- Search for products using the search bar
- Click "Add to Cart" to add products

### **3. Shopping Cart**
- Click "Cart" in navbar
- View cart items with quantities
- Click "Proceed to Checkout" to place an order
- Must be logged in to checkout

### **4. User Authentication**
- **Register**: Click "Register" → Fill form → Click "Register"
- **Login**: Click "Login" → Enter credentials → Click "Login"
- **Logout**: Click "Logout" after login

### **5. Admin Panel** (Only for admin users)
- Login with admin account (default admin user needs to be created manually in MongoDB)
- Click "Admin" in navbar
- **Add Product**: Fill form and click "Add Product"
- **Manage Products**: View all products in table
- **View Orders**: See order management

---

## 📡 API Endpoints

### **Products API**
```
GET    /api/products           # Get all products
GET    /api/products/:id       # Get single product
POST   /api/products           # Add new product
PUT    /api/products/:id       # Update product
DELETE /api/products/:id       # Delete product
```

### **Users API**
```
POST   /api/users/register     # Register new user
POST   /api/users/login        # Login user
GET    /api/users/:id          # Get user details
PUT    /api/users/:id          # Update user
DELETE /api/users/:id          # Delete user
```

### **Orders API**
```
GET    /api/orders             # Get all orders
GET    /api/orders/:id         # Get single order
GET    /api/orders/user/:userId # Get user orders
POST   /api/orders             # Create new order
PUT    /api/orders/:id         # Update order
DELETE /api/orders/:id         # Delete order
```

---

## 🧪 Testing the Application

### **Test Products API**

1. Add a product using Admin Panel:
   - Login as admin
   - Go to Admin → Add Product
   - Fill details and submit

2. View all products:
   - http://localhost:3000/products

3. Test using curl (in terminal):
   ```bash
   # Get all products
   curl http://localhost:5000/api/products
   
   # Add new product
   curl -X POST http://localhost:5000/api/products \
     -H "Content-Type: application/json" \
     -d '{
       "name": "Test Product",
       "price": 99.99,
       "description": "Test description",
       "category": "Electronics",
       "stock": 10
     }'
   ```

### **Test User Authentication**

1. Register new account:
   - Click "Register" → Fill form → Submit

2. Login:
   - Click "Login" → Enter email/password → Submit

3. Check localStorage:
   - Open Developer Tools (F12)
   - Go to Application → Local Storage
   - See stored user data

### **Test Orders**

1. Add products to cart
2. Login to your account
3. Click "Proceed to Checkout"
4. Confirm order placement

---

## ❌ Troubleshooting

### **MongoDB Connection Error**

**Error**: `MongoServerError: connect ECONNREFUSED 127.0.0.1:27017`

**Solution**:
```bash
# Check if MongoDB is running
brew services list

# If not running, start it
brew services start mongodb-community

# Or using Docker
docker run -d -p 27017:27017 --name mongodb mongo:latest
```

### **Port Already in Use**

**Error**: `EADDRINUSE: address already in use :::5000` or `:::3000`

**Solution**:
```bash
# Kill process on port 5000 (backend)
lsof -ti:5000 | xargs kill -9

# Kill process on port 3000 (frontend)
lsof -ti:3000 | xargs kill -9
```

### **npm install issues**

**Error**: `npm ERR! code ERESOLVE`

**Solution**:
```bash
# Clear npm cache
npm cache clean --force

# Reinstall dependencies
rm -rf node_modules package-lock.json
npm install
```

### **CORS Errors**

**Error**: `Access to XMLHttpRequest has been blocked by CORS policy`

**Solution**:
- Backend already has CORS configured in server.js
- Ensure backend is running on `http://localhost:5000`
- Ensure frontend is running on `http://localhost:3000`

### **React Not Starting**

**Error**: `Something is already running on port 3000`

**Solution**:
```bash
# Try with different port
PORT=3001 npm start

# Or kill the process
lsof -ti:3000 | xargs kill -9
npm start
```

### **Backend Not Connecting to Frontend**

**Check**:
1. Backend running on `http://localhost:5000` ✓
2. Frontend running on `http://localhost:3000` ✓
3. MongoDB running ✓
4. .env files configured correctly ✓

---

## 🔐 Security Notes

⚠️ **Important**: This is a learning project. Before deploying to production:

1. **Change JWT Secret**: Update `JWT_SECRET` in .env
2. **Use bcrypt for passwords**: Install and use bcryptjs for password hashing
3. **Add input validation**: Use express-validator for all inputs
4. **Use HTTPS**: Deploy with SSL/TLS certificates
5. **Environment variables**: Never commit .env file
6. **Database security**: Enable MongoDB authentication
7. **CORS configuration**: Restrict to specific domains

---

## 📚 Learning Resources

- **Node.js & Express**: https://nodejs.org/docs/
- **MongoDB**: https://docs.mongodb.com/
- **React**: https://react.dev/
- **Mongoose**: https://mongoosejs.com/docs/

---

## 🎓 Next Steps for Enhancement

1. ✅ Add payment gateway (Stripe/PayPal)
2. ✅ Implement email notifications
3. ✅ Add product reviews and ratings
4. ✅ Implement user wishlist
5. ✅ Add order tracking
6. ✅ Implement admin analytics
7. ✅ Add product filters and sorting
8. ✅ Implement real-time notifications

---

## 📞 Support

If you encounter any issues:

1. Check the Troubleshooting section above
2. Verify all prerequisites are installed
3. Check console for error messages
4. Ensure all ports are available
5. Review MongoDB connection string

---

## 📝 License

This project is created for educational purposes.

---

**Happy Coding! 🚀**
