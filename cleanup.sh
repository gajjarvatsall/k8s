#!/bin/bash

# Cleanup Script for Mac/Linux
# This script removes all Kubernetes resources and optionally deletes Minikube

echo "🧹 Cleaning up Kubernetes resources..."

# Delete all Kubernetes resources
kubectl delete -f k8s/ 2>/dev/null || echo "No resources to delete"

echo ""
echo "✅ Kubernetes resources cleaned up!"
echo ""
echo "Do you want to delete the Minikube cluster? (y/n)"
read -r response

if [[ "$response" =~ ^([yY][eE][sS]|[yY])$ ]]; then
    echo "🗑️  Deleting Minikube cluster..."
    minikube delete
    echo "✅ Minikube cluster deleted!"
else
    echo "⏸️  Stopping Minikube cluster..."
    minikube stop
    echo "✅ Minikube cluster stopped (can be restarted with 'minikube start')"
fi
