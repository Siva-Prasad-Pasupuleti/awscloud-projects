module "secrets" {

  source = "../../modules/secrets"

  project_name = var.project_name

  secrets = var.secrets
}
