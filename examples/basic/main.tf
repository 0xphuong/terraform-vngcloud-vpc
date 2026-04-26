module "vpc" {
  source = "github.com/binhphuongit/terraform-vngcloud-vpc?ref=v1.0.0"

  project_id = var.project_id
  vpc_name   = "basic-vpc"
  vpc_cidr   = "10.0.0.0/16"

  subnets = {
    public = {
      name = "public-subnet"
      cidr = "10.0.1.0/24"
    }
    private = {
      name = "private-subnet"
      cidr = "10.0.2.0/24"
    }
  }
}

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "subnet_ids" {
  value = module.vpc.subnet_ids
}
