terraform {
  backend "gcs" {
    bucket = "tiru-tf-state-491803"
    prefix = "terraform/state/fashion-app"
  }
}