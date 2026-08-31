# Torizon IO API

> ⚠️ **Warning:** </br>
> This project is experimental and developed as part of the Torizon Innovation initiative. This software is not tested for production use. Feedback and contributions are welcomed.

This package contains a set of utilities to help make requests to the Torizon IO API.

If you want to know more about check [Toradex IO API specification](https://app.torizon.io/api/docs-2.0/torizon-2.0-openapi.yaml).

## Development Prerequisites

- curl
- Python 3.8 or higher
- pip
- Docker

### Python dependencies

```bash
pipx install poetry
```

### Generate OpenAPI client

`generate.sh` fetches the specification and regenerates `generated/` with the
given version, defaulting to the one already set in `generated/pyproject.toml`:

```bash
VERSION=x.x.x ./generate.sh
```

> ⚠️ **Warning:** </br>
> Replace `x.x.x` with the desired version.

The specification is OpenAPI 3.1 and describes nullable free-form values as
`anyOf: [{}, {type: 'null'}]`, which the Python generator turns into references
to an `AnyOf` model it never defines. `normalize_spec.py` rewrites those schemas
to the equivalent free-form `{}` before the client is generated.

### Build package

```bash
cd generated
poetry build
```

### Publish package

```bash
poetry run twine upload --config-file ../.pypirc dist/*
```

> ⚠️ **Warning:** </br>
> Does not forget to create a `.pypirc` file with the correct credentials.
