# string: AWS region and naming values
aws_region   = "us-east-1"
project_name = "replace-with-unique-name"
environment  = "typed-vars"
vpc_cidr     = "10.44.0.0/16"

# list(string): ordered subnet CIDR values
public_subnet_cidrs = [
  "10.44.1.0/24",
  "10.44.2.0/24",
]

# tuple([number, number]): exactly two numeric Availability Zone indexes
availability_zone_indexes = [0, 1]

# set(string): unique SSH source CIDRs; empty means no SSH ingress
ssh_cidrs = []

# bool and number: feature switch and TCP port
enable_http = true
ssh_port    = 22

# object: named settings with their own string, number, and bool types
instance_settings = {
  instance_type         = "t3.micro"
  root_volume_size      = 8
  root_volume_encrypted = true
}

# map(string): named string values used as resource tags
common_tags = {
  Course = "terraform"
  Owner  = "student"
}
