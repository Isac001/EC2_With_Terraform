# Variable to controll the tag of the EC2 server
variable "enviroment" {
    description = "The environment for the teste and demonstration"
    type = string
    default = "dev"
}

# Variable to controll the type of the EC2 server
variable "instance_type" {
    description = "The type of the instance"
    type = string
    default = "t2.micro"
}