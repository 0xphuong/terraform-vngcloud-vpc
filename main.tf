resource "vngcloud_vserver_network" "this" {
  project_id             = var.project_id
  name                   = var.vpc_name
  cidr                   = var.vpc_cidr
  zone_id                = var.zone_id
  route_table_default_id = var.route_table_default_id
}

resource "vngcloud_vserver_subnet" "this" {
  for_each                  = var.subnets
  project_id                = var.project_id
  name                      = each.value.name
  cidr                      = each.value.cidr
  network_id                = vngcloud_vserver_network.this.id
  zone_id                   = each.value.zone_id
  interface_acl_policy_uuid = each.value.interface_acl_policy_uuid
  route_table_uuid          = each.value.route_table_uuid
}
