output "vcn_id" {
  description = "OCID of the created VCN."
  value       = oci_core_vcn.this.id
}

output "subnet_id" {
  description = "OCID of the public subnet."
  value       = oci_core_subnet.public.id
}

output "nsg_id" {
  description = "OCID of the Network Security Group allowing SSH."
  value       = oci_core_network_security_group.ssh.id
}

output "instance_id" {
  description = "OCID of the compute instance."
  value       = oci_core_instance.this.id
}

output "instance_public_ip" {
  description = "Public IP address assigned to the compute instance."
  value       = oci_core_instance.this.public_ip
}

output "instance_private_ip" {
  description = "Private IP address of the compute instance."
  value       = oci_core_instance.this.private_ip
}

output "ssh_command" {
  description = "Convenience SSH command to access the instance (Oracle Linux)."
  value       = "ssh opc@${oci_core_instance.this.public_ip}"
}
