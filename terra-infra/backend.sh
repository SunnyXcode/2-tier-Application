#!/bin/bash

# Update and install dependencies
sudo apt update
sudo apt install -y docker.io git

# Pull Docker image from DockerHub
sudo docker pull sunny2147/backend-image

# Run backend container
sudo docker run -d -p 5000:5000 sunny2147/backend-image

