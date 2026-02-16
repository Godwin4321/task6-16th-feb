#!/bin/bash

# Update packages
apt update -y

# Install Docker & AWS CLI
apt install -y docker.io awscli

# Start Docker
systemctl start docker
systemctl enable docker

# Add ubuntu to docker group
usermod -aG docker ubuntu

# Login to ECR
aws ecr get-login-password --region us-east-1 \
| docker login \
--username AWS \
--password-stdin 775112909184.dkr.ecr.us-east-1.amazonaws.com

# Pull image
docker pull 775112909184.dkr.ecr.us-east-1.amazonaws.com/strapi-prod:latest

# Run container
docker run -d -p 1337:1337 \
  -e NODE_ENV=production \
  -e ADMIN_JWT_SECRET=test1 \
  -e API_TOKEN_SALT=test2 \
  -e APP_KEYS=test3,test4,test5,test6 \
  -e JWT_SECRET=test7 \
  775112909184.dkr.ecr.us-east-1.amazonaws.com/strapi-prod:latest
