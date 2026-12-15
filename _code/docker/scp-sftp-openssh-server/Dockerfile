# syntax=docker/dockerfile:1
FROM ubuntu:22.04

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        openssh-server \
        openssh-client \
        lsof && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Prepare SSH and chroot directories
RUN mkdir -p \
        /var/run/sshd \
        /data \
        /data/etc \
        /data/dev \
        /data/usr/local/bin && \
    chown root:root /data && \
    chmod 755 /data

# SSH server configuration
RUN cat > /etc/ssh/sshd_config <<'EOF'
Port 2022
# LogLevel DEBUG3

MaxStartups 1000:30:2000
MaxSessions 1000

# Network settings
IPQoS lowdelay throughput
AddressFamily inet

# Authentication settings
PasswordAuthentication yes
ChallengeResponseAuthentication no
PermitRootLogin no
PubkeyAuthentication no
PermitEmptyPasswords no
UsePAM no
AllowGroups scpusers

# SFTP subsystem
Subsystem sftp /usr/lib/openssh/sftp-server

# Security restrictions
DisableForwarding yes
X11Forwarding no
PermitTTY no
PermitTunnel no
PermitUserRC no
PermitUserEnvironment no

# Cipher and algorithm configurations
Ciphers aes128-ctr,aes192-ctr,aes256-ctr,aes128-cbc,3des-cbc,aes192-cbc,aes256-cbc

HostKeyAlgorithms ssh-ed25519,ecdsa-sha2-nistp256,ecdsa-sha2-nistp384,ecdsa-sha2-nistp521,ssh-rsa,ssh-dss

# MAC algorithms
MACs hmac-sha2-256,hmac-sha2-512,hmac-sha1,hmac-md5,hmac-sha2-256-etm@openssh.com,hmac-sha2-512-etm@openssh.com

# Key exchange algorithms
KexAlgorithms ecdh-sha2-nistp256,ecdh-sha2-nistp384,ecdh-sha2-nistp521,diffie-hellman-group-exchange-sha256,diffie-hellman-group14-sha1,diffie-hellman-group1-sha1,diffie-hellman-group-exchange-sha1

# Connection settings
TCPKeepAlive yes
ClientAliveInterval 15
ClientAliveCountMax 3
Compression no

# Restricted file transfer users
Match Group scpusers
    ChrootDirectory /data
    ForceCommand /usr/local/bin/transfer-only
EOF

# Populate chroot with required executables and libraries
RUN set -eu; \
    for binary in \
        /bin/dash \
        /usr/bin/scp \
        /usr/lib/openssh/sftp-server; \
    do \
        cp -L --parents "$binary" /data; \
        ldd "$binary" | \
            awk '{for (i=1; i<=NF; i++) if ($i ~ /^\//) print $i}' | \
            sort -u | \
            while read -r lib; do \
                cp -L --parents "$lib" /data; \
            done; \
    done

# Download-only SCP and SFTP command handler
RUN cat > /data/usr/local/bin/transfer-only <<'EOF'
#!/bin/dash

set -efu

deny() {
    printf '%s\n' "Only SCP and SFTP downloads are permitted." >&2
    exit 1
}

original=${SSH_ORIGINAL_COMMAND:-}

# Allow read-only SFTP and modern SCP
if [ "$original" = "/usr/lib/openssh/sftp-server" ]; then
    exec /usr/lib/openssh/sftp-server -R
fi

# Parse legacy SCP without evaluating shell expressions
set -- $original

[ "$#" -ge 3 ] || deny
[ "$1" = "scp" ] || deny

shift

flags=""
mode=""

# Allow downloads only
while [ "$#" -gt 1 ]; do
    case "$1" in
        -t)
            # Reject uploads
            deny
            ;;
        -f)
            [ -z "$mode" ] || deny
            mode="$1"
            ;;
        -v|-r|-p)
            flags="$flags $1"
            ;;
        --)
            shift
            [ "$#" -eq 1 ] || deny
            break
            ;;
        *)
            deny
            ;;
    esac

    shift
done

[ "$#" -eq 1 ] || deny
[ "$mode" = "-f" ] || deny

# Allow only simple filesystem paths
case "$1" in
    ""|-*|*[!a-zA-Z0-9_./-]*)
        deny
        ;;
esac

# Execute legacy SCP in download mode
exec /usr/bin/scp $flags -f "$1"
EOF

RUN chown root:root /data/usr/local/bin/transfer-only && \
    chmod 755 /data/usr/local/bin/transfer-only

# Create restricted transfer user
RUN --mount=type=secret,id=pw \
    SCP_PASS=$(cat /run/secrets/pw) && \
    if [ -z "${SCP_PASS}" ]; then \
        echo "Error: empty secret" && \
        exit 1; \
    fi && \
    groupadd scpusers && \
    useradd -M -d /getfiles -g scpusers -s /bin/dash getfiles && \
    echo "getfiles:${SCP_PASS}" | chpasswd && \
    mkdir -p /data/getfiles && \
    chown root:scpusers /data/getfiles && \
    chmod 750 /data/getfiles && \
    grep '^getfiles:' /etc/passwd > /data/etc/passwd && \
    grep '^scpusers:' /etc/group > /data/etc/group

# Enforce chroot ownership and permissions
RUN chmod 755 / && \
    chown root:root /data && \
    chmod 755 /data

# Generate SSH host keys
RUN ssh-keygen -A

# Validate SSH configuration and chroot executables
RUN /usr/sbin/sshd -t && \
    chroot /data /bin/dash -n /usr/local/bin/transfer-only && \
    chroot /data /bin/dash -c \
        'test -x /usr/bin/scp && test -x /usr/lib/openssh/sftp-server'

# Preserve original TCP environment setting
ENV DISABLE_TCP_NODELAY=1

EXPOSE 2022

# Create required device node at runtime and start SSH
CMD ["/bin/dash", "-ec", "test -c /data/dev/null || mknod -m 666 /data/dev/null c 1 3; exec /usr/sbin/sshd -D -e"]
