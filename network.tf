module "network" {
  source            = "app.terraform.io/polaristechverse/network/aws"
  version           = "1.0.0"
  vpc_cidr          = "192.168.0.0/16"
  vpc_name          = "polaris"
  publicsubnetCIDR  = ["192.168.1.0/24", "192.168.2.0/24", "192.168.3.0/24"]
  privatesubnetCIDR = ["192.168.10.0/24", "192.168.20.0/24", "192.168.30.0/24","192.168.40.0/24"]
  az                = ["ap-south-1a", "ap-south-1b", "ap-south-1c"]
  env               = "Prod"
  NGW               = module.nat.ngw_id
}
