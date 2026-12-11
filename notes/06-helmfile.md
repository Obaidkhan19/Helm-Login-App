# Helmfile

- need to install separately
- can efficiently manage helm chart
- don't need to write install create upgrade etc separately

## Without Helmfile
```bash
helm install a aa
helm uninstall a
```

## With Helmfile
```bash
helmfile sync
```

## Install

add file
```bash
wget linkofgithubfile
ls
```
helmfile_linux_arm64 one

change name
```bash
mv helmfile_linux_arm64 helmfile
```
change permission
```bash
chmod 777 helmfile
```
move file
```bash
mv helmfile /usr/local/bin
helmfile --version
```

## Syntax
```yaml
---
releases:

 - name: helloworld   # release name
   chart: ./helloworld
   installed: true    # true / false
```

## Small project
```bash
helm create helloworld
vi helmfile.yaml
```

```yaml
---
releases:

 - name: helloworld   # release name
   chart: ./helloworld
   installed: true    # true / false
```

Run file = `helmfile sync`

(In this repo: `helmfile.yaml` deploys `./helm/loginapp`.)
