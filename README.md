# Terraform Masterclass: coursework

Hands-on exercises and projects from a Terraform course (AWS), kept as a learning log.
This is **course work, not production code**: some resources are deliberately permissive
to demonstrate a feature (see the notes under project 3 and project 5).

For my own, original infrastructure projects see
[enterprise-cloud-network-automation](https://github.com/samartinezcuello/enterprise-cloud-network-automation)
and [network-automation-lab](https://github.com/samartinezcuello/network-automation-lab).

## Projects (`/projects`)

| Project | What it covers |
|---|---|
| `proj01-s3-static-website` | Static website hosted on S3. |
| `proj02-iam-users` | IAM users and roles generated from a YAML file (`user-roles.yaml`): login profiles and role assume-policies built with `for` expressions. |
| `proj03-import-lambda` | A manually created Lambda function, its IAM role and policy, brought under Terraform with `import` blocks; code packaged with `archive_file`. The function URL is public on purpose, for the exercise. |
| `proj04-rds-module` | Reusable RDS module with input validation (password format) and networking validation (subnets outside the default VPC and tagged private, security groups without IP-based inbound rules). The password is a sensitive variable (`TF_VAR_db_password`). |
| `proj05-tf-cloud-oidc` | Trust between Terraform Cloud and AWS through OIDC: identity provider plus an IAM role that only the allowed organization, project and workspaces can assume. The role uses `AdministratorAccess` for the exercise; a real setup should use least privilege. |

Import blocks in projects 3 and 5 contain the placeholder account ID `123456789012`; replace it with your own.

## Exercises (`/exercises`)

Numbered in the order of the course:

- **Basics:** `01-benefits-iac`, `02-HCL`, `03-first-tf-proyect`
- **Core mechanics:** `04-backends`, `05-providers`, `06-resources`, `07-data-sources`
- **Dynamic logic and data:** `08-input-vars-locals-outputs`, `09-expressions`, `10-functions`, `11-multiple-resources`, `15-object-validation`
- **Modules:** `12-public-modules`, `13-local-modules`
- **State and lifecycle:** `16-state-manipulation`, `17-workspaces`, `18-terraform-cloud`

## Practices

- `.gitignore` excludes local state, `.terraform/` and variable files.
- Provider lock files are committed.
- Secrets are passed through variables, not written in the code.
