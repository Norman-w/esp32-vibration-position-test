#!/bin/bash

# ESP32 Vibration Position Test Development Script
# Usage: source ./dev.sh  (to load environment)
# or:    ./dev.sh [build|flash|monitor|clean|all]

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Project configuration
PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ESP_IDF_PATH="/Volumes/NormanData/sdk/esp-idf-v5.0.1"
PROJECT_NAME="esp32-vibration-position-test"
TARGET_CHIP="esp32c3"

# Check if script is being sourced or executed directly
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    # Script is executed directly - perform actions
    echo -e "${BLUE}ESP32 Vibration Position Test Development Script${NC}"
    echo -e "${BLUE}Project: ${PROJECT_NAME}${NC}"
    echo -e "${BLUE}Target: ${TARGET_CHIP}${NC}"
    echo -e "${BLUE}Directory: ${PROJECT_DIR}${NC}"
    echo
fi

# Check ESP-IDF path
if [ ! -d "$ESP_IDF_PATH" ]; then
    echo -e "${RED}Error: ESP-IDF not found at $ESP_IDF_PATH${NC}"
    echo -e "${YELLOW}Please update the ESP_IDF_PATH in this script${NC}"
    exit 1
fi

# Export ESP-IDF environment
export IDF_PATH="$ESP_IDF_PATH"

# Source the ESP-IDF export script (only if not already loaded)
if [[ -z "$IDF_PYTHON_ENV_PATH" ]]; then
    echo -e "${GREEN}Loading ESP-IDF environment...${NC}"
    source "$ESP_IDF_PATH/export.sh"
    echo -e "${GREEN}ESP-IDF environment loaded successfully!${NC}"
fi

# If script is being sourced (not executed directly), just return
if [[ "${BASH_SOURCE[0]}" != "${0}" ]]; then
    echo -e "${GREEN}Environment loaded. You can now use idf.py commands.${NC}"
    return 0 2>/dev/null || exit 0
fi

# Script is executed directly - perform actions
echo -e "${YELLOW}Available commands: build, flash, monitor, clean, all${NC}"
echo

# Function to show usage
show_usage() {
    echo "Usage: $0 [command]"
    echo "Commands:"
    echo "  build    - Build the project"
    echo "  flash    - Flash the project to ESP32"
    echo "  monitor  - Start serial monitor"
    echo "  clean    - Clean build files"
    echo "  all      - Clean, build and flash"
    echo "  help     - Show this help"
    echo ""
    echo "Or use: source ./dev.sh  (to load environment for manual idf.py usage)"
}

# Function to build project
do_build() {
    echo -e "${YELLOW}Building project...${NC}"
    cd "$PROJECT_DIR"
    idf.py build
    echo -e "${GREEN}Build completed successfully!${NC}"
}

# Function to flash project
do_flash() {
    echo -e "${YELLOW}Flashing project...${NC}"
    cd "$PROJECT_DIR"
    idf.py flash
    echo -e "${GREEN}Flash completed successfully!${NC}"
}

# Function to start monitor
do_monitor() {
    echo -e "${YELLOW}Starting serial monitor...${NC}"
    echo -e "${YELLOW}Press Ctrl+] to exit${NC}"
    cd "$PROJECT_DIR"
    idf.py monitor
}

# Function to clean project
do_clean() {
    echo -e "${YELLOW}Cleaning project...${NC}"
    cd "$PROJECT_DIR"
    idf.py clean
    echo -e "${GREEN}Clean completed!${NC}"
}

# Function to do all (clean, build, flash)
do_all() {
    do_clean
    do_build
    do_flash
}

# Main logic
case "${1:-help}" in
    "build")
        do_build
        ;;
    "flash")
        do_flash
        ;;
    "monitor")
        do_monitor
        ;;
    "clean")
        do_clean
        ;;
    "all")
        do_all
        ;;
    "help"|*)
        show_usage
        ;;
esac
