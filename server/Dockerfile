# MinIO server image owned by luxtelos, built from MinIO's own signed release binary.
# Why this exists: docker.io/minio/minio was removed from Docker Hub (seen 10 Dec 2026).
# Render re-pulls the image on every restart, so minio-server could not start.
# The earlier pin (luxtelos/minio PR #2, 10 Sep 2026) depended on that download.
FROM debian:bookworm-slim
ARG MINIO_RELEASE
COPY minio /usr/bin/minio
COPY docker-entrypoint.sh /usr/bin/docker-entrypoint.sh
RUN chmod 0755 /usr/bin/minio /usr/bin/docker-entrypoint.sh
ENV MINIO_RELEASE=${MINIO_RELEASE}
# Runs as root on purpose: the existing Render disk mounted at /data is root-owned.
EXPOSE 9000 9090
ENTRYPOINT ["/usr/bin/docker-entrypoint.sh"]
CMD ["minio"]
