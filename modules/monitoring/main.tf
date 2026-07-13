# ── Monitoring Namespace ──────────────────────────────────────────────────────
resource "kubernetes_namespace" "monitoring" {
  metadata {
    name = var.monitoring_namespace
  }
}

# ── Install kube-prometheus-stack via Helm ────────────────────────────────────
# This single chart installs: Prometheus + Grafana + AlertManager + Node Exporter
resource "helm_release" "prometheus_stack" {
  name       = "monitoring"
  repository = "https://prometheus-community.github.io/helm-charts"
  chart      = "kube-prometheus-stack"
  namespace  = kubernetes_namespace.monitoring.metadata[0].name
  version    = "58.2.2"

  # Expose Grafana as LoadBalancer
  set {
    name  = "grafana.service.type"
    value = "LoadBalancer"
  }

  # Grafana admin password
  set {
    name  = "grafana.adminPassword"
    value = "EcommAdmin@123"
  }

  # Enable ServiceMonitor so it picks up our Spring Boot apps
  set {
    name  = "prometheus.prometheusSpec.serviceMonitorSelectorNilUsesHelmValues"
    value = "false"
  }

  # Node Exporter — scrape EC2 node metrics
  set {
    name  = "nodeExporter.enabled"
    value = "true"
  }

  # AlertManager enabled
  set {
    name  = "alertmanager.enabled"
    value = "true"
  }
}

