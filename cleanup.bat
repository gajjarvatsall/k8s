@echo off
REM Cleanup Script for Windows
REM This script removes all Kubernetes resources and optionally deletes Minikube

echo Cleaning up Kubernetes resources...

REM Delete all Kubernetes resources
kubectl delete -f k8s/ 2>nul

echo.
echo Kubernetes resources cleaned up!
echo.
echo Do you want to delete the Minikube cluster? (y/n)
set /p response=

if /i "%response%"=="y" (
    echo Deleting Minikube cluster...
    minikube delete
    echo Minikube cluster deleted!
) else (
    echo Stopping Minikube cluster...
    minikube stop
    echo Minikube cluster stopped (can be restarted with 'minikube start'^)
)
