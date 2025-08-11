# Start from a lightweight base image
FROM debian:stable-slim

# ensure libraries are correct
RUN apt-get update && \
    apt-get install -y coreutils && \
    rm -rf /var/lib/apt/lists/*

# variables
ENV MOUNT_PATH=/mnt/test
ENV BLOCK_SIZE=1M
ENV COUNT=10

# move the shell script into the container
COPY scripts/pvc_dd_test.sh /usr/local/bin/pvc_dd_test.sh

# give permissions
RUN chmod +x /usr/local/bin/pvc_dd_test.sh

# run
CMD ["/usr/local/bin/pvc_dd_test.sh"]
