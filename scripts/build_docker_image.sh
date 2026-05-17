@'
#!/usr/bin/env bash

set -e

IMAGE_NAME=${IMAGE_NAME:-student-performance-model}

echo "Building Docker image: $IMAGE_NAME"
docker build -t "$IMAGE_NAME:latest" .

echo "Docker image built successfully."
'@ | Set-Content -Path scripts\build_docker_image.sh