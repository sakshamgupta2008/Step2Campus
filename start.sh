#!/bin/bash

# Get the directory of the script
DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

echo "============================================="
echo " Step2Campus - Local Environment Startup"
echo "============================================="

# 1. Install Client Dependencies
echo "[1/4] Installing Client dependencies..."
cd "$DIR/Client" || exit
npm install --silent
if [ $? -ne 0 ]; then
    echo "[ERROR] Client npm install failed!"
    exit 1
fi
echo "[OK] Client dependencies installed."
echo ""

# 2. Install Server Dependencies
echo "[2/4] Installing Server dependencies..."
cd "$DIR/Server" || exit
npm install --silent
if [ $? -ne 0 ]; then
    echo "[ERROR] Server npm install failed!"
    exit 1
fi
echo "[OK] Server dependencies installed."
echo ""

# 3. Check .env file
echo "[3/4] Checking Server .env file..."
if [ ! -f "$DIR/Server/.env" ]; then
    echo "[WARNING] No .env file found in Server!"
    echo "          Copy .env.example to .env and fill in your values."
    echo "          The server will NOT start without it."
    exit 1
fi
echo "[OK] .env file found."
echo ""

# 4. Start Both Servers
echo "[4/4] Starting servers..."
echo " CLIENT: http://localhost:5173  (Vite React)"
echo " SERVER: http://localhost:5000  (Express API)"
echo ""
echo " Opening new Terminal windows for Client and Server..."

# Open Server in new terminal window
osascript -e "tell application \"Terminal\" to do script \"cd '$DIR/Server' && npm run dev\""

# Open Client in new terminal window
osascript -e "tell application \"Terminal\" to do script \"cd '$DIR/Client' && npm run dev\""

echo "[DONE] Both servers launched in separate windows."
