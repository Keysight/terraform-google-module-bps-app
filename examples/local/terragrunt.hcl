include "provider" {
	path = find_in_parent_folders("provider.hcl")
}

terraform {
	source = "../.."
}

inputs = {
	Eth0SubnetName = "keysight-mgnt"
	Eth0VpcNetworkName = "keysight-vpc"
}
