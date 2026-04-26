# terraform-vngcloud-vpc

Terraform module to create a **VPC (Network)** and **Subnets** on [VNG Cloud](https://vngcloud.vn).

## Features

- Creates a VNG Cloud network (VPC)
- Creates one or more subnets via a map input
- Input validation for CIDR blocks and resource names
- Outputs all resource IDs and CIDRs for use by other modules

## Usage

### Basic

```hcl
module "vpc" {
  source = "github.com/binhphuongit/terraform-vngcloud-vpc?ref=v1.0.0"

  project_id = "pro-xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
  vpc_name   = "my-vpc"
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
```

### Complete (production)

```hcl
module "vpc" {
  source = "github.com/binhphuongit/terraform-vngcloud-vpc?ref=v1.0.0"

  project_id = var.project_id
  vpc_name   = "prod-vpc"
  vpc_cidr   = "10.0.0.0/16"

  subnets = {
    public_subnet = {
      name = "public-subnet"
      cidr = "10.0.235.0/24"
    }
    private_subnet = {
      name = "private-subnet"
      cidr = "10.0.237.0/24"
    }
    database_subnet = {
      name = "database-subnet"
      cidr = "10.0.238.0/24"
    }
  }
}

# Reference outputs in other modules
output "vpc_id"     { value = module.vpc.vpc_id }
output "subnet_ids" { value = module.vpc.subnet_ids }
```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.3.0 |
| vngcloud | >= 1.2.7 |

## Providers

| Name | Version |
|------|---------|
| vngcloud | >= 1.2.7 |

## Resources

| Name | Type |
|------|------|
| vngcloud_vserver_network.this | resource |
| vngcloud_vserver_subnet.this | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| project\_id | VNG Cloud project ID | `string` | — | yes |
| vpc\_name | Name of the VPC (3–50 characters) | `string` | — | yes |
| vpc\_cidr | CIDR block for the VPC (e.g. 10.0.0.0/16) | `string` | — | yes |
| subnets | Map of subnets to create. Key is logical name, value contains `name` and `cidr` | `map(object({ name=string, cidr=string }))` | `{}` | no |
| tags | Additional tags (reserved for future use) | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| vpc\_id | The ID of the VPC |
| vpc\_name | The name of the VPC |
| vpc\_cidr | The CIDR block of the VPC |
| subnet\_ids | Map of subnet logical name => subnet ID |
| subnet\_cidrs | Map of subnet logical name => subnet CIDR |
<!-- END_TF_DOCS -->

## Examples

- [Basic](./examples/basic) — minimal setup with 2 subnets
- [Complete](./examples/complete) — production setup with 5 subnets

## Contributing

See [CONTRIBUTING.md](./CONTRIBUTING.md).

## Changelog

See [CHANGELOG.md](./CHANGELOG.md).

## License

[MIT](./LICENSE)
