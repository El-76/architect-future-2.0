variable "cloud_id" {
  description = "Yandex Cloud ID. Replace the placeholder before running Terraform."
  type        = string
  default     = "b1ga3gmp086db76gc8de"
}

variable "folder_id" {
  description = "Yandex Cloud folder ID. Replace the placeholder before running Terraform."
  type        = string
  default     = "b1gl9ge4i3jp5ubp2nc5"
}

variable "yc_token" {
  description = "Optional Yandex Cloud IAM token; can also be supplied through YC_TOKEN."
  type        = string
  sensitive   = true
  default     = null
}

variable "image_id" {
  description = "Yandex Compute image ID for the VM boot disk."
  type        = string
  default     = "fd8agiq9aok066d238qs"
}

variable "ssh_public_key" {
  description = "SSH public key metadata value, for example ubuntu:ssh-ed25519 AAAA..."
  type        = string
  default     = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPwVffm0SlQ4NRrXi2RsuuA2iLVvOkir8r3O9nB1ITuF yandex-cloud"
}

variable "disk_type" {
  description = "Yandex Cloud disk type used for boot and data disks."
  type        = string
  default     = "network-hdd"
}
