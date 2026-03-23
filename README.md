# Cloud Note App - AWS EC2 Deployment

This is a simple dynamic web application built for an AWS EC2 deployment demonstration.

## Features
- Single Page Application
- Express Backend
- SQLite Database (Local)
- Mobile Responsive Frontend
- GitHub Ready

## Local Setup
1. Clone the repository.
2. Run `npm install`.
3. Start the server with `node server.js`.
4. Open `http://localhost:3000` in your browser.

## AWS EC2 Deployment Guide

1. **Launch EC2 Instance**:
   - Ubuntu Server (LTS).
   - In Security Group: Allow HTTP (Port 80) and SSH (Port 22).

2. **Connect via SSH**:
   ```bash
   ssh -i your-key.pem ubuntu@your-ec2-public-ip
   ```

3. **Install Dependencies**:
   ```bash
   sudo apt update
   sudo apt install -y nodejs npm
   ```

4. **Clone & Run**:
   ```bash
   git clone <your-github-repo-link>
   cd <repo-folder>
   npm install
   ```

5. **Expose on Port 80** (Option A: Simple Port Forward):
   ```bash
   sudo iptables -t nat -A PREREROUTING -p tcp --dport 80 -j REDIRECT --to-port 3000
   ```

6. **Run with PM2** (Optional, keeps app running):
   ```bash
   sudo npm install -g pm2
   pm2 start server.js
   ```

---
Good luck with your AWS Exam!
