module "vpc" {
  source = "github.com/0xphuong/terraform-vngcloud-vpc?ref=v1.1.0"

  project_id = var.project_id
  vpc_name   = "prod-vpc"
  vpc_cidr   = "10.0.0.0/16"
  zone_id    = "HCM03-1A"

  subnets = {
    public_subnet = {
      name    = "public-subnet"
      cidr    = "10.0.235.0/24"
      zone_id = "HCM03-1A"
    }
    private_subnet = {
      name    = "private-subnet"
      cidr    = "10.0.237.0/24"
      zone_id = "HCM03-1A"
    }
    database_subnet = {
      name    = "database-subnet"
      cidr    = "10.0.238.0/24"
      zone_id = "HCM03-1B"
    }
    open_subnet = {
      name    = "open-subnet"
      cidr    = "10.0.239.0/24"
      zone_id = "HCM03-1B"
    }
    soc_subnet = {
      name    = "soc-subnet"
      cidr    = "10.28.236.0/24"
      zone_id = "HCM03-1A"
    }
  }
}

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "subnet_ids" {
  value = module.vpc.subnet_ids
}

output "subnet_cidrs" {
  value = module.vpc.subnet_cidrs
}
