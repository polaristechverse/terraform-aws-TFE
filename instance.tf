module "instance" {
  source  = "app.terraform.io/polaristechverse/instance/aws"
  version = "1.0.0"
  ami = {
    "us-east-1"  = "ami-0ec10929233384c7f"
    "ap-south-1" = "ami-05d2d839d4f73aafb"
    "ap-south-2" = "ami-070e5bd3ff10324f8"
  }
  env    = module.network.env
  region = var.region
  key = {
    "ap-south-2" = "Desktop_Key"
    "ap-south-1" = "Laptop_key"
    "us-east-1"  = "Dummy_Key"
  }
  public_subnet_id  = module.network.PublicSubnetID
  private_subnet_id = module.network.PrivateSubnetID
  sg_id             = module.security.sg_id
  vpc_name          = module.network.vpc_name
  type              = "t3.micro"
  depends_on        = [module.network]
}
