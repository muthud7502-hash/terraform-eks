# ── Step 1: VPC ───────────────────────────────────────────────────────────────
module "vpc" {
  source       = "./modules/vpc"
  project      = var.project
  region       = var.region
  cluster_name = var.cluster_name
}

# ── Step 2: EKS Cluster ───────────────────────────────────────────────────────
module "eks" {
  source             = "./modules/eks"
  project            = var.project
  cluster_name       = var.cluster_name
  cluster_version    = var.cluster_version
  node_instance_type = var.node_instance_type
  node_min           = var.node_min
  node_max           = var.node_max
  node_desired       = var.node_desired
  public_subnet_ids  = module.vpc.public_subnet_ids
  private_subnet_ids = module.vpc.private_subnet_ids

  depends_on = [module.vpc]
}

# ── Step 3: ArgoCD ────────────────────────────────────────────────────────────
module "argocd" {
  source           = "./modules/argocd"
  argocd_namespace = var.argocd_namespace
  gitops_repo_url  = var.gitops_repo_url

  depends_on = [module.eks]
}

# ── Step 4: Monitoring (Prometheus + Grafana) ─────────────────────────────────
module "monitoring" {
  source               = "./modules/monitoring"
  monitoring_namespace = var.monitoring_namespace

  depends_on = [module.eks]
}
