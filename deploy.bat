@echo off
REM Minikube Setup and Deploy Script for Windows
REM This script sets up Minikube and deploys the microservices

echo Starting Minikube Setup...

REM Check if Minikube is installed
where minikube >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo Minikube is not installed. Please install it first.
    echo Visit: https://minikube.sigs.k8s.io/docs/start/
    exit /b 1
)

REM Check if kubectl is installed
where kubectl >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo kubectl is not installed. Please install it first.
    echo Visit: https://kubernetes.io/docs/tasks/tools/install-kubectl-windows/
    exit /b 1
)

REM Start Minikube
echo Starting Minikube...
minikube start --driver=docker

REM Configure Docker to use Minikube's Docker daemon
echo Configuring Docker environment...
@FOR /f "tokens=*" %%i IN ('minikube -p minikube docker-env --shell cmd') DO @%%i

REM Build Docker images inside Minikube
echo Building Docker images...
docker build -t user-service:latest ./user-service
docker build -t product-service:latest ./product-service
docker build -t nginx-gateway:latest ./nginx

REM Deploy to Kubernetes
echo Deploying to Kubernetes...
kubectl apply -f k8s/user-service.yaml
kubectl apply -f k8s/product-service.yaml
kubectl apply -f k8s/nginx-gateway.yaml

REM Wait for deployments to be ready
echo Waiting for deployments to be ready...
kubectl wait --for=condition=available --timeout=120s deployment/user-service
kubectl wait --for=condition=available --timeout=120s deployment/product-service
kubectl wait --for=condition=available --timeout=120s deployment/nginx-gateway

REM Get the Minikube IP and service URL
echo.
echo Deployment complete!
echo.
echo Access your application:
minikube service nginx-gateway --url
echo.
echo Useful commands:
echo   View pods: kubectl get pods
echo   View services: kubectl get services
echo   View logs: kubectl logs -f deployment/[service-name]
echo   Minikube dashboard: minikube dashboard
echo   Stop Minikube: minikube stop
echo   Delete cluster: minikube delete
