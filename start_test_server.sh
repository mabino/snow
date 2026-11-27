#!/bin/bash

# Simple HTTP server to serve the web interface for testing
echo "Starting local HTTP server for Snow emulator test..."
echo "Navigate to http://localhost:8000/test_web_interface.html"

# Try different approaches to start a local server
if command -v python3 &> /dev/null; then
    echo "Using Python 3"
    python3 -m http.server 8000
elif command -v python &> /dev/null; then
    echo "Using Python 2"
    python -m SimpleHTTPServer 8000
elif command -v node &> /dev/null && command -v http-server &> /dev/null; then
    echo "Using http-server from Node.js"
    http-server -p 8000
else
    echo "No suitable HTTP server found. Please install:"
    echo "  - Python (with http.server module)"
    echo "  - Node.js with http-server package (npm install -g http-server)"
fi