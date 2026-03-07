output "alb_dns_name" {
  description = "The DNS name of the Application Load Balancer"
  value       = try(
    data.kubernetes_service_v1.app_service.status[0].load_balancer[0].ingress[0].hostname,
    "ALB not yet provisioned — run terraform output after a few minutes"
  )
}