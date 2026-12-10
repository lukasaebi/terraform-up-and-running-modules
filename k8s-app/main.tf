terraform {
  required_version = "~> 1.0"

  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "3.5.0"
    }
  }
}

locals {
  pod_labels = {
    app = var.name
  }
}

resource "kubernetes_deployment_v1" "app" {
  metadata {
    name = var.name
  }

  spec { // configuration of the K8s resource
    replicas = var.replicas

    template {
      metadata {
        labels = local.pod_labels
      }
      spec {
        container {
          name  = var.name
          image = var.image

          port {
            container_port = var.container_port
          }

          dynamic "env" {
            for_each = var.environment_variables
            content {
              name  = env.key
              value = env.value
            }
          }
        }
      }
    }
    selector {                        // tells K8s what to target
      match_labels = local.pod_labels // manage deployment for pod_labels template
    }
  }
}

resource "kubernetes_service_v1" "app" {
  metadata {
    name = var.name
  }

  spec {
    type = var.service_type
    port {
      port        = 80
      target_port = var.container_port
      protocol    = "TCP"
    }
    selector = local.pod_labels
  }
}
