FROM rust:1-bookworm AS builder
ARG RUSTORIZER_VERSION=v0.0.1
RUN apt-get update && apt-get install -y --no-install-recommends git && rm -rf /var/lib/apt/lists/*
WORKDIR /app
RUN git clone --depth 1 --branch "$RUSTORIZER_VERSION" https://github.com/dqev/rustorizer.git .
RUN cargo build --release --workspace --locked

FROM debian:bookworm-slim AS runtime
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl && rm -rf /var/lib/apt/lists/*

COPY --from=builder /app/target/release/vector-api /usr/local/bin/vector-api
COPY --from=builder /app/target/release/rustorizer /usr/local/bin/rustorizer

ENV VECTOR_API_BIND=0.0.0.0:8080
EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD curl -fsS http://127.0.0.1:8080/health || exit 1

CMD ["vector-api"]
