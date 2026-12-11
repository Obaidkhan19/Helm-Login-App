# Login App with Helm on Kubernetes

A simple login page (HTML) served by a .NET 8 API, packaged as a Docker image and deployed to Kubernetes with Helm.

- Login page: `/`
- Login API: `POST /api/login`
- Health check: `GET /health`
- Hardcoded user: username `admin`, password `123`

```
├── src/LoginApp/
│   ├── Program.cs          # API + static files
│   └── wwwroot/index.html  # login page
├── Dockerfile
├── helm/loginapp/          # Helm chart (deployment, service, hooks, tests)
├── helmfile.yaml
└── notes/                  # Helm notes by topic
```

---

## Step 0: Install the tools

| Tool | Check |
|------|-------|
| .NET 8 SDK | `dotnet --version` |
| Docker | `docker --version` |
| kubectl | `kubectl version --client` |
| Helm | `helm version` |
| Kubernetes cluster (microk8s or minikube for local) | `kubectl get nodes` |
| Docker Hub account | `docker login` |

## Step 1: Run the API locally

```bash
cd src/LoginApp
dotnet run
```

Open the URL printed in the terminal (for example `http://localhost:5000`), then log in with `admin` / `123`.

Or test with curl:

```bash
curl -X POST http://localhost:5000/api/login -H "Content-Type: application/json" -d '{"username":"admin","password":"123"}'
```

## Step 2: Build the Docker image

From the repo root:

```bash
docker build -t <dockerhub-username>/loginapp:1.0 .
docker run -d -p 8080:8080 --name loginapp <dockerhub-username>/loginapp:1.0
```

Open `http://localhost:8080`, then stop it:

```bash
docker rm -f loginapp
```

## Step 3: Push the image to Docker Hub

```bash
docker login
docker push <dockerhub-username>/loginapp:1.0
```

## Step 4: Start a Kubernetes cluster

Local, pick one:

```bash
# minikube
minikube start

# microk8s
microk8s start
microk8s config > ~/.kube/config
```

Check:

```bash
kubectl get nodes
```

## Step 5: Set the chart values

Edit `helm/loginapp/values.yaml`:

```yaml
image:
  repository: <dockerhub-username>/loginapp
  tag: "1.0"
service:
  type: NodePort
```

## Step 6: Validate the chart

```bash
helm lint ./helm/loginapp
helm template loginapp ./helm/loginapp
helm install loginapp ./helm/loginapp --debug --dry-run
```

## Step 7: Install

```bash
helm install loginapp ./helm/loginapp
helm list -a
```

## Step 8: Verify the deployment

```bash
kubectl get deployment,svc,pods
helm test loginapp
```

## Step 9: Access the app

```bash
kubectl get svc
```

Open `http://<node-ip>:<node-port>`:

```bash
# minikube
minikube service loginapp-loginapp --url

# microk8s: node ip is the machine ip
```

Log in with `admin` / `123`.

## Step 10: Upgrade (new version)

Change the code or the replicas, then:

```bash
docker build -t <dockerhub-username>/loginapp:2.0 .
docker push <dockerhub-username>/loginapp:2.0
```

Set `tag: "2.0"` (and `replicaCount: 2` if you want) in `values.yaml`, then:

```bash
helm upgrade loginapp ./helm/loginapp
helm list -a
```

## Step 11: Rollback

```bash
helm rollback loginapp 1
helm list -a
```

`1` is the revision number.

## Step 12: Deploy with Helmfile

```bash
helmfile sync
```

`helmfile.yaml` has `installed: true`; set it to `false` and run `helmfile sync` to remove the release.

## Step 13: Production

Same chart, same image, different cluster. Use a managed cluster (EKS, GKE, AKS):

1. Create the cluster and point kubectl at it: `kubectl get nodes`
2. Push the image to a registry the cluster can pull from
3. Set `image.repository`, `image.tag` and `replicaCount` for production
4. Use `service.type: LoadBalancer` instead of `NodePort`
5. Enable the liveness and readiness probes in `deployment.yaml` (path `/health`)
6. `helm install loginapp ./helm/loginapp`
7. Verify: `helm list -a`, `kubectl get pods,svc`

The login is hardcoded (`admin` / `123`), so replace it with real authentication before exposing this to real users.

## Step 14: Clean up

```bash
helm uninstall loginapp
```

---

## Notes

Helm notes are split by topic in [`notes/`](notes/).
