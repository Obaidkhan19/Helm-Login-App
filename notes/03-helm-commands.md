# Helm Commands

## Basic
```bash
helm install myhelloworld helloworld
helm delete myhelloworld
helm list -a
```

## Create
```bash
helm create helloworld
```

## Install
```bash
helm install myhelloworldrelease helloworld
```

## Upgrade
```bash
helm upgrade myhelloworldrelease helloworld
```
change replica, service = make any change
see revision = `helm list -a`

## Rollback
```bash
helm rollback myhelloworldrelease 1
```
1 is revision number
but still version will be 2 = `helm list -a`

## Dry run
```bash
helm install myhelloworldrelease --debug --dry-run helloworld
```
validate helm chart before install
Interact with k8s to check

## Template
```bash
helm template helloworld
```
validate helm yml file

## Lint
```bash
helm lint helloworld
```
see misconfig or errors with helm chart

## Uninstall
```bash
helm uninstall myhelloworldrelease
```
