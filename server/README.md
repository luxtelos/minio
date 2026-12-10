# minio-server image

Built by `.github/workflows/build-minio-server.yml` from MinIO's signed release
binary (AGPL-3.0) and pushed to `ghcr.io/luxtelos/minio-server:<RELEASE>`.
The workflow checks the sha256 and the minisign signature, smoke-tests the
image the way Render runs it, and keeps a copy of the binary as a GitHub
release on this repo. Bump `MINIO_RELEASE` in the workflow to rebuild.
