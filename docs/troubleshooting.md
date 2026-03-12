# แนวทางการตรวจสอบปัญหาเบื้องต้น

## 1. Pod ไม่ขึ้นสถานะ Running

ตรวจสอบ

```bash
kubectl get pods -n test123
kubectl describe pod <pod-name> -n test123
kubectl logs <pod-name> -n test123
```

## 2. PVC ไม่ถูกผูกใช้งาน (Pending)

ตรวจสอบว่า StorageClass มีอยู่จริง

```bash
kubectl get storageclass
kubectl get pvc -n test123
kubectl describe pvc <pvc-name> -n test123
```

## 3. เข้าใช้งาน NodePort ไม่ได้

ตรวจสอบ Service และ Firewall

```bash
kubectl get svc -n test123
kubectl describe svc wordpress -n test123
kubectl describe svc phpmyadmin -n test123
```

## 4. WordPress เชื่อมต่อฐานข้อมูลไม่ได้

ตรวจสอบว่า MariaDB ทำงานแล้ว และชื่อ Service ถูกต้อง

```bash
kubectl get pods -n test123
kubectl get svc -n test123
kubectl logs -n test123 deploy/wordpress
kubectl logs -n test123 deploy/mariadb
```

## 5. คำสั่ง exec เข้า container ไม่ได้

บาง image ไม่มี `bash` ให้ลองใช้ `sh`

```bash
kubectl exec -it -n test123 deploy/wordpress -- sh
```
