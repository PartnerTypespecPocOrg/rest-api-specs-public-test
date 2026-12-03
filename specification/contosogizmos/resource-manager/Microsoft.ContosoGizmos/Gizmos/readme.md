# Contoso Gizmos

> see https://aka.ms/autorest

This is the AutoRest configuration file for Contoso Gizmos.

## Configuration

### Basic Information

This is a TypeSpec project, so this readme sets the default tag and points tools such as documentation and Swagger APIView generation to the emitted OpenAPI file. SDK code generation uses the native TypeSpec configuration in `tspconfig.yaml`.

```yaml
openapi-type: arm
openapi-subtype: rpaas
tag: package-preview-2026-10-01
```

### Tag: package-preview-2026-10-01

These settings apply only when `--tag=package-preview-2026-10-01` is specified on the command line.

```yaml $(tag) == 'package-preview-2026-10-01'
input-file:
  - preview/2026-10-01-preview/contoso-gizmos.json
```

---

<!-- public submission test -->
