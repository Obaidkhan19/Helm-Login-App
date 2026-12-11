# Helm Hooks

- PRE-INSTALL: before installing chart
- POST-INSTALL: after installing chart
- PRE-DELETE, POST-DELETE
- PRE-UPGRADE, POST-UPGRADE
- PRE-ROLLBACK, POST-ROLLBACK
- TEST

## Why use
need to start job before installing chart then use pre-install

## How
Create hooks directory in helm chart templates, in hooks create file

1. `pre-install.yaml` → `helm/loginapp/templates/hooks/pre-install.yaml`
