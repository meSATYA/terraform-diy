locals {
  subnets = {
    public_a = { cidr = "10.42.1.0/24", az_index = 0 }
    public_b = { cidr = "10.42.2.0/24", az_index = 1 }
  }
}
