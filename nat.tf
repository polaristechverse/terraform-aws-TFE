module "nat" {
  source          = "app.terraform.io/polaristechverse/nat/aws"
  version         = "1.0.0"
  env             = module.network.env
  Public_Subnet_1 = module.network.PublicSubnetID_1
  vpc_name        = module.network.vpc_name
}
