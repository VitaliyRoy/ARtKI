terraform {
  required_providers {
    virtualbox = {
      source  = "shekeriev/virtualbox"
      version = "0.0.4"
    }
  }
}

provider "virtualbox" {}

resource "virtualbox_vm" "vm" {
  count  = 2
  name   = "vm-${count.index + 1}"
  image  = "https://app.vagrantup.com/generic/boxes/alpine316/versions/4.3.12/providers/virtualbox.box"
  cpus   = 1
  memory = "512 mib"

  network_adapter {
    type = "nat"
  }
}