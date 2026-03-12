# ลำดับการติดตั้ง

ลำดับการติดตั้งที่เหมาะสมสำหรับการอบรมมีดังนี้

1. สร้าง Namespace
2. ติดตั้ง MariaDB
3. ติดตั้ง MySQL
4. ติดตั้ง phpMyAdmin
5. ติดตั้ง WordPress
6. ตรวจสอบ Pod, PVC, Service และ Logs

## คำสั่งแบบเต็ม

```bash
kubectl apply -f 00-namespace.yaml

kubectl apply -f mariadb/01-mariadb-secret.yaml
kubectl apply -f mariadb/02-mariadb-pvc.yaml
kubectl apply -f mariadb/03-mariadb-initdb-configmap.yaml
kubectl apply -f mariadb/04-mariadb-deployment.yaml
kubectl apply -f mariadb/05-mariadb-service.yaml

kubectl apply -f mysql/11-mysql-secret.yaml
kubectl apply -f mysql/12-mysql-pvc.yaml
kubectl apply -f mysql/13-mysql-deployment.yaml
kubectl apply -f mysql/14-mysql-service.yaml

kubectl apply -f phpmyadmin/21-phpmyadmin-deployment.yaml
kubectl apply -f phpmyadmin/22-phpmyadmin-service.yaml

kubectl apply -f wordpress/31-wordpress-secret.yaml
kubectl apply -f wordpress/32-wordpress-pvc.yaml
kubectl apply -f wordpress/33-wordpress-deployment.yaml
kubectl apply -f wordpress/34-wordpress-service.yaml
```
