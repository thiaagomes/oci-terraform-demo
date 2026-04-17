# oci-terraform-demo

Minimal Terraform project that provisions a small network + compute footprint on
Oracle Cloud Infrastructure (OCI). Designed to be deployed either from the
Terraform CLI or uploaded as a stack into **OCI Resource Manager (ORM)**.

## What it creates

- 1 Virtual Cloud Network (VCN)
- 1 Internet Gateway + public route table
- 1 public subnet
- 1 Network Security Group (NSG) allowing inbound SSH (TCP 22) and all egress
- 1 Compute Instance (VM) attached to the public subnet and NSG

## Requirements

- Terraform `>= 1.5`
- OCI provider `>= 5.0.0` (installed automatically)
- An OCI tenancy with a compartment you can deploy into
- An SSH public key

## Project layout

```
.
├── main.tf                  # Resources (VCN, subnet, NSG, instance, ...)
├── provider.tf              # Terraform + OCI provider configuration
├── variables.tf             # Input variables
├── outputs.tf               # Useful outputs (IPs, OCIDs, SSH command)
├── terraform.tfvars.example # Example values for local CLI runs
├── schema.yaml              # ORM UI schema
├── .gitignore
└── README.md
```

## Inputs

| Variable | Description | Default |
|---|---|---|
| `tenancy_ocid` | Tenancy OCID (auto-filled by ORM) | — |
| `compartment_id` | Compartment OCID where resources are created | — |
| `region` | OCI region (e.g. `sa-saopaulo-1`) | — |
| `ssh_public_key` | SSH public key authorized on the VM | — |
| `resource_prefix` | Prefix for display names | `demo` |
| `vcn_cidr` | VCN CIDR | `10.0.0.0/16` |
| `subnet_cidr` | Public subnet CIDR | `10.0.1.0/24` |
| `ssh_ingress_cidr` | CIDR allowed to reach port 22 | `0.0.0.0/0` |
| `availability_domain_number` | AD index (1-based) | `1` |
| `instance_shape` | Compute shape | `VM.Standard.E2.1.Micro` |
| `instance_ocpus` | OCPUs (flex shapes only) | `1` |
| `instance_memory_in_gbs` | Memory GB (flex shapes only) | `1` |
| `instance_os` | OS family for image lookup | `Oracle Linux` |
| `instance_os_version` | OS version for image lookup | `8` |

## Outputs

| Output | Description |
|---|---|
| `vcn_id` | OCID of the VCN |
| `subnet_id` | OCID of the public subnet |
| `nsg_id` | OCID of the SSH NSG |
| `instance_id` | OCID of the compute instance |
| `instance_public_ip` | Public IP assigned to the VM |
| `instance_private_ip` | Private IP of the VM |
| `ssh_command` | Ready-to-run SSH command (Oracle Linux default user `opc`) |

## Deploy with the Terraform CLI

1. Configure OCI auth — easiest is the OCI CLI config file at `~/.oci/config`
   (`oci setup config`). Environment variables or instance principals also work.
2. Copy the example tfvars file and edit it:
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```
3. Initialize, review, and apply:
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```
4. Connect to the VM:
   ```bash
   ssh opc@$(terraform output -raw instance_public_ip)
   ```
5. Tear down:
   ```bash
   terraform destroy
   ```

## Deploy via OCI Resource Manager (ORM)

This project is ready to be packaged as an ORM stack — no local-only
dependencies, and `schema.yaml` provides the UI form.

1. Zip the repository contents (not the parent folder):
   ```bash
   zip -r oci-terraform-demo.zip . -x ".git/*" ".terraform/*" "*.tfstate*" "terraform.tfvars"
   ```
2. In the OCI Console, go to **Developer Services → Resource Manager → Stacks**
   and click **Create stack**.
3. Select **My configuration** → **.zip file** and upload the zip.
4. Choose the compartment and region for the stack.
5. Fill out the variables shown by `schema.yaml` (compartment, region, SSH
   public key, etc.) and click **Next → Create**.
6. On the stack page, run **Plan** and, once it looks good, **Apply**.
7. After the apply completes, the outputs (public IP, VCN OCID, subnet OCID,
   NSG OCID, SSH command) appear on the **Job details → Outputs** tab.

To remove everything, run **Destroy** from the same stack page.

## Notes

- `VM.Standard.E2.1.Micro` is Always Free eligible in most regions. For flex
  shapes, `instance_ocpus` and `instance_memory_in_gbs` are honored.
- The NSG rule defaults to `0.0.0.0/0` for SSH — tighten `ssh_ingress_cidr` to
  your office/home CIDR for anything other than a throwaway demo.
