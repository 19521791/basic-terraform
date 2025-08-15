variable "gcp_project_id" {
  type    = string
  default = "keen-wavelet-467812-n6"
}

variable "gcp_region" {
  type    = string
  default = "us-central1"
}

variable "instance_name" {
  type    = string
  default = "dev-vm"
}

variable "machine_type" {
  type    = string
  default = "f1-micro"
}
