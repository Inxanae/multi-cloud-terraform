variable "environment" {
  type = string
}

variable "namespace" {
  type = string
}

variable "region" {
  type = string
}

variable "subnet_ids" {
  type = list(string)
}

variable "security_group_ids" {
  type = list(string)
}

variable "db_password" {
  type      = string
  sensitive = true
}
