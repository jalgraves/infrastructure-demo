export MAKE_PATH ?= $(shell pwd)
export SELF ?= $(MAKE)

SHELL := /bin/bash

org ?= jalgravesinc

## Build K8s worker AMI
packer/k8s_worker/build:
	cd packer/ && \
	packer init k8s-worker-ami-template.pkr.hcl && \
	packer build k8s-worker-ami-template.pkr.hcl
