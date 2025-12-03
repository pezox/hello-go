```
 _          _ _                         
│ │__   ___│ │ │ ___         __ _  ___  
│ '_ ╲ ╱ _ ╲ │ │╱ _ ╲ _____ ╱ _` │╱ _ ╲ 
│ │ │ │  __╱ │ │ (_) │_____│ (_│ │ (_) │
│_│ │_│╲___│_│_│╲___╱       ╲__, │╲___╱ 
                            │___╱       
```
hello-go is a _very_ simple web server written in golang
## What does it do?
The web server listens on port 8080 and returns the string "Hello, World!" on / (and also any other path for that matter).
## How to run?
### Running locally
Run `go run main.go` then use `curl http://localhost:8080/` to make sure it works.
### Building the Docker image
With the below commands you can build the Docker image locally and start a container running hello-go. 
```
docker build -t hello-go .
docker image ls
docker run --rm -p 8080:8080 hello-go
```
### Running on Kubernetes
With these commands you can install k3d and with that create a local Kubernetes cluster for running the app.
```
wget -q -O - https://raw.githubusercontent.com/k3d-io/k3d/main/install.sh | bash
k3d cluster create local-cluster -p "<YOUR_PORT_OF_CHOICE>:80@loadbalancer"
```
After this the cluster should be created and ready to use, to make sure it really is, here are a few checks:
```
k3d cluster list
kubectl get nodes
kubectl config get-contexts
```
k3d should set the Kubernetes context to point to the the freshly created cluster, but you can make sure it is set correctly by running `kubectl config use-context k3d-local-cluster` (yes, k3d prepends its name to the cluster name defined initially). After all is set, you can apply the manifests in the cluster by running
```
cd k8s
kubectl apply -f namespace.yaml
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml
```
### Running with Terraform
Since hello-go is Terraform-enabled, you can use these commands to create the Kubernetes resources with Terraform.
```
cd terraform
terraform init
terraform plan
terraform apply
```
Run `terraform destroy` to delete the resources once they're not needed anymore.
