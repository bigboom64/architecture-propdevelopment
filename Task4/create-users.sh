#!/bin/bash

set -e

echo "=== Создание пользователей Kubernetes ==="
echo

echo "Создание пользователя: admin-user"
openssl genrsa -out admin-user.key 2048
openssl req -new -key admin-user.key -out admin-user.csr -subj "/CN=admin-user/O=system:masters"
openssl x509 -req -in admin-user.csr -CA ~/.minikube/ca.crt -CAkey ~/.minikube/ca.key -CAcreateserial -out admin-user.crt -days 365
kubectl config set-credentials admin-user --client-certificate=admin-user.crt --client-key=admin-user.key
kubectl config set-context admin-user-context --cluster=minikube --user=admin-user
echo "admin-user создан"
echo

echo "Создание пользователя: dev-user"
openssl genrsa -out dev-user.key 2048
openssl req -new -key dev-user.key -out dev-user.csr -subj "/CN=dev-user/O=developers"
openssl x509 -req -in dev-user.csr -CA ~/.minikube/ca.crt -CAkey ~/.minikube/ca.key -CAcreateserial -out dev-user.crt -days 365
kubectl config set-credentials dev-user --client-certificate=dev-user.crt --client-key=dev-user.key
kubectl config set-context dev-user-context --cluster=minikube --user=dev-user
echo "dev-user создан"
echo

echo "Создание пользователя: view-user"
openssl genrsa -out view-user.key 2048
openssl req -new -key view-user.key -out view-user.csr -subj "/CN=view-user/O=viewers"
openssl x509 -req -in view-user.csr -CA ~/.minikube/ca.crt -CAkey ~/.minikube/ca.key -CAcreateserial -out view-user.crt -days 365
kubectl config set-credentials view-user --client-certificate=view-user.crt --client-key=view-user.key
kubectl config set-context view-user-context --cluster=minikube --user=view-user
echo "view-user создан"
echo "end."