## Contexto de negocio
Una empresa ofrece un servicio digital cuya disponibilidad es crítica para sus operaciones y la experiencia de sus clientes.

A medida que el negocio crece, también lo hacen el número de usuarios, las transacciones y la demanda sobre la plataforma. Una interrupción del servicio, una degradación del rendimiento durante períodos de alta demanda o una pérdida de datos pueden traducirse en pérdidas económicas, insatisfacción de los clientes y daño reputacional.

La empresa necesita una plataforma cloud capaz de garantizar la continuidad del negocio, adaptarse dinámicamente a las necesidades de demanda y recuperarse automáticamente ante incidentes, reduciendo al mínimo la intervención operativa.

## Objetivo del proyecto
Diseñar e implementar una infraestructura en AWS, completamente definida como código (IaC), que permita:
- Garantizar la continuidad del servicio: mantener la aplicación operativa incluso ante la caída completa de una zona de disponibilidad (AZ), evitando que un fallo localizado provoque una interrupción del negocio.
- Absorber picos de demanda: adaptar automáticamente la capacidad de la plataforma al volumen de usuarios y transacciones, manteniendo un rendimiento adecuado sin sobredimensionar los recursos permanentemente.
- Minimizar el impacto de los incidentes: detectar y reemplazar automáticamente componentes defectuosos, así como recuperar el acceso a los datos mediante mecanismos de failover, reduciendo los tiempos de recuperación.
- Optimizar los costes operativos: utilizar los recursos necesarios en cada momento, evitando pagar por capacidad que el negocio no necesita.

## Criterios de éxito
La solución se considerará satisfactoria si demuestra que:
1. La caída de una AZ no provoca la indisponibilidad completa del servicio.
2. La infraestructura escala automáticamente ante incrementos de tráfico.
3. Las instancias no saludables se sustituyen sin intervención manual.
4. La base de datos puede realizar un failover automático.
5. La infraestructura puede reconstruirse de forma reproducible a partir del código Terraform.
