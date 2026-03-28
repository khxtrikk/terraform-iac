resource "aws_s3_bucket" "my-bucket"{
    #arguments
    bucket = "${var.my-env}-teraform-project"
    tags = {
        Name = "${var.my-env}-terraform-project"
        environment = var.my-env
    }
}