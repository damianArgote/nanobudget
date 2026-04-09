# NanoBudget Dockerfile
# Build and run Flutter app in Docker

FROM ubuntu:22.04

# Prevent interactive prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive

# Install required packages
RUN apt-get update && apt-get install -y \
    curl \
    git \
    unzip \
    xz-utils \
    zip \
    libglu1-mesa \
    wget \
    && rm -rf /var/lib/apt/lists/*

# Set Flutter SDK version
ENV FLUTTER_VERSION=3.24.0
ENV FLUTTER_SDK=/opt/flutter

# Clone and setup Flutter
RUN git clone https://github.com/flutter/flutter.git -b stable --depth 1 ${FLUTTER_SDK}

# Add Flutter to PATH
ENV PATH="${FLUTTER_SDK}/bin:${PATH}"

# Pre-cache Flutter artifacts
RUN flutter precache --android --no-web --no-linux --no-windows --no-macos

# Disable analytics and first-run experience
RUN flutter config --no-analytics
RUN flutter precache

# Create app directory
WORKDIR /app

# Copy project files (excluding build artifacts)
COPY . /app/

# Get dependencies
RUN flutter pub get

# Build debug APK
RUN flutter build apk --debug

# Expose default Flutter debug port
EXPOSE 8080

# Default command runs the app in debug mode
CMD ["flutter", "run"]