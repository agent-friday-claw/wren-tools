FROM debian:bookworm-slim

# Install base tools
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    git \
    jq \
    ca-certificates \
    unzip \
    wget \
    python3 \
    python3-pip \
    nodejs \
    npm \
    && rm -rf /var/lib/apt/lists/*

# Install gh CLI (latest)
RUN ARCH=$(uname -m | sed 's/x86_64/amd64/;s/aarch64/arm64/') && \
    GH_VERSION=$(curl -s https://api.github.com/repos/cli/cli/releases/latest \
      | grep '"tag_name"' | cut -d'"' -f4 | tr -d 'v') && \
    curl -sL "https://github.com/cli/cli/releases/download/v${GH_VERSION}/gh_${GH_VERSION}_linux_${ARCH}.tar.gz" \
      -o /tmp/gh.tar.gz && \
    tar -xzf /tmp/gh.tar.gz -C /tmp && \
    mv /tmp/gh_${GH_VERSION}_linux_${ARCH}/bin/gh /usr/local/bin/gh && \
    rm -rf /tmp/gh*

# Git identity for Wren
RUN git config --global user.name "Wren" && \
    git config --global user.email "noreply@agent-friday-claw.github.com" && \
    git config --global init.defaultBranch main

WORKDIR /workspace

CMD ["tail", "-f", "/dev/null"]
