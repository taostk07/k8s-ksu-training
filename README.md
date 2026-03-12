# Kubernetes Manual Deployment Training Repository

คู่มือและชุดไฟล์สำหรับการอบรมการติดตั้งแอปพลิเคชันบน Kubernetes แบบ Manual Deployment โดยไม่ใช้ Helm

## ขอบเขตของคู่มือนี้

เอกสารและตัวอย่างใน repository นี้จัดทำขึ้นเพื่อใช้ในการฝึกอบรมสำหรับผู้เริ่มต้น โดยมุ่งเน้นให้ผู้เข้าอบรมเข้าใจองค์ประกอบหลักของ Kubernetes ผ่านการลงมือปฏิบัติจริง ได้แก่

- Namespace
- Secret
- PersistentVolumeClaim (PVC)
- ConfigMap
- Deployment
- Service
- การตรวจสอบสถานะด้วย `kubectl`

ระบบตัวอย่างที่ใช้ในการอบรมมีดังนี้

- MariaDB Standalone
- MySQL Standalone
- phpMyAdmin
- WordPress ที่เชื่อมต่อกับ MariaDB

> หมายเหตุ: เวอร์ชันนี้ตัดส่วนของ Moodle ออกทั้งหมดตามวัตถุประสงค์ของการอบรม

---

## ข้อมูลสภาพแวดล้อมที่ใช้ในตัวอย่าง

- Kubernetes Version: `v1.33.7`
- Namespace: `test123`
- StorageClass สำหรับฐานข้อมูล: `rook-ceph-block`
- StorageClass สำหรับ WordPress: `rook-cephfs`

---

## โครงสร้างโครงการ

```text
k8s-ksu-training/
├── README.md
├── LICENSE
├── .gitignore
├── 00-namespace.yaml
├── architecture/
│   ├── kubernetes-training-architecture.svg
│   └── architecture.md
├── docs/
│   ├── kubernetes-basic-commands.md
│   ├── deployment-order.md
│   └── troubleshooting.md
├── labs/
│   ├── lab1-namespace.md
│   ├── lab2-mariadb.md
│   ├── lab3-mysql.md
│   ├── lab4-phpmyadmin.md
│   └── lab5-wordpress.md
├── scripts/
│   ├── deploy.sh
│   └── cleanup.sh
├── mariadb/
│   ├── 01-mariadb-secret.yaml
│   ├── 02-mariadb-pvc.yaml
│   ├── 03-mariadb-initdb-configmap.yaml
│   ├── 04-mariadb-deployment.yaml
│   └── 05-mariadb-service.yaml
├── mysql/
│   ├── 11-mysql-secret.yaml
│   ├── 12-mysql-pvc.yaml
│   ├── 13-mysql-deployment.yaml
│   └── 14-mysql-service.yaml
├── phpmyadmin/
│   ├── 21-phpmyadmin-deployment.yaml
│   └── 22-phpmyadmin-service.yaml
└── wordpress/
    ├── 31-wordpress-secret.yaml
    ├── 32-wordpress-pvc.yaml
    ├── 33-wordpress-deployment.yaml
    └── 34-wordpress-service.yaml
```

---

## ขั้นตอนเตรียมความพร้อม

ตรวจสอบว่า Kubernetes Cluster พร้อมใช้งาน

```bash
kubectl version
kubectl get nodes
kubectl get storageclass
```

ต้องมี StorageClass อย่างน้อยดังนี้

```text
rook-ceph-block
rook-cephfs
```

---

## ลำดับการติดตั้งที่แนะนำ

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

หรือใช้สคริปต์

```bash
chmod +x scripts/deploy.sh scripts/cleanup.sh
./scripts/deploy.sh
```

---

## คำสั่งตรวจสอบระบบ

```bash
kubectl get all -n test123
kubectl get pvc -n test123
kubectl get secrets -n test123
kubectl get configmap -n test123
```

ดู log

```bash
kubectl logs -n test123 deploy/mariadb
kubectl logs -n test123 deploy/mysql
kubectl logs -n test123 deploy/phpmyadmin
kubectl logs -n test123 deploy/wordpress
```

เข้าไปภายใน container

```bash
kubectl exec -it -n test123 deploy/mariadb -- bash
kubectl exec -it -n test123 deploy/mysql -- bash
kubectl exec -it -n test123 deploy/wordpress -- bash
```

หาก image ไม่มี `bash` ให้ใช้ `sh`

---

## การเข้าใช้งานระบบ

- phpMyAdmin: `http://<NodeIP>:30080`
- WordPress: `http://<NodeIP>:30081`

ตัวอย่างการเข้าสู่ระบบ phpMyAdmin

- Username: `root`
- Password: `Admin@1234`

---

## การลบทรัพยากรทั้งหมด

```bash
./scripts/cleanup.sh
```

หรือ

```bash
kubectl delete namespace test123
```

---

## หมายเหตุสำหรับการใช้งานจริง

ชุดไฟล์นี้เหมาะสำหรับการฝึกอบรมและการเรียนรู้พื้นฐาน หากต้องการนำไปใช้ในระบบงานจริง ควรพิจารณาปรับปรุงเพิ่มเติมในประเด็นต่อไปนี้

- Ingress และ TLS/HTTPS
- Backup และ Restore
- Monitoring และ Alerting
- Resource Requests/Limits ให้เหมาะสมกับภาระงาน
- Secret Management ที่ปลอดภัยยิ่งขึ้น
- การใช้ StatefulSet สำหรับฐานข้อมูลในระบบ Production
- การออกแบบ High Availability

---

## เอกสารประกอบเพิ่มเติม

- [Architecture](architecture/architecture.md)
- [คำสั่ง Kubernetes พื้นฐาน](docs/kubernetes-basic-commands.md)
- [ลำดับการติดตั้ง](docs/deployment-order.md)
- [การแก้ไขปัญหาเบื้องต้น](docs/troubleshooting.md)
- [ชุดแบบฝึกปฏิบัติ](labs/)
