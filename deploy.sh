set -e

# Kubernetes Deployment Template
NAME="kubernates-demo-api"
USERNAME="dsanjaya712"
IMAGE="$USERNAME/$NAME:latest"


echo "Deploying to Kubernetes..."
docker build -t $IMAGE .
echo "Pushing image to Docker Hub..."
docker push $IMAGE
echo "Applying Kubernetes configuration..."
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

echo "getting pods."
kubectl get pods
echo "getting services."
kubectl get services
echo "fething the main service."
kubectl get service $NAME-service