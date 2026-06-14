FROM eclipse-temurin:21-jdk-noble

RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - \
    && apt-get update && apt-get install -y --no-install-recommends \
    curl \
    ca-certificates \
    git \
    maven \
    jq \
    unzip \
    openssh-client \
    gettext-base \
    sudo \
    nodejs\
    htop \
    && rm -rf /var/lib/apt/lists/*

# Set up a generic non-root user matching the default VS Code specification
ARG USERNAME=vscode
ARG USER_UID=2000
ARG USER_GID=$USER_UID

RUN groupadd --gid $USER_GID $USERNAME \
    && useradd --uid $USER_UID --gid $USER_GID -m $USERNAME \
    && echo $USERNAME ALL=\(all\) NOPASSWD:ALL > /etc/sudoers.d/$USERNAME \
    && chmod 0440 /etc/sudoers.d/$USERNAME

# 💡 Switch to the vscode user BEFORE running the installer
USER $USERNAME
WORKDIR /home/vscode

RUN curl -LsSf https://astral.sh/uv/install.sh | bash \
    && curl -fsSL https://opencode.ai/install | bash -s -- --version 1.17.4

ENV PATH="/home/vscode/.local/bin:${PATH}"    

# Aqua package manager removed - all tools installed via apt
# If you need aqua for future CLI tools, uncomment below:
# RUN curl -sSfL https://raw.githubusercontent.com/aquaproj/aqua-installer/v4.0.4/aqua-installer | bash
# ENV PATH="/home/vscode/.local/share/aquaproj-aqua/bin:$PATH"
