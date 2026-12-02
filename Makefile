YAMLLINT=@if which yamllint > /dev/null; then yamllint $@.yml; fi
ANSIBLELINT=@if which ansible-lint > /dev/null; then ansible-lint -q $@.yml; fi
GITLEAKS=@if which gitleaks > /dev/null; then gitleaks detect . --verbose ; fi
OPTIONS=--diff #--check
PLAYBOOK=ansible-playbook $(OPTIONS) $@.yml

ai-agent_api_token:
	$(YAMLLINT)
	$(ANSIBLELINT)
	$(PLAYBOOK)

gitleaks:
	$(GITLEAKS)
