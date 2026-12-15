# SCP/SFTP OS Upgrade Server

A lightweight, download-only SCP/SFTP server designed to distribute firmware and OS upgrade images to network devices.

## Features

- **Legacy SCP:** Supports older network appliances.
- **Modern SCP and SFTP:** Supports newer SSH clients.
- **Download-only:** Prevents uploads, deletions and file modifications.
- **Chroot isolation:** Restricts users to the designated filesystem.
- **Restricted SSH:** Prevents shell access, arbitrary command execution and SSH forwarding.
- **Legacy SSH algorithms:** Maintains compatibility with older network devices.
- **Password authentication:** Configured securely during the image build.
- **AMD64 architecture:** Supports deployment on x86-64 Linux servers.
- **Read-only firmware mount:** Provides additional filesystem-level protection.

## Build

The image is built locally and deployed separately. This eliminates the need for build tools, source files or plaintext password files on the remote server.

Create a `pw.txt` file containing the transfer user's password. Do not commit this file to Git.

Build the image:

```bash
docker buildx build \
    --platform linux/amd64 \
    --secret id=pw,src=pw.txt \
    -t scp-sftp-server:latest \
    --load .
```

Export the image:

```bash
docker save -o scp-sftp-server-amd64.tar scp-sftp-server:latest
```

## Deploy

Transfer the image archive and `compose.yaml` to the remote server.

Import the image and start the service:

```bash
docker load -i scp-sftp-server-amd64.tar
mkdir -p firmware
docker compose up -d
```

Place firmware and OS upgrade images in the `firmware/` directory.

## Test

**Legacy SCP:**

```bash
scp -O -P 2022 getfiles@SERVER:/getfiles/test.txt .
```

**SFTP:**

```bash
sftp -P 2022 getfiles@SERVER
```

**SSH access (must fail):**

```bash
ssh -T -p 2022 getfiles@SERVER
```

## Management

```bash
docker compose up -d
docker compose stop
docker compose restart
docker compose logs -f
docker compose down
```

## Design Decisions

Ubuntu 22.04 and legacy SSH algorithms provide compatibility with older network appliances. SCP and SFTP are restricted at both the protocol and filesystem levels to prevent unauthorized modifications.

Separating the build from deployment keeps the remote server configuration simple and eliminates the need to distribute plaintext credentials.

## Security Notes

- Use this service on trusted internal networks due to legacy cryptographic algorithms.
- The image contains the password hash and SSH host keys. Treat exported images as sensitive.
- The `DISABLE_TCP_NODELAY=1` environment variable is retained for compatibility with the original configuration; its effect on stock OpenSSH is unverified.
