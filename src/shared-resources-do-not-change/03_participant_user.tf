# One IAM user whose access key is shared by all participants.
# Created and destroyed together with the rest of the course environment, so no manual cleanup is needed.
resource "aws_iam_user" "participants" {
  name = "devops-iac-participants"
}

# Admin access keeps the course free of permission errors; the account only exists for the course.
resource "aws_iam_user_policy_attachment" "participants_admin" {
  user       = aws_iam_user.participants.name
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}

resource "aws_iam_access_key" "participants" {
  user = aws_iam_user.participants.name
}

# Ready-to-paste snippets for the slides, written next to this file (gitignored).
# Created on apply and removed on destroy.
resource "local_sensitive_file" "participant_credentials" {
  filename = "${path.module}/participant-credentials.txt"
  content  = <<-EOT
    # PowerShell
    $env:AWS_ACCESS_KEY_ID="${aws_iam_access_key.participants.id}"
    $env:AWS_SECRET_ACCESS_KEY="${aws_iam_access_key.participants.secret}"

    # Bash
    export AWS_ACCESS_KEY_ID="${aws_iam_access_key.participants.id}"
    export AWS_SECRET_ACCESS_KEY="${aws_iam_access_key.participants.secret}"
  EOT
}
