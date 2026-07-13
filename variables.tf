variable "region" {
  default = "us-west-2"
}

variable "project" {
  default = "ecomm"
}

variable "cluster_name" {
  default = "ecomm-cluster"
}

variable "cluster_version" {
  default = "1.32"
}

variable "node_instance_type" {
  default = "t3.medium"
}

variable "node_min" {
  default = 1
}

variable "node_max" {
  default = 3
}

variable "node_desired" {
  default = 2
}

variable "argocd_namespace" {
  default = "argocd"
}

variable "monitoring_namespace" {
  default = "monitoring"
}

# Your GitHub details for ArgoCD app registration
variable "github_username" {
  default = "muthud7502"
}

variable "gitops_repo_url" {
  default = "https://github.com/muthud7502/gitops-repo"
}
