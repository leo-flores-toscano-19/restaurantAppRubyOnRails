#!/bin/bash

# Stop script for Mac/Linux
# This script stops both the Rails backend and Angular frontend servers

set -e

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${GREEN}Stopping Restaurant App...${NC}"

# Get the directory where the script is located
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd "$SCRIPT_DIR"

# Stop Rails server
if [ -f tmp/pids/rails.pid ]; then
    RAILS_PID=$(cat tmp/pids/rails.pid)
    if kill -0 $RAILS_PID 2>/dev/null; then
        echo -e "${GREEN}Stopping Rails server (PID: $RAILS_PID)...${NC}"
        kill $RAILS_PID 2>/dev/null || true
        rm tmp/pids/rails.pid
    else
        echo -e "${YELLOW}Rails server PID file exists but process is not running${NC}"
        rm tmp/pids/rails.pid
    fi
fi

# Stop Angular server
if [ -f tmp/pids/angular.pid ]; then
    ANGULAR_PID=$(cat tmp/pids/angular.pid)
    if kill -0 $ANGULAR_PID 2>/dev/null; then
        echo -e "${GREEN}Stopping Angular server (PID: $ANGULAR_PID)...${NC}"
        kill $ANGULAR_PID 2>/dev/null || true
        rm tmp/pids/angular.pid
    else
        echo -e "${YELLOW}Angular server PID file exists but process is not running${NC}"
        rm tmp/pids/angular.pid
    fi
fi

# Kill any processes still running on the ports (fallback)
if lsof -ti:3010 > /dev/null 2>&1; then
    echo -e "${YELLOW}Killing process on port 3010...${NC}"
    lsof -ti:3010 | xargs kill -9 2>/dev/null || true
fi

if lsof -ti:3011 > /dev/null 2>&1; then
    echo -e "${YELLOW}Killing process on port 3011...${NC}"
    lsof -ti:3011 | xargs kill -9 2>/dev/null || true
fi

echo -e "${GREEN}✓ Servers stopped!${NC}"

