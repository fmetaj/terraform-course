variable "instance_type" {
    type = map                      #map perdoret kur ke me shume se nje instance
    default = {
        "example" = "t2.micro"      #emri i instances
        "other instance" = "t3.micro"
    }
}

variable "aws_region" {
    default = "us-east-1"
}