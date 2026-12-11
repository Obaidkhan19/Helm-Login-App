# First Program

```bash
helm create helloworld
cd myhelloworld
ls
tree myhelloworld
```

## Deploy on K8s
update values.yml and service `type: NodePort`

## Install
```bash
helm install myhelloworld helloworld
```
list to see all helm = `helm list -a`

## Delete
```bash
helm uninstall myhelloworld
```
