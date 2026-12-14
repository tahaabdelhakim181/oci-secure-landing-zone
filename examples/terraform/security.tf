# Stateful reference policy. Attach each NSG to its corresponding VNIC or LB.
resource "oci_core_network_security_group" "tier" {
  for_each = toset(["lb", "app", "db"])
  compartment_id = var.compartment_id
  vcn_id = oci_core_vcn.lab.id
  display_name = each.key
}
locals {
  flows = {
    web_http = { from = "internet", to = "lb", port = 80 }
    web_https = { from = "internet", to = "lb", port = 443 }
    backend = { from = "lb", to = "app", port = 80 }
    postgres = { from = "app", to = "db", port = 5432 }
  }
}
resource "oci_core_network_security_group_security_rule" "ingress" {
  for_each = local.flows
  network_security_group_id = oci_core_network_security_group.tier[each.value.to].id
  direction = "INGRESS"
  protocol = "6"
  source_type = each.value.from == "internet" ? "CIDR_BLOCK" : "NETWORK_SECURITY_GROUP"
  source = each.value.from == "internet" ? "0.0.0.0/0" : oci_core_network_security_group.tier[each.value.from].id
  tcp_options {
    destination_port_range {
      min = each.value.port
      max = each.value.port
    }
  }
}
resource "oci_core_network_security_group_security_rule" "egress" {
  for_each = { for k,v in local.flows : k => v if v.from != "internet" }
  network_security_group_id = oci_core_network_security_group.tier[each.value.from].id
  direction = "EGRESS"
  protocol = "6"
  destination_type = "NETWORK_SECURITY_GROUP"
  destination = oci_core_network_security_group.tier[each.value.to].id
  tcp_options {
    destination_port_range {
      min = each.value.port
      max = each.value.port
    }
  }
}
