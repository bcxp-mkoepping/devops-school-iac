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

# Console password so participants can look at their resources in the AWS web console.
# AWS generates the password; without a PGP key it is readable from the state, which is fine for a temporary course account.
resource "aws_iam_user_login_profile" "participants" {
  user = aws_iam_user.participants.name

  # Shared by all participants, so nobody may be forced to change it on first login.
  password_reset_required = false
}

data "aws_caller_identity" "current" {}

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

    # AWS console
    URL:      https://${data.aws_caller_identity.current.account_id}.signin.aws.amazon.com/console
    User:     ${aws_iam_user.participants.name}
    Password: ${aws_iam_user_login_profile.participants.password}
  EOT
}
