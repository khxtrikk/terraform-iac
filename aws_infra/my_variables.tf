variable "my-env" {
    description = "This is the env where were gonna deploy our infra"
    type = string
}
variable "ami_id" {
    description = "This is ami id for ec2"
    type = string
}
variable "instance_type" {
    description = " This si the type of instance for ec2"
    type = string
}
variable "instance_count"{
    description = "this counts the totl no of instance"
    type = number
}