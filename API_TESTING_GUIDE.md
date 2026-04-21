# E-Commerce API Testing Guide

This file contains example curl commands to test the API endpoints.

## Base URL
```
http://localhost:5000/api
```

---

## 📦 PRODUCTS API

### 1. Get All Products
```bash
curl http://localhost:5000/api/products
```

### 2. Get Single Product
```bash
curl http://localhost:5000/api/products/PRODUCT_ID
```

### 3. Add New Product
```bash
curl -X POST http://localhost:5000/api/products \
  -H "Content-Type: application/json" \
  -d '{
    "name": "MacBook Pro",
    "price": 1999.99,
    "description": "High-performance laptop for professionals",
    "category": "Electronics",
    "stock": 15
  }'
```

### 4. Update Product
```bash
curl -X PUT http://localhost:5000/api/products/PRODUCT_ID \
  -H "Content-Type: application/json" \
  -d '{
    "price": 1899.99,
    "stock": 12
  }'
```

### 5. Delete Product
```bash
curl -X DELETE http://localhost:5000/api/products/PRODUCT_ID
```

---

## 👤 USERS API

### 1. Register New User
```bash
curl -X POST http://localhost:5000/api/users/register \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Doe",
    "email": "john@example.com",
    "password": "securePassword123",
    "phone": "1234567890"
  }'
```

### 2. Login User
```bash
curl -X POST http://localhost:5000/api/users/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john@example.com",
    "password": "securePassword123"
  }'
```

### 3. Get User Details
```bash
curl http://localhost:5000/api/users/USER_ID
```

### 4. Update User
```bash
curl -X PUT http://localhost:5000/api/users/USER_ID \
  -H "Content-Type: application/json" \
  -d '{
    "phone": "9876543210",
    "address": "123 Main Street",
    "city": "New York",
    "zipCode": "10001",
    "country": "USA"
  }'
```

### 5. Delete User
```bash
curl -X DELETE http://localhost:5000/api/users/USER_ID
```

---

## 📋 ORDERS API

### 1. Get All Orders
```bash
curl http://localhost:5000/api/orders
```

### 2. Get Single Order
```bash
curl http://localhost:5000/api/orders/ORDER_ID
```

### 3. Get Orders by User
```bash
curl http://localhost:5000/api/orders/user/USER_ID
```

### 4. Create New Order
```bash
curl -X POST http://localhost:5000/api/orders \
  -H "Content-Type: application/json" \
  -d '{
    "userId": "USER_ID",
    "products": [
      {
        "productId": "PRODUCT_ID_1",
        "quantity": 2
      },
      {
        "productId": "PRODUCT_ID_2",
        "quantity": 1
      }
    ],
    "shippingAddress": {
      "address": "123 Main Street",
      "city": "New York",
      "zipCode": "10001",
      "country": "USA"
    },
    "paymentMethod": "credit_card"
  }'
```

### 5. Update Order Status
```bash
curl -X PUT http://localhost:5000/api/orders/ORDER_ID \
  -H "Content-Type: application/json" \
  -d '{
    "status": "shipped",
    "paymentStatus": "completed"
  }'
```

### 6. Delete Order
```bash
curl -X DELETE http://localhost:5000/api/orders/ORDER_ID
```

---

## 🔄 Complete Testing Workflow

### Step 1: Add Some Products
```bash
# Add Product 1
PRODUCT_1=$(curl -s -X POST http://localhost:5000/api/products \
  -H "Content-Type: application/json" \
  -d '{
    "name": "iPhone 14",
    "price": 999,
    "category": "Electronics",
    "stock": 20
  }' | grep -o '"_id":"[^"]*' | cut -d'"' -f4)

echo "Product 1 created: $PRODUCT_1"

# Add Product 2
PRODUCT_2=$(curl -s -X POST http://localhost:5000/api/products \
  -H "Content-Type: application/json" \
  -d '{
    "name": "iPad Pro",
    "price": 1299,
    "category": "Electronics",
    "stock": 15
  }' | grep -o '"_id":"[^"]*' | cut -d'"' -f4)

echo "Product 2 created: $PRODUCT_2"
```

### Step 2: Register and Login User
```bash
# Register
REGISTER_RESPONSE=$(curl -s -X POST http://localhost:5000/api/users/register \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Test User",
    "email": "test@example.com",
    "password": "password123",
    "phone": "1234567890"
  }')

echo "User registered: $REGISTER_RESPONSE"

# Login
LOGIN_RESPONSE=$(curl -s -X POST http://localhost:5000/api/users/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "password123"
  }')

USER_ID=$(echo $LOGIN_RESPONSE | grep -o '"id":"[^"]*' | cut -d'"' -f4)
echo "User logged in with ID: $USER_ID"
```

### Step 3: Create Order
```bash
# Replace PRODUCT_ID_1, PRODUCT_ID_2, USER_ID with actual values
curl -X POST http://localhost:5000/api/orders \
  -H "Content-Type: application/json" \
  -d '{
    "userId": "'$USER_ID'",
    "products": [
      {
        "productId": "'$PRODUCT_1'",
        "quantity": 1
      },
      {
        "productId": "'$PRODUCT_2'",
        "quantity": 1
      }
    ],
    "shippingAddress": {
      "address": "123 Test Street",
      "city": "Test City",
      "zipCode": "12345",
      "country": "Test Country"
    },
    "paymentMethod": "credit_card"
  }'
```

---

## 📊 Checking MongoDB

### Connect to MongoDB
```bash
mongosh
```

### Switch to ecommerce database
```javascript
use ecommerce
```

### View all collections
```javascript
show collections
```

### Query products
```javascript
db.products.find()
db.products.find({ category: "Electronics" })
```

### Query users
```javascript
db.users.find()
db.users.findOne({ email: "test@example.com" })
```

### Query orders
```javascript
db.orders.find()
db.orders.find({ userId: ObjectId("USER_ID") })
```

---

## 🔍 Using Postman

1. Download Postman from https://www.postman.com/downloads/
2. Create a new Postman Collection
3. Add requests for each endpoint
4. Set base URL as a variable: `{{baseUrl}}` = `http://localhost:5000/api`
5. Test each endpoint with different payloads
6. Save responses for reference

---

## 💡 Tips

- Always ensure backend is running before making requests
- MongoDB must be running for data to be persisted
- Response IDs should be used in subsequent requests
- Use `-s` flag in curl to hide progress
- Use `| json_pp` to pretty-print JSON responses
- Use Postman for easier testing and documentation

---

## 🐛 Troubleshooting

### Connection Refused
- Ensure backend is running: `npm run dev` in ecommerce-backend
- Check if port 5000 is available

### Invalid JSON
- Verify JSON syntax is correct
- Ensure content-type header is set to `application/json`

### Resource Not Found (404)
- Verify the resource ID exists
- Check if MongoDB is running

---

**Happy Testing! 🚀**
