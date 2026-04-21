#!/bin/bash

# E-Commerce MERN Stack - MacBook Setup Script
# This script automates the setup process

echo "🚀 E-Commerce MERN Stack Setup for MacBook"
echo "==========================================="
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install it first:"
    echo "   Visit: https://nodejs.org/"
    exit 1
fi

echo "✅ Node.js is installed: $(node --version)"
echo "✅ npm is installed: $(npm --version)"
echo ""

# Check if MongoDB is installed/running
if ! command -v mongosh &> /dev/null && ! command -v mongo &> /dev/null; then
    echo "⚠️  MongoDB might not be installed."
    echo "   Install using: brew install mongodb-community"
    echo "   Start using: brew services start mongodb-community"
    read -p "Continue anyway? (y/n) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

echo ""
echo "📦 Setting up Backend..."
echo "========================"
cd ecommerce-backend || exit 1

# Install backend dependencies
if [ -d "node_modules" ]; then
    echo "✅ Backend dependencies already installed"
else
    echo "Installing dependencies..."
    npm install
fi

echo ""
echo "📦 Setting up Frontend..."
echo "========================"
cd ../ecommerce-frontend || exit 1

# Install frontend dependencies
if [ -d "node_modules" ]; then
    echo "✅ Frontend dependencies already installed"
else
    echo "Installing dependencies..."
    npm install
fi

echo ""
echo "✅ Setup completed successfully!"
echo ""
echo "🚀 Next Steps:"
echo "=============="
echo ""
echo "1. Start MongoDB (if not already running):"
echo "   brew services start mongodb-community"
echo ""
echo "2. Open Terminal 1 and run Backend:"
echo "   cd ecommerce-backend"
echo "   npm run dev"
echo ""
echo "3. Open Terminal 2 and run Frontend:"
echo "   cd ecommerce-frontend"
echo "   npm start"
echo ""
echo "4. Open http://localhost:3000 in your browser"
echo ""
echo "Happy Coding! 🎉"
