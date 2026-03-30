module "elb" {
  source         = "app.terraform.io/polaristechverse/elb/aws"
  version        = "1.0.0"
  env            = module.network.env
  vpc_name       = module.network.vpc_name
  vpc_id         = module.network.vpc_id
  PrivateServers = module.instance.PrivateServer_ID
  PublicServers  = module.instance.PublicServer_ID
  Public_subnets = module.network.PublicSubnetID
  sg_id          = module.security.sg_id
}
