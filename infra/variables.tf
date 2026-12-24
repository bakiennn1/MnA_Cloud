variable "endpoint" {
  type = string
  default = "http://127.0.0.1:5000"
}

variable "region" {
    type = string
    default = "ap-southeast-3"
}

variable "project" {
  type = string
  default = "MnD_Cloud"
}

variable "cidr" {
  type = string
  default = "10.20.0.0/16"
}

variable "public_subnets" {
  type = map(string)
  default = {
    "a" = "10.20.1.0/24"
    "b" = "10.20.2.0/24"
  }
}

variable "private_subnets" {
  type = map(string)
  default = {
    "a" = "10.20.11.0/24"
    "b" = "10.20.12.0/24"
  }
}