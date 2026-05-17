terraform {
  required_providers {
    postgresql = {
      source = "cyrilgdn/postgresql"
    }
  }
}

resource "postgresql_database" "tenant_db" {
  name = var.database_name
}

resource "random_password" "db_password" {
  length  = 16
  special = true
}

resource "postgresql_role" "tenant_user" {
  name     = var.db_user
  login    = true
  password = random_password.db_password.result
}

resource "postgresql_grant" "tenant_access" {
  database    = postgresql_database.tenant_db.name
  role        = postgresql_role.tenant_user.name
  object_type = "database"
  privileges  = ["CONNECT"]
}