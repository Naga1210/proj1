output "aws_vpc" {
  value = aws_vpc.myownvpc.id
}
output "aws_subnet" {
  value = [aws_subnet.private_subnet.id, aws_subnet.public_subnet.id]
}
output "aws_route_table" {
  value = [aws_route_table.myprroute.id, aws_route_table.mypubroute.id]
}
output "aws_nat_gateway" {
  value = aws_nat_gateway.myprnat.id
}
output "aws_internet_gateway" {
  value = aws_internet_gateway.mypubigw.id
}
output "aws_instance" {
  value = aws_instance.myec2.id
}