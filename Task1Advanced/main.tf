module "vm" {
  source = "./modules/vm"

  name              = var.name
  zone              = var.zone
  platform_id       = var.platform_id
  cores             = var.cores
  memory_gb         = var.memory_gb
  image_id          = var.image_id
  boot_disk_size_gb = var.boot_disk_size_gb
  boot_disk_type    = var.disk_type
  data_disk_size_gb = var.data_disk_size_gb
  data_disk_type    = var.disk_type
  subnet_id         = var.subnet_id
  ssh_public_key    = var.ssh_public_key
  assign_public_ip  = var.assign_public_ip
}
