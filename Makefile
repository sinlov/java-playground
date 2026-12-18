.PHONY: test check clean build dist all

include z-gradle-base.mk
include playground/z-gradle.mk

env:
	java -version
	@${ENV_GRADLE_WRAPPER_EXEC} -v

help: helpGradleBase help-playground-gradle
	@echo "more task see makefile!"
