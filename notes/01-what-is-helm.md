# What is Helm

- with docker can package any app in container
- kubernetes can take care of container
- managing cluster is not easy task

## Without Helm example

1. we have deployment.yml then run command
2. then expose deployment as service service.yml and then apply command
3. if a lot of files then it's complex

## With Helm example

1. modify deployment and service ymls to chart and deployment ymls
2. chart has = docker image, type of service, port
3. `helm install mychart`
