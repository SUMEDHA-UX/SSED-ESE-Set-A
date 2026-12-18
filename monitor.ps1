kubectl get secret grafana -n bookstore 2>$null
if ($LASTEXITCODE) { kubectl create secret generic grafana -n bookstore --from-literal=password=$([guid]::NewGuid().ToString('N')) }
$ip=kubectl get node -o jsonpath='{.items[0].status.addresses[0].address}'
(Get-Content prometheus/prometheus.yml -Raw).Replace('172.19.0.3',$ip) | Set-Content "$env:TEMP/seta-prom.yml"
kubectl create configmap prom -n bookstore --from-file="prometheus.yml=$env:TEMP/seta-prom.yml" --dry-run=client -o yaml | kubectl apply -f -
kubectl create configmap boards -n bookstore --from-file=prometheus/source.yaml --from-file=prometheus/provider.yaml --from-file=prometheus/alert.yaml --from-file=prometheus/dashboard.json --dry-run=client -o yaml | kubectl apply -f -
kubectl apply -f prometheus/stack.yaml

