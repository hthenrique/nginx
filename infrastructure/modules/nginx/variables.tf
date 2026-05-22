variable "release_name" {
  description = "Nome da release Helm do Ingress Nginx."
  type        = string
  default     = "nginx"
}

variable "chart_repository" {
  description = "Repositorio Helm do Ingress Nginx."
  type        = string
  default     = "https://kubernetes.github.io/ingress-nginx"
}

variable "chart_name" {
  description = "Nome do chart Helm do Ingress Nginx."
  type        = string
  default     = "ingress-nginx"
}

variable "chart_version" {
  description = "Versao do chart Helm do Ingress Nginx."
  type        = string
  default     = null
}

variable "namespace" {
  description = "Namespace onde o Ingress Nginx sera instalado."
  type        = string
  default     = "nginx"
}

variable "values_file" {
  description = "Caminho do arquivo values.yaml do Ingress Nginx."
  type        = string
  default     = "../../../kubernetes/values/nginx/values.yaml"
}
