#!/bin/bash
set -e

echo "[1/4] Creating k3d cluster..."
k3d cluster create iot-cluster -p "8080:80@loadbalancer" -p "8888:8888@loadbalancer"

echo "[2/4] Creating namespaces (argocd & dev)..."

kubectl create namespace argocd
kubectl create namespace dev

echo "[3/4] Installing Argo CD into 'argocd' namespace..."
kubectl apply -n argocd --server-side --force-conflicts -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml

echo "Waiting for Argo CD server to be ready..."
kubectl wait --for=condition=available --timeout=600s deployment/argocd-server -n argocd

echo "[4/4] Applying Argo CD Application manifest..."
kubectl apply -f confs/application.yaml



echo "=========================================="
echo "Argo CD Initial Admin Password:"
kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d; echo
echo "=========================================="
echo "Run this to access Argo CD UI on https://localhost:8080:"
echo "kubectl port-forward svc/argocd-server -n argocd 8080:443"
