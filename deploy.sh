#!/bin/bash

echo "🚀 IPL Win Predictor - Railway Deployment Script"
echo "================================================"

# Check if git is initialized
if [ ! -d ".git" ]; then
    echo "📁 Initializing git repository..."
    git init
    git add .
    git commit -m "Initial commit - IPL Win Predictor"
    echo "✅ Git repository initialized"
else
    echo "✅ Git repository already exists"
fi

# Check if remote origin exists
if ! git remote get-url origin > /dev/null 2>&1; then
    echo "⚠️  No remote origin found!"
    echo "Please add your GitHub repository as remote origin:"
    echo "git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git"
    echo ""
    echo "Then run: git push -u origin main"
else
    echo "✅ Remote origin configured"
    echo "📤 Pushing to GitHub..."
    git add .
    git commit -m "Update Railway deployment configuration"
    git push origin main
    echo "✅ Code pushed to GitHub"
fi

echo ""
echo "🎯 Next Steps for Railway Deployment:"
echo "1. Go to https://railway.app"
echo "2. Sign in with your GitHub account"
echo "3. Click 'New Project'"
echo "4. Select 'Deploy from GitHub repo'"
echo "5. Choose your repository"
echo "6. Railway will automatically deploy your app"
echo ""
echo "🔗 Your app will be available at: https://your-app-name.railway.app"
echo ""
echo "📝 Note: Make sure all files are committed to GitHub before deploying on Railway"
