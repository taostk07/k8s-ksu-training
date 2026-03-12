#!/usr/bin/env bash
set -e

echo "[INFO] Delete namespace test123"
kubectl delete namespace test123 --ignore-not-found
