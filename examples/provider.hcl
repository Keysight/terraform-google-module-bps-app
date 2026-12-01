locals {
	root = read_terragrunt_config(find_in_parent_folders("root.hcl"))
}

generate "provider" {
	path = "provider.tf"
	if_exists = "overwrite"

	contents = <<EOF
provider "google" {
	credentials = "${local.root.inputs.Credentials}"
	project = "${local.root.inputs.ProjectId}"
	region = "${local.root.inputs.RegionName}"
	zone = "${local.root.inputs.ZoneName}"
}
EOF
}
