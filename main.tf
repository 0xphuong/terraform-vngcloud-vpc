resource "vngcloud_vserver_network" "this" {
  project_id = var.project_id
  name       = var.vpc_name
  cidr       = var.vpc_cidr
}

resource "vngcloud_vserver_subnet" "this" {
  for_each    = var.subnets
  project_id  = var.project_id
  name        = each.value.name
  cidr        = each.value.cidr
  network_id  = vngcloud_vserver_network.this.id
}
