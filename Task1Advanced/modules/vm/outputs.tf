output "instance_id" {
  description = "ID of the virtual machine."
  value       = yandex_compute_instance.this.id
}

output "instance_name" {
  description = "Name of the virtual machine."
  value       = yandex_compute_instance.this.name
}

output "instance_private_ip" {
  description = "Private IP address assigned to the VM."
  value       = yandex_compute_instance.this.network_interface[0].ip_address
}

output "instance_public_ip" {
  description = "Public NAT IP address, if assigned."
  value       = yandex_compute_instance.this.network_interface[0].nat_ip_address
}

output "data_disk_id" {
  description = "ID of the attached data disk."
  value       = yandex_compute_disk.data.id
}

output "data_disk_name" {
  description = "Name of the attached data disk."
  value       = yandex_compute_disk.data.name
}
