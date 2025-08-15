data "google_compute_zones" "available" {
  project = var.gcp_project_id
  region  = var.gcp_region
}

resource "google_compute_instance" "vm" {
  project      = var.gcp_project_id
  name         = var.instance_name
  machine_type = var.machine_type
  zone         = data.google_compute_zones.available.names[0]

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
    }
  }

  network_interface {
    network = "default"
    access_config {}
}

  metadata = {
    "ssh-keys" = "ubuntu:${file("~/.ssh/google_compute_engine.pub")}"
  }
}

resource "google_compute_firewall" "allow_ssh" {
  project = var.gcp_project_id
  name    = "allow-ssh"
  network = "default"
  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
  source_ranges = ["0.0.0.0/0"]
}
