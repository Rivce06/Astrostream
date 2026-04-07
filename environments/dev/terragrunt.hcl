include "root" {
  path = find_in_parent_folders()
}

terraform {
  source = "../../modules/dev"
}

inputs = {
  is_production = false
}