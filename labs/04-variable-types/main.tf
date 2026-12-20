module "foundation" {
  source = "../03-modules/modules/foundation"

  project_name              = var.project_name
  environment               = var.environment
  vpc_cidr                  = var.vpc_cidr
  public_subnet_cidrs       = var.public_subnet_cidrs
  availability_zone_indexes = var.availability_zone_indexes
  ssh_cidrs                 = var.ssh_cidrs
  enable_http               = var.enable_http
  ssh_port                  = var.ssh_port
  instance_settings         = var.instance_settings
  common_tags               = var.common_tags
}
