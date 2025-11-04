# 🚀 Kubernetes Quick Start (5 Minutes!)

## Super Simple Setup

### 1️⃣ Install Required Tools

**Mac:**

```bash
brew install minikube kubectl
```

**Windows (with Chocolatey):**

```cmd
choco install minikube kubernetes-cli
```

Or download from:

- Minikube: https://minikube.sigs.k8s.io/docs/start/
- kubectl: https://kubernetes.io/docs/tasks/tools/

Also install **Docker Desktop** from https://www.docker.com/products/docker-desktop

---

### 2️⃣ Deploy Everything (One Command!)

**Mac/Linux:**

```bash
./deploy.sh
```

**Windows:**

```cmd
deploy.bat
```

That's it! 🎉

---

### 3️⃣ Access Your App

The script will show you the URL. It will look like:

```
http://192.168.49.2:30080
```

Test it:

```bash
# Replace with your URL
curl http://YOUR-URL/api/users
curl http://YOUR-URL/api/products
```

---

## What the Script Does

1. Starts Minikube
2. Builds Docker images
3. Deploys to Kubernetes
4. Shows you the URL

---

## Useful Commands

```bash
# View everything
kubectl get all

# View logs
kubectl logs -f deployment/user-service

# Open dashboard
minikube dashboard

# Stop (keeps cluster)
minikube stop

# Delete everything
./cleanup.sh    # Mac/Linux
cleanup.bat     # Windows
```

---

## Troubleshooting

**Can't connect?**

```bash
# Get the URL again
minikube service nginx-gateway --url
```

**Pods not starting?**

```bash
# Check what's wrong
kubectl get pods
kubectl describe pod <pod-name>
```

**Want to start fresh?**

```bash
minikube delete
./deploy.sh
```

---

For more details, see [KUBERNETES.md](KUBERNETES.md)
