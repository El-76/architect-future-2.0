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

variable "name" {
  description = "Name of the virtual machine."
  type        = string
}

variable "zone" {
  description = "Yandex Cloud availability zone."
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID for the VM network interface."
  type        = string
}

variable "platform_id" {
  description = "Yandex Compute platform identifier."
  type        = string
}

variable "cores" {
  description = "Number of CPU cores."
  type        = number
}

variable "memory_gb" {
  description = "Amount of RAM in GB."
  type        = number
}

variable "boot_disk_size_gb" {
  description = "Boot disk size in GB."
  type        = number
}

variable "data_disk_size_gb" {
  description = "Data disk size in GB."
  type        = number
}

variable "assign_public_ip" {
  description = "Whether to assign a public NAT IP."
  type        = bool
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
