terraform {
  required_version = ">= 1.3.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.12"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.25"
    }
  }

  # Your existing S3 backend bucket
  backend "s3" {
    bucket = "muthu-jenkins-tfstate"
    key    = "ecomm/eks-full/terraform.tfstate"
    region = "us-west-2"
  }
}

# AWS Provider
provider "aws" {
  region = "us-west-2"
}

# Kubernetes provider — reads EKS cluster details after it's created
provider "kubernetes" {
  host                   = module.eks.cluster_endpoint
  cluster_ca_certificate = base64decode(module.eks.cluster_ca_certificate)
  token                  = data.aws_eks_cluster_auth.cluster.token
}

# Helm provider — uses same EKS kubeconfig
provider "helm" {
  kubernetes {
    host                   = module.eks.cluster_endpoint
    cluster_ca_certificate = base64decode(module.eks.cluster_ca_certificate)
    token                  = data.aws_eks_cluster_auth.cluster.token
  }
}

# Get EKS auth token
data "aws_eks_cluster_auth" "cluster" {
  name = module.eks.cluster_name
}
