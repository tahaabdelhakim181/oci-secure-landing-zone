# Reference public/private routing; review cost and permissions before apply.
resource "oci_core_internet_gateway" "public" {
  compartment_id = var.compartment_id
  vcn_id = oci_core_vcn.lab.id
  enabled = true
}
resource "oci_core_nat_gateway" "private" {
  compartment_id = var.compartment_id
  vcn_id = oci_core_vcn.lab.id
}
data "oci_core_services" "regional" {
  filter {
    name = "name"
    values = ["All .* Services In Oracle Services Network"]
    regex = true
  }
}
resource "oci_core_service_gateway" "private" {
  compartment_id = var.compartment_id
  vcn_id = oci_core_vcn.lab.id
  services {
    service_id = data.oci_core_services.regional.services[0].id
  }
}
resource "oci_core_route_table" "public" {
  compartment_id = var.compartment_id
  vcn_id = oci_core_vcn.lab.id
  route_rules {
    destination = "0.0.0.0/0"
    network_entity_id = oci_core_internet_gateway.public.id
  }
}
resource "oci_core_route_table" "private" {
  compartment_id = var.compartment_id
  vcn_id = oci_core_vcn.lab.id
  route_rules {
    destination = "0.0.0.0/0"
    network_entity_id = oci_core_nat_gateway.private.id
  }
  route_rules {
    destination = data.oci_core_services.regional.services[0].cidr_block
    destination_type = "SERVICE_CIDR_BLOCK"
    network_entity_id = oci_core_service_gateway.private.id
  }
}
resource "oci_core_security_list" "empty" {
  compartment_id = var.compartment_id
  vcn_id = oci_core_vcn.lab.id
  display_name = "nsg-only"
}
resource "oci_core_subnet" "public" {
  compartment_id = var.compartment_id
  vcn_id = oci_core_vcn.lab.id
  cidr_block = "10.42.3.0/24"
  route_table_id = oci_core_route_table.public.id
  security_list_ids = [oci_core_security_list.empty.id]
}
