kubectl apply -f k8s/00-namespace.yaml
kubectl apply -f k8s/01-configmap.yaml
kubectl get secret db -n bookstore 2>$null
if ($LASTEXITCODE) {
 (Get-Content k8s/02-secret.yaml -Raw).Replace('REPLACE_BEFORE_APPLY',[guid]::NewGuid().ToString('N')) | kubectl create -f -
}
kubectl apply -f k8s/03-database-pvc.yaml
kubectl apply -f k8s/04-database.yaml
kubectl rollout status -n bookstore deploy/postgres --timeout=90s
