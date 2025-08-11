# Docker Notes

## build

`docker build -t ghcr.io/willschipp/dd-bench-kubernetes:latest .`

## Validate local execution

`docker run --name dd-bench --volume /workspaces/dd-bench-kubernetes:/mnt/test -d ghcr.io/willschipp/dd-bench-kubernetes:latest`