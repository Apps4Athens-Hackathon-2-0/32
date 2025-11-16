#!/bin/bash
echo "Setting up SundAI Python backend virtual environment..."
cd backend
python3 -m venv venv
source venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt
echo ""
echo "Virtual environment setup complete!"
echo ""
echo "To activate the virtual environment, run:"
echo "  cd backend"
echo "  source venv/bin/activate"
echo ""
echo "To start the backend server:"
echo "  python app.py"














