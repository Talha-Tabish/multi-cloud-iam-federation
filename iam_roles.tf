# Developer Role - S3 Read Only Access
resource "aws_iam_role" "developer_role" {
  name = "DeveloperRole-S3ReadOnly-Terraform"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Federated = "arn:aws:iam::602569699012:saml-provider/AzureAD"
        }
        Action = "sts:AssumeRoleWithSAML"
        Condition = {
          StringEquals = {
            "SAML:aud" = "https://signin.aws.amazon.com/saml"
          }
        }
      }
    ]
  })

  tags = {
    Name        = "DeveloperRole"
    Environment = "Multi-Cloud-IAM"
    ManagedBy   = "Terraform"
  }
}

# Attach S3 Read Only Policy
resource "aws_iam_role_policy_attachment" "developer_s3_readonly" {
  role       = aws_iam_role.developer_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess"
}

# Admin Role - Full Access
resource "aws_iam_role" "admin_role" {
  name = "AdminRole-FullAccess-Terraform"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Federated = "arn:aws:iam::602569699012:saml-provider/AzureAD"
        }
        Action = "sts:AssumeRoleWithSAML"
        Condition = {
          StringEquals = {
            "SAML:aud" = "https://signin.aws.amazon.com/saml"
          }
        }
      }
    ]
  })

  tags = {
    Name        = "AdminRole"
    Environment = "Multi-Cloud-IAM"
    ManagedBy   = "Terraform"
  }
}

# Attach Administrator Access Policy
resource "aws_iam_role_policy_attachment" "admin_full_access" {
  role       = aws_iam_role.admin_role.name
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}