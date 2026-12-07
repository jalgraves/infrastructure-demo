export SELF ?= $(MAKE)

SHELL := /bin/bash
.SHELLFLAGS += -e
.ONESHELL:

upgrade ?= false
region_code ?= use1
refresh ?= false
aws_account ?= management
aws_sso_session ?= management
github_workspace ?= $(aws_sso_session)-$(region_code)-github

## Run terraform init on github workspace
github/init:
	cd github/ && \
		aws sso login --sso-session $(aws_sso_session) && \
		export AWS_DEFAULT_PROFILE=$(aws_sso_session) && \
		export TF_WORKSPACE=$(github_workspace) && \
		terraform init -backend-config="workspaces/$(github_workspace).hcl" -reconfigure -upgrade=$(upgrade)

## Run terraform plan on github workspace
github/plan:
	cd github/ && \
	export AWS_DEFAULT_PROFILE=$(aws_sso_session) && \
	export TF_WORKSPACE=$(github_workspace) && \
	terraform plan -var-file="${HOME}/tfvars/$(aws_account)/github.tfvars"

## Run terraform apply on github workspace
github/apply:
	cd github/ && \
		export AWS_DEFAULT_PROFILE=$(aws_sso_session) && \
		export TF_WORKSPACE=$(github_workspace) && \
		terraform apply -var-file="${HOME}/tfvars/$(aws_account)/github.tfvars" -refresh-only=$(refresh)

## Run terraform destroy on github workspace
github/destroy:
	cd github/ && \
		terraform destroy -var-file="${HOME}/tfvars/$(aws_account)/github.tfvars"

## Run terraform workspace select
github/workspace:
	cd github/ && \
		export AWS_DEFAULT_PROFILE=$(aws_sso_session) && \
		export TF_WORKSPACE=$(github_workspace) && \
		terraform workspace select $(github_workspace)

## Run terraform providers lock on github directory
github/lock: github/init
	cd github/ && \
		export AWS_DEFAULT_PROFILE=$(aws_sso_session) && \
		export TF_WORKSPACE=$(github_workspace) && \
		terraform providers lock -platform=darwin_amd64 -platform=linux_amd64
