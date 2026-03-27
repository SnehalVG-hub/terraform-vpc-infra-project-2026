variable "vpc_name" {
    type = string
    default = "Web_app_vpc"
  
}

variable "vpc_cidr" {
    type = string
    default = "10.50.0.0/16"
  
}

variable "instance_tenancy" {
    type = string
    default = "default"
  
}