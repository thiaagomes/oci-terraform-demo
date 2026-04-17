terraform {
  required_version = ">= 1.5"

  required_providers {
    oci = {
      source  = "oracle/oci"
      version = ">= 5.0.0"
    }
  }
}

# Authentication is injected automatically when running inside OCI Resource
# Manager. For local runs, provide auth via the OCI CLI config file
# (~/.oci/config), environment variables, or instance principals.
provider "oci" {
  region       = var.region
  tenancy_ocid = var.tenancy_ocid
}
