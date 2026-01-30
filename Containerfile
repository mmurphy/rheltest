# RHEL Development Container
FROM registry.access.redhat.com/ubi10/ubi:latest

# Update system and install development tools
RUN dnf update -y && \
    dnf install -y --allowerasing \
    gcc \
    gcc-c++ \
    make \
    cmake \
    git \
    vim \
    nano \
    wget \
    curl \
    tar \
    gzip \
    python3 \
    python3-pip \
    python3-devel \
    golang \
    && dnf clean all

# Set Go environment variables
ENV GOPATH=/go
ENV PATH=$PATH:/go/bin

# Set working directory
WORKDIR /workspace

# Default command
CMD ["/bin/bash"]
