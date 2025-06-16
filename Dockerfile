# Use the latest official Rust image as a builder
FROM rust:latest as builder

# Create a new empty shell project
RUN USER=root cargo new --bin rust-string-art
WORKDIR /rust-string-art

# Copy over your manifest
COPY ./Cargo.toml ./Cargo.toml

# This is a trick to cache dependencies
RUN cargo build --release
RUN rm src/*.rs

# Copy your source code
COPY ./src ./src
COPY ./data.txt ./data.txt
COPY ./pattern.txt ./pattern.txt

# Build for release
RUN cargo build --release

# The second stage of the build
FROM debian:bookworm-slim

# Install dependencies for the runtime
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    libssl-dev \
    && rm -rf /var/lib/apt/lists/*

# Create directory for input/output images
RUN mkdir -p /app/images/input /app/images/output
WORKDIR /app

# Copy the built binary from the builder stage
COPY --from=builder /rust-string-art/target/release/rust-string-art .
COPY --from=builder /rust-string-art/data.txt .
COPY --from=builder /rust-string-art/pattern.txt .

# Set the command to run the binary
CMD ["./rust-string-art"] 