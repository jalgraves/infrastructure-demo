export SELF ?= $(MAKE)

SHELL := /bin/bash
.SHELLFLAGS += -e
.ONESHELL:

upgrade ?= false
region_code ?= use1
refresh ?= false
aws_account ?= management
aws_sso_session ?= management
okta_workspace ?= $(aws_sso_session)-$(region_code)-okta

## Run terraform init on okta workspace
okta/init:
	cd okta/ && \
		aws sso login --sso-session $(aws_sso_session) && \
		export AWS_DEFAULT_PROFILE=$(aws_sso_session) && \
		export TF_WORKSPACE=$(okta_workspace) && \
		terraform init -backend-config="workspaces/$(okta_workspace).hcl" -reconfigure -upgrade=$(upgrade)

## Run terraform plan on okta workspace
okta/plan:
	cd okta/ && \
	export AWS_DEFAULT_PROFILE=$(aws_sso_session) && \
	export TF_WORKSPACE=$(okta_workspace) && \
	terraform plan -var-file="${HOME}/tfvars/$(aws_account)/okta.tfvars"

## Run terraform apply on okta workspace
okta/apply:
	cd okta/ && \
		export AWS_DEFAULT_PROFILE=$(aws_sso_session) && \
		export TF_WORKSPACE=$(okta_workspace) && \
		terraform apply -var-file="${HOME}/tfvars/$(aws_account)/okta.tfvars" -refresh-only=$(refresh)

## Run terraform destroy on okta workspace
okta/destroy:
	cd okta/ && \
		terraform destroy -var-file="${HOME}/tfvars/$(aws_account)/okta.tfvars"

## Run terraform workspace select
okta/workspace:
	cd okta/ && \
		export AWS_DEFAULT_PROFILE=$(aws_sso_session) && \
		export TF_WORKSPACE=$(okta_workspace) && \
		terraform workspace select $(okta_workspace)

## Run terraform providers lock on okta directory
okta/lock: okta/init
	cd okta/ && \
		export AWS_DEFAULT_PROFILE=$(aws_sso_session) && \
		export TF_WORKSPACE=$(okta_workspace) && \
		terraform providers lock -platform=darwin_amd64 -platform=linux_amd64
