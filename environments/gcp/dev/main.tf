module "gce_vm" {
  source         = "../../../modules/gcp/vm"
  gcp_project_id = var.gcp_project_id
  gcp_region     = var.gcp_region
  instance_name  = var.instance_name
  machine_type   = var.machine_type
}
