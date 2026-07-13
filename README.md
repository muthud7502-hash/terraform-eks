# EComm DevOps — EKS + ArgoCD + Monitoring Terraform

## What this creates
- VPC (public + private subnets, NAT gateway)
- EKS Cluster (ecomm-cluster, us-west-2)
- EKS Node Group (2x t3.medium worker nodes)
- ArgoCD (installed via Helm, exposed as LoadBalancer)
- 6 ArgoCD Applications (product/order x dev/qa/prod)
- Prometheus + Grafana (via kube-prometheus-stack Helm chart)
- ServiceMonitors for both microservices

## Pre-requisites (install on your Windows laptop)
- AWS CLI configured (aws configure)
- Terraform >= 1.3.0
- kubectl
- S3 bucket: muthu-jenkins-tfstate (already exists)

## Run Commands (in order)

### Step 1 — Initialize Terraform
cd terraform-eks
terraform init

### Step 2 — Preview what will be created
terraform plan

### Step 3 — Apply (takes 15-20 minutes for EKS)
terraform apply

### Step 4 — After apply, configure kubectl
aws eks update-kubeconfig --region us-west-2 --name ecomm-cluster

### Step 5 — Verify nodes
kubectl get nodes

### Step 6 — Get ArgoCD UI URL
kubectl get svc argocd-server -n argocd

### Step 7 — Get ArgoCD admin password
kubectl -n argocd get secret argocd-initial-admin-secret \
  -o jsonpath='{.data.password}' | base64 -d && echo

### Step 8 — Get Grafana URL
kubectl get svc -n monitoring | grep grafana

### Step 9 — Login Grafana
URL: http://<GRAFANA_EXTERNAL_IP>
Username: admin
Password: EcommAdmin@123

### Step 10 — Import Grafana Dashboards
Dashboards → Import → Enter ID → Load → Import
- 4701  (JVM Micrometer — Spring Boot metrics)
- 6417  (Kubernetes pod metrics)
- 1860  (Node Exporter — EC2 metrics)

## Destroy (to save AWS cost after project)
terraform destroy
