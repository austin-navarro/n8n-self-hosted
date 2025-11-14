# Railway + Neon DB Deployment Checklist

Use this checklist to ensure you complete all steps for deploying n8n to Railway with Neon DB.

## Pre-Deployment Setup

### 1. Neon DB Setup
- [ ] Create account at [neon.tech](https://neon.tech)
- [ ] Create a new project or select existing one
- [ ] Create/identify the database you'll use
- [ ] Copy your connection string
- [ ] Note down these values from your connection string:
  - [ ] Username (POSTGRES_USER)
  - [ ] Password (POSTGRES_PASSWORD)
  - [ ] Host (POSTGRES_HOST)
  - [ ] Database name (POSTGRES_DB)
  - [ ] Port (usually 5432)

**📖 Need help?** See [NEON_QUICK_REFERENCE.md](NEON_QUICK_REFERENCE.md)

### 2. Generate Security Keys
- [ ] Run `./generate-secrets.sh` OR manually generate keys:
  ```bash
  openssl rand -hex 32  # For N8N_ENCRYPTION_KEY
  openssl rand -hex 32  # For N8N_USER_MANAGEMENT_JWT_SECRET
  ```
- [ ] Save both generated keys somewhere safe (you'll need them in Railway)

### 3. Railway Account Setup
- [ ] Create account at [railway.app](https://railway.app)
- [ ] Connect your GitHub account to Railway
- [ ] (Optional) Add payment method if you need more than free tier

## Deployment

### 4. Push Code to GitHub
- [ ] Create a new GitHub repository
- [ ] Push this code to your GitHub repository:
  ```bash
  git add .
  git commit -m "Add Railway deployment configuration"
  git push origin main
  ```

### 5. Create Railway Project
- [ ] Go to [Railway Dashboard](https://railway.app/dashboard)
- [ ] Click "New Project"
- [ ] Select "Deploy from GitHub repo"
- [ ] Choose your repository
- [ ] Wait for initial build to complete

### 6. Configure Environment Variables in Railway

Go to your Railway service → Variables tab and add:

#### Required Database Variables
- [ ] `DB_TYPE` = `postgresdb`
- [ ] `DB_POSTGRESDB_HOST` = (your Neon host)
- [ ] `DB_POSTGRESDB_USER` = (your Neon username)
- [ ] `DB_POSTGRESDB_PASSWORD` = (your Neon password)
- [ ] `DB_POSTGRESDB_DATABASE` = (your database name)
- [ ] `DB_POSTGRESDB_PORT` = `5432`
- [ ] `DB_POSTGRESDB_SSL` = `true`

#### Required n8n Security Variables
- [ ] `N8N_ENCRYPTION_KEY` = (generated key from step 2)
- [ ] `N8N_USER_MANAGEMENT_JWT_SECRET` = (generated key from step 2)

#### Required n8n Configuration
- [ ] `N8N_DIAGNOSTICS_ENABLED` = `false`
- [ ] `N8N_PERSONALIZATION_ENABLED` = `false`

### 7. Generate Railway Domain
- [ ] Go to Settings → Networking
- [ ] Click "Generate Domain"
- [ ] Copy your Railway URL (e.g., `https://your-app.up.railway.app`)

### 8. Add Domain Variables
Now add these additional variables with your Railway URL:

- [ ] `WEBHOOK_URL` = (your full Railway URL)
- [ ] `N8N_HOST` = (your Railway domain without https://)
- [ ] `N8N_PROTOCOL` = `https`
- [ ] `N8N_PORT` = `5678`

### 9. (Optional but Recommended) Enable Basic Auth
- [ ] `N8N_BASIC_AUTH_ACTIVE` = `true`
- [ ] `N8N_BASIC_AUTH_USER` = (choose a username)
- [ ] `N8N_BASIC_AUTH_PASSWORD` = (choose a strong password)

### 10. Redeploy
- [ ] After adding all variables, trigger a new deployment:
  - Go to Deployments tab
  - Click "Deploy" or push a new commit to trigger rebuild

## Post-Deployment

### 11. Verify Deployment
- [ ] Check deployment logs for errors
- [ ] Look for "Editor is now accessible" message in logs
- [ ] Verify no database connection errors

### 12. Access n8n
- [ ] Open your Railway URL in browser
- [ ] You should see the n8n setup screen
- [ ] Create your admin user account
- [ ] Verify you can log in

### 13. Test Workflows
- [ ] Create a simple test workflow
- [ ] Execute the workflow
- [ ] Verify it completes successfully
- [ ] Check that data persists after Railway restart

### 14. Import Demo Data (Optional)
- [ ] Import demo credentials and workflows (see RAILWAY_SETUP.md Step 7)
- [ ] OR manually upload workflows from `n8n/demo-data/workflows/`

## Security & Maintenance

### 15. Security Best Practices
- [ ] Enable 2FA on Railway account
- [ ] Enable 2FA on Neon account
- [ ] Use strong passwords for n8n basic auth
- [ ] Review Railway access logs regularly
- [ ] Keep n8n updated (Railway auto-updates on new commits)

### 16. Backup Strategy
- [ ] Set up Neon DB backups (automatic in paid tier)
- [ ] Export your n8n workflows regularly:
  - Go to Workflows → Export
  - Save JSON files locally or to cloud storage
- [ ] Document your environment variables (securely)

### 17. Monitoring Setup
- [ ] Set up Railway usage alerts
- [ ] Monitor Neon DB storage usage
- [ ] Check Railway logs for errors weekly
- [ ] Verify workflow executions are working

## Optional: Advanced Setup

### 18. Custom Domain (Optional)
- [ ] Buy a custom domain
- [ ] Add custom domain in Railway Settings → Networking
- [ ] Update DNS records
- [ ] Update `WEBHOOK_URL` and `N8N_HOST` to use custom domain

### 19. Add Ollama/Qdrant (Optional)
- [ ] Create separate Railway services for Ollama and/or Qdrant
- [ ] Configure internal networking between services
- [ ] Update n8n credentials to use new service URLs

### 20. Scale Resources (If Needed)
- [ ] Monitor Railway resource usage
- [ ] Upgrade Railway plan if hitting limits
- [ ] Scale Neon DB compute if needed
- [ ] Consider moving to dedicated PostgreSQL if very high traffic

## Troubleshooting

If you encounter issues, check:

- [ ] Railway deployment logs for errors
- [ ] All environment variables are set correctly
- [ ] Neon database is active (not paused)
- [ ] SSL is enabled for database connection
- [ ] Generated keys are valid 64-character hex strings
- [ ] Railway domain is accessible
- [ ] No typos in environment variable names

**📖 Full troubleshooting guide:** See [RAILWAY_SETUP.md](RAILWAY_SETUP.md) - Troubleshooting section

## Quick Links

- 📖 [Complete Deployment Guide](RAILWAY_SETUP.md)
- ⚡ [Neon DB Quick Reference](NEON_QUICK_REFERENCE.md)
- 🎯 [Railway Dashboard](https://railway.app/dashboard)
- 🗄️ [Neon Console](https://console.neon.tech)
- 💬 [n8n Community](https://community.n8n.io/)
- 📚 [n8n Documentation](https://docs.n8n.io/)

---

## Status Summary

Total Steps: 20 core steps + optional advanced steps

- [ ] Pre-Deployment: Steps 1-3
- [ ] Deployment: Steps 4-10
- [ ] Post-Deployment: Steps 11-14
- [ ] Security & Maintenance: Steps 15-17
- [ ] Optional Advanced: Steps 18-20

**Once all core steps (1-17) are complete, your n8n instance should be fully operational!** 🎉

