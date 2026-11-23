# Trainer tasks for the course environment. Run `just` to list all recipes.

set windows-shell := ["powershell.exe", "-NoLogo", "-NoProfile", "-Command"]

# AWS CLI profile of the trainer's admin access, created by `just sso-setup`
profile := "devops-iac"
shared := "src/shared-resources-do-not-change"

export AWS_PROFILE := profile

default:
    @just --list

# One-time setup of the SSO profile in ~/.aws/config (other profiles stay untouched)
sso-setup role="AWSAdministratorAccess" sso_region="eu-central-1":
    aws configure set sso_start_url https://bettercallpaul.awsapps.com/start --profile {{profile}}
    aws configure set sso_region {{sso_region}} --profile {{profile}}
    aws configure set sso_account_id 035384143302 --profile {{profile}}
    aws configure set sso_role_name {{role}} --profile {{profile}}
    aws configure set region eu-central-1 --profile {{profile}}
    @echo "Profile '{{profile}}' configured. Next: just login"

# Log in via browser; needed again when the SSO session expires
login:
    aws sso login --profile {{profile}}

# Show which AWS identity is currently used
whoami:
    aws sts get-caller-identity

# Check formatting and validate the configurations (directories must be initialized)
check:
    terraform fmt -check -recursive src
    terraform -chdir={{shared}} validate
    terraform -chdir=src/workdir validate

# Plan the shared course infrastructure
shared-plan:
    terraform -chdir={{shared}} init -upgrade
    terraform -chdir={{shared}} plan

# Roll out the shared course infrastructure (before the course)
shared-apply:
    terraform -chdir={{shared}} init -upgrade
    terraform -chdir={{shared}} apply

# Tear down the shared course infrastructure (after the course)
shared-destroy:
    terraform -chdir={{shared}} destroy
