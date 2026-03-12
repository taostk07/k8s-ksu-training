# Architecture Overview

ระบบตัวอย่างในคู่มือนี้ทำงานตามลำดับดังนี้

1. ผู้ใช้งานเข้าถึง WordPress ผ่าน NodePort
2. WordPress เชื่อมต่อไปยัง MariaDB ผ่าน Service ภายใน Cluster
3. ข้อมูลของ MariaDB เก็บบน `rook-ceph-block`
4. ข้อมูลของ WordPress เก็บบน `rook-cephfs`
5. phpMyAdmin ใช้สำหรับบริหารจัดการฐานข้อมูลผ่าน Web Browser

## Deployment Flow

```text
Namespace (test123)
   ├── MariaDB  ──> rook-ceph-block
   ├── MySQL    ──> rook-ceph-block
   ├── phpMyAdmin
   └── WordPress ──> rook-cephfs
           │
           └── MariaDB Service
```
