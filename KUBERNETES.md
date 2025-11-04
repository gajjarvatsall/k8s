# Kubernetes Deployment with Minikube 🚀

This guide will help you deploy the microservices application to Kubernetes using Minikube on both **Windows** and **Mac**.

## Prerequisites

### For Mac:

```bash
# Install Homebrew (if not already installed)
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Install Minikube
brew install minikube

# Install kubectl
brew install kubectl

# Install Docker Desktop (if not already installed)
# Download from: https://www.docker.com/products/docker-desktop
```

### For Windows:

1. **Install Docker Desktop**

   - Download from: https://www.docker.com/products/docker-desktop
   - Enable WSL 2 backend (recommended)

2. **Install Minikube**

   - Download from: https://minikube.sigs.k8s.io/docs/start/
   - Or use Chocolatey: `choco install minikube`

3. **Install kubectl**
   - Download from: https://kubernetes.io/docs/tasks/tools/install-kubectl-windows/
   - Or use Chocolatey: `choco install kubernetes-cli`

## Quick Start 🎯

### On Mac/Linux:

```bash
# Make the script executable
chmod +x deploy.sh

# Run the deployment script
./deploy.sh
```

### On Windows:

```cmd
# Run the deployment script
deploy.bat
```

That's it! The script will:

1. ✅ Start Minikube
2. ✅ Build all Docker images
3. ✅ Deploy all services to Kubernetes
4. ✅ Show you the access URL

## Access Your Application 🌐

After deployment, access your application:

### Mac/Linux:

```bash
# Get the URL
echo "http://$(minikube ip):30080"

# Or use minikube service command
minikube service nginx-gateway --url
```

### Windows:

```cmd
# Get the URL
minikube service nginx-gateway --url
```

### Test the API:

```bash
# Get all users
curl http://<MINIKUBE-IP>:30080/api/users

# Get all products
curl http://<MINIKUBE-IP>:30080/api/products

# Create a user
curl -X POST http://<MINIKUBE-IP>:30080/api/users \
  -H "Content-Type: application/json" \
  -d '{"name":"John Doe","email":"john@example.com"}'
```

## Manual Deployment (Step by Step) 📋

If you prefer to run commands manually:

### 1. Start Minikube

```bash
minikube start --driver=docker
```

### 2. Configure Docker Environment

```bash
# Mac/Linux
eval $(minikube docker-env)

# Windows (PowerShell)
& minikube -p minikube docker-env --shell powershell | Invoke-Expression

# Windows (CMD)
@FOR /f "tokens=*" %i IN ('minikube -p minikube docker-env --shell cmd') DO @%i
```

### 3. Build Docker Images

```bash
docker build -t user-service:latest ./user-service
docker build -t product-service:latest ./product-service
docker build -t nginx-gateway:latest ./nginx
```

### 4. Deploy to Kubernetes

```bash
kubectl apply -f k8s/user-service.yaml
kubectl apply -f k8s/product-service.yaml
kubectl apply -f k8s/nginx-gateway.yaml
```

### 5. Verify Deployment

```bash
# Check pods
kubectl get pods

# Check services
kubectl get services

# Check deployments
kubectl get deployments
```

## Useful Commands 🛠️

```bash
# View pod logs
kubectl logs -f deployment/user-service
kubectl logs -f deployment/product-service
kubectl logs -f deployment/nginx-gateway

# View all resources
kubectl get all

# Open Kubernetes Dashboard
minikube dashboard

# Get service URL
minikube service nginx-gateway --url

# SSH into Minikube
minikube ssh

# Check Minikube status
minikube status

# Stop Minikube (preserves cluster)
minikube stop

# Delete Minikube cluster
minikube delete

# Restart deployment
kubectl rollout restart deployment/user-service
kubectl rollout restart deployment/product-service
kubectl rollout restart deployment/nginx-gateway
```

## Troubleshooting 🔧

### Pods not starting?

```bash
# Check pod details
kubectl describe pod <pod-name>

# Check pod logs
kubectl logs <pod-name>
```

### Image pull errors?

Make sure you're using Minikube's Docker daemon:

```bash
# Mac/Linux
eval $(minikube docker-env)

# Then rebuild images
docker build -t user-service:latest ./user-service
docker build -t product-service:latest ./product-service
docker build -t nginx-gateway:latest ./nginx
```

### Can't access the application?

```bash
# Get Minikube IP
minikube ip

# Get service URL
minikube service nginx-gateway --url

# Check if services are running
kubectl get services
```

### Need to clean up and start fresh?

```bash
# Delete everything
kubectl delete -f k8s/

# Or delete the entire cluster
minikube delete

# Start over
minikube start
```

## Architecture 🏗️

```
┌─────────────────────────────────────────────┐
│           Minikube Cluster                  │
│                                             │
│  ┌──────────────────────────────────────┐  │
│  │  NGINX Gateway (NodePort 30080)     │  │
│  │  - Routes traffic to services       │  │
│  └───────────┬─────────────┬────────────┘  │
│              │             │                │
│  ┌───────────▼──────┐  ┌──▼──────────────┐ │
│  │  User Service    │  │ Product Service │ │
│  │  (Port 3001)     │  │ (Port 3002)     │ │
│  └──────────────────┘  └─────────────────┘ │
│                                             │
└─────────────────────────────────────────────┘
```

## What's Inside? 📦

- **k8s/user-service.yaml** - User service deployment & service
- **k8s/product-service.yaml** - Product service deployment & service
- **k8s/nginx-gateway.yaml** - NGINX gateway deployment & service (NodePort)
- **deploy.sh** - Automated deployment script for Mac/Linux
- **deploy.bat** - Automated deployment script for Windows

## Scaling 📈

```bash
# Scale user service to 3 replicas
kubectl scale deployment user-service --replicas=3

# Scale product service to 2 replicas
kubectl scale deployment product-service --replicas=2

# View replicas
kubectl get deployments
```

## Next Steps 🎓

- Add persistent storage with PersistentVolumes
- Implement ConfigMaps for configuration
- Add Secrets for sensitive data
- Set up Ingress for better routing
- Add resource limits and requests
- Implement health checks and readiness probes
- Add Horizontal Pod Autoscaler (HPA)

---

**Enjoy your Kubernetes journey! 🎉**
