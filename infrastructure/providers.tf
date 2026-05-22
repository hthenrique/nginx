terraform {
  required_version = ">= 1.6.0"

  required_providers {
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.13"
    }

    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.32"
    }
  }
}

locals {
  # Se o usuario informar um kubeconfig e o arquivo existir, usamos esse caminho.
  # Caso contrario, deixamos null para que o provider tente usar a configuracao
  # padrao do ambiente, como variavel KUBECONFIG ou outra forma suportada.
  resolved_kubeconfig_path = (
    var.kubeconfig_path != null && fileexists(pathexpand(var.kubeconfig_path))
  ) ? pathexpand(var.kubeconfig_path) : null
}

provider "kubernetes" {
  config_path    = local.resolved_kubeconfig_path
  config_context = var.kube_context
}

provider "helm" {
  kubernetes {
    config_path    = local.resolved_kubeconfig_path
    config_context = var.kube_context
  }
}
