# Lab 4: การติดตั้ง phpMyAdmin

วัตถุประสงค์

- เข้าใจการใช้งาน Web UI สำหรับบริหารฐานข้อมูล
- ฝึกการเปิดใช้งานผ่าน NodePort

คำสั่ง

```bash
kubectl apply -f phpmyadmin/21-phpmyadmin-deployment.yaml
kubectl apply -f phpmyadmin/22-phpmyadmin-service.yaml
kubectl get svc -n test123
```
