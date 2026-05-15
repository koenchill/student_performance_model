@'
# Security Group Rules

## Purpose

Security group for the Student Performance Model EC2 deployment.

## Inbound Rules

| Type | Protocol | Port | Source | Purpose |
|---|---|---:|---|---|
| SSH | TCP | 22 | My IP only | Admin access to EC2 |
| Custom TCP | TCP | 8080 | My IP only or approved CIDR | Flask app access |

## Outbound Rules

| Type | Protocol | Port | Destination | Purpose |
|---|---|---:|---|---|
| All traffic | All | All | 0.0.0.0/0 | Pull packages and Docker images |

## Notes

Do not expose SSH to 0.0.0.0/0.

For demo use, restrict app port 8080 to your IP.

For production, place the app behind a load balancer, use HTTPS, and avoid direct public app access.
'@ | Set-Content -Path aws\security_group_rules.md