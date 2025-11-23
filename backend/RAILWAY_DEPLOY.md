# 🚀 Deploy Backend to Railway - Step by Step

## Prerequisites
- GitHub account
- Railway account (free) - https://railway.app

---

## Step 1: Prepare Backend for Deployment

### 1.1 Create .gitignore (if not exists)
Already created! ✅

### 1.2 Add start script to package.json
Already configured! ✅

### 1.3 Create Procfile (for Railway)
```
web: npm start
```

---

## Step 2: Push to GitHub

```bash
# Initialize git (if not already)
cd /Users/mahmoudabdelkawy/metro_ticketing
git init

# Add all files
git add .

# Commit
git commit -m "Initial commit - Metro Ticketing App with Backend"

# Create repo on GitHub (do this manually on github.com)
# Then:
git remote add origin https://github.com/YOUR_USERNAME/metro-ticketing.git
git branch -M main
git push -u origin main
```

---

## Step 3: Deploy on Railway

### 3.1 Sign up on Railway
1. Go to https://railway.app
2. Sign up with GitHub
3. Authorize Railway

### 3.2 Create New Project
1. Click "New Project"
2. Select "Deploy from GitHub repo"
3. Choose your `metro-ticketing` repo
4. Railway will auto-detect it's a Node.js app

### 3.3 Add PostgreSQL Database
1. In your project, click "New"
2. Select "Database" → "PostgreSQL"
3. Railway will create a database automatically

### 3.4 Configure Environment Variables
1. Go to your backend service
2. Click "Variables"
3. Add these variables:

```
NODE_ENV=production
PORT=3000
JWT_SECRET=your-super-secret-production-key-change-this
JWT_EXPIRES_IN=7d
```

4. For DATABASE_URL:
   - Railway auto-creates this when you add PostgreSQL
   - It's already linked! ✅

### 3.5 Deploy!
1. Railway will automatically deploy
2. Wait 2-3 minutes
3. You'll get a URL like: `https://your-app.railway.app`

---

## Step 4: Run Migrations

### Option A: Using Railway CLI
```bash
# Install Railway CLI
npm install -g @railway/cli

# Login
railway login

# Link to your project
railway link

# Run migrations
railway run npm run prisma:migrate
```

### Option B: Using Railway Dashboard
1. Go to your project
2. Click on backend service
3. Go to "Settings" → "Deploy"
4. Add custom start command:
```
npm run prisma:migrate && npm start
```

---

## Step 5: Test Your API

Your API will be available at:
```
https://your-app.railway.app/health
https://your-app.railway.app/api/v1/auth/register
```

Test with curl:
```bash
curl https://your-app.railway.app/health
```

---

## Step 6: Get Your Backend URL

Copy your Railway URL (e.g., `https://metro-backend-production.railway.app`)

You'll use this in Flutter!

---

## 🎉 Done!

Your backend is now:
- ✅ Hosted on Railway (free)
- ✅ PostgreSQL database included
- ✅ HTTPS enabled
- ✅ Auto-deploys on git push
- ✅ Accessible from anywhere

---

## Alternative: Render.com (Also Free)

If Railway doesn't work, try Render:

1. Go to https://render.com
2. Sign up with GitHub
3. New → Web Service
4. Connect your repo
5. Configure:
   - Build Command: `cd backend && npm install && npm run build`
   - Start Command: `cd backend && npm start`
6. Add PostgreSQL database
7. Deploy!

---

## Troubleshooting

### Database Connection Issues
Make sure `DATABASE_URL` is set correctly in Railway variables.

### Build Fails
Check Railway logs:
1. Go to your service
2. Click "Deployments"
3. View logs

### Migrations Not Running
Run manually:
```bash
railway run npm run prisma:migrate
```

---

## Next: Connect Flutter to Backend

Once deployed, update Flutter to use your Railway URL instead of localhost!

See: `FLUTTER_INTEGRATION.md`
