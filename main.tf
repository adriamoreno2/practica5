data "opennebula_image" "ubuntu" {
  name = "Ubu26.04-V1.0"
}

data "opennebula_virtual_network" "internet" {
  name = "Internet"
}

data "opennebula_security_group" "default" {
  name = "default"
}

data "opennebula_template" "ubuntu" {
  name = "Ubuntu 24.04-GIxPD"
}

resource "opennebula_virtual_machine" "vm" {
  count       = 2
  name        = "virtual-machine-${count.index}"
  description = "Màquina Virtual creada amb Terraform."
  cpu         = 0.5
  vcpu        = var.vcpu
  memory      = var.memory
  permissions = "660"
  template_id = data.opennebula_template.ubuntu.id

  disk {
    image_id   = data.opennebula_image.ubuntu.id
    size       = 20000
    target     = "vda"
    disk_label = "root"
    driver     = "qcow2"
  }

  graphics {
    type   = "VNC"
    listen = "0.0.0.0"
    keymap = "es"
  }

  nic {
    model           = "virtio"
    network_id      = data.opennebula_virtual_network.internet.id
    security_groups = [data.opennebula_security_group.default.id]
  }

  os {
    arch = "x86_64"
    boot = "disk0"
  }

  # Espera a que SSH responda y guarda la clave de la MV
  provisioner "local-exec" {
    interpreter = ["/bin/bash", "-c"]
    command     = <<-EOT
      mkdir -p ~/.ssh
      for i in $(seq 1 30); do
        ssh-keyscan -T 5 ${self.nic[0].computed_ip} 2>/dev/null | grep . >> ~/.ssh/known_hosts && exit 0
        sleep 10
      done
      echo "SSH no responde"
      exit 1
    EOT
  }
}
