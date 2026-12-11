# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

resource "aws_vpclattice_service_network" "this" {
  # A logical boundary that groups services, resources, and associated VPCs, and
  # can be shared across accounts via AWS Resource Access Manager (AWS RAM)
  for_each = {
    for service_network_name, service_network_config in local.configs.vpc_lattice.service_networks : service_network_name => service_network_config
  }
  name      = each.key
  auth_type = each.value.auth_type
  tags      = each.value.tags
}
