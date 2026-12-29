resource "local_file" "hosts" {
  filename = "${path.module}/hosts"
  content  = <<EOT
[all:vars]
ansible_connection=ssh
ansible_user=adminp
ansible_ssh_pass=NebulaCaos
ansible_sudo_pass=NebulaCaos

[all]
%{ for vm in opennebula_virtual_machine.vm ~}
${vm.nic[0].computed_ip}
%{ endfor ~}
EOT
}

output "ips" {
  value = [for vm in opennebula_virtual_machine.vm : vm.nic[0].computed_ip]
}
