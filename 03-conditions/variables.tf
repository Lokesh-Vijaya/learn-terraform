variable "ami_id" {
    type = string
    default = "ami-0055977a6e828a4f4"
}

/*variable "instance_type" {
    type = string
    default = "t3.micro"
    validation {
        #Return true if var.instancetype is one of the items in the list
        condition = contains(["t3.micro","t3.small","t3.medium","t3.large"],var.instance_type)
        error_message = "Instance type must be one of t3.micro,t3.small,t3.medium or t3.large"
    }
}*/

variable "cidr" {
    type = list
    default = ["0.0.0.0/0"]
}

variable "from_port" {
    type = number
    default = 0
}

variable "environment" {
    type = string
    default = "dev"
}