variable "ami_id" {
    type = string
    default = "ami-0055977a6e828a4f4"
}

variable "instances" {
    type = list
    default = ["mongodb","redis","mysql","rabbitmq","catalogue","cart","user","shipping","payment","frontend"]
}

variable "environment" {
    type = string 
    default = "dev"
}

variable "project" {
    type = string 
    default = "roboshop"
}

variable "domain_name" {
    type = string 
    default = "loki98s.online"
}

variable "zone_id" {
    type = string 
    default = "Z0293252171VBVSMEHAG8"
}

variable "from_port" {
    type = number
    default = 0
}

variable "cidr" {
    type = list
    default = ["0.0.0.0/0"]
}