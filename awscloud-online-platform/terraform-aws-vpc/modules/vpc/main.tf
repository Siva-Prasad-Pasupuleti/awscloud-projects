resource "aws_vpc" "this" {

  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "${var.project_name}-vpc"
  }
}


resource "aws_internet_gateway" "this" {

  vpc_id = aws_vpc.this.id

  tags = {
    Name = "${var.project_name}-igw"
  }
}



resource "aws_subnet" "public" {

  count = length(var.public_subnets)

  vpc_id                  = aws_vpc.this.id
  cidr_block              = var.public_subnets[count.index]
  availability_zone       = var.azs[count.index]
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project_name}-public-${count.index+1}"
  }
}


resource "aws_subnet" "private_app" {

  count = length(var.private_app_subnets)

  vpc_id            = aws_vpc.this.id
  cidr_block        = var.private_app_subnets[count.index]
  availability_zone = var.azs[count.index]

  tags = {
    Name = "${var.project_name}-app-${count.index+1}"
  }
}



resource "aws_subnet" "private_db" {

  count = length(var.private_db_subnets)

  vpc_id            = aws_vpc.this.id
  cidr_block        = var.private_db_subnets[count.index]
  availability_zone = var.azs[count.index]

  tags = {
    Name = "${var.project_name}-db-${count.index+1}"
  }
}




resource "aws_eip" "nat" {

  count = length(var.azs)

  domain = "vpc"

  tags = {
    Name = "${var.project_name}-eip-${count.index}"
  }
}


resource "aws_nat_gateway" "this" {

  count = length(var.azs)

  allocation_id = aws_eip.nat[count.index].id

  subnet_id = aws_subnet.public[count.index].id

  depends_on = [
    aws_internet_gateway.this
  ]

  tags = {
    Name = "${var.project_name}-nat-${count.index}"
  }
}



resource "aws_route_table" "public" {

  vpc_id = aws_vpc.this.id

  route {
    cidr_block = "0.0.0.0/0"

    gateway_id = aws_internet_gateway.this.id
  }
}


resource "aws_route_table_association" "public" {

  count = length(var.public_subnets)

  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public.id
}




resource "aws_route_table" "private" {

  count = length(var.azs)

  vpc_id = aws_vpc.this.id

  route {
    cidr_block = "0.0.0.0/0"

    nat_gateway_id = aws_nat_gateway.this[count.index].id
  }
}



resource "aws_route_table_association" "private_app" {

  count = length(var.private_app_subnets)

  subnet_id = aws_subnet.private_app[count.index].id

  route_table_id = aws_route_table.private[count.index].id
}



resource "aws_route_table_association" "private_db" {

  count = length(var.private_db_subnets)

  subnet_id = aws_subnet.private_db[count.index].id

  route_table_id = aws_route_table.private[count.index].id
}




resource "aws_iam_role" "flowlogs" {

  name = "${var.project_name}-vpc-flowlogs-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Principal = {
          Service = "vpc-flow-logs.amazonaws.com"
        }

        Action = "sts:AssumeRole"
      }
    ]
  })
}





resource "aws_iam_role_policy" "flowlogs" {

  name = "${var.project_name}-flowlogs-policy"

  role = aws_iam_role.flowlogs.id

  policy = jsonencode({

    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents",
          "logs:DescribeLogGroups",
          "logs:DescribeLogStreams"
        ]

        Resource = "*"
      }
    ]
  })
}








resource "aws_cloudwatch_log_group" "vpc_logs" {

  name              = "/aws/vpc/flowlogs"
  retention_in_days = 90
}


resource "aws_flow_log" "this" {

  vpc_id = aws_vpc.this.id

  traffic_type = "ALL"

  log_destination_type = "cloud-watch-logs"

  log_destination = aws_cloudwatch_log_group.vpc_logs.arn

  iam_role_arn = aws_iam_role.flowlogs.arn

  tags = {
    Name = "${var.project_name}-vpc-flowlogs"
  }

  depends_on = [
    aws_iam_role_policy.flowlogs,
    aws_cloudwatch_log_group.vpc_logs
  ]
}




resource "aws_security_group" "web" {

  name   = "web-sg"
  vpc_id = aws_vpc.this.id

  ingress {
    from_port = 443
    to_port   = 443
    protocol  = "tcp"

    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port = 80
    to_port   = 80
    protocol  = "tcp"

    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {

    from_port = 0
    to_port   = 0
    protocol  = "-1"

    cidr_blocks = ["0.0.0.0/0"]
  }
}



