#!/bin/bash
set -e

SCRIPT_DIR=$(dirname $0)
OUT_DIR=${SCRIPT_DIR}/target/deb

rm -rf $OUT_DIR
mkdir -p $OUT_DIR

podman build --tag co2ampel-backend-build-deb -f Dockerfile.build-deb
podman run --rm \
  --userns=keep-id \
  -v "${OUT_DIR}":/source/target/deb \
  co2ampel-backend-build-deb \
  /source/build_deb.sh
