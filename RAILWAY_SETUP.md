# Railway Deployment Guide with Neon DB

This guide will walk you through deploying your n8n self-hosted AI starter kit on Railway with Neon DB for persistent storage.

## Prerequisites

1. **Railway Account**: Sign up at [railway.app](https://railway.app)
2. **Neon DB Account**: Sign up at [neon.tech](https://neon.tech) and create a database
3. **GitHub Repository**: Your code should be in a GitHub repository (or you can deploy from CLI)

## Step 1: Set Up Neon DB

1. Log in to your [Neon console](https://console.neon.tech)
2. Create a new project or use an existing one
3. Create a new database (or use the default one)
4. Copy your connection string from the dashboard. It will look like:
   ```
   postgres://username:password@ep-xxxxx.region.aws.neon.tech/dbname?sslmode=require
   ```
5. Keep this connection string handy - you'll need it for Railway environment variables

### Connection String Breakdown

From a Neon connection string like:
```
postgres://alex:AbC123xyz@ep-cool-darkness-123456.us-east-2.aws.neon.tech/neondb?sslmode=require
```

Extract these values:
- **POSTGRES_USER**: `alex`
- **POSTGRES_PASSWORD**: `AbC123xyz`
- **POSTGRES_HOST**: `ep-cool-darkness-123456.us-east-2.aws.neon.tech`
- **POSTGRES_DB**: `neondb`
- **POSTGRES_PORT**: `5432` (default)

## Step 2: Generate Secret Keys

Before deploying, you need to generate two secret keys for n8n. Run these commands in your terminal:

```bash
# Generate encryption key
openssl rand -hex 32

# Generate JWT secret
openssl rand -hex 32
```

Save both outputs - you'll need them in the next step.

## Step 3: Deploy to Railway

### Option A: Deploy from GitHub (Recommended)

1. Push your code to a GitHub repository
2. Go to [Railway Dashboard](https://railway.app/dashboard)
3. Click **"New Project"**
4. Select **"Deploy from GitHub repo"**
5. Choose your repository
6. Railway will detect the `Dockerfile.railway` and start building

### Option B: Deploy from CLI

```bash
# Install Railway CLI
npm install -g @railway/cli

# Login to Railway
railway login

# Initialize project
railway init

# Link to your project
railway link

# Deploy
railway up
```

## Step 4: Configure Environment Variables

After creating your Railway project:

1. Go to your project in the Railway dashboard
2. Click on your service
3. Go to the **"Variables"** tab
4. Add the following environment variables:

### Required Variables

| Variable | Value | Description |
|----------|-------|-------------|
| `DB_TYPE` | `postgresdb` | Database type |
| `DB_POSTGRESDB_HOST` | Your Neon host | From connection string |
| `DB_POSTGRESDB_USER` | Your Neon username | From connection string |
| `DB_POSTGRESDB_PASSWORD` | Your Neon password | From connection string |
| `DB_POSTGRESDB_DATABASE` | Your database name | Usually `neondb` |
| `DB_POSTGRESDB_PORT` | `5432` | PostgreSQL port |
| `DB_POSTGRESDB_SSL` | `true` | Enable SSL for Neon |
| `N8N_ENCRYPTION_KEY` | Generated key from Step 2 | Encryption key |
| `N8N_USER_MANAGEMENT_JWT_SECRET` | Generated key from Step 2 | JWT secret |
| `N8N_DIAGNOSTICS_ENABLED` | `false` | Disable telemetry |
| `N8N_PERSONALIZATION_ENABLED` | `false` | Disable personalization |

### Important: Set After First Deploy

After your first deployment, Railway will give you a public URL. Add these variables:

| Variable | Value | Example |
|----------|-------|---------|
| `WEBHOOK_URL` | Your Railway URL | `https://your-app.up.railway.app` |
| `N8N_HOST` | Your Railway domain | `your-app.up.railway.app` |
| `N8N_PROTOCOL` | `https` | Protocol |
| `N8N_PORT` | `5678` | n8n port |

### Optional but Recommended (Security)

| Variable | Value | Description |
|----------|-------|-------------|
| `N8N_BASIC_AUTH_ACTIVE` | `true` | Enable basic auth |
| `N8N_BASIC_AUTH_USER` | Your username | Login username |
| `N8N_BASIC_AUTH_PASSWORD` | Your password | Login password |

## Step 5: Enable Public Networking

1. In your Railway service settings
2. Go to **"Settings"** → **"Networking"**
3. Click **"Generate Domain"** to get a public URL
4. Copy this URL and update the `WEBHOOK_URL`, `N8N_HOST` variables (from Step 4)

## Step 6: Access Your n8n Instance

1. Wait for the deployment to complete (check the **"Deployments"** tab)
2. Click on the generated domain URL
3. You should see the n8n setup screen
4. Create your first admin user account
5. Start building workflows! 🎉

## Step 7: Import Demo Workflows (Optional)

The demo workflows and credentials are included in the Docker image. To import them:

1. In Railway, go to your service
2. Click on the **"Settings"** tab
3. Click **"Deploy"** dropdown → **"Run a command"**
4. Run this command to import credentials:
   ```bash
   n8n import:credentials --separate --input=/demo-data/credentials
   ```
5. Then run this command to import workflows:
   ```bash
   n8n import:workflow --separate --input=/demo-data/workflows
   ```

Alternatively, you can manually import them through the n8n UI:
- Go to **Workflows** → **Import** → Upload the JSON files from `n8n/demo-data/workflows/`

## Troubleshooting

### Database Connection Issues

If you see database connection errors:

1. Verify your Neon connection string is correct
2. Make sure SSL is enabled: `DB_POSTGRESDB_SSL=true`
3. Check that your Neon database is not paused (free tier pauses after inactivity)
4. Verify the database exists in your Neon project

### n8n Won't Start

1. Check the Railway logs for error messages
2. Ensure all required environment variables are set
3. Verify your encryption key and JWT secret are valid hex strings (64 characters)

### Webhooks Not Working

1. Make sure `WEBHOOK_URL` and `N8N_HOST` are set correctly
2. Ensure `N8N_PROTOCOL` is set to `https`
3. Verify your Railway domain is accessible

### Import Demo Data Failed

If the automatic import fails, you can manually import:
1. Download the workflow files from `n8n/demo-data/workflows/`
2. Go to n8n UI → **Workflows** → **Import from File**
3. Select and upload the JSON files

## Cost Considerations

### Railway Costs
- **Hobby Plan**: $5/month for 500 hours of usage
- **Pro Plan**: $20/month for better resource limits
- Check [Railway pricing](https://railway.app/pricing) for current rates

### Neon DB Costs
- **Free Tier**: 0.5 GB storage, 100 hours compute per month
- **Pro**: Starts at $19/month for more storage and compute
- Check [Neon pricing](https://neon.tech/pricing) for current rates

## Architecture Notes

This Railway deployment differs from the local Docker Compose setup:

1. **No Local PostgreSQL**: Uses Neon DB instead of the bundled PostgreSQL
2. **No Ollama/Qdrant**: These are omitted for simplicity. You can:
   - Deploy them as separate Railway services
   - Use cloud alternatives (OpenAI API, Pinecone, etc.)
   - Keep Ollama running locally and connect via ngrok/tunneling
3. **Single Container**: Only n8n runs on Railway, connected to Neon DB

## Adding Ollama and Qdrant (Advanced)

If you want to add Ollama and Qdrant to Railway:

1. Create separate Railway services for each
2. Use Railway's private networking to connect them
3. Update environment variables to point to the internal URLs
4. Note: Ollama requires significant compute resources (GPU recommended)

## Next Steps

- Explore the [n8n template gallery](https://n8n.io/workflows/)
- Read the [n8n documentation](https://docs.n8n.io/)
- Join the [n8n community](https://community.n8n.io/)
- Set up backups for your Neon database
- Configure custom domains in Railway

## Security Best Practices

1. ✅ Enable basic authentication (or use Railway's private networking)
2. ✅ Use strong passwords for Neon DB and n8n
3. ✅ Regularly backup your workflows and credentials
4. ✅ Keep your n8n instance updated
5. ✅ Use environment variables for all secrets (never commit to git)
6. ✅ Enable 2FA on Railway and Neon accounts
7. ✅ Monitor your Railway logs for suspicious activity

## Support

- **n8n Community**: [community.n8n.io](https://community.n8n.io/)
- **Railway Discord**: [discord.gg/railway](https://discord.gg/railway)
- **Neon Discord**: [discord.gg/neon](https://discord.gg/neon)

---

Happy automating! 🚀

