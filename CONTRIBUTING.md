# Contributing

## Development Setup

```bash
# Install tools
brew install terraform tflint terraform-docs

# Clone repo
git clone https://github.com/binhphuongit/terraform-vngcloud-vpc.git
cd terraform-vngcloud-vpc
```

## Making Changes

1. Create a branch: `git checkout -b feature/your-feature`
2. Make changes
3. Run checks locally:

```bash
terraform fmt -recursive
terraform init -backend=false
terraform validate
tflint --recursive
```

4. Update `CHANGELOG.md` under `[Unreleased]`
5. Open a Pull Request against `main`

## Versioning

This module uses [Semantic Versioning](https://semver.org):

- `PATCH` (1.0.x): Bug fixes, no interface change
- `MINOR` (1.x.0): New features, backwards compatible
- `MAJOR` (x.0.0): Breaking changes

## Release Process

1. Update `CHANGELOG.md` — move `[Unreleased]` entries to the new version section
2. Merge PR to `main`
3. Create and push a tag: `git tag v1.1.0 && git push origin v1.1.0`
4. GitHub Actions will automatically create a GitHub Release
