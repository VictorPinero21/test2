 # diagramas Mermaid (infra + pipeline)
```mermaid
 flowchart TB
  user(["Usuarios"])
  cf["CloudFront"]
  s3[("S3 - contenido estatico (OAC)")]
  user --> cf
  cf -->|"/static/*"| s3
  cf -->|"/* dinamico"| alb

  subgraph vpc["VPC 10.0.0.0/16"]
    igw["Internet Gateway"]
    alb["ALB (multi-AZ)"]
    asg{{"Auto Scaling Group<br/>out: CPU > 70% / in: CPU < 40%"}}

    subgraph az1["AZ-a"]
      subgraph pub1["Subnet publica A"]
        nat1["NAT GW A"]
      end
      subgraph app1["Subnet privada app A"]
        ec2a["EC2"]
      end
      subgraph db1["Subnet privada datos A"]
        rdsp[("RDS Primary")]
      end
    end

    subgraph az2["AZ-b"]
      subgraph pub2["Subnet publica B"]
        nat2["NAT GW B"]
      end
      subgraph app2["Subnet privada app B"]
        ec2b["EC2"]
      end
      subgraph db2["Subnet privada datos B"]
        rdss[("RDS Standby")]
      end
    end
  end

  igw --- alb
  alb --- pub1
  alb --- pub2
  alb -->|"health checks"| ec2a
  alb -->|"health checks"| ec2b
  asg -.-> ec2a
  asg -.-> ec2b
  ec2a --> rdsp
  ec2b --> rdsp
  rdsp <-.->|"replicacion sincrona"| rdss
  ec2a --> nat1
  ec2b --> nat2
  nat1 --> igw
  nat2 --> igw

  cw["CloudWatch: metricas, dashboard, alarmas"]
  sns["SNS: notificaciones"]
  alb -.-> cw
  ec2a -.-> cw
  ec2b -.-> cw
  rdsp -.-> cw
  cw -->|"alarma CPU"| asg
  cw --> sns
```