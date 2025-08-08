#!/bin/bash

# Accept backend private IP from terraform
BACKEND_IP=$1

# Update and install dependencies
sudo apt update
sudo apt install -y docker.io git

# Pull Docker image from DockerHub
sudo docker pull sunny2147/frontend-image

# Run container with backend IP as env variable
sudo docker run -d \
  -p 80:80 \
  -e BACKEND_URL="http://$BACKEND_IP:5000/submit" \
  sunny2147/frontend-image

