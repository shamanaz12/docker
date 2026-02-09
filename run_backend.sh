#!/bin/bash

# Script to run the TaskFlow backend server

# Check if Python3 is available
if ! command -v python3 &> /dev/null; then
    echo "Python3 is not installed. Please install Python3 first."
    exit 1
fi

# Check if pip is available
if ! command -v pip3 &> /dev/null; then
    echo "pip3 is not installed. Installing pip3..."
    sudo apt update
    sudo apt install python3-pip
fi

# Install required packages
echo "Installing required packages..."
pip3 install -r requirements.txt

# Check if installation was successful
if python3 -c "import fastapi" &> /dev/null; then
    echo "Dependencies installed successfully!"
else
    echo "Failed to install dependencies. Please check your requirements.txt file."
    exit 1
fi

# Run the backend server
echo "Starting TaskFlow backend server..."
uvicorn main:app --reload --port 8000