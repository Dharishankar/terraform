provider "aws" {
  alias   = "Tokyo"
  region  = "ap-northeast-1"
  profile = "default"
}

resource "aws_vpc" "myvpc" {
         cidr_block = "10.0.0.0/16"
            tags = {
            Name = "sample-vpc"
            }
}
resource "aws_subnet" "publicsubnet" {
         vpc_id     = aws_vpc.myvpc.id
         cidr_block = "10.0.1.0/24"
            tags = {
            Name = "subnet-1"
            }
}
resource "aws_subnet" "privatesubnet" {
         vpc_id     = aws_vpc.myvpc.id
         cidr_block = "10.0.2.0/24"
            tags = {
            Name = "subnet-2"
            }
}
resource "aws_internet_gateway" "igw" {
         vpc_id = aws_vpc.myvpc.id
            tags = {
            Name = "my-igw"
            }
}
resource "aws_route_table" "public_rt" {
         vpc_id = aws_vpc.myvpc.id
         route {
         cidr_block = "0.0.0.0/0"
         gateway_id = aws_internet_gateway.igw.id
         }
            tags = {
            Name = "public-rt"
            }
}
resource "aws_route_table_association" "publicsubnet_association" {
         subnet_id      = aws_subnet.publicsubnet.id
         route_table_id = aws_route_table.public_rt.id
}
