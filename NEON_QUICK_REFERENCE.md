# Neon DB Quick Reference for Railway

## Getting Your Neon Connection Details

1. Go to [Neon Console](https://console.neon.tech)
2. Select your project
3. Click on your database
4. Find the **Connection String** section

## Connection String Format

```
postgres://USERNAME:PASSWORD@HOST:PORT/DATABASE?sslmode=require
```

## Example Connection String

```
postgres://alex:AbC123xyz@ep-cool-darkness-123456.us-east-2.aws.neon.tech:5432/neondb?sslmode=require
```

## Breaking Down the Connection String

From the example above, here's what each part means:

| Component | Example Value | Railway Variable Name |
|-----------|---------------|----------------------|
| Username | `alex` | `DB_POSTGRESDB_USER` |
| Password | `AbC123xyz` | `DB_POSTGRESDB_PASSWORD` |
| Host | `ep-cool-darkness-123456.us-east-2.aws.neon.tech` | `DB_POSTGRESDB_HOST` |
| Port | `5432` | `DB_POSTGRESDB_PORT` |
| Database | `neondb` | `DB_POSTGRESDB_DATABASE` |

## Railway Environment Variables Checklist

Copy these to Railway's environment variables:

```bash
# Database Configuration
DB_TYPE=postgresdb
DB_POSTGRESDB_HOST=your-neon-host.neon.tech
DB_POSTGRESDB_USER=your-username
DB_POSTGRESDB_PASSWORD=your-password
DB_POSTGRESDB_DATABASE=neondb
DB_POSTGRESDB_PORT=5432
DB_POSTGRESDB_SSL=true

# n8n Security (generate with: openssl rand -hex 32)
N8N_ENCRYPTION_KEY=your-64-char-hex-string
N8N_USER_MANAGEMENT_JWT_SECRET=your-64-char-hex-string

# n8n Configuration
N8N_DIAGNOSTICS_ENABLED=false
N8N_PERSONALIZATION_ENABLED=false

# After getting Railway URL, add these:
WEBHOOK_URL=https://your-app.up.railway.app
N8N_HOST=your-app.up.railway.app
N8N_PROTOCOL=https
N8N_PORT=5678
```

## Generate Secrets Quickly

Run this command to generate the required secrets:

```bash
./generate-secrets.sh
```

Or manually:

```bash
# Encryption Key
openssl rand -hex 32

# JWT Secret
openssl rand -hex 32
```

## Common Issues

### ❌ "Connection refused" or "Could not connect to database"

**Solutions:**
1. Check that your Neon database is active (free tier may pause after inactivity)
2. Verify all connection details are correct
3. Ensure `DB_POSTGRESDB_SSL=true` is set

### ❌ "SSL connection required"

**Solution:**
- Add `DB_POSTGRESDB_SSL=true` to Railway environment variables

### ❌ "Database does not exist"

**Solution:**
- Verify the database name in your Neon console
- Default is usually `neondb`

### ❌ "Authentication failed"

**Solution:**
- Double-check your username and password
- Make sure there are no extra spaces when copying
- Password may contain special characters - Railway handles them correctly

## Testing Your Connection

Once deployed, check Railway logs for:

```
✅ "Connected to database successfully"
✅ "Editor is now accessible via: https://your-app.up.railway.app"
```

If you see errors, check the troubleshooting section in `RAILWAY_SETUP.md`

## Neon DB Features

- **Autoscaling**: Your database scales automatically
- **Branching**: Create database branches for testing
- **Auto-pause**: Free tier pauses after 5 minutes of inactivity
- **Connection Pooling**: Built-in for better performance

## Need Help?

- 📖 Full guide: See `RAILWAY_SETUP.md`
- 💬 [Neon Discord](https://discord.gg/neon)
- 💬 [Railway Discord](https://discord.gg/railway)
- 💬 [n8n Community](https://community.n8n.io/)

