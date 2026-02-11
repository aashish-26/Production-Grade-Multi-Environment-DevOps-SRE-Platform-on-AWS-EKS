terraform {
  required_version = ">= 1.0"
}

locals {
  public_map  = zipmap(var.azs, var.public_subnet_cidrs)
  private_map = zipmap(var.azs, var.private_subnet_cidrs)
}

resource "aws_vpc" "this" {
  cidr_block           = var.cidr
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags = merge({ Name = var.name }, var.tags)
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.this.id
  tags   = merge({ Name = "${var.name}-igw" }, var.tags)
}

resource "aws_subnet" "public" {
  for_each = local.public_map
  vpc_id            = aws_vpc.this.id
  availability_zone = each.key
  cidr_block        = each.value
  map_public_ip_on_launch = true
  tags = merge({
    Name = "${var.name}-public-${each.key}"
  }, var.tags)
}

resource "aws_subnet" "private" {
  for_each = local.private_map
  vpc_id            = aws_vpc.this.id
  availability_zone = each.key
  cidr_block        = each.value
  map_public_ip_on_launch = false
  tags = merge({
    Name = "${var.name}-private-${each.key}"
  }, var.tags)
}

# Allocate a single EIP for NAT
resource "aws_eip" "nat" {
  count = var.enable_nat ? 1 : 0
  tags  = merge({ Name = "${var.name}-nat-eip" }, var.tags)
}

# Create NAT gateway in the first public AZ (cost-optimized single NAT)
resource "aws_nat_gateway" "nat" {
  count         = var.enable_nat ? 1 : 0
  allocation_id = aws_eip.nat[0].id
  subnet_id     = aws_subnet.public[var.azs[0]].id
  tags          = merge({ Name = "${var.name}-nat" }, var.tags)
}

# Public route table -> IGW
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.this.id
  tags   = merge({ Name = "${var.name}-rt-public" }, var.tags)
}

resource "aws_route" "public_internet" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.igw.id
}

resource "aws_route_table_association" "public_assoc" {
  for_each       = aws_subnet.public
  subnet_id      = each.value.id
  route_table_id = aws_route_table.public.id
}

# Private route table -> NAT
resource "aws_route_table" "private" {
  vpc_id = aws_vpc.this.id
  tags   = merge({ Name = "${var.name}-rt-private" }, var.tags)
}

resource "aws_route" "private_nat" {
  count                 = var.enable_nat ? 1 : 0
  route_table_id        = aws_route_table.private.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id        = var.enable_nat ? aws_nat_gateway.nat[0].id : null
}

resource "aws_route_table_association" "private_assoc" {
  for_each       = aws_subnet.private
  subnet_id      = each.value.id
  route_table_id = aws_route_table.private.id
}

