include "root" {
  path = find_in_parent_folders()
}

terraform {
  source = "../../modules/prod"
}

inputs = {
  is_production = true
}