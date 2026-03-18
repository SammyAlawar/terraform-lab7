# ─── Store an application secret in SSM Parameter Store ───
resource "aws_ssm_parameter" "app_secret" {
  name        = "/lab/app/secret"
  description = "Application secret for the lab backend"
  type        = "SecureString"
  value       = "MyAppSecret123!"

  tags = {
    Name = "Lab-App-Secret"
  }
}

# ─── Store an application environment value ───
resource "aws_ssm_parameter" "app_env" {
  name        = "/lab/app/env"
  description = "Application environment"
  type        = "String"
  value       = "production"

  tags = {
    Name = "Lab-App-Env"
  }
}

# ─── IAM Role for EC2 instances to read SSM parameters ───
resource "aws_iam_role" "ec2_ssm" {
  name = "Lab-EC2-SSM-Role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })
}

# ─── Policy: Allow reading SSM parameters under /lab/ ───
resource "aws_iam_role_policy" "ssm_read" {
  name = "SSM-Read-Policy"
  role = aws_iam_role.ec2_ssm.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "ssm:GetParameter",
          "ssm:GetParameters",
          "ssm:GetParametersByPath"
        ]
        Resource = "arn:aws:ssm:${var.aws_region}:*:parameter/lab/*"
      }
    ]
  })
}

# ─── Instance Profile (attach IAM role to EC2 / Launch Templates) ───
resource "aws_iam_instance_profile" "ec2_ssm" {
  name = "Lab-EC2-SSM-Profile"
  role = aws_iam_role.ec2_ssm.name
}
