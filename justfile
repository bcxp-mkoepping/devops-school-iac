# Trainer tasks for the course environment. Run `just` to list all recipes.

set windows-shell := ["powershell.exe", "-NoLogo", "-NoProfile", "-Command"]

# AWS CLI profile of the trainer's admin access, created by `just sso-setup`
profile := "devops-iac"
shared := "src/shared-resources-do-not-change"

export AWS_PROFILE := profile

default:
    @just --list

# One-time setup of the SSO profile (interactive, see TRAINER.md for the answers)
sso-setup:
    aws configure sso --profile {{profile}}

# Log in via browser; needed again when the SSO session expires
login:
    aws sso login --profile {{profile}}

# Show which AWS identity is currently used
whoami:
    aws sts get-caller-identity

# Plan the shared course infrastructure
shared-plan:
    terraform -chdir={{shared}} init
    terraform -chdir={{shared}} plan

# Roll out the shared course infrastructure (before the course)
shared-apply:
    terraform -chdir={{shared}} init
    terraform -chdir={{shared}} apply

# Tear down the shared course infrastructure (after the course)
shared-destroy:
    terraform -chdir={{shared}} destroy

# Print the participants' credentials for the slides
credentials:
    terraform -chdir={{shared}} output -raw participant_credentials_powershell
    terraform -chdir={{shared}} output -raw participant_credentials_bash
