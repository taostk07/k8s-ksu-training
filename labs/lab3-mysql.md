# Lab 3: การติดตั้ง MySQL

วัตถุประสงค์

- เปรียบเทียบแนวทางการติดตั้ง MySQL กับ MariaDB
- ฝึกการใช้งาน Deployment และ PVC สำหรับฐานข้อมูล

คำสั่ง

```bash
kubectl apply -f mysql/11-mysql-secret.yaml
kubectl apply -f mysql/12-mysql-pvc.yaml
kubectl apply -f mysql/13-mysql-deployment.yaml
kubectl apply -f mysql/14-mysql-service.yaml
kubectl get all -n test123
```
