#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"

minikube status >/dev/null 2>&1 || minikube start --driver=docker --cpus=2 --memory=3000

docker build -f Dockerfile.train -t model-train:default .
docker build -f Dockerfile.server -t model-server:default .

# Un Job no se puede repetir: se borra y se vuelve a crear
kubectl delete job model-train --ignore-not-found

for img in model-train model-server; do
  docker save -o /tmp/$img.tar $img:default
  minikube image load /tmp/$img.tar
done

kubectl apply -f k8s.yaml
kubectl wait --for=condition=complete job/model-train --timeout=300s
kubectl rollout status deployment/model-server --timeout=300s
