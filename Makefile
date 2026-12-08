build-site-1:
	ansible-playbook playbooks/build.yml --limit SITE1_FABRIC

build-site-2:
	ansible-playbook playbooks/build.yml --limit SITE2_FABRIC

deploy-site-1:
	ansible-playbook playbooks/deploy_cvp.yml --limit SITE1_FABRIC

deploy-site-2:
	ansible-playbook playbooks/deploy_cvp.yml --limit SITE2_FABRIC
