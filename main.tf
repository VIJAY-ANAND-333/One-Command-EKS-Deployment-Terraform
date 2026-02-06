# Fetch auth tokens for the cluster we are about to build
data "aws_eks_cluster_auth" "cluster" {
  name = module.eks.cluster_name
}

# Kubernetes Provider (Used for Deployment/Service)
provider "kubernetes" {
  host                   = module.eks.cluster_endpoint
  cluster_ca_certificate = base64decode(module.eks.cluster_ca)
  token                  = data.aws_eks_cluster_auth.cluster.token
}

# 1. Network Module
module "vpc" {
  source = "./modules/vpc"
  project_name = var.project_name
  vpc_cidr = var.vpc_cidr
  azs = var.azs
  public_subnet_cidrs = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
}

# 2. EKS Module
module "eks" {
  source       = "./modules/eks"
  cluster_name = var.cluster_name
  subnet_ids   = module.vpc.private_subnet_ids
}

# 3. Application Deployment
resource "kubernetes_deployment_v1" "app" {
  metadata {
    name = "vijay"
    labels = { app = "vijay" }
  }

  spec {
    replicas = var.app_replicas
    selector {
      match_labels = { app = "vijay" }
    }
    template {
      metadata {
        labels = { app = "vijay" }
      }
      spec {
        container {
          image = var.container_image
          name  = "vijay-container"
          port {
            container_port = 9000
          }
        }
      }
    }
  }
}

resource "kubernetes_service_v1" "app_service" {
  metadata {
    name = "app-service"
  }
  spec {
    selector = { app = "vijay" }
    port {
      port        = 80
      target_port = 9000
    }
    type = "LoadBalancer"
  }
}