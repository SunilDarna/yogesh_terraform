output "vpc_id" {
  value = aws_vpc.main_yogesh_vpc.id
}

output "subnet_ids" {
  value = [
    aws_subnet.secure.id,
    aws_subnet.private.id,
    aws_subnet.public.id
  ]
}
