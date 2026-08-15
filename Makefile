VERSION=$(shell cat version)
PROJECT=ansible-playground
REPO=local-rodrigorootrj
TAG=${REPO}/${PROJECT}:${VERSION}
DIR=$(shell pwd -P)
KEY=$(HOME)/.ssh/.ssh/ansible_ssh

echo:
	@echo ${TAG}
	@echo ${DIR}
##
build:
	@docker build . -t ${TAG}
push:
	@docker push ${TAG}
shell:
	@docker run -it --rm  --mount type=bind,source=${DIR}/src,target=/app \
	--mount type=bind,source=$(KEY),target=/app/key \
	--entrypoint /bin/sh ${TAG}
run:
	@docker run -it --rm ${TAG}
## builder
build-builder:
	@docker build -f Dockerfile-builder -t ${TAG}-builder .
shell-builder:
	@docker run -it --rm  --mount type=bind,source=${DIR}/src,target=/app --entrypoint /bin/sh ${TAG}-builder