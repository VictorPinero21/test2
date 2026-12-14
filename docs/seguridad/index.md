# Porque utilizamos checkov en vez de Trivy
El 19 de marzo de 2026, un atacante (TeamPCP), usando credenciales robadas, 
publico una version maliciosa de Trivy (v0.69.4) y redirigió 76 de los 77 tags
de `aquasecurity/trivy-action` y los 7 de `aquasecurity/setup-trivy` hacia
commits con malware que robaba credenciales.

Cualquier workflow que usara un tag (`@v0.x`) en lugar de un SHA pudo ejecutar
código del atacante sin que su propio repositorio cambiara.

El ataque se extendió: Checkmarx KICS (otro escáner de IaC) y LiteLLM también
fueron comprometidos en las semanas siguientes.

**Idea clave:** un escáner de seguridad corre en tu CI con acceso a tokens y
secretos, así que también es una superficie de ataque.

## Decisiones aplicadas a este proyecto
|Riesgo                         | Medida                                                                                                                |
|-------------------------------|-----------------------------------------------------------------------------------------------------------------------|
| Tags de actions reescribibles | Fijar todas las actions por **SHA completo** Ej.  npx pin-github-action .github/workflows/<nombre_de_tu_workflow>.yml |
| SHAs obsoletos                | **Dependabot** (`github-actions`) abre PRs de actualización (Ver Ej. en `./github/dependabot.yml`)                    |
| Token con demasiados permisos | `permissions: contents: read` en el workflow                                                                          |
| Dependencias de terceros      | Checkov instalado con `pip` y versión fijada, sin action externa                                                      |
| Credenciales estáticas de AWS | OIDC y credenciales dinámicas en HCP Terraform                                                                        |
| Ejecución duplicada en CI     | Actions solo valida; plan y apply ocurren en HCP                                                                      |

## Checklist ante un incidente similar

1. Identificar qué workflows usaron la herramienta afectada y cuándo.
2. Rotar todos los secretos accesibles desde esos runs.
3. Re-fijar las actions a SHAs verificados.
4. Revisar actividad inusual en GitHub y AWS (CloudTrail).

## Bibliografia 

- Aviso oficial: https://github.com/aquasecurity/trivy/security/advisories/GHSA-69fq-xp46-6x23
- Microsoft Security: análisis del ataque
- GitLab: lecciones de los incidentes de marzo 2026


# Porque gestionamos el terraform.tfstate con HCP Terraform