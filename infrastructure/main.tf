module "nginx" {
  source = "./modules/nginx"

  namespace        = var.nginx_namespace
  chart_repository = var.nginx_chart_repository
  chart_name       = var.nginx_chart_name
  chart_version    = var.nginx_chart_version
  release_name     = var.nginx_release_name
  values_file      = var.nginx_values_file
  count            = var.enable_nginx ? 1 : 0

}
