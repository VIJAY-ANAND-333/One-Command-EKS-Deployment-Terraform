# Fetch auth tokens for the cluster we are about to build
data "aws_eks_cluster_auth" "cluster" {
  name = module.eks.cluster_name
}

# Kubernetes Provider
provider "kubernetes" {
  host                   = module.eks.cluster_endpoint
  cluster_ca_certificate = base64decode(module.eks.cluster_ca)
  token                  = data.aws_eks_cluster_auth.cluster.token
}

# kubectl Provider (reads raw YAML files)
provider "kubectl" {
  host                   = module.eks.cluster_endpoint
  cluster_ca_certificate = base64decode(module.eks.cluster_ca)
  token                  = data.aws_eks_cluster_auth.cluster.token
  load_config_file       = false
}

# 1. Network Module
module "vpc" {
  source               = "./modules/vpc"
  project_name         = var.project_name
  vpc_cidr             = var.vpc_cidr
  azs                  = var.azs
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
}

# 2. EKS Module
module "eks" {
  source       = "./modules/eks"
  cluster_name = var.cluster_name
  subnet_ids   = module.vpc.private_subnet_ids
}

# 3. Application Deployment — loaded from manifests/ directory
resource "kubectl_manifest" "app_deployment" {
  yaml_body = templatefile("${path.module}/manifests/deployment.yaml", {
    app_name        = var.app_name
    replicas        = var.app_replicas
    container_image = var.container_image
    container_port  = var.container_port
  })

  depends_on = [module.eks]
}

resource "kubectl_manifest" "app_service" {
  yaml_body = templatefile("${path.module}/manifests/service.yaml", {
    app_name       = var.app_name
    container_port = var.container_port
  })

  depends_on = [kubectl_manifest.app_deployment]
}

data "kubernetes_service_v1" "app_service" {
  metadata {
    name = "${var.app_name}-service"
  }
  depends_on = [kubectl_manifest.app_service]
}