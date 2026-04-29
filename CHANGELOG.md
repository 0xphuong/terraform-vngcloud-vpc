# Changelog

All notable changes to this module will be documented here.

Format follows [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).
This project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.1.0] - 2026-04-29

### Added
- `zone_id` variable (Optional) — zone for VPC and subnets (e.g. `HCM03-1A`)
- `route_table_default_id` variable (Optional) — associate a default route table with the VPC
- `interface_acl_policy_uuid` per-subnet field (Optional) — ACL policy for subnet interface
- `route_table_uuid` per-subnet field (Optional) — custom route table per subnet
- `vpc_zone_id` output
- `zone_id` field in `subnets` object (Optional) — override zone per subnet

### Changed
- `subnets` variable: object type extended with `optional()` fields (backward compatible)
- Provider version constraint bumped: `>= 1.2.7` → `>= 1.3.11`
- Examples: source URL updated from `binhphuongit` → `0xphuong`, ref bumped to `v1.1.0`

## [1.0.0] - 2026-04-26

### Added
- Initial release
- `vngcloud_vserver_network` resource for VPC creation
- `vngcloud_vserver_subnet` resource supporting multiple subnets via `for_each`
- Input validation for CIDR blocks and name length
- Outputs: `vpc_id`, `vpc_name`, `vpc_cidr`, `subnet_ids`, `subnet_cidrs`
- Examples: `basic`, `complete`
- GitHub Actions CI: fmt, validate, tflint, docs check
