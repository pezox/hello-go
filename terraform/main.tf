terraform {
  required_providers {
    kubernetes = {
      source = "hashicorp/kubernetes"
      version = "2.38.0"
    }
  }
}

provider "kubernetes" {
  config_path    = "~/.kube/config"
  config_context = "k3d-local-cluster"
}

resource "kubernetes_manifest" "hello_go_namespace" {
  manifest = yamldecode(
    file("${path.module}/../k8s/namespace.yaml")
  )
}

resource "kubernetes_manifest" "hello_go_deployment" {
  manifest = yamldecode(
    file("${path.module}/../k8s/deployment.yaml")
  )
}

resource "kubernetes_manifest" "hello_go_service" {
  manifest = yamldecode(
    file("${path.module}/../k8s/service.yaml")
  )
}
