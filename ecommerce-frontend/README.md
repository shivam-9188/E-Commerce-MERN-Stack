# E-Commerce Frontend

React-based frontend for the MERN Stack E-Commerce Application.

## 🚀 Quick Start

### Prerequisites
- Node.js v18+
- npm

### Installation

```bash
# Navigate to frontend directory
cd ecommerce-frontend

# Install dependencies
npm install

# Start development server
npm start
```

The application will open at `http://localhost:3000`

---

## 📁 Project Structure

```
src/
├── components/
│   └── Navbar.js          # Navigation component with cart counter
│
├── pages/
│   ├── Home.js            # Landing page with features
│   ├── Products.js        # Product listing and search
│   ├── Cart.js            # Shopping cart management
│   ├── Login.js           # User login page
│   ├── Register.js        # User registration page
│   └── AdminPanel.js      # Admin dashboard
│
├── services/
│   └── api.js             # API service with axios
│
├── App.js                 # Main app component with routing
├── index.js               # React entry point
├── App.css
└── index.css

public/
├── index.html             # HTML template
└── favicon.ico
```

---

## 🎯 Component Details

### **Navbar Component**
- Displays app logo/title
- Navigation links (Home, Products, Cart)
- User authentication status
- Cart item counter
- Admin panel link (for admin users)

### **Home Page**
- Hero section with call-to-action
- Features showcase
- Beautiful gradient background
- Links to product browsing

### **Products Page**
- Search functionality
- Product grid display
- Product details (name, price, stock)
- Add to cart button
- Out of stock handling

### **Cart Page**
- View cart items
- Quantity display
- Item removal
- Order summary
- Checkout button
- Clear cart option

### **Login Page**
- Email and password input
- Login validation
- Error handling
- Link to register page

### **Register Page**
- Full name input
- Email input
- Password and confirm password
- Phone number (optional)
- Registration validation
- Link to login page

### **Admin Panel**
- Tabs for different sections
- Add Product form
- View all products
- Order management (coming soon)

---

## 🔌 API Integration

### Service File: `src/services/api.js`

All API calls are centralized in this file using Axios:

```javascript
// Example API calls available:
getAllProducts()        // GET /products
getProduct(id)         // GET /products/:id
createProduct(data)    // POST /products
updateProduct(id, data) // PUT /products/:id
deleteProduct(id)      // DELETE /products/:id

registerUser(user)     // POST /users/register
loginUser(credentials) // POST /users/login
getUser(id)           // GET /users/:id

getAllOrders()        // GET /orders
createOrder(data)     // POST /orders
```

---

## 🔐 Authentication

### Login Flow
1. User enters email and password
2. Frontend sends POST request to `/api/users/login`
3. Backend validates credentials
4. User object stored in localStorage
5. Navbar updates to show user info
6. User can now access protected features

### Logout Flow
1. Clear localStorage
2. Reset user state
3. Redirect to home page

---

## 🛒 Shopping Cart Management

### State Management
- Cart is managed in App.js using useState
- Cart data is stored in component state (not persistent)
- Each item has: id, name, price, quantity

### Add to Cart
1. User clicks "Add to Cart"
2. Product is added or quantity increased
3. Cart badge updates in navbar

### Checkout
1. User reviews cart items
2. Clicks "Proceed to Checkout"
3. Must be logged in
4. Order created on backend
5. Cart cleared after successful order

---

## 📊 User Flows

### New User Flow
1. Click "Register"
2. Fill registration form
3. Submit
4. Redirected to login
5. Login with new account
6. Can now shop and checkout

### Returning User Flow
1. Click "Login"
2. Enter credentials
3. Browse products
4. Add to cart
5. Checkout
6. View order

### Admin User Flow
1. Login as admin account
2. Click "Admin" in navbar
3. Add new products
4. Manage existing products
5. View orders

---

## 🎨 Styling

### CSS Structure
- **Global styles**: `index.css`
- **App styles**: `App.css`
- **Component styles**: Component-specific `.css` files
- **Design**: Modern with gradients, shadows, and smooth transitions

### Color Scheme
- Primary: #667eea (purple)
- Secondary: #764ba2 (darker purple)
- Accent: #ff6b6b (red/pink)
- Background: #f5f5f5 (light gray)
- Text: #333 (dark gray)

### Responsive Design
- Mobile-first approach
- Flexbox and Grid layouts
- Media queries for different screen sizes
- Touch-friendly buttons

---

## 🧪 Testing the Application

### Manual Testing

1. **Home Page**
   - Load app at http://localhost:3000
   - Verify hero section displays
   - Click "Shop Now" → Goes to products

2. **Products**
   - Search for products
   - Add product to cart
   - Verify cart counter updates

3. **Cart**
   - View items in cart
   - Remove items
   - Checkout process

4. **Authentication**
   - Register new account
   - Login
   - Verify user info displays
   - Logout

5. **Admin Functions**
   - Login as admin
   - Add new product
   - View product list

---

## 🔌 Environment Variables

Create `.env` file in frontend directory:

```env
REACT_APP_API_URL=http://localhost:5000/api
```

This URL is used by the API service to make requests to the backend.

---

## 📦 Dependencies

Main dependencies:
- **react**: UI library
- **react-dom**: React rendering
- **react-router-dom**: Client-side routing
- **axios**: HTTP client for API calls
- **react-scripts**: Create React App build tools

---

## 🛠 Development Scripts

```bash
# Start development server
npm start

# Build for production
npm run build

# Run tests
npm test

# Eject from Create React App (one-way operation)
npm run eject
```

---

## 🚨 Common Issues

### Blank Page or App Not Loading
```bash
# Clear node_modules and reinstall
rm -rf node_modules package-lock.json
npm install
npm start
```

### API Connection Errors
- Ensure backend is running on `http://localhost:5000`
- Check .env file has correct API_URL
- Check browser console for errors (F12)

### CORS Errors
- Backend already configured with CORS
- Ensure frontend makes requests to `http://localhost:5000`

### Port 3000 Already in Use
```bash
# Kill process on port 3000
lsof -ti:3000 | xargs kill -9
npm start
```

---

## 🎯 Features to Add

1. ✅ User wishlist
2. ✅ Product reviews and ratings
3. ✅ Payment integration (Stripe)
4. ✅ Order tracking
5. ✅ Email notifications
6. ✅ Product filters and sorting
7. ✅ User profile page
8. ✅ Address book

---

## 📚 Resources

- React Documentation: https://react.dev/
- React Router: https://reactrouter.com/
- Axios: https://axios-http.com/
- CSS Guide: https://developer.mozilla.org/en-US/docs/Web/CSS

---

## 🔐 Security Notes

⚠️ For production deployment:

1. Use HTTPS
2. Implement proper authentication with JWT
3. Add input sanitization
4. Enable request validation
5. Use environment variables for sensitive data
6. Implement rate limiting
7. Add error boundaries
8. Use Content Security Policy headers

---

**Happy Coding! 🚀**
