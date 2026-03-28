resource "aws_key_pair" "deployer" {
    key_name = "terra_key" 
    public_key = file("D:/Coding/terraform_iac/terra-key.pub")
}

resource "aws_default_vpc" "default" {

}
resource "aws_security_group" "terra" {
    name = "allow ports"
    description = "This SG is to open to ports for ec2 instance"
    vpc_id = aws_default_vpc.default.id #interpolation

    #incoming
    ingress{
        description = "This is for ssh"
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    #outgoing
    egress{
        description = "This is for outgoing rqst"
        from_port = 0
        to_port = 0
        protocol = "-1" //all outgoing traffic allowed
        cidr_blocks = ["0.0.0.0/0"]
    }
}

resource "aws_instance" "terra"{
    ami = var.ami_id #ubuntu
    instance_type = "t2.micro" #instance type
    key_name = aws_key_pair.deployer.key_name
    security_groups = [aws_security_group.terra.name]
    tags = {
        Name = "terra-automate"
    }
}