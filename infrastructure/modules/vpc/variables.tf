variable "project_name" {
  type    = string
  default = "pern"
}

variable "vpc_cidr" {
  type    = string
  default = "10.1.0.0/16"
}

variable "availability_zones" {
  type = list(string)

  default = [
    "ap-south-1a",
    "ap-south-1b"
  ]
}

variable "environment" {
  type    = string
  default = "shared"
}