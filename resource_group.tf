module "resource_group" {
  source = "github.com/AlaminWcloud/terraform-azure-resourcegroup.git"

  resource_group_name = var.resource_group_name
  project_name        = var.project_name
} 