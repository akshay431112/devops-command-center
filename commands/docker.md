# Docker Commands & Examples

## Build & Run
```bash
docker build -t myapp:latest .
docker run -d --name myapp -p 8080:80 myapp:latest
```

## Push to Docker Hub
```bash
docker login
docker tag myapp:latest youruser/myapp:latest
docker push youruser/myapp:latest
```

## Push to AWS ECR (short)
```bash
aws ecr get-login-password --region us-east-1 | docker login --username AWS --password-stdin <ACCOUNT>.dkr.ecr.<region>.amazonaws.com
docker tag myapp:latest <ACCOUNT>.dkr.ecr.<region>.amazonaws.com/myapp:latest
docker push <ACCOUNT>.dkr.ecr.<region>.amazonaws.com/myapp:latest
```

## Connect Docker image to Kubernetes
1. Build image and push to registry (ECR / DockerHub).
2. Create k8s Deployment manifest referencing the image.
3. kubectl apply -f deployment.yaml
