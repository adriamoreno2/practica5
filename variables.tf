variable "one_user" {
  type = string
}

variable "one_password" {
  type      = string
  sensitive = true
}

variable "vcpu" {
  type    = number
  default = 1
}

variable "memory" {
  type    = number
  default = 1024
}
