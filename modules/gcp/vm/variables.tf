variable "instance_name" {
  description = "VM instance name"
  type        = string
  default     = "dev-vm"
}

variable "machine_type" {
  type    = string
  default = "f1-micro"
}

variable "gcp_region" {
  type    = string
  default = "us-central1"
}

variable "gcp_project_id" {
  type    = string
  default = "keen-wavelet-467812-n6"
}
