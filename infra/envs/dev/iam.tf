data "aws_iam_policy_document" "analyst_trust" {
  statement {
    actions = ["sts:AssumeRole"]
    principals {
      type        = "AWS"
      identifiers = ["arn:aws:iam::${local.account_id}:root"] # cualquier identidad de tu cuenta con permiso sts:AssumeRole
    }
  }
}

resource "aws_iam_role" "analyst" {
  name                 = "loan-docs-analyst"
  assume_role_policy   = data.aws_iam_policy_document.analyst_trust.json
  max_session_duration = 3600
}

data "aws_iam_policy_document" "analyst" {
  statement {
    sid       = "ListOnlyExpedientes"
    actions   = ["s3:ListBucket"]
    resources = [aws_s3_bucket.docs.arn]
    condition {
      test     = "StringLike"
      variable = "s3:prefix"
      values   = ["expedientes/*"]
    }
  }
  statement {
    sid       = "ReadWriteExpedientes"
    actions   = ["s3:GetObject", "s3:PutObject"]
    resources = ["${aws_s3_bucket.docs.arn}/expedientes/*"]
  }
  statement {
    sid       = "UseKeyOnlyThroughS3"
    actions   = ["kms:Decrypt", "kms:GenerateDataKey"]
    resources = [aws_kms_key.docs.arn]
    condition {
      test     = "StringEquals"
      variable = "kms:ViaService"
      values   = ["s3.${data.aws_region.current.region}.amazonaws.com"]
    }
  }
}

resource "aws_iam_role_policy" "analyst" {
  name   = "loan-docs-analyst"
  role   = aws_iam_role.analyst.id
  policy = data.aws_iam_policy_document.analyst.json
}

# IAM Access Analyzer no está disponible en la nueva experiencia de AWS;
# solo su validación de políticas (prueba 4).

output "docs_bucket" { value = aws_s3_bucket.docs.id }
output "kms_key_arn" { value = aws_kms_key.docs.arn }
output "analyst_role" { value = aws_iam_role.analyst.arn }
output "vpc_id" { value = aws_vpc.main.id }