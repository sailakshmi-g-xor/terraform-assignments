locals {
  name_prefix = "${var.project_name}-${var.environment}"
}

# Networking module
module "network" {
  source = "./modules/network"

  project_name = local.name_prefix
  vpc_cidr     = var.vpc_cidr
  subnets      = var.subnets
}

# Security module
module "security" {
  source = "./modules/security"

  project_name     = local.name_prefix
  vpc_id           = module.network.vpc_id
  allowed_ssh_cidr = var.allowed_ssh_cidr
}

# Compute module
module "compute" {
  source = "./modules/compute"

  project_name    = local.name_prefix
  instance_type   = var.instance_type
  public_key_path = var.public_key_path

  public_subnet_id  = module.network.subnet_ids["public"]
  private_subnet_id = module.network.subnet_ids["private"]

  public_sg_id  = module.security.public_sg_id
  private_sg_id = module.security.private_sg_id

  public_instance_count  = var.public_instance_count
  private_instance_count = var.private_instance_count

  depends_on = [module.network]
}
