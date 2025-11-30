resource "aws_instance" "runner" {
    ami = local.ami_id
    instance_type = "t3.micro"
    vpc_security_group_ids = [aws_security_group.main.id]
    subnet_id = "subnet-0c070198bdb1776ce" #replace your Subnet

    #need more space for terraform
    root_block_device {
      volume_size = 50
      volume_type = "gp3" # or "gp2", depending on your preference
    }
    user_data = file("runner.sh")
    tags = merge(
        local.common_tags,
        {
            Name = "${var.project}-${var.environment}-runner"
        }
    )
} 


resource "aws_security_group" "main" {
    name = "${var.project}-${var.environment}-runner"
    description = "Created for Runner node"

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
        ipv6_cidr_blocks = ["::/0"]
    }

    ingress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
        ipv6_cidr_blocks = ["::/0"]
    }

    tags = merge(
        local.common_tags,
        {
            Name = "${var.project}-${var.environment}-runner"
        }
    )
}