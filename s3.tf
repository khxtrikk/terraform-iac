resource "aws_s3_bucket" "my-bucket"{
    #arguments
    bucket = "teraform-project"
    tags = {
        Name = "terraform-project"
    }
}