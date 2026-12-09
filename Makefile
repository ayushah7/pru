build-site-1:
	ansible-playbook playbooks/build.yml --limit SITE1_FABRIC

build-site-2:
	ansible-playbook playbooks/build.yml --limit SITE2_FABRIC

deploy-site-1:
	ansible-playbook playbooks/deploy_cvp.yml --limit SITE1_FABRIC

deploy-site-2:
	ansible-playbook playbooks/deploy_cvp.yml --limit SITE2_FABRIC

anta-site-1:
	ansible-playbook playbooks/anta.yml --limit SITE1_FABRIC

anta-site-2:
	ansible-playbook playbooks/anta.yml --limit SITE2_FABRIC

onboard-cvaas:
	ansible-playbook -i onboard-inventory.yml playbooks/cvaas_onboard.yml
