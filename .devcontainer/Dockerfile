# Flutter + Android SDK development container for GitHub Codespaces
# Base: Microsoft's official dev container base image (Ubuntu 24.04, non-root "vscode" user)
FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

# Versions are pinned so builds stay reproducible.
# Flutter stable releases: https://docs.flutter.dev/release/archive
# Android command line tools: https://developer.android.com/studio#command-line-tools-only
ARG FLUTTER_VERSION=3.50.3
ARG CMDLINE_TOOLS_VERSION=17093898
ARG ANDROID_PLATFORMS="35 36"
ARG ANDROID_BUILD_TOOLS="35.0.0 36.0.0"

ENV DEBIAN_FRONTEND=noninteractive \
    FLUTTER_HOME=/opt/flutter \
    ANDROID_SDK_ROOT=/opt/android-sdk \
    ANDROID_HOME=/opt/android-sdk

# Java 17 (required by the Android Gradle Plugin used by current Flutter)
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        openjdk-17-jdk-headless \
        curl \
        unzip \
        xz-utils \
        zip \
        libglu1-mesa \
        ca-certificates \
    && rm -rf /var/lib/apt/lists/* \
    && ln -sfn "$(dirname "$(dirname "$(readlink -f "$(command -v javac)")")")" /usr/local/java17

ENV JAVA_HOME=/usr/local/java17

# Flutter SDK (official stable archive from storage.googleapis.com)
RUN curl -fsSL "https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_${FLUTTER_VERSION}-stable.tar.xz" -o /tmp/flutter.tar.xz \
    && mkdir -p /opt \
    && tar -xJf /tmp/flutter.tar.xz -C /opt \
    && rm -f /tmp/flutter.tar.xz \
    && git config --system --add safe.directory /opt/flutter \
    && chown -R vscode:vscode /opt/flutter

# Android SDK command line tools (official archive from dl.google.com)
RUN mkdir -p "${ANDROID_SDK_ROOT}/cmdline-tools" \
    && curl -fsSL "https://dl.google.com/android/repository/commandlinetools-linux-${CMDLINE_TOOLS_VERSION}_latest.zip" -o /tmp/cmdline-tools.zip \
    && unzip -q /tmp/cmdline-tools.zip -d /tmp/android-tmp \
    && mv /tmp/android-tmp/cmdline-tools "${ANDROID_SDK_ROOT}/cmdline-tools/latest" \
    && rm -rf /tmp/cmdline-tools.zip /tmp/android-tmp \
    && chown -R vscode:vscode "${ANDROID_SDK_ROOT}"

ENV PATH=${FLUTTER_HOME}/bin:${ANDROID_SDK_ROOT}/cmdline-tools/latest/bin:${ANDROID_SDK_ROOT}/platform-tools:${PATH}

USER vscode

# Install the platforms/build-tools Flutter needs and accept the Android licences
RUN yes | sdkmanager --licenses > /dev/null 2>&1 || true
RUN set -eux; \
    args="platform-tools cmdline-tools;latest"; \
    for p in ${ANDROID_PLATFORMS}; do args="$args platforms;android-$p"; done; \
    for b in ${ANDROID_BUILD_TOOLS}; do args="$args build-tools;$b"; done; \
    sdkmanager --install $args
RUN yes | sdkmanager --licenses > /dev/null 2>&1 || true

# Warm up the Flutter tool and accept the Android licences through Flutter too
RUN flutter config --no-analytics > /dev/null 2>&1 || true
RUN yes | flutter doctor --android-licenses > /dev/null 2>&1 || true

WORKDIR /workspaces
