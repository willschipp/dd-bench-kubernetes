## Kubernetes deployment

### Prerequisites

- setup StorageClass
- update [pv-setup.yml](./pv-setup.yml) with your configuration


### Deploy

1. deploy [pv-setup.yml](./pv-setup.yml)
2. deploy [batch-deployment.yml](./batch-deployment.yml)

Results will run on startup and log to `kubectl logs job/pvc-dd-test`