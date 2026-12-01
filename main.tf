#  lstk start
# docker run -it --rm -p 4566:4566 -p 4510-4559:4510-4559 localstack/localstack 


module "vpc_network" {
  source = "./modules/vpc-network"

  availability_zone   = "us-east-1a"
  vpc_cidr            = "172.16.0.0/16"
  private_subnet_cidr = "172.16.1.0/24"
  public_subnet_cidr  = "172.16.2.0/24"
  instance_type       = "t2.micro"
  s3_bucket_name      = "s3-dev-omar23142"
  environment         = "Dev"
}

output "module_vpc_id" {
  value = module.vpc_network.vpc_id
}

output "module_nat_public_ip" {
  value = module.vpc_network.nat_gateway_public_ip
}






# data "aws_ami" "ubuntu" {
#   most_recent = true

#   filter {
#     name = "name"
#     values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
#   }

#   owners = ["099720109477"] # Canonical
# }

# resource "aws_instance" "ec2" {
#   ami                         = var.instance_ami
#   instance_type               = var.instance_type
#   subnet_id                   = aws_subnet.private_subnet.id
#   associate_public_ip_address = false
#   vpc_security_group_ids      = [aws_security_group.ec2_sg.id]

#   tags = {
#     Name        = var.ec2_name
#     Environment = var.environment
#   }
# }

# resource "aws_security_group" "ec2_sg" {
#   name   = "ec2-sg"
#   vpc_id = aws_vpc.vpc.id

#   egress {
#     from_port   = 0
#     to_port     = 0
#     protocol    = "-1"
#     cidr_blocks = ["0.0.0.0/0"]
#   }

#   tags = {
#     Name        = "ec2-sg"
#     Environment = var.environment
#   }
# }

# resource "aws_vpc" "vpc" {
#   cidr_block       = var.vpc_cidr
#   instance_tenancy = "default"

#   tags = {
#     Name        = "vpc"
#     Environment = var.environment
#   }
# }

# resource "aws_subnet" "private_subnet" {
#   vpc_id            = aws_vpc.vpc.id
#   cidr_block        = var.private_subnet_cidr
#   availability_zone = var.availability_zone

#   tags = {
#     Name        = "private_sub"
#     Environment = var.environment
#   }
# }

# resource "aws_subnet" "public_subnet" {
#   vpc_id                  = aws_vpc.vpc.id
#   cidr_block              = var.public_subnet_cidr
#   map_public_ip_on_launch = var.map_public_ip_on_launch
#   availability_zone       = var.availability_zone

#   tags = {
#     Name        = "public_sub"
#     Environment = var.environment
#   }
# }

# resource "aws_internet_gateway" "igw" {
#   vpc_id = aws_vpc.vpc.id

#   tags = {
#     Name        = "iGW"
#     Environment = var.environment
#   }
# }

# resource "aws_eip" "NAT_eip" {
#   domain     = "vpc"
#   depends_on = [aws_internet_gateway.igw]

#   tags = {
#     Name        = "nat-eip"
#     Environment = var.environment
#   }
# }

# resource "aws_nat_gateway" "NAT" {
#   allocation_id = aws_eip.NAT_eip.id
#   subnet_id     = aws_subnet.public_subnet.id

#   tags = {
#     Name        = "gw NAT"
#     Environment = var.environment
#   }

#   depends_on = [aws_internet_gateway.igw]
# }

# resource "aws_route_table" "publibRT" {
#   vpc_id = aws_vpc.vpc.id

#   route {
#     cidr_block = "0.0.0.0/0"
#     gateway_id = aws_internet_gateway.igw.id
#   }

#   tags = {
#     Name        = "pRT"
#     Environment = var.environment
#   }
# }

# resource "aws_route_table_association" "public_assoc" {
#   subnet_id      = aws_subnet.public_subnet.id
#   route_table_id = aws_route_table.publibRT.id
# }

# resource "aws_route_table" "privateRT" {
#   vpc_id = aws_vpc.vpc.id

#   route {
#     cidr_block     = "0.0.0.0/0"
#     nat_gateway_id = aws_nat_gateway.NAT.id
#   }

#   tags = {
#     Name        = "prRT"
#     Environment = var.environment
#   }
# }

# resource "aws_route_table_association" "privateassoc" {
#   subnet_id      = aws_subnet.private_subnet.id
#   route_table_id = aws_route_table.privateRT.id
# }

# resource "aws_s3_bucket" "s3" {
#   bucket = var.s3_bucket_name

#   tags = {
#     Name        = "My bucket"
#     Environment = var.environment
#   }
# }