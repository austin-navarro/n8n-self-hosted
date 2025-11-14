# 🚀 Quick Start: Deploy n8n to Railway with Neon DB

This is the **fastest path** to get your n8n instance running in the cloud with persistent storage.

## ⏱️ Time Required: ~15 minutes

## 📋 What You Need

1. **Neon DB account** (free tier available) → [Sign up](https://neon.tech)
2. **Railway account** (free tier available) → [Sign up](https://railway.app)
3. **GitHub account** → [Sign up](https://github.com)

## 🎯 Three Simple Steps

### Step 1: Set Up Neon Database (3 minutes)

1. Go to [console.neon.tech](https://console.neon.tech)
2. Create a new project (or use existing)
3. Copy your connection string - it looks like:
   ```
   postgres://user:password@ep-xxx-xxx.neon.tech:5432/neondb?sslmode=require
   ```
4. Keep this handy! You'll need it in Step 3.

**Need help extracting the details?** → See [NEON_QUICK_REFERENCE.md](NEON_QUICK_REFERENCE.md)

---

### Step 2: Generate Security Keys (1 minute)

Run this in your terminal:

```bash
cd self-hosted-ai-starter-kit
./generate-secrets.sh
```

This will output two keys. **Save them both!** You'll need them in Step 3.

No terminal? Use this online tool: [randomkeygen.com](https://randomkeygen.com) (choose "CodeIgniter Encryption Keys" - generate 2)

---

### Step 3: Deploy to Railway (10 minutes)

#### 3.1 Push to GitHub

```bash
# If not already in a git repo:
git init
git add .
git commit -m "Initial commit for Railway deployment"

# Push to your GitHub repository
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git
git push -u origin main
```

#### 3.2 Create Railway Project

1. Go to [railway.app/dashboard](https://railway.app/dashboard)
2. Click **"New Project"**
3. Select **"Deploy from GitHub repo"**
4. Choose your repository
5. Wait for build to complete (~2-3 minutes)

#### 3.3 Add Environment Variables

Click on your service → **Variables** tab → Add these variables:

**Database Settings:**
```bash
DB_TYPE=postgresdb
DB_POSTGRESDB_HOST=your-host.neon.tech
DB_POSTGRESDB_USER=your-username
DB_POSTGRESDB_PASSWORD=your-password
DB_POSTGRESDB_DATABASE=neondb
DB_POSTGRESDB_PORT=5432
DB_POSTGRESDB_SSL=true
```

**Security Keys** (from Step 2):
```bash
N8N_ENCRYPTION_KEY=your-first-generated-key
N8N_USER_MANAGEMENT_JWT_SECRET=your-second-generated-key
```

**Basic Configuration:**
```bash
N8N_DIAGNOSTICS_ENABLED=false
N8N_PERSONALIZATION_ENABLED=false
```

#### 3.4 Generate Domain

1. Go to **Settings** → **Networking**
2. Click **"Generate Domain"**
3. Copy your URL (like `https://your-app.up.railway.app`)

#### 3.5 Add Domain Variables

Go back to **Variables** tab and add:

```bash
WEBHOOK_URL=https://your-app.up.railway.app
N8N_HOST=your-app.up.railway.app
N8N_PROTOCOL=https
N8N_PORT=5678
```

#### 3.6 (Optional) Add Login Protection

```bash
N8N_BASIC_AUTH_ACTIVE=true
N8N_BASIC_AUTH_USER=your-username
N8N_BASIC_AUTH_PASSWORD=your-password
```

#### 3.7 Redeploy

After adding all variables:
- Go to **Deployments** tab
- Click **"Redeploy"** OR just push a new commit

---

## ✅ You're Done!

1. **Open your Railway URL** in a browser
2. **Create your admin account** (first-time setup)
3. **Start building workflows!** 🎉

## 🎓 Next Steps

### Learn n8n
- 📚 [Official n8n Tutorial](https://docs.n8n.io/courses/level-one/)
- 🎬 [n8n Video Tutorials](https://www.youtube.com/c/n8n-io)
- 💬 [Join n8n Community](https://community.n8n.io/)

### Import Demo Workflows
- Your demo workflows are in `n8n/demo-data/workflows/`
- Import them via n8n UI: **Workflows** → **Import from File**

### Explore Templates
- Browse [n8n workflow templates](https://n8n.io/workflows/)
- Click "Use workflow" to import directly

## 📚 Additional Resources

- **Detailed Guide**: [RAILWAY_SETUP.md](RAILWAY_SETUP.md) - Complete documentation
- **Neon DB Help**: [NEON_QUICK_REFERENCE.md](NEON_QUICK_REFERENCE.md) - Database setup
- **Checklist**: [DEPLOYMENT_CHECKLIST.md](DEPLOYMENT_CHECKLIST.md) - Step-by-step verification

## 🆘 Troubleshooting

### "Could not connect to database"
- ✅ Check Neon DB is active (free tier may pause)
- ✅ Verify `DB_POSTGRESDB_SSL=true` is set
- ✅ Double-check connection details

### "n8n not loading"
- ✅ Check Railway logs for errors
- ✅ Verify all environment variables are set
- ✅ Wait 2-3 minutes for deployment to complete

### "Invalid encryption key"
- ✅ Must be exactly 64 characters (hex string)
- ✅ Generate new ones with `./generate-secrets.sh`

### Still having issues?
1. Check [RAILWAY_SETUP.md - Troubleshooting](RAILWAY_SETUP.md#troubleshooting)
2. Review Railway deployment logs
3. Ask in [n8n Community](https://community.n8n.io/)

## 💰 Cost Overview

### Free Tier Options
- **Railway**: 500 execution hours/month (~$5 of usage included)
- **Neon**: 0.5 GB storage + 100 compute hours/month
- **Total**: Can run **completely free** for light usage!

### Paid Plans (if you need more)
- **Railway Pro**: $20/month for better limits
- **Neon Pro**: Starts at $19/month
- **Total**: ~$39/month for production workloads

## 🎯 What You've Built

- ✅ Cloud-hosted n8n instance (accessible anywhere)
- ✅ Persistent PostgreSQL database (Neon)
- ✅ Automatic HTTPS/SSL
- ✅ Secure environment variables
- ✅ Ready for production workflows
- ✅ Auto-scaling capabilities

---

## Files Created for Railway Deployment

Your repository now includes:

- `Dockerfile.railway` - Railway container configuration
- `railway.toml` - Railway deployment settings
- `.env.example` - Environment variable template
- `generate-secrets.sh` - Helper script for keys
- `RAILWAY_SETUP.md` - Complete deployment guide
- `NEON_QUICK_REFERENCE.md` - Database setup help
- `DEPLOYMENT_CHECKLIST.md` - Verification checklist
- `QUICK_START.md` - This file!

---

**Happy automating!** 🚀

Need help? Join us:
- 💬 [n8n Community Forum](https://community.n8n.io/)
- 🐦 [n8n Twitter](https://twitter.com/n8n_io)
- 📺 [n8n YouTube](https://www.youtube.com/c/n8n-io)

