#!/bin/bash

set -e

echo "=== Применение RBAC конфигурации ==="
echo
kubectl apply -f role-developer.yaml
kubectl apply -f role-viewer.yaml
kubectl apply -f rolebinding.yaml

echo "Кластерные привязки:"
kubectl get clusterrolebindings admin-user-binding

echo "Роли в namespace default:"
kubectl get roles -n default

echo "Привязки в namespace default:"
kubectl get rolebindings -n default
