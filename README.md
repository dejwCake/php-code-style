# PHP coding standard

This repository contains rules for coding standard for PHP projects.
  
## Usage
Create `.phpcs.xml` file in your project and extend `base.phpcs.xml`. Base configuration contains base rules which can be extended in your project.

## Development

Run Composer in Docker (no local PHP/Composer needed):

```sh
docker compose run --rm cli composer update
```

The `cli` container runs as UID/GID 1000 by default; override with `UID=$(id -u) GID=$(id -g) docker compose run --rm cli ...` if yours differ.

Notes:
- For local development only; in CI/CD prefer reproducible installs (composer install) rather than updates.
- If your local PHP version differs from the target platform, you may temporarily use `--ignore-platform-reqs`, but avoid committing such changes without verifying compatibility.
