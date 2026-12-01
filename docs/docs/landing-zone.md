# Diseño multi-cuenta (Landing Zone)

Estado: diseño de referencia. Mi cuenta de laboratorio representa una cuenta de la OU Sandbox.

## Estructura

```mermaid
flowchart TB
  MGMT[Management account<br/>solo facturación y Organizations]
  MGMT --> SEC[OU Security]
  MGMT --> INF[OU Infrastructure]
  MGMT --> WRK[OU Workloads]
  MGMT --> SBX[OU Sandbox]
  SEC --> LOG[Log Archive<br/>CloudTrail y Config centralizados]
  SEC --> AUD[Audit<br/>Security Hub y GuardDuty]
  INF --> NET[Network<br/>Transit Gateway y salida a internet]
  INF --> SHD[Shared Services<br/>CI/CD y artefactos]
  WRK --> DEV[loan-origination-dev]
  WRK --> PRD[loan-origination-prod]
  SBX --> LAB[Cuenta de laboratorio]
```

## Decisiones clave
- **Control Tower** crea la Landing Zone y las cuentas Log Archive y Audit.
- **Acceso humano:** IAM Identity Center federado con el directorio del banco (por ejemplo, Entra ID), con permission sets por rol. Sin usuarios IAM para personas.
- **Auditoría:** un trail de CloudTrail para toda la organización, que escribe en un bucket de Log Archive con Object Lock.
- **Red:** la cuenta Network concentra Transit Gateway, la salida a internet y los endpoints compartidos.
- **Separación de ambientes:** dev y prod en cuentas distintas, para limitar el impacto de un error.

## Guardrails (SCP)
Ejemplo: impedir el uso de regiones no autorizadas.

```json
{
  "Version": "2012-10-17",
  "Statement": [{
    "Sid": "DenyOutsideAllowedRegions",
    "Effect": "Deny",
    "NotAction": ["iam:*", "organizations:*", "sts:*", "support:*", "budgets:*", "cloudfront:*", "route53:*"],
    "Resource": "*",
    "Condition": {
      "StringNotEquals": { "aws:RequestedRegion": ["us-east-2", "sa-east-1"] }
    }
  }]
}
```

Otros guardrails: impedir que se detenga CloudTrail, que se use el usuario root y que una cuenta salga de la organización.

## Diferencia con mi laboratorio
Mi cuenta usa la nueva experiencia de AWS: AWS administra la organización y sus SCP, así que no puedo crear las mías. Este diseño documenta cómo lo haría en un banco.