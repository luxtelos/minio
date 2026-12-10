#!/bin/sh
# Mirrors the official minio/minio entrypoint: run the command Render passes
# (minio server /data --address ... --console-address ...). A leading flag means "minio".
set -e
if [ "${1#-}" != "$1" ]; then
  set -- minio "$@"
fi
exec "$@"
