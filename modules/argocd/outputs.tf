output "argocd_namespace" {
  value = kubernetes_namespace.argocd.metadata[0].name
}

output "get_argocd_url" {
  description = "Run this command to get ArgoCD UI URL after apply"
  value       = "kubectl get svc argocd-server -n argocd"
}

output "get_argocd_password" {
  description = "Run this command to get ArgoCD initial admin password"
  value       = "kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d && echo"
}
