# dd-bench-kubernetes
dd wrapper for testing inside a kubernetes container

## Prerequisites
- deployed CSI Driver
- deployed storageclass
- PersistentVolume created

## Deploy
- Deploy on `deployment.yml`

## Run
- Container runs on successful startup
- both a read and write test are performed
- outputs are captured in the container logs