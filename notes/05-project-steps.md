# Project Steps (.NET API on K8s with Helm)

- A make .NET api  → `src/LoginApp`
- B make docker image and upload on dockerhub  → `Dockerfile`
- C make chart  → `helm/loginapp`
- D disable version in Chart.yaml
- E values: values.yaml
  1. update docker image repo url
  2. service type
- F change deployment.yaml
  1. change port no
  2. change probes (comment)
  3. update app version
- G install helm
- H verify deployment
- I access api

## Commands used

```bash
# B: build and push (replace obaidkhan19 with your Docker Hub username)
docker build -t obaidkhan19/loginapp:1.0 .
docker push obaidkhan19/loginapp:1.0

# G: install
helm install loginapp ./helm/loginapp

# H: verify
helm list -a
kubectl get deployment,svc,pods

# I: access api (NodePort)
kubectl get svc
curl http://<node-ip>:<node-port>/health
open http://<node-ip>:<node-port> in browser
```
