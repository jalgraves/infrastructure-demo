# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

module "aurora" {
  source = "../modules/aurora"

  for_each = {
    for db_name, db in local.configs.databases : db_name => db
  }

  cluster_identifier     = each.value.cluster_identifier
  engine                 = each.value.engine
  engine_version         = each.value.engine_version
  database_name          = each.value.database_name
  master_username        = each.value.master_username
  instance_class         = each.value.instance_class
  instance_count         = each.value.instance_count
  subnet_ids             = each.value.subnet_ids
  vpc_security_group_ids = each.value.vpc_security_group_ids

  tags = {
    Environment = "production"
  }
}
