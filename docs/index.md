# AWS 3-Tier Resilient Architecture
## Propósito
Proyecto práctico para demostrar y poner a prueba los conocimientos de **Terraform Associate (004)**
y practicar los dominios de **AWS Solutions Architect Associate (SAA-C03)**
construyendo una infraestructura real, versionada y reproducible.

## Enunciado

Diseñar y desplegar, como código, una infraestructura en AWS que:

- **Sobreviva a un outage**: caída completa de una AZ sin pérdida de servicio.
- **Soporte picos de tráfico**: escala automáticamente según la demanda.
- **Se recupere sola**: elimina instancias no saludables y conmuta la base de datos sin intervención.

## Requisitos de diseño

| Objetivo             | Solución                                                                                      |
|----------------------|-----------------------------------------------------------------------------------------------|
| Alta disponibilidad  | VPC con subnets públicas y privadas en 2 AZ, 2 NAT GW                                         |
| Distribución y salud | ALB con health checks sobre el ASG                                                            |
| Elasticidad y coste  | Auto Scaling: out CPU > 70 %, in CPU < 40 % (hasta ~40 % menos coste que capacidad fija 24/7) |
| Datos resilientes    | RDS Multi-AZ con failover automático                                                          |
| Contenido estático   | S3 + CloudFront (OAC)                                                                         |
| Observabilidad       | CloudWatch: dashboard, alarmas y SNS para detectar incidencias antes que el cliente           |


## Enfoque Terraform

- Módulos reutilizables (`network`, `security`, `compute`, `database`, `storage_cdn`, `monitoring`).
- State remoto y ejecución en HCP Terraform (Project + workspaces por entorno).
- CI en GitHub Actions: `fmt`, `validate`, `tflint` y escaneo de seguridad.
- Credenciales dinámicas (OIDC) y sin secretos en código ni state.

## Fuera de alcance

Multi-región, DR entre regiones, contenedores/serverless y dominio propio con HTTPS (ampliable más adelante).

## Aviso de costes

NAT Gateway, RDS Multi-AZ y ALB no entran en free tier. Ejecutar `terraform destroy` al terminar cada sesión.