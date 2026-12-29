terraform {
  required_providers {
    opennebula = {
      source  = "OpenNebula/opennebula"
      version = "~> 1.3"
    }
    local = {
      source = "hashicorp/local"
    }
  }
}

provider "opennebula" {
  endpoint = "http://nebulacaos.uab.cat:2633/RPC2"
  username = var.one_user
  password = var.one_password
}
