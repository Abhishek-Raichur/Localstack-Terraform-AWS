terraform {
    required_providers {
        aws = {
            source = "hashicorp/aws"
        }
    }
}

provider "aws" {
    region = "us-east-1"
    
    // chnages only for localstack cloud
    skip_credentials_validation = true
    skip_metadata_api_check = true
    skip_requesting_account_id = true
    endpoints{
        ec2="http://localhost:4566"
    }
}

resource "aws_instance" "web-server" {
    ami = "ami-0c55b159cbfafe1f0"
    instance_type = "t2.micro"
    count = 5
    tags = {
        Name = "web-server-${count.index + 1}"
    }
}