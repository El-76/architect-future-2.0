variable "name" {
  description = "Name of the virtual machine."
  type        = string
}

variable "zone" {
  description = "Yandex Cloud availability zone for the VM and data disk."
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

variable "image_id" {
  description = "Yandex Compute image ID for the boot disk."
  type        = string
}

variable "boot_disk_size_gb" {
  description = "Boot disk size in GB."
  type        = number
}

variable "boot_disk_type" {
  description = "Yandex Compute disk type for the boot disk."
  type        = string
}

variable "data_disk_size_gb" {
  description = "Size of the attached data disk in GB."
  type        = number
}

variable "data_disk_type" {
  description = "Yandex Compute disk type for the attached data disk."
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID for the VM network interface."
  type        = string
}

variable "ssh_public_key" {
  description = "SSH public key metadata value, usually in the form user:ssh-ed25519 ..."
  type        = string
}

variable "assign_public_ip" {
  description = "Whether to assign a public NAT IP to the network interface."
  type        = bool
}
