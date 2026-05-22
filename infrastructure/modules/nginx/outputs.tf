output "nginx_ip" {
  description = "IP do LoadBalancer do Ingress Nginx"
  value       = try(data.kubernetes_service.nginx.status[0].load_balancer[0].ingress[0].ip, null)
}

output "nginx_hostname" {
  description = "Hostname do LoadBalancer do Ingress Nginx"
  value       = try(data.kubernetes_service.nginx.status[0].load_balancer[0].ingress[0].hostname, null)
}

data "kubernetes_service" "nginx" {
  metadata {
    name      = "nginx-controller"
    namespace = var.namespace
  }

  depends_on = [helm_release.nginx]
}
