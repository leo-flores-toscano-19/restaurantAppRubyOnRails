#!/bin/bash

# Start script for Mac/Linux
# This script starts both the Rails backend and Angular frontend servers

set -e

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}Starting Restaurant App...${NC}"

# Get the directory where the script is located
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd "$SCRIPT_DIR"

# Check if servers are already running
if lsof -ti:3010 > /dev/null 2>&1; then
    echo -e "${YELLOW}Warning: Port 3010 (Rails) is already in use${NC}"
fi

if lsof -ti:3011 > /dev/null 2>&1; then
    echo -e "${YELLOW}Warning: Port 3011 (Angular) is already in use${NC}"
fi

# Create a directory for PID files
mkdir -p tmp/pids

# Start Rails backend server
echo -e "${GREEN}Starting Rails backend on port 3010...${NC}"
cd backend
bundle exec rails server -p 3010 > ../tmp/rails.log 2>&1 &
RAILS_PID=$!
echo $RAILS_PID > ../tmp/pids/rails.pid
cd ..

# Wait a moment for Rails to start
sleep 3

# Start Angular frontend server
echo -e "${GREEN}Starting Angular frontend on port 3011...${NC}"
cd frontend
npm start -- --port 3011 > ../tmp/angular.log 2>&1 &
ANGULAR_PID=$!
echo $ANGULAR_PID > ../tmp/pids/angular.pid
cd ..

# Wait for servers to be ready
echo -e "${GREEN}Waiting for servers to start...${NC}"
sleep 5

# Check if servers are running
if ! kill -0 $RAILS_PID 2>/dev/null; then
    echo -e "${YELLOW}Warning: Rails server may have failed to start. Check tmp/rails.log${NC}"
fi

if ! kill -0 $ANGULAR_PID 2>/dev/null; then
    echo -e "${YELLOW}Warning: Angular server may have failed to start. Check tmp/angular.log${NC}"
fi

# Open browser
echo -e "${GREEN}Opening browser at http://localhost:3011...${NC}"
sleep 2
open http://localhost:3011 2>/dev/null || xdg-open http://localhost:3011 2>/dev/null || echo "Please open http://localhost:3011 in your browser"

echo -e "${GREEN}✓ Servers started!${NC}"
echo -e "${GREEN}Rails backend: http://localhost:3010${NC}"
echo -e "${GREEN}Angular frontend: http://localhost:3011${NC}"
echo -e "${YELLOW}To stop the servers, run: ./stop.sh${NC}"
echo -e "${YELLOW}Logs are available in: tmp/rails.log and tmp/angular.log${NC}"

