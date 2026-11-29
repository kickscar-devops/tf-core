resource "aws_subnet" "this" {
  vpc_id                  = local.subnet.vpc_id
  
  cidr_block              = local.subnet.cidr_block
  availability_zone       = local.subnet.availability_zone
  map_public_ip_on_launch = local.subnet.map_public_ip_on_launch

  tags = {
    Name = "${local.namespace}-subnet-${local.subnet.name}"
  }
}