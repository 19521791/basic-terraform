terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 4.0"
    }
  }
}

provider "google" {
  credentials = file("/home/nguyenlong/.config/gcloud/application_default_credentials.json")
  project     = "keen-wavelet-467812-n6"
  region      = "us-central1"
}
