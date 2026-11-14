terraform {
  backend "s3" {
    bucket = "terraform-up-and-running-state-la"
    key    = "stage/services/data-stores/mysql/terraform.tfstate"
    region = "eu-north-1"

    dynamodb_table = "terraform-up-and-running-locks"
    encrypt        = true
  }
}

resource "aws_db_instance" "example" {
  identifier_prefix   = "${var.db_identifier}-"
  engine              = "mysql"
  allocated_storage   = 10
  instance_class      = "db.t3.micro"
  skip_final_snapshot = true
  db_name             = "example_database"

  username = var.db_username
  password = var.db_password
}
