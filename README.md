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

## Tests

```sh
docker compose run --rm cli bin/test.sh
```

`bin/test.sh` checks that:
- `phpcs.xsd` is identical to the installed phpcs schema (refresh it with `cp vendor/squizlabs/php_codesniffer/phpcs.xsd phpcs.xsd` after a phpcs update),
- `base.phpcs.xml` and `fixtures/phpcs.xml` match the schema of the installed phpcs (`vendor/squizlabs/php_codesniffer/phpcs.xsd`),
- the ruleset loads (no missing or renamed sniffs),
- every file in `fixtures/valid` passes without errors or warnings,
- every file in `fixtures/invalid` reports exactly the sniff codes listed in its `.expected` file.

`fixtures/phpcs.xml` extends `base.phpcs.xml` the way a consuming project does. Fixtures live outside `tests/`, because the base ruleset relaxes some sniffs for `tests/*` paths.

When a dependency update changes the reported sniffs, decide whether to keep the new behaviour (update the fixtures or `.expected` files) or exclude the sniff in `base.phpcs.xml`.

CI runs the same script on every supported PHP version (`.github/workflows/ci.yml`).
