# ---- Build Stage ----
FROM rust:latest as builder

# Create a new empty shell project
WORKDIR /usr/src/app
COPY . .

# Build for release
RUN cargo build --release

# ---- Final Stage ----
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

# Copy the pre-built binary from the build stage
COPY --from=builder /usr/src/app/target/release/string_art .

# Copy data files from the build context
COPY data.txt .
<<<<<<< HEAD
COPY pattern.txt . 
=======
COPY pattern.txt .

>>>>>>> test
