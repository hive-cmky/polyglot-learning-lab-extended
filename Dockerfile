# Multi-language runtime image: installs commonly used compilers and runtimes
FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    gcc \
    g++ \
    openjdk-17-jdk \
    python3 \
    python3-pip \
    python3-venv \
    nodejs \
    npm \
    dart \
    golang-go \
    ruby-full \
    curl \
    unzip \
    ca-certificates \
    git \
    && rm -rf /var/lib/apt/lists/*

# Install Rust (rustup) and latest toolchain
RUN curl https://sh.rustup.rs -sSf | sh -s -- -y
ENV PATH="/root/.cargo/bin:${PATH}"

# Install Kotlin compiler (kotlinc) via SDKMAN
RUN curl -s "https://get.sdkman.io" | bash \
    && bash -lc "source $HOME/.sdkman/bin/sdkman-init.sh && sdk install kotlin"

# Install Swift toolchain
RUN curl -fsSL https://swift.org/Key.asc | gpg --import - && \
    curl https://swift.org/builds/ubuntu2404/swift-5.9.2-release/ubuntu2404/swift-5.9.2-release-ubuntu24.04.tar.gz -o swift.tar.gz && \
    tar xzf swift.tar.gz && \
    mv swift-5.9.2-release-ubuntu24.04 /usr/local/swift && \
    ln -s /usr/local/swift/usr/bin/swift /usr/local/bin/swift && \
    rm swift.tar.gz

WORKDIR /workspace
CMD ["/bin/bash"]
