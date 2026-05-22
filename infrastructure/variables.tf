variable "kubeconfig_path" {
  description = "Caminho para o arquivo kubeconfig usado para acessar o cluster Kubernetes. Se ficar null, o provider tentara usar a configuracao padrao do ambiente."
  type        = string
  default     = "~/.kube/config"
}

variable "kube_context" {
  description = "Contexto do kubeconfig que sera usado. Se ficar vazio, o contexto atual sera utilizado."
  type        = string
  default     = null
}

# -----------------------------------------------------------------------------

variable "enable_nginx" {
  description = "Habilitar a instalacao do  Nginx"
  type        = bool
  default     = true
}

variable "nginx_namespace" {
  description = "Namespace onde o  Nginx sera instalado."
  type        = string
  default     = "nginx"
}

variable "nginx_chart_repository" {
  description = "Repositorio Helm do  Nginx."
  type        = string
  default     = "https://kubernetes.github.io/nginx"
}

variable "nginx_chart_name" {
  description = "Nome do chart Helm do  Nginx."
  type        = string
  default     = "nginx"
}

variable "nginx_chart_version" {
  description = "Versao do chart Helm do  Nginx."
  type        = string
  default     = null
}

variable "nginx_release_name" {
  description = "Nome da release Helm do  Nginx."
  type        = string
  default     = "nginx"
}

variable "nginx_values_file" {
  description = "Caminho do arquivo values.yaml do  Nginx."
  type        = string
  default     = "../kubernetes/values/nginx/values.yaml"
}
