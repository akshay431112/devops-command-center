# Kubernetes Commands & Examples

## Basic kubectl
```bash
kubectl get nodes
kubectl get pods -A
kubectl describe pod <pod-name>
kubectl logs -f <pod-name>
```

## Create Deployment & Service
```yaml
# deployment.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: myapp
spec:
  replicas: 2
  selector:
    matchLabels: { app: myapp }
  template:
    metadata: { labels: { app: myapp } }
    spec:
      containers:
      - name: myapp
        image: <registry>/myapp:latest
        ports: [{ containerPort: 80 }]
---
# service.yaml
apiVersion: v1
kind: Service
metadata: { name: myapp-svc }
spec:
  type: LoadBalancer
  selector: { app: myapp }
  ports: [{ port: 80, targetPort: 80 }]
```

## Port-forwarding for local testing
```bash
kubectl port-forward deploy/myapp 8080:80
```

## Connect Docker to Kubernetes (minikube / kind)
- For **minikube**: `eval $(minikube docker-env)` then `docker build -t myapp .` and deploy.
- For **kind**: use `kind load docker-image myapp:latest --name kind` to load image into the cluster.
