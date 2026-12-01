FROM rust:1-bookworm AS builder
ARG RUSTORIZER_VERSION=v0.0.1
RUN apt-get update && apt-get install -y --no-install-recommends git && rm -rf /var/lib/apt/lists/*
WORKDIR /app
RUN git clone --depth 1 --branch "$RUSTORIZER_VERSION" https://github.com/dqev/rustorizer.git .
# Upstream serves its marketing site at /, with no env or flag to change it; here the
# app is used as a tool, so / opens the studio. Fails the build if upstream moves the route.
RUN sed -i 's#\.route("/", get(routes::site_index))#.route("/", get(|| async { axum::response::Redirect::permanent("/studio") }))#' services/api/src/lib.rs \
  && grep -q 'Redirect::permanent("/studio")' services/api/src/lib.rs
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
