kubectl set env -n bookstore deploy/backend DRILL=true
kubectl rollout status -n bookstore deploy/backend --timeout=90s
if ($LASTEXITCODE) {throw 'Backend unavailable'}
try {
 kubectl exec -n bookstore deploy/backend -- node -e "let i=0;let t=setInterval(async()=>{let r=await fetch('http://localhost:3000/drill');if(++i%20===0)console.log(i,r.status);if(i>=200)clearInterval(t)},1000)"
} finally {
 kubectl set env -n bookstore deploy/backend DRILL-
 kubectl rollout status -n bookstore deploy/backend
}
