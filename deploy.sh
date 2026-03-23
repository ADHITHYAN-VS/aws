#!/bin/bash

# --- AWS EC2 Auto-Deploy Script for Amazon Linux ---
# This script installs Node.js, Git, Python, and deploys the Cloud Note app.

set -e # Exit on error

echo "------------------------------------------"
echo "🚀 Starting Automated Deployment..."
echo "------------------------------------------"

# 1. Update System
echo "📦 Updating system packages..."
sudo yum update -y

# 2. Install Git
echo "Git installing..."
sudo yum install -y git

# 3. Install Node.js & NPM
echo "Node.js installing..."
# Check if Amazon Linux 2023 or 2
if grep -q "Amazon Linux 2023" /etc/os-release; then
    sudo dnf install -y nodejs npm
else
    # Amazon Linux 2
    curl -sL https://rpm.nodesource.com/setup_18.x | sudo bash -
    sudo yum install -y nodejs
fi

# 4. Install Python & Pip
echo "Python & Pip installing..."
sudo yum install -y python3 python3-pip

# 5. Clone Repository
REPO_URL="https://github.com/ADHITHYAN-VS/aws.git"
REPO_DIR="aws_deploy"

if [ -d "$REPO_DIR" ]; then
    echo "📂 Directory exists, pulling latest changes..."
    cd $REPO_DIR
    git pull
else
    echo "📂 Cloning repository..."
    git clone $REPO_URL $REPO_DIR
    cd $REPO_DIR
fi

# 6. Install App Dependencies
echo "Installing application dependencies..."
npm install

# 7. Setup Port Forwarding (80 -> 3000)
echo "🔧 Setting up port forwarding (Port 80 to 3000)..."
sudo iptables -t nat -A PREROUTING -p tcp --dport 80 -j REDIRECT --to-port 3000

# 8. Start Application
echo "Starting application with PM2..."
sudo npm install -g pm2
pm2 stop all || true
pm2 start server.js --name "cloud-note"

# 9. Get Public IP and Print Info
PUBLIC_IP=$(curl -s http://169.254.169.254/latest/meta-data/public-ipv4 || curl -s ifconfig.me)

echo "------------------------------------------"
echo "✅ DEPLOYMENT COMPLETE!"
echo "------------------------------------------"
echo "Your app is live at:"
echo "http://$PUBLIC_IP (via Port 80)"
echo "http://$PUBLIC_IP:3000 (Direct access)"
echo "------------------------------------------"
echo "Note: Ensure your Security Group allows HTTP (Port 80) traffic."
