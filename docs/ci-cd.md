# Pipeline CI/CD: de dev a prod

```mermaid
flowchart LR
  dev(["Dev"]) -->|"push rama feature"| pr["Pull Request"]

  subgraph gh["GitHub"]
    pr --> ga
    subgraph ga["GitHub Actions (sin credenciales AWS)"]
      direction TB
      fmt["terraform fmt -check"] --> val["init -backend=false + validate"]
      val --> lint["tflint"]
      lint --> scan["trivy config / checkov"]
    end
    ga --> chk{"Required checks OK?"}
    pr -->|"webhook VCS"| spec
    spec --> chk
    chk -->|"No"| fix["Corregir y push"]
    fix --> pr
    chk -->|"Si + review"| merge["Merge a main"]
  end

  subgraph hcp["HCP Terraform"]
    direction TB
    spec["Plan especulativo (solo lectura)"]
    run["Run real: plan"]
    appr{"Aprobacion manual (prod) / auto (dev)"}
    apply["Apply"]
    run --> appr --> apply
  end

  merge -->|"webhook VCS"| run
  apply -->|"OIDC: credenciales dinamicas"| aws[("AWS")]
  spec -.->|"OIDC solo lectura"| aws
  apply -->|"guarda"| state[("State remoto")]
```

## Comandos usados en GitHub Actions

Tres puntos que suelen confundirse:

1. **`terraform init -backend=false`** no inicia el backend, lo omite. Solo descarga providers y módulos. Sin este `init`, `validate` falla.
2. **`terraform validate`** no es solo sintaxis. Usa los schemas de los providers para comprobar:
    - que el tipo de recurso existe (`aws_vpc` vs `aws_vcp`)
    - que los argumentos son válidos y no faltan los obligatorios
    - que los tipos coinciden (string vs number)
    - que las referencias entre recursos, variables y módulos existen

    No comprueba valores reales contra AWS (CIDR duplicado, AMI inexistente, permisos): eso lo detecta el plan en HCP.
3. **`terraform fmt -check`** no formatea: devuelve exit code ≠ 0 si hay archivos mal formateados y hace fallar el job. Formatear (`terraform fmt`) se hace en local o con `pre-commit`.