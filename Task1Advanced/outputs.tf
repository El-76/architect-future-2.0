output "instance_id" {
  description = "ID of the virtual machine."
  value       = module.vm.instance_id
}

output "instance_name" {
  description = "Name of the virtual machine."
  value       = module.vm.instance_name
}

output "instance_private_ip" {
  description = "Private IP address assigned to the VM."
  value       = module.vm.instance_private_ip
}

output "instance_public_ip" {
  description = "Public NAT IP address, if assigned."
  value       = module.vm.instance_public_ip
}

output "data_disk_id" {
  description = "ID of the attached data disk."
  value       = module.vm.data_disk_id
}
