# Por qué el state vive en HCP Terraform

## El problema

El `terraform.tfstate` contiene el estado completo de la infraestructura y,
muchas veces, **valores sensibles en texto plano** (contraseñas de RDS,
claves generadas, ARNs, IDs). Tratarlo como un archivo más es un riesgo.

## Qué evitamos

- Subirlo a git: queda en el historial para siempre.
- Dejarlo en local: sin copia, sin control de acceso, sin bloqueo.
- Compartirlo a mano: versiones divergentes y corrupción del state.

## Qué aporta HCP Terraform

| Riesgo | Control |
|---|---|
| Lectura no autorizada | Acceso por equipos y permisos por workspace |
| Exposición en tránsito/reposo | Cifrado del state en tránsito y en reposo |
| Ejecuciones simultáneas | Bloqueo (locking) del state durante cada run |
| Cambios sin trazabilidad | Historial de versiones del state y de los runs |
| Secretos en el código | Variables marcadas como *sensitive* |

!!! warning "Aun así, el state sigue siendo sensible"
    Cifrado no significa que cualquiera pueda leerlo. Limita quién tiene
    permiso de lectura del state en cada workspace.

## Decisión

State remoto y ejecución en HCP Terraform, con un workspace por entorno.