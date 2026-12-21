resource "aws_security_group" "insecure_sg" {
  name        = "insecure-security-group"
  description = "Security group with restricted SSH access"

  #checkov:skip=CKV2_AWS_5:Standalone security group example; no EC2 or ENI is provisioned in this assignment.

  ingress {
    description = "Allow SSH only from the specified IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["197.156.85.75/32"]
  }

  egress {
    description = "Allow outbound HTTPS traffic only"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}