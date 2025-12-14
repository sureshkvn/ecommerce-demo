#!/bin/bash

# eCommerce Semantic Demo - Complete Setup Script
# This script checks dependencies and sets up the entire project

set -e

echo "╔════════════════════════════════════════════════════════╗"
echo "║  eCommerce Semantic Query Demo - Setup Script         ║"
echo "║  Ontology Layer vs. Semantic Layer Demonstration      ║"
echo "╚════════════════════════════════════════════════════════╝"
echo ""

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check functions
check_command() {
    if command -v $1 &> /dev/null; then
        echo -e "${GREEN}✓${NC} $1 found"
        return 0
    else
        echo -e "${RED}✗${NC} $1 not found"
        return 1
    fi
}

# Step 1: Check Prerequisites
echo "🔍 Checking prerequisites..."
echo ""

MISSING_DEPS=0

if ! check_command python3; then
    echo "   Please install Python 3.9+"
    MISSING_DEPS=1
fi

if ! check_command node; then
    echo "   Please install Node.js 18+"
    MISSING_DEPS=1
fi

if ! check_command npm; then
    echo "   Please install npm"
    MISSING_DEPS=1
fi

if [ $MISSING_DEPS -eq 1 ]; then
    echo ""
    echo -e "${RED}Missing required dependencies. Please install them first.${NC}"
    exit 1
fi

echo ""
echo -e "${GREEN}✓ All prerequisites met${NC}"
echo ""

# Step 2: Check Python version
echo "🐍 Checking Python version..."
PYTHON_VERSION=$(python3 --version | cut -d' ' -f2)
PYTHON_MAJOR=$(echo $PYTHON_VERSION | cut -d'.' -f1)
PYTHON_MINOR=$(echo $PYTHON_VERSION | cut -d'.' -f2)

if [ $PYTHON_MAJOR -ge 3 ] && [ $PYTHON_MINOR -ge 9 ]; then
    echo -e "${GREEN}✓${NC} Python $PYTHON_VERSION (>= 3.9 required)"
else
    echo -e "${RED}✗${NC} Python $PYTHON_VERSION (need >= 3.9)"
    exit 1
fi
echo ""

# Step 3: Check Node version
echo "📦 Checking Node.js version..."
NODE_VERSION=$(node --version | sed 's/v//')
NODE_MAJOR=$(echo $NODE_VERSION | cut -d'.' -f1)

if [ $NODE_MAJOR -ge 18 ]; then
    echo -e "${GREEN}✓${NC} Node.js $NODE_VERSION (>= 18 required)"
else
    echo -e "${RED}✗${NC} Node.js $NODE_VERSION (need >= 18)"
    exit 1
fi
echo ""

# Step 4: Backend Setup
echo "🔧 Setting up backend..."
cd backend

# Create virtual environment
if [ ! -d "venv" ]; then
    echo "Creating Python virtual environment..."
    python3 -m venv venv
    echo -e "${GREEN}✓${NC} Virtual environment created"
else
    echo -e "${YELLOW}⚠${NC} Virtual environment already exists"
fi

# Activate virtual environment
echo "Activating virtual environment..."
source venv/bin/activate

# Install Python dependencies
echo "Installing Python dependencies..."
pip install --quiet --upgrade pip
pip install --quiet -r requirements.txt
echo -e "${GREEN}✓${NC} Python dependencies installed"

# Deactivate for now
deactivate

cd ..
echo ""

# Step 5: Frontend Setup
echo "🎨 Setting up frontend..."
cd frontend

# Install npm dependencies
if [ ! -d "node_modules" ]; then
    echo "Installing npm dependencies..."
    npm install --quiet
    echo -e "${GREEN}✓${NC} npm dependencies installed"
else
    echo -e "${YELLOW}⚠${NC} node_modules already exists, updating..."
    npm install --quiet
    echo -e "${GREEN}✓${NC} npm dependencies updated"
fi

cd ..
echo ""

# Step 6: Check API Key
echo "🔑 Checking for Anthropic API Key..."
if [ -z "$ANTHROPIC_API_KEY" ]; then
    echo -e "${YELLOW}⚠${NC} ANTHROPIC_API_KEY not set"
    echo "   The demo will work but LLM features will use fallback mode"
    echo "   To enable full LLM features, run:"
    echo "   export ANTHROPIC_API_KEY='your-key-here'"
else
    echo -e "${GREEN}✓${NC} ANTHROPIC_API_KEY is set"
fi
echo ""

# Step 7: Make scripts executable
echo "📝 Setting permissions..."
chmod +x start-demo.sh
echo -e "${GREEN}✓${NC} Scripts are executable"
echo ""

# Step 8: Final Summary
echo "╔════════════════════════════════════════════════════════╗"
echo "║                  Setup Complete! ✓                     ║"
echo "╚════════════════════════════════════════════════════════╝"
echo ""
echo "📚 Next steps:"
echo ""
echo "1. Review the demo guide:"
echo "   ${GREEN}cat QUICKSTART.md${NC}"
echo ""
echo "2. Start the demo:"
echo "   ${GREEN}./start-demo.sh${NC}"
echo ""
echo "   Or start manually:"
echo "   ${GREEN}# Terminal 1 - Backend${NC}"
echo "   cd backend && source venv/bin/activate"
echo "   cd api && python main.py"
echo ""
echo "   ${GREEN}# Terminal 2 - Frontend${NC}"
echo "   cd frontend && npm run dev"
echo ""
echo "3. Open browser to:"
echo "   ${GREEN}http://localhost:5173${NC}"
echo ""
echo "4. Try the suggested query:"
echo "   ${YELLOW}\"Show me VIP customers who might be at risk of churning\"${NC}"
echo ""
echo "📖 Documentation:"
echo "   - PROJECT_SUMMARY.md  - Project overview"
echo "   - QUICKSTART.md       - Quick start guide"
echo "   - DEMO_GUIDE.md       - Presentation script"
echo "   - ARCHITECTURE.md     - System diagrams"
echo "   - README.md           - Full documentation"
echo ""
echo "Happy demoing! 🚀"
