FROM rust:latest AS build
RUN apt update &&\
    apt upgrade -y &&\ 
    apt install -y pkg-config openssl git gcc libssl-dev  musl-dev musl musl-tools
RUN rustup target add x86_64-unknown-linux-musl
WORKDIR /usr/src/noalbs
RUN git clone https://github.com/715209/nginx-obs-automatic-low-bitrate-switching.git .
RUN cargo build --release --target=x86_64-unknown-linux-musl
RUN grep -m1 '^version' Cargo.toml > /VERSION

FROM alpine:3.25

LABEL org.opencontainers.image.title="NOALBS v2"
LABEL org.opencontainers.image.source="https://github.com/ErAzOr2k/docker-noalbsv2"

WORKDIR /noalbs
COPY --from=build /usr/src/noalbs/target/x86_64-unknown-linux-musl/release/noalbs .
COPY --from=build /VERSION .
CMD ["./noalbs"]
