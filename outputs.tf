output "cluster_name" {
  description = "GKE Cluster Name"
  value       = google_container_cluster.primary.name
}

output "kubernetes_cluster_host" {
  description = "GKE Cluster Host"
  value       = google_container_cluster.primary.endpoint
}

output "network_id" {
  description = "The ID of the VPC"
  value       = google_compute_network.main.id
}

output "region" {
  description = "The region resources are deployed in"
  value       = var.region
}