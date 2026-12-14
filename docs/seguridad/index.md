# Seguridad

Decisiones de seguridad del proyecto y el porqué de cada una.

<div class="grid cards" markdown>

- :material-database-lock: **Estado de Terraform**

    ---

    Por qué `terraform.tfstate` vive en HCP Terraform y no en git ni en local.

    [:octicons-arrow-right-24: Leer](estado-terraform.md)

- :material-key-chain: **Credenciales dinámicas**

    ---

    OIDC entre GitHub/HCP Terraform y AWS, sin claves de larga duración.

    [:octicons-arrow-right-24: Leer](credenciales-oidc.md)

- :material-shield-check: **CI y escaneo**

    ---

    `fmt`, `validate`, `tflint` y escaneo de seguridad en cada PR.

    [:octicons-arrow-right-24: Leer](cicd-escaneo.md)

</div>