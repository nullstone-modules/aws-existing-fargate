output "cluster_arn" {
  value       = data.aws_ecs_cluster.this.arn
  description = "string ||| AWS Arn for the Fargate cluster."
}

output "cluster_name" {
  value       = data.aws_ecs_cluster.this.cluster_name
  description = "string ||| Name of the Fargate cluster."
}

output "deployers_name" {
  value       = aws_iam_group.deployers.name
  description = "string ||| Name of the deployers IAM Group that is allowed to deploy to the Fargate cluster."
}

output "container_insights_enabled" {
  // Read from the cluster itself so apps chart from the right CloudWatch namespace.
  // "enhanced" is Container Insights with enhanced observability and also publishes ECS/ContainerInsights.
  value       = anytrue([for s in data.aws_ecs_cluster.this.setting : s.name == "containerInsights" && contains(["enabled", "enhanced"], s.value)])
  description = "bool ||| Whether CloudWatch Container Insights is enabled on this cluster. Apps use this to decide which CloudWatch metrics namespace to chart from."
}
