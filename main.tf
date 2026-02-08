resource "google_compute_instance" "Instance" {
	name = local.InstanceName
	can_ip_forward = local.CanIpForward
	zone = local.ZoneName
	machine_type = local.MachineType
	boot_disk {
		device_name = "persistent-disk-0"
		auto_delete = true
		initialize_params {
			image = data.google_compute_image.Image.id
		}
	}
	allow_stopping_for_update = true
	network_interface {
		network = data.google_compute_network.Eth0VpcNetwork.self_link
		subnetwork = data.google_compute_subnetwork.Eth0Subnet.self_link
		access_config {
			nat_ip = google_compute_address.Eth0PublicIpAddress.address
			network_tier = "PREMIUM"
		}
	}
	metadata = {
		Owner = local.UserEmailTag
		Project = local.UserProjectTag
		serial-port-enable = local.SerialPortEnable
		user-data = local.init_cli
	}
	tags = local.NetworkTargetTags
	labels = {
		owner = replace(replace(local.UserEmailTag, ".", "-"), "@", "-")
		project = lower(local.UserProjectTag)
	}
}

resource "google_compute_address" "Eth0PublicIpAddress" {
	name = local.Eth0PublicIpAddressName
	region = local.RegionName
	network_tier = "PREMIUM"
	address_type = "EXTERNAL"
}

resource "time_sleep" "SleepDelay" {
	create_duration = local.SleepDelay
	depends_on = [
		google_compute_instance.Instance
	]
}
