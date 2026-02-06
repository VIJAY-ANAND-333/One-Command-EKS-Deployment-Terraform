output "vpc_id" {
  value = aws_vpc.this.id
}

output "public_subnet_ids" {
  value = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  value = aws_subnet.private[*].id
}

output "ecs_sg_id" {
  value = aws_security_group.ecs_sg.id
}

output "private_route_table_ids" {
  value = aws_route_table.private[*].id
}

output "subnet_ids" {
  value = aws_subnet.private[*].id
}