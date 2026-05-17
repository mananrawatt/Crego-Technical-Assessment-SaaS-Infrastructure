terraform {
  required_version = ">= 1.5"

  required_providers {
    postgresql = {
      source  = "cyrilgdn/postgresql"
      version = "~> 1.21"
    }

    random = {
      source  = "hashicorp/random"
      version = "~> 3.5"
    }
  }
}

provider "postgresql" {
  host     = "cloudsql-host"
  port     = 5432
  username = "admin"
  password = "password"
  sslmode  = "require"
}

module "acme_corp" {
  source        = "./modules/tenant-db"
  database_name = "acme_corp_db"
  db_user       = "acme_corp_user"
}