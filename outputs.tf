# ── EKS Outputs ───────────────────────────────────────────────────────────────
output "cluster_name" {
  description = "EKS cluster name"
  value       = module.eks.cluster_name
}

output "cluster_endpoint" {
  description = "EKS cluster API endpoint"
  value       = module.eks.cluster_endpoint
}

output "kubeconfig_command" {
  description = "STEP 1: Run this after terraform apply to configure kubectl"
  value       = "aws eks update-kubeconfig --region us-west-2 --name ${module.eks.cluster_name}"
}

# ── ArgoCD Outputs ────────────────────────────────────────────────────────────
output "argocd_ui_command" {
  description = "STEP 2: Run this to get ArgoCD UI URL"
  value       = module.argocd.get_argocd_url
}

output "argocd_password_command" {
  description = "STEP 3: Run this to get ArgoCD admin password"
  value       = module.argocd.get_argocd_password
}

# ── Monitoring Outputs ────────────────────────────────────────────────────────
output "grafana_url_command" {
  description = "STEP 4: Run this to get Grafana UI URL"
  value       = module.monitoring.get_grafana_url
}

output "grafana_password" {
  description = "Grafana login password"
  value       = module.monitoring.grafana_admin_password
}

output "prometheus_url_command" {
  description = "Run this to get Prometheus URL"
  value       = module.monitoring.get_prometheus_url
}

# ── Grafana Dashboard IDs to import manually ──────────────────────────────────
output "grafana_dashboard_ids" {
  description = "Import these dashboard IDs in Grafana UI after login"
  value       = {
    jvm_micrometer   = "4701  → JVM heap, threads, HTTP requests (Spring Boot)"
    kubernetes_pods  = "6417  → Pod CPU, memory, restart count"
    node_exporter    = "1860  → EC2 node CPU, memory, disk, network"
  }
}
