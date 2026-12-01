# Install the Java language plugin, which newer Pulumi CLIs do not bundle, before generating the Java SDK.
.make/install_pulumi_java: .make/mise_install | mise_env
	@bash scripts/install-pulumi-java.sh
	@touch $@

.make/generate_java: .make/install_pulumi_java
