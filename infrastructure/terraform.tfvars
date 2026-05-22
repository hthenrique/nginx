kubeconfig_path    = "~/.kube/config"
kube_context       = ""

nginx_release_name    = "nginx"

nginx_values_file    = "../kubernetes/values/nginx/values.yaml"

enable_nginx    = true

nginx_chart_repository = "https://kubernetes.github.io/ingress-nginx"
nginx_chart_name       = "ingress-nginx"