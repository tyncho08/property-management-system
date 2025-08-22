#!/bin/bash

# Property Management System Start Script

echo "Starting Property Management System..."
echo "======================================"

# Function to check if a command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Function to kill processes on exit
cleanup() {
    echo -e "\n\nShutting down services..."
    if [ ! -z "$API_PID" ]; then
        kill $API_PID 2>/dev/null
        echo "API server stopped"
    fi
    if [ ! -z "$ANGULAR_PID" ]; then
        kill $ANGULAR_PID 2>/dev/null
        echo "Angular server stopped"
    fi
    exit 0
}

# Set up trap to cleanup on script exit
trap cleanup EXIT INT TERM

# Check prerequisites
echo "Checking prerequisites..."

if ! command_exists node; then
    echo "Error: Node.js is not installed"
    exit 1
fi

if ! command_exists npm; then
    echo "Error: npm is not installed"
    exit 1
fi

if ! command_exists dotnet; then
    echo "Error: .NET SDK is not installed"
    exit 1
fi

if ! command_exists ng; then
    echo "Error: Angular CLI is not installed"
    echo "Install it with: npm install -g @angular/cli"
    exit 1
fi

# Install npm dependencies if node_modules doesn't exist
if [ ! -d "node_modules" ]; then
    echo "Installing npm dependencies..."
    npm install
    if [ $? -ne 0 ]; then
        echo "Error: Failed to install npm dependencies"
        exit 1
    fi
fi

# Start API server
echo -e "\nStarting ASP.NET Core API server..."
cd PropertyManagementAPI/PropertyManagementAPI

# Check .NET Core version
DOTNET_VERSION=$(dotnet --version)
echo "Detected .NET SDK version: $DOTNET_VERSION"

# Try to run the API
dotnet run &
API_PID=$!
cd ../..

# Wait for API to start
echo "Waiting for API server to start..."
for i in {1..30}; do
    if curl -s http://localhost:5000/api/apartments >/dev/null 2>&1; then
        echo "API server started successfully on http://localhost:5000"
        break
    fi
    
    if [ $i -eq 30 ]; then
        echo "Warning: API server may not have started correctly"
        echo "Check the API logs for more details"
    fi
    sleep 1
done

# Start Angular development server
echo -e "\nStarting Angular development server..."
NODE_OPTIONS=--openssl-legacy-provider ng serve &
ANGULAR_PID=$!

# Wait for Angular to start
echo "Waiting for Angular server to start..."
for i in {1..30}; do
    if curl -s http://localhost:4200 >/dev/null 2>&1; then
        echo "Angular server started successfully"
        break
    fi
    
    if [ $i -eq 30 ]; then
        echo "Warning: Angular server may not have started correctly"
    fi
    sleep 1
done

echo -e "\n======================================"
echo "Property Management System is running!"
echo "======================================"
echo "Angular frontend: http://localhost:4200"
echo "API backend: http://localhost:5000"
echo -e "\nPress Ctrl+C to stop all services"
echo "======================================"

# Keep script running
wait