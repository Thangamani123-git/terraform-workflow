moved {
  from = aws_vpc.terra-vpc
  to   = module.networking.aws_vpc.terra-vpc
}
moved {
  from = aws_subnet.terra-subnet
  to   = module.networking.aws_subnet.terra-subnet
}
moved {
  from = aws_subnet.terra-subnet2
  to   = module.networking.aws_subnet.terra-subnet2
}
moved {
  from = aws_internet_gateway.terra-igw
  to   = module.networking.aws_internet_gateway.terra-igw
}
moved {
  from = aws_route_table.terra-rt
  to   = module.networking.aws_route_table.terra-rt
}
moved {
  from = aws_route_table_association.terra-rta
  to   = module.networking.aws_route_table_association.terra-rta
}
moved {
  from = aws_route_table_association.terra-rta2
  to   = module.networking.aws_route_table_association.terra-rta2
}
moved {
  from = aws_security_group.terra-sg
  to   = module.networking.aws_security_group.terra-sg
}
moved {
  from = aws_instance.terra-instance
  to   = module.compute.aws_instance.terra-instance
}
moved {
  from = aws_eip.terra-eip
  to   = module.compute.aws_eip.terra-eip
}
moved {
  from = aws_iam_role.terra-iamrole
  to   = module.compute.aws_iam_role.terra-iamrole
}
moved {
  from = aws_iam_instance_profile.terra-profile
  to   = module.compute.aws_iam_instance_profile.terra-profile
}
