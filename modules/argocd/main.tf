# ── ArgoCD Namespace ──────────────────────────────────────────────────────────
resource "kubernetes_namespace" "argocd" {
  metadata {
    name = var.argocd_namespace
  }
}

# ── Install ArgoCD via Helm ───────────────────────────────────────────────────
resource "helm_release" "argocd" {
  name       = "argocd"
  repository = "https://argoproj.github.io/argo-helm"
  chart      = "argo-cd"
  namespace  = kubernetes_namespace.argocd.metadata[0].name
  version    = "6.7.3"

  # Expose ArgoCD server as LoadBalancer so we can open UI
  set {
    name  = "server.service.type"
    value = "LoadBalancer"
  }

  # Disable TLS for simplicity (enable in production)
  set {
    name  = "server.extraArgs[0]"
    value = "--insecure"
  }

  depends_on = [kubernetes_namespace.argocd]
}

# ── App Namespaces: dev, qa, prod ─────────────────────────────────────────────
resource "kubernetes_namespace" "dev" {
  metadata { name = "dev" }
}

resource "kubernetes_namespace" "qa" {
  metadata { name = "qa" }
}

resource "kubernetes_namespace" "prod" {
  metadata { name = "prod" }
}

