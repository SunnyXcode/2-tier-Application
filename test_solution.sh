#!/bin/bash
cd terra-infra
FRONTEND_IP=$(terraform output -raw frontend_public_ip)

echo "⏳ Waiting 10 seconds for services to be up..."
sleep 10

echo "🧪 Testing frontend at http://$FRONTEND_IP ..."

curl -i http://$FRONTEND_IP

echo "✅ Test completed. If you see a valid HTTP response, setup is working!"

