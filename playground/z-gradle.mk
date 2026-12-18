
playgroundGradleName ?= playground

playgroundTasks:
	${ENV_GRADLE_WRAPPER_EXEC} :$(playgroundGradleName):tasks

playgroundTasksAll:
	${ENV_GRADLE_WRAPPER_EXEC} :$(playgroundGradleName):tasks --all

playgroundClean:
	${ENV_GRADLE_WRAPPER_EXEC} :$(playgroundGradleName):clean

playgroundDependencies:
	${ENV_GRADLE_WRAPPER_EXEC} :$(playgroundGradleName):dependencies

playgroundDependDefault:
	${ENV_GRADLE_WRAPPER_EXEC} :$(playgroundGradleName):dependencies --configuration default

playgroundDependCompileClasspath:
	${ENV_GRADLE_WRAPPER_EXEC} :$(playgroundGradleName):dependencies --configuration compileClasspath

playgroundOutgoingVariants:
	${ENV_GRADLE_WRAPPER_EXEC} :$(playgroundGradleName):outgoingVariants

playgroundResolvableConfigurations:
	${ENV_GRADLE_WRAPPER_EXEC} :$(playgroundGradleName):resolvableConfigurations

playgroundTest:
	${ENV_GRADLE_WRAPPER_EXEC} :$(playgroundGradleName):test

playgroundTestInfo: playgroundClean
	@${ENV_GRADLE_WRAPPER_EXEC} :$(playgroundGradleName):test --info

playgroundJacocoTestReport:
	${ENV_GRADLE_WRAPPER_EXEC} :$(playgroundGradleName):jacocoTestReport

help-playground-gradle:
	@echo "=> $(playgroundGradleName)/z-gradle.mk : gradle $(playgroundGradleName) task"
	@echo "make playgroundTasks                  -> show task of $(playgroundGradleName)"
	@echo "make playgroundTasksAll               -> show all task of $(playgroundGradleName)"
	@echo "make playgroundDependencies           -> $(playgroundGradleName) full dependencies"
	@echo "make playgroundDependDefault          -> $(playgroundGradleName) dependencies of default"
	@echo "make playgroundDependCompileClasspath -> $(playgroundGradleName) dependencies of compileClasspath"
	@echo "make playgroundOutgoingVariants       -> $(playgroundGradleName) outgoing variants"
	@echo "make playgroundResolvableConfigurations -> $(playgroundGradleName) resolvable configurations"
	@echo "make playgroundClean                  -> $(playgroundGradleName) clean build"
	@echo "make playgroundTest                   -> $(playgroundGradleName) test case"
	@echo "make playgroundTestInfo               -> $(playgroundGradleName) clean and test with --info"
	@echo "make playgroundJacocoTestReport       -> $(playgroundGradleName) jacoco coverage report"
	@echo ""