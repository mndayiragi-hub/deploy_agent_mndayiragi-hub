#!/bin/bash
# setup_project.sh - Automated Project Bootstrapping Script

# Get user input for project name
read -p "Enter project name: " input

# Define project directory name
PROJECT_DIR="attendance_tracker_${input}"

# Trap function for SIGINT (Ctrl+C)
cleanup() {
    echo ""
    echo "Interrupt detected! Bundling current state..."
    tar -czf "attendance_tracker_${input}_archive.tar.gz" "$PROJECT_DIR" 2>/dev/null
    rm -rf "$PROJECT_DIR"
    echo "Archive created and incomplete directory deleted. Exiting."
    exit 1
}
trap cleanup SIGINT

# Create directory structure
echo "Creating project directory structure..."
mkdir -p "$PROJECT_DIR/Helpers"
mkdir -p "$PROJECT_DIR/reports"

# Copy files into correct locations
echo "Copying files..."
cp attendance_checker.py "$PROJECT_DIR/"
cp assets.csv "$PROJECT_DIR/Helpers/"
cp config.json "$PROJECT_DIR/Helpers/"
cp reports.log "$PROJECT_DIR/reports/"
echo "Directory structure created successfully!"

# Dynamic Configuration
read -p "Do you want to update attendance thresholds? (yes/no): " choice
if [ "$choice" == "yes" ]
then
    read -p "Enter new Warning threshold (default 75): " warning
    read -p "Enter new Failure threshold (default 50): " failure
    if [[ "$warning" =~ ^[0-9]+$ ]] && [[ "$failure" =~ ^[0-9]+$ ]]
    then
        sed -i "s/\"warning\": [0-9]*/\"warning\": $warning/" "$PROJECT_DIR/Helpers/config.json"
        sed -i "s/\"failure\": [0-9]*/\"failure\": $failure/" "$PROJECT_DIR/Helpers/config.json"
        echo "Thresholds updated successfully!"
    else
        echo "Invalid input! Please enter numeric values only."
    fi
fi

# Environment Validation - Health Check
echo "Performing Health Check..."
if python3 --version 2>/dev/null
then
    echo "Python3 is installed! Environment is ready."
else
    echo "WARNING: Python3 is not installed. Please install it to run the application."
fi

# Verify directory structure
if [ -d "$PROJECT_DIR" ] && [ -f "$PROJECT_DIR/attendance_checker.py" ] && [ -d "$PROJECT_DIR/Helpers" ] && [ -d "$PROJECT_DIR/reports" ]
then
    echo "Directory structure verified successfully!"
else
    echo "WARNING: Directory structure is incomplete!"
fi

echo "Setup Complete! Your project is ready at: $PROJECT_DIR"
