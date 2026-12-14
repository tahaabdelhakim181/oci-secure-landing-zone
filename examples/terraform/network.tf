# Independent reference example; creates a VCN and private subnets only.
# Review plan, tenancy policies and costs before applying.
terraform {
  required_providers {
    oci = {
      source = "oracle/oci"
    }
  }
}
variable "compartment_id" {
  type = string
}
resource "oci_core_vcn" "lab" {
  compartment_id = var.compartment_id
  cidr_blocks = ["10.42.0.0/16"]
  display_name = "reference-vcn"
}
resource "oci_core_subnet" "private" {
  for_each = { app = "10.42.1.0/24", database = "10.42.2.0/24" }
  compartment_id = var.compartment_id
  vcn_id = oci_core_vcn.lab.id
  cidr_block = each.value
  display_name = each.key
  route_table_id = oci_core_route_table.private.id
  security_list_ids = [oci_core_security_list.empty.id]
  prohibit_public_ip_on_vnic = true
}
