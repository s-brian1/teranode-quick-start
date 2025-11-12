# Teranode Podman Quickstart

This project provides a quickstart script and configuration files to provision a Teranode running on your local machine using Podman.

## Prerequisites

- Ensure you have Podman installed on your machine. You can follow the installation instructions for your operating system from the [Podman documentation](https://podman.io/getting-started/installation).
- Familiarity with terminal commands and basic Linux operations.

## Getting Started

1. **Clone the Repository**

   Clone this repository to your local machine:

   ```bash
   git clone <repository-url>
   cd teranode-podman-quickstart
   ```

2. **Configure Environment Variables**

   Edit the `configs/teranode.env` file to set your environment variables as needed. This file contains important configurations for the Teranode.

3. **Run the Quickstart Script**

   Execute the quickstart script to provision the Teranode:

   ```bash
   ./scripts/quickstart.sh
   ```

   This script will:
   - Pull the necessary images.
   - Create and start the Teranode container.

## Troubleshooting

- If you encounter issues, check the logs of the Teranode container using:

  ```bash
  podman logs <container-name>
  ```

- Ensure that your environment variables in `configs/teranode.env` are correctly set.

## License

This project is licensed under the terms of the MIT License. See the `LICENSE` file for details.