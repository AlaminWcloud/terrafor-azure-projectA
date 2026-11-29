module "resource_group" {
  source              = "/Users/macbook/modules/terraform-azure-resourcegroup"
  resource_group_name = var.resource_groupe_name
  project_name        = var.project_name
} 