resource "aws_instance" "terra"{
    count = var.instance_count
    ami = var.ami_id 
    instance_type = var.instance_type #instance type
    tags = {
        Name = "${var.my-env}-teraform-project-instance"
    }
}