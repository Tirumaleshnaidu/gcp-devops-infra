resource "google_container_cluster" "primary" {
  name     = "fashion-cluster"
  location = "us-central1-a"

  # The "Delete Button" is now active for this lab
  deletion_protection = false

  # Prevents the 300GB default pool from spawning
  remove_default_node_pool = true
  initial_node_count       = 1

  network    = google_compute_network.main.self_link
  subnetwork = google_compute_subnetwork.gke_subnet.self_link

  workload_identity_config {
    workload_pool = "${var.project_id}.svc.id.goog"
  }
}

resource "google_container_node_pool" "testing_nodes" {
  name       = "testing-pool"
  location   = "us-central1-a"
  cluster    = google_container_cluster.primary.name
  node_count = 2

  node_config {
    preemptible  = true # Uses Spot instances
    machine_type = "e2-medium"

    # 30GB Standard HDD (Total 60GB for the pool)
    disk_size_gb = 30
    disk_type    = "pd-standard"

    oauth_scopes = ["https://www.googleapis.com/auth/cloud-platform"]

    # Label for your upcoming K8s manifests
    labels = {
      env = "dev-lab"
    }

    # Taint to keep the control plane clean
    taint {
      key    = "instance_type"
      value  = "spot"
      effect = "NO_SCHEDULE"
    }
  }
}