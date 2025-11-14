#!/bin/bash

# Script to generate secrets for n8n Railway deployment

echo "🔐 Generating secrets for n8n Railway deployment..."
echo ""

echo "N8N_ENCRYPTION_KEY:"
openssl rand -hex 32
echo ""

echo "N8N_USER_MANAGEMENT_JWT_SECRET:"
openssl rand -hex 32
echo ""

echo "✅ Copy these values to your Railway environment variables!"
echo ""
echo "📖 See RAILWAY_SETUP.md for complete deployment instructions"

