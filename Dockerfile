# Leverages Streams for Apache Kafka Images
# Streams for Apache Kafka 3.2 uses the worker configuration file mounted by Strimzi.
FROM registry.redhat.io/amq-streams/kafka-42-rhel9:3.2.2-12
USER root:root

# The build runs without network access. The Debezium artifacts are pinned in
# artifacts.lock.yaml. Hermeto prefetches them, verifies their checksums, and
# mounts them at /cachi2/output (Konflux does this in CI; `make docker-build-push`
# does it locally).
ARG DEPS_DIR=/cachi2/output/deps/generic

ENV KAFKA_CONNECT_PLUGINS_DIR=/opt/kafka/plugins \
    EXTERNAL_LIBS_DIR=/opt/kafka/libs

RUN rm -rf /opt/kafka-exporter

RUN mkdir -p "$KAFKA_CONNECT_PLUGINS_DIR" "$EXTERNAL_LIBS_DIR" && \
    tar -xzf "${DEPS_DIR}/debezium-connector-postgres-plugin.tar.gz" -C "$KAFKA_CONNECT_PLUGINS_DIR" && \
    tar -xzf "${DEPS_DIR}/debezium-scripting.tar.gz" -C "$EXTERNAL_LIBS_DIR"

USER 1001
