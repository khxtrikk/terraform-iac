output "aws_ec2_ip" {
    value = aws_instance.terra.public_ip
}