#!/bin/bash

set -e

APP_NAME="node-ci-cd-demo"
AWS_REGION="ap-south-1"
ECR_REPO="node-ci-cd-demo"
AWS_ACCOUNT_ID="123456789012"   # CHANGE THIS
IMAGE_TAG="latest"

ECR_URI="$AWS_ACCOUNT_ID.dkr.ecr.$AWS_REGION.amazonaws.com/$ECR_REPO"

echo "Logging into ECR..."
aws ecr get-login-password --region $AWS_REGION \
| docker login --username AWS --password-stdin $ECR_URI

echo "Pulling latest image..."
docker pull $ECR_URI:$IMAGE_TAG

echo "Stopping existing container (if any)..."
docker stop $APP_NAME || true
docker rm $APP_NAME || true

echo "Starting new container..."
docker run -d \
  --name $APP_NAME \
  -p 3000:3000 \
  --restart unless-stopped \
  $ECR_URI:$IMAGE_TAG

echo "Deployment complete!"
