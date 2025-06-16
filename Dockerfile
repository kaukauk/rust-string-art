# Use the latest official Rust image as a builder
FROM rust:latest as builder

# Create a new working directory
WORKDIR /app

# Copy the entire project
COPY . .

# Build for release
RUN cargo build --release

# The second stage of the build
FROM debian:bookworm-slim

# Install runtime dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    fontconfig \
    && rm -rf /var/lib/apt/lists/*

# Create directory for images and set app as working directory
RUN mkdir -p /app/images/input /app/images/output
WORKDIR /app

# Copy the built binary from the builder stage
COPY --from=builder /app/target/release/string_art .

# Copy data files from the build context
COPY data.txt .
COPY pattern.txt .

# Set the command to run the binary
CMD ["./string_art"] 