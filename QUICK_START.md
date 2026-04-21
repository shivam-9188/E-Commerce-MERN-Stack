# 🚀 QUICK START GUIDE - E-Commerce MERN Stack

## One-Command Setup (Optional)
```bash
cd ~/Desktop
bash setup.sh
```

---

## Manual Setup Steps

### 1️⃣ Prerequisites Check
```bash
# Check Node.js
node --version  # Should be v18+
npm --version   # Should be v9+

# Check MongoDB
brew services list
# If MongoDB not running, start it:
brew services start mongodb-community

# Verify MongoDB connection
mongosh
# Type 'exit' to exit
```

### 2️⃣ Backend Setup (Terminal 1)
```bash
cd ~/Desktop/ecommerce-backend
npm install
npm run dev

# Expected output:
# ✅ MongoDB connected successfully
# 🚀 Server running on http://localhost:5000
```

### 3️⃣ Frontend Setup (Terminal 2)
```bash
cd ~/Desktop/ecommerce-frontend
npm install
npm start

# Browser opens at http://localhost:3000
```

---

## 📍 What to Do Next

### Test the Application

#### 1. Browse Products
- Open http://localhost:3000
- Click "Products"
- View the products page

#### 2. Register Account
- Click "Register"
- Fill: Name, Email, Password, Phone
- Click "Register"
- You'll be redirected to login

#### 3. Login
- Click "Login"
- Enter your registered email and password
- You're now logged in! 👤

#### 4. Add Products to Cart
- Go to Products page
- Click "Add to Cart" on any product
- See cart counter increase in navbar

#### 5. Checkout
- Click "Cart" in navbar
- Click "Proceed to Checkout"
- Order created! ✅

#### 6. Admin Features (Optional)
- Create admin user manually in MongoDB
- Login with admin account
- Click "Admin" in navbar
- Add new products
- View all products

---

## 🛠 Common Commands

### Backend Commands
```bash
cd ~/Desktop/ecommerce-backend

npm run dev     # Start with auto-reload
npm start       # Start production server
npm install     # Install dependencies
npm list        # List installed packages
```

### Frontend Commands
```bash
cd ~/Desktop/ecommerce-frontend

npm start       # Start development server
npm run build   # Build for production
npm install     # Install dependencies
npm list        # List installed packages
```

### MongoDB Commands
```bash
# Start MongoDB
brew services start mongodb-community

# Stop MongoDB
brew services stop mongodb-community

# Check status
brew services list

# Connect to MongoDB
mongosh

# In MongoDB shell:
use ecommerce            # Switch database
show collections         # View collections
db.products.find()       # View products
db.users.find()          # View users
db.orders.find()         # View orders
exit                     # Exit MongoDB
```

### System Commands
```bash
# Kill process on port 5000 (backend)
lsof -ti:5000 | xargs kill -9

# Kill process on port 3000 (frontend)
lsof -ti:3000 | xargs kill -9

# List all processes on ports
lsof -i :5000
lsof -i :3000
```

---

## 🌐 Accessing the Application

| Component | URL | Purpose |
|-----------|-----|---------|
| Frontend | http://localhost:3000 | React app |
| Backend API | http://localhost:5000 | Express API |
| API Docs | Use curl/Postman | Test endpoints |

---

## 📁 Project Structure

```
~/Desktop/
├── ecommerce-backend/        # Express + MongoDB
│   ├── models/               # Database models
│   ├── routes/               # API routes
│   ├── server.js
│   ├── .env
│   └── package.json
│
├── ecommerce-frontend/       # React app
│   ├── src/
│   │   ├── components/
│   │   ├── pages/
│   │   ├── services/
│   │   └── App.js
│   ├── public/
│   ├── .env
│   └── package.json
│
├── SETUP_INSTRUCTIONS.md     # Detailed setup guide
├── API_TESTING_GUIDE.md      # API testing examples
└── setup.sh                  # Automated setup script
```

---

## ⚡ Quick Troubleshooting

| Issue | Solution |
|-------|----------|
| MongoDB not connecting | `brew services start mongodb-community` |
| Port 5000 in use | `lsof -ti:5000 \| xargs kill -9` |
| Port 3000 in use | `lsof -ti:3000 \| xargs kill -9` |
| npm install issues | `npm cache clean --force && npm install` |
| Dependencies missing | `rm -rf node_modules && npm install` |
| CORS errors | Ensure backend running on :5000, frontend on :3000 |

---

## 🎯 Key Features

✅ **User Authentication** - Register, Login, Logout
✅ **Product Browsing** - Search, filter, view products
✅ **Shopping Cart** - Add/remove items, checkout
✅ **Order Management** - Create, track orders
✅ **Admin Panel** - Add products, manage inventory
✅ **Responsive Design** - Works on mobile and desktop

---

## 📚 Available Routes

### Home Page
- Route: `/`
- Features showcase and hero section

### Products
- Route: `/products`
- Browse all products with search

### Cart
- Route: `/cart`
- View and manage cart items

### Login
- Route: `/login`
- User authentication

### Register
- Route: `/register`
- Create new account

### Admin (Admin only)
- Route: `/admin`
- Product and order management

---

## 🔐 Test Credentials

After registration, use your credentials:
```
Email: your-email@example.com
Password: your-password
```

---

## 📞 Need Help?

1. Check **SETUP_INSTRUCTIONS.md** for detailed guide
2. Check **API_TESTING_GUIDE.md** for API examples
3. Review backend README: `ecommerce-backend/README.md`
4. Review frontend README: `ecommerce-frontend/README.md`
5. Check browser console (F12) for error messages
6. Check backend console for server errors

---

## 🎓 Learning Resources

- **React**: https://react.dev/
- **Node.js**: https://nodejs.org/docs/
- **MongoDB**: https://docs.mongodb.com/
- **Express**: https://expressjs.com/

---

## 🚀 Production Deployment

Before deploying to production:

1. Update JWT_SECRET in .env
2. Enable password hashing with bcryptjs
3. Add input validation
4. Use HTTPS/SSL certificates
5. Set NODE_ENV=production
6. Update database connection string
7. Add rate limiting
8. Enable request logging

---

## 📝 Next Steps

- [ ] Complete the basic setup
- [ ] Test all features
- [ ] Add more products via Admin Panel
- [ ] Create test accounts
- [ ] Place test orders
- [ ] Review API endpoints
- [ ] Customize styling
- [ ] Add more features
- [ ] Deploy to cloud (Heroku, Vercel, etc.)

---

## ✅ Setup Checklist

- [ ] Node.js v18+ installed
- [ ] MongoDB installed and running
- [ ] Backend dependencies installed (`npm install` in backend)
- [ ] Frontend dependencies installed (`npm install` in frontend)
- [ ] Backend running on http://localhost:5000
- [ ] Frontend running on http://localhost:3000
- [ ] Can view products page
- [ ] Can register new account
- [ ] Can login
- [ ] Can add products to cart
- [ ] Can checkout

---

**Congratulations! You now have a fully functional MERN stack e-commerce application! 🎉**

**Happy Coding! 🚀**
