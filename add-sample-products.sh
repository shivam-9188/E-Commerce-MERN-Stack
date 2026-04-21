#!/bin/bash

# Add Sample Products to E-Commerce Store
echo "🛍️  Adding Sample Products..."
echo ""

# Product 1: iPhone
curl -s -X POST http://localhost:5000/api/products \
  -H "Content-Type: application/json" \
  -d '{
    "name": "iPhone 15 Pro",
    "price": 1199.99,
    "description": "Latest Apple iPhone with A17 Pro chip and advanced camera system",
    "category": "Electronics",
    "stock": 25
  }' | python3 -m json.tool
echo ""

# Product 2: MacBook
curl -s -X POST http://localhost:5000/api/products \
  -H "Content-Type: application/json" \
  -d '{
    "name": "MacBook Pro 16\"",
    "price": 2499.99,
    "description": "Powerful laptop for professionals and developers",
    "category": "Electronics",
    "stock": 15
  }' | python3 -m json.tool
echo ""

# Product 3: AirPods
curl -s -X POST http://localhost:5000/api/products \
  -H "Content-Type: application/json" \
  -d '{
    "name": "AirPods Pro Max",
    "price": 549.99,
    "description": "Premium wireless headphones with spatial audio",
    "category": "Electronics",
    "stock": 30
  }' | python3 -m json.tool
echo ""

# Product 4: iPad
curl -s -X POST http://localhost:5000/api/products \
  -H "Content-Type: application/json" \
  -d '{
    "name": "iPad Pro 12.9\"",
    "price": 1299.99,
    "description": "Versatile tablet with M2 chip and stunning display",
    "category": "Electronics",
    "stock": 20
  }' | python3 -m json.tool
echo ""

# Product 5: Apple Watch
curl -s -X POST http://localhost:5000/api/products \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Apple Watch Ultra",
    "price": 799.99,
    "description": "Rugged smartwatch with always-on display",
    "category": "Electronics",
    "stock": 35
  }' | python3 -m json.tool
echo ""

# Product 6: Samsung TV
curl -s -X POST http://localhost:5000/api/products \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Samsung 55\" QLED TV",
    "price": 1599.99,
    "description": "4K QLED Smart TV with quantum processor",
    "category": "Electronics",
    "stock": 10
  }' | python3 -m json.tool
echo ""

# Product 7: Sony Headphones
curl -s -X POST http://localhost:5000/api/products \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Sony WH-1000XM5",
    "price": 399.99,
    "description": "Premium noise-canceling headphones",
    "category": "Electronics",
    "stock": 28
  }' | python3 -m json.tool
echo ""

# Product 8: GoPro Camera
curl -s -X POST http://localhost:5000/api/products \
  -H "Content-Type: application/json" \
  -d '{
    "name": "GoPro Hero 12",
    "price": 449.99,
    "description": "Action camera with 5.3K video recording",
    "category": "Electronics",
    "stock": 18
  }' | python3 -m json.tool
echo ""

echo "✅ All products added successfully!"
