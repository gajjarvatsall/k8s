#!/bin/bash

# Minikube Setup and Deploy Script for Mac/Linux
# This script sets up Minikube and deploys the microservices

echo "🚀 Starting Minikube Setup..."

# Check if Minikube is installed
if ! command -v minikube &> /dev/null; then
    echo "❌ Minikube is not installed. Please install it first."
    echo "   Mac: brew install minikube"
    echo "   Visit: https://minikube.sigs.k8s.io/docs/start/"
    exit 1
fi

# Check if kubectl is installed
if ! command -v kubectl &> /dev/null; then
    echo "❌ kubectl is not installed. Please install it first."
    echo "   Mac: brew install kubectl"
    exit 1
fi

# Start Minikube
echo "📦 Starting Minikube..."
minikube start --driver=docker

# Configure Docker to use Minikube's Docker daemon
echo "🔧 Configuring Docker environment..."
eval $(minikube docker-env)

# Build Docker images inside Minikube
echo "🏗️  Building Docker images..."
docker build -t user-service:latest ./user-service
docker build -t product-service:latest ./product-service
docker build -t nginx-gateway:latest ./nginx

# Deploy to Kubernetes
echo "☸️  Deploying to Kubernetes..."
kubectl apply -f k8s/user-service.yaml
kubectl apply -f k8s/product-service.yaml
kubectl apply -f k8s/nginx-gateway.yaml

# Wait for deployments to be ready
echo "⏳ Waiting for deployments to be ready..."
kubectl wait --for=condition=available --timeout=120s deployment/user-service
kubectl wait --for=condition=available --timeout=120s deployment/product-service
kubectl wait --for=condition=available --timeout=120s deployment/nginx-gateway

# Get the Minikube IP and service URL
echo ""
echo "✅ Deployment complete!"
echo ""
echo "📍 Access your application:"
echo "   URL: http://$(minikube ip):30080"
echo ""
echo "🔍 Useful commands:"
echo "   View pods: kubectl get pods"
echo "   View services: kubectl get services"
echo "   View logs: kubectl logs -f deployment/[service-name]"
echo "   Minikube dashboard: minikube dashboard"
echo "   Stop Minikube: minikube stop"
echo "   Delete cluster: minikube delete"
