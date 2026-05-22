output "helm_releases" {
  description = "Nomes das releases Helm gerenciadas por este projeto."
  value = {
    nginx    = try(module.nginx[0].release_name, "Desabilitado")
  }
}

output "nginx_loadbalancer_ip" {
  description = "IP do LoadBalancer do  Nginx"
  value       = try(module.nginx[0].nginx_ip, null)
}

output "nginx_loadbalancer_hostname" {
  description = "Hostname do LoadBalancer do  Nginx"
  value       = try(module.nginx[0].nginx_hostname, null)
}
