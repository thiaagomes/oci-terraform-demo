variable "tenancy_ocid" {
  description = "OCID of the tenancy. Injected automatically by OCI Resource Manager."
  type        = string
}

variable "compartment_id" {
  description = "OCID of the compartment where resources will be created."
  type        = string
}

variable "region" {
  description = "OCI region identifier (e.g. us-ashburn-1, sa-saopaulo-1)."
  type        = string
}

variable "ssh_public_key" {
  description = "SSH public key that will be authorized on the compute instance."
  type        = string
}

variable "resource_prefix" {
  description = "Prefix applied to the display names of all created resources."
  type        = string
  default     = "demo"
}

variable "vcn_cidr" {
  description = "CIDR block assigned to the VCN."
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnet_cidr" {
  description = "CIDR block assigned to the public subnet."
  type        = string
  default     = "10.0.1.0/24"
}

variable "availability_domain_number" {
  description = "Availability Domain index (1-based) where the instance will be launched."
  type        = number
  default     = 1
}

variable "instance_shape" {
  description = "Compute shape. VM.Standard.E2.1.Micro is Always Free eligible."
  type        = string
  default     = "VM.Standard.E2.1.Micro"
}

variable "instance_ocpus" {
  description = "Number of OCPUs (only used by flexible shapes)."
  type        = number
  default     = 1
}

variable "instance_memory_in_gbs" {
  description = "Memory in GB (only used by flexible shapes)."
  type        = number
  default     = 1
}

variable "instance_os" {
  description = "Operating system to look up for the instance image."
  type        = string
  default     = "Oracle Linux"
}

variable "instance_os_version" {
  description = "OS version to look up for the instance image."
  type        = string
  default     = "8"
}

variable "ssh_ingress_cidr" {
  description = "CIDR allowed to reach the instance on port 22."
  type        = string
  default     = "0.0.0.0/0"
}
