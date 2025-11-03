terraform{
	required_providers {
    		aws = {
      			source = "hashicorp/aws"
      			version = "6.18.0"
    		}
  }

  backend "s3" {
	bucket = "uzair-tf-state-bucket"
	key = "terraform.tfstate"
	region = "us-east-1"
	dynamodb_table = "uzair-state-table"
	
  }
}