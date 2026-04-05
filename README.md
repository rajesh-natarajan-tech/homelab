# Homelab

Welcome to the **Homelab** repository! This project is designed for **learners** who want to set up and manage their own home lab environment.

## What You'll Learn

- **DNS Server Setup** – Deploy and configure a DNS server (BIND9) using Docker containers to manage internal name resolution for your home lab.
- **Kubernetes Setup** – Bootstrap a Kubernetes cluster from scratch and understand core concepts like pods, deployments, services, and namespaces.
- **Day-to-Day Operations** – Learn practical, real-world tasks such as:
  - Managing DNS zones and records
  - Deploying and scaling applications on Kubernetes
  - Monitoring cluster health
  - Rolling updates and rollbacks
  - ConfigMaps, Secrets, and persistent storage
  - Basic networking and ingress configuration

## Repository Contents

| File/Folder | Description |
|---|---|
| `dockerfile` | Dockerfile to build a BIND9 DNS server container |

## Getting Started

### Prerequisites

- Docker (for running the DNS server container)
- A machine or VM with at least 4GB RAM (for Kubernetes)
- Basic familiarity with Linux command line

### Running the DNS Server

```bash
# Build the DNS server image
docker build -t homelab-dns .

# Run the DNS server container
docker run -d --name dns-server -p 53:53/udp -p 53:53/tcp homelab-dns
```

## Who Is This For?

This repository is intended for:

- Students and hobbyists learning infrastructure and DevOps concepts
- Engineers looking to practice Kubernetes and DNS in a safe, local environment
- Anyone interested in building hands-on skills with containers and cluster management

## Contributing

Contributions are welcome! Feel free to open issues or pull requests to add new guides, fix errors, or improve existing content.
