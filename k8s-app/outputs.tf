locals {
  status = kubernetes_service_v1.app.status
}
output "service_endpoint" {
  value = try(
    "${local.status[0]["load_balancer"][0]["ingress"][0]["ip"]}:${local.status[0]["load_balancer"][0]["ingress"][0]["port"]}",
    "(error parsing endpoint from status)"
  )
  description = "The K8s service endpoint"
}
