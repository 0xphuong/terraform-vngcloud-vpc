# Changelog

All notable changes to this module will be documented here.

Format follows [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).
This project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.0] - 2026-04-26

### Added
- Initial release
- `vngcloud_vserver_network` resource for VPC creation
- `vngcloud_vserver_subnet` resource supporting multiple subnets via `for_each`
- Input validation for CIDR blocks and name length
- Outputs: `vpc_id`, `vpc_name`, `vpc_cidr`, `subnet_ids`, `subnet_cidrs`
- Examples: `basic`, `complete`
- GitHub Actions CI: fmt, validate, tflint, docs check
