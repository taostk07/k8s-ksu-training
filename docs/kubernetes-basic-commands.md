# คำสั่ง Kubernetes พื้นฐาน

## 1. ตรวจสอบ Cluster

```bash
kubectl version
kubectl get nodes
kubectl get storageclass
```

## 2. สร้างทรัพยากรจากไฟล์ YAML

```bash
kubectl apply -f filename.yaml
```

## 3. ตรวจสอบทรัพยากร

```bash
kubectl get pods -n test123
kubectl get svc -n test123
kubectl get pvc -n test123
kubectl get secrets -n test123
```

## 4. ดูรายละเอียดเพิ่มเติม

```bash
kubectl describe pod <pod-name> -n test123
kubectl describe pvc <pvc-name> -n test123
```

## 5. ดู log

```bash
kubectl logs -n test123 deploy/mariadb
kubectl logs -n test123 deploy/wordpress
```

## 6. เข้าไปภายใน container

```bash
kubectl exec -it -n test123 deploy/mariadb -- bash
kubectl exec -it -n test123 deploy/wordpress -- bash
```

## 7. ลบทรัพยากร

```bash
kubectl delete -f filename.yaml
kubectl delete namespace test123
```
