# Use a slim base image
FROM debian:bookworm-slim

# Install runtime dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    fontconfig \
    && rm -rf /var/lib/apt/lists/*

# Create directory for images and set app as working directory
RUN mkdir -p /app/images/input /app/images/output
WORKDIR /app

# Copy the pre-built binary from the build context
COPY target/debug/string_art .

# Copy data files from the build context
COPY data.txt .
COPY pattern.txt . 