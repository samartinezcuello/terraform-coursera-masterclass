variable "db_password" {
  type        = string
  sensitive   = true
  description = "Master password for the RDS instance. Set it with TF_VAR_db_password; never commit it."
}
