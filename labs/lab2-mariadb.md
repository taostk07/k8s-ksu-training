# Lab 2: การติดตั้ง MariaDB

วัตถุประสงค์

- เข้าใจ Secret, PVC, ConfigMap, Deployment และ Service
- สามารถตรวจสอบการทำงานของ MariaDB ได้

คำสั่ง

```bash
kubectl apply -f mariadb/01-mariadb-secret.yaml
kubectl apply -f mariadb/02-mariadb-pvc.yaml
kubectl apply -f mariadb/03-mariadb-initdb-configmap.yaml
kubectl apply -f mariadb/04-mariadb-deployment.yaml
kubectl apply -f mariadb/05-mariadb-service.yaml
kubectl get all -n test123
```
