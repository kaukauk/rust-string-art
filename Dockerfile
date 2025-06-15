# Use the official Rust image as a builder
FROM rust:1.76 as builder

# Create a new empty shell project
RUN USER=root cargo new --bin rust-string-art
WORKDIR /rust-string-art

# Copy over your source code
COPY ./src ./src
COPY ./Cargo.toml ./Cargo.toml
COPY ./data.txt ./data.txt
COPY ./pattern.txt ./pattern.txt


# Build the project
RUN cargo build --release

# The second stage of the build
FROM debian:buster-slim

# Copy the built binary from the builder stage
COPY --from=builder /rust-string-art/target/release/rust-string-art .
COPY --from=builder /rust-string-art/data.txt .
COPY --from=builder /rust-string-art/pattern.txt .


# Set the command to run the binary
CMD ["./rust-string-art"] 