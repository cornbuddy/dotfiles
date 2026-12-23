.PHONY: workstation
workstation: galaxy
	ansible-playbook -vv --diff workstation.yml $(ARGS)

.PHONY: fonts
fonts:
	$(MAKE) workstation ARGS="--tags=packages,fonts --extra-vars='{\"packages_fonts_force_install\": true}'"

.PHONY: galaxy
galaxy:
	ansible-galaxy role install -r requirements.yml
	ansible-galaxy collection install -r requirements.yml

.PHONY: pre-commit
pre-commit:
	pre-commit install
	pre-commit run --verbose --all-files --show-diff-on-failure
