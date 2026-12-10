locals {
  service_address = var.service_type == "LoadBalancer" ? try(
    coalesce(
      try(kubernetes_service_v1.app.status[0].load_balancer[0].ingress[0].ip, null),
      try(kubernetes_service_v1.app.status[0].load_balancer[0].ingress[0].hostname, null)
    ),
    null
  ) : null
}

output "service_endpoint" {
  value = try(
    format(
      length(regexall(":", local.service_address)) > 0 ? "[%s]:%s" : "%s:%s",
      local.service_address,
      kubernetes_service_v1.app.spec[0].port[0].port
    ),
    "(no external endpoint available)"
  )
  description = "The load balancer endpoint, or a fallback if no external endpoint is available"
}
