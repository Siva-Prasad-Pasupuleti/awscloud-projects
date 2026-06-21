module "iam" {

  source = "../../modules/iam"

  developers     = var.developers
  readonly_users = var.readonly_users
  admin_users    = var.admin_users
}
