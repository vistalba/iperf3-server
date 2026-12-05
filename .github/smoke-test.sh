#!/usr/bin/env bash
# Smoke test for the iperf3-server image.
# Called by .github/workflows/docker.yml with the locally built image as $1.
# Starts the server and runs a short iperf3 client test against it.
set -euo pipefail

IMAGE="$1"
NET="smoke-net-$$"
NAME="smoke-server-$$"

cleanup() {
  echo "--- server logs ---"
  docker logs "$NAME" 2>&1 | tail -n 30 || true
  docker rm -f "$NAME" >/dev/null 2>&1 || true
  docker network rm "$NET" >/dev/null 2>&1 || true
}
trap cleanup EXIT

docker network create "$NET" >/dev/null
docker run -d --name "$NAME" --network "$NET" "$IMAGE" >/dev/null
sleep 2

echo "Running iperf3 client against the server..."
docker run --rm --network "$NET" --entrypoint iperf3 "$IMAGE" -c "$NAME" -t 2 \
  || { echo "FAIL: iperf3 client test failed"; exit 1; }

echo "Smoke test passed."
