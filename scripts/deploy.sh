#!/usr/bin/env bash
set -e

echo "[INFO] Create namespace"
kubectl apply -f 00-namespace.yaml

echo "[INFO] Deploy MariaDB"
kubectl apply -f mariadb/01-mariadb-secret.yaml
kubectl apply -f mariadb/02-mariadb-pvc.yaml
kubectl apply -f mariadb/03-mariadb-initdb-configmap.yaml
kubectl apply -f mariadb/04-mariadb-deployment.yaml
kubectl apply -f mariadb/05-mariadb-service.yaml

echo "[INFO] Deploy MySQL"
kubectl apply -f mysql/11-mysql-secret.yaml
kubectl apply -f mysql/12-mysql-pvc.yaml
kubectl apply -f mysql/13-mysql-deployment.yaml
kubectl apply -f mysql/14-mysql-service.yaml

echo "[INFO] Deploy phpMyAdmin"
kubectl apply -f phpmyadmin/21-phpmyadmin-deployment.yaml
kubectl apply -f phpmyadmin/22-phpmyadmin-service.yaml

echo "[INFO] Deploy WordPress"
kubectl apply -f wordpress/31-wordpress-secret.yaml
kubectl apply -f wordpress/32-wordpress-pvc.yaml
kubectl apply -f wordpress/33-wordpress-deployment.yaml
kubectl apply -f wordpress/34-wordpress-service.yaml

echo "[INFO] Done"
kubectl get all -n test123
