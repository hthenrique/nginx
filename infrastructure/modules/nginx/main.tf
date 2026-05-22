resource "helm_release" "nginx" {
  name             = var.release_name
  repository       = var.chart_repository
  chart            = var.chart_name
  version          = var.chart_version
  namespace        = var.namespace
  create_namespace = true

  values = [
    file(var.values_file)
  ]

  timeout           = 900
  cleanup_on_fail   = true
  dependency_update = true
  wait              = false
  wait_for_jobs     = false
}
