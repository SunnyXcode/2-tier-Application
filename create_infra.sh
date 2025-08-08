#!/bin/bash

set -e


echo "🔧 Initializing Terraform..."
cd terra-infra
terraform init

echo "🚀 Applying Terraform plan..."
terraform apply -auto-approve

echo "✅ Infrastructure created."

# Capture outputs
FRONTEND_IP=$(terraform output -raw frontend_public_ip)
BACKEND_IP=$(terraform output -raw backend_private_ip)

echo "🌐 Frontend Public IP: $FRONTEND_IP"
echo "🔒 Backend Private IP: $BACKEND_IP"

