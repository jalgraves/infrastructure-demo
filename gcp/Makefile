upgrade ?= false
region_code ?= use1
directory ?= $(@F)
gcp_workspace ?= $(gcp_project)-$(directory)
gcp_project ?= management
gcp_profile ?= $(gcp_project)
refresh_only ?= false

## Run terraform init on gcp directory
gcp/init/%:
	cd gcp/$(@F) && \
		gcp sso login --sso-session $(gcp_profile) && \
		export gcp_DEFAULT_PROFILE=$(gcp_profile) && \
		export TF_WORKSPACE=$(gcp_workspace) && \
		terraform init -backend-config="workspaces/$(gcp_workspace).hcl" -reconfigure -upgrade=$(upgrade)

## Run terraform plan on gcp directory
gcp/plan/%:
	cd gcp/$(@F) && \
		export TF_CLI_ARGS_plan="-compact-warnings" && \
		export TF_WORKSPACE=$(gcp_workspace) && \
		terraform plan -refresh-only=$(refresh_only)
