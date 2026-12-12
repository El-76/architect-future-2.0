locals {
  environments = {
    dev = {
      name              = "dev-vm"
      zone              = "ru-central1-d"
      subnet_id         = "fl8fi7cmghj9bhcg22uc"
      platform_id       = "standard-v3"
      cores             = 2
      memory_gb         = 2
      boot_disk_size_gb = 10
      data_disk_size_gb = 10
      assign_public_ip  = false
    }
    stage = {
      name              = "stage-vm"
      zone              = "ru-central1-d"
      subnet_id         = "fl8fi7cmghj9bhcg22uc"
      platform_id       = "standard-v3"
      cores             = 2
      memory_gb         = 2
      boot_disk_size_gb = 10
      data_disk_size_gb = 10
      assign_public_ip  = false
    }
    prod = {
      name              = "prod-vm"
      zone              = "ru-central1-e"
      subnet_id         = "ajcem8ig6p37ude1qr56"
      platform_id       = "standard-v3"
      cores             = 2
      memory_gb         = 2
      boot_disk_size_gb = 10
      data_disk_size_gb = 10
      assign_public_ip  = false
    }
  }

  environment = lookup(local.environments, terraform.workspace, local.environments["dev"])
}

resource "terraform_data" "workspace_guard" {
  input = terraform.workspace

  lifecycle {
    precondition {
      condition     = contains(keys(local.environments), terraform.workspace)
      error_message = "Select one of the supported workspaces: dev, stage, or prod."
    }
  }
}

module "vm" {
  source = "./modules/vm"

  name              = local.environment.name
  zone              = local.environment.zone
  platform_id       = local.environment.platform_id
  cores             = local.environment.cores
  memory_gb         = local.environment.memory_gb
  image_id          = var.image_id
  boot_disk_size_gb = local.environment.boot_disk_size_gb
  boot_disk_type    = var.disk_type
  data_disk_size_gb = local.environment.data_disk_size_gb
  data_disk_type    = var.disk_type
  subnet_id         = local.environment.subnet_id
  ssh_public_key    = var.ssh_public_key
  assign_public_ip  = local.environment.assign_public_ip

  depends_on = [terraform_data.workspace_guard]
}
