# Lab 5: การติดตั้ง WordPress

วัตถุประสงค์

- เข้าใจการเชื่อมต่อแอปพลิเคชันกับฐานข้อมูลผ่าน Service
- เข้าใจการใช้งาน PVC สำหรับเก็บข้อมูลเว็บไซต์

คำสั่ง

```bash
kubectl apply -f wordpress/31-wordpress-secret.yaml
kubectl apply -f wordpress/32-wordpress-pvc.yaml
kubectl apply -f wordpress/33-wordpress-deployment.yaml
kubectl apply -f wordpress/34-wordpress-service.yaml
kubectl get all -n test123
```
