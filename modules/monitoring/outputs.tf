output "get_grafana_url" {
  description = "Run this to get Grafana LoadBalancer URL"
  value       = "kubectl get svc -n monitoring | grep grafana"
}

output "grafana_admin_password" {
  description = "Grafana admin password set during install"
  value       = "EcommAdmin@123"
}

output "get_prometheus_url" {
  description = "Run this to get Prometheus URL"
  value       = "kubectl get svc -n monitoring | grep prometheus"
}
