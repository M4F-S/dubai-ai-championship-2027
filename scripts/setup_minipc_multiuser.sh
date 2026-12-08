#!/usr/bin/env bash
# scripts/setup_minipc_multiuser.sh
# One-shot root provisioning script for Minisforum UM790 Pro (agentsvps / 100.122.195.39)
# Run once on the Mini-PC: sudo bash /home/mo237/championship/master/scripts/setup_minipc_multiuser.sh
#
# What it configures:
# 1. Enables Radeon 780M Vulkan iGPU for Ollama (OLLAMA_IGPU_ENABLE=1)
# 2. Shares whisper-cli, piper-tts, and models read-only in /opt/shared-ai/
# 3. Locks /home/mo237 (chmod 700) and creates isolated non-sudo users: qala_dev, nibras_dev
# 4. Applies systemd MemoryMax=4G & CPUQuota=400% guardrails to colleague accounts
# 5. Installs rclone + daily 02:00 root systemd timer backing up all 3 workspaces to Google Drive

set -euo pipefail

if [[ "$(id -u)" -ne 0 ]]; then
  echo "[ERROR] Please run with sudo: sudo bash $0" >&2
  exit 1
fi

echo "=== [1/5] Enabling Radeon 780M Vulkan iGPU for Ollama ==="
mkdir -p /etc/systemd/system/ollama.service.d
cat <<'EOF' > /etc/systemd/system/ollama.service.d/override.conf
[Service]
Environment="OLLAMA_IGPU_ENABLE=1"
Environment="OLLAMA_HOST=127.0.0.1:11434"
EOF
systemctl daemon-reload
systemctl restart ollama || true
echo "[OK] Ollama configured with OLLAMA_IGPU_ENABLE=1 on 127.0.0.1:11434"

echo "=== [2/5] Installing shared read-only Whisper & Piper binaries/models in /opt/shared-ai ==="
mkdir -p /opt/shared-ai/piper /opt/shared-ai/whisper
if [[ -d /home/mo237/piper ]]; then
  rsync -a /home/mo237/piper/ /opt/shared-ai/piper/
  chmod -R a+rX /opt/shared-ai/piper
  ln -sf /opt/shared-ai/piper/piper /usr/local/bin/piper
fi
if [[ -d /home/mo237/whisper.cpp/build/bin ]]; then
  rsync -a /home/mo237/whisper.cpp/build/bin/ /opt/shared-ai/whisper/bin/
  if [[ -d /home/mo237/whisper.cpp/models ]]; then
    mkdir -p /opt/shared-ai/whisper/models
    rsync -a /home/mo237/whisper.cpp/models/*.bin /opt/shared-ai/whisper/models/ 2>/dev/null || true
  fi
  chmod -R a+rX /opt/shared-ai/whisper
  ln -sf /opt/shared-ai/whisper/bin/whisper-cli /usr/local/bin/whisper-cli
  ln -sf /opt/shared-ai/whisper/bin/whisper-cli /usr/local/bin/whisper
fi
echo "[OK] Shared voice stack ready in /opt/shared-ai"

echo "=== [3/5] Locking /home/mo237 and creating isolated non-sudo colleague accounts ==="
chmod 700 /home/mo237

create_colleague() {
  local user="$1"
  local repo_url="$2"
  local repo_dir="$3"
  local port="$4"

  if ! id "$user" >/dev/null 2>&1; then
    useradd -m -s /bin/bash "$user"
    passwd -l "$user" >/dev/null 2>&1 || true
  fi
  chmod 700 "/home/$user"
  mkdir -p "/home/$user/.ssh"
  touch "/home/$user/.ssh/authorized_keys"
  chmod 700 "/home/$user/.ssh"
  chmod 600 "/home/$user/.ssh/authorized_keys"
  chown -R "$user:$user" "/home/$user/.ssh"

  if [[ ! -d "/home/$user/$repo_dir" ]]; then
    su - "$user" -c "git clone '$repo_url' '/home/$user/$repo_dir'" || true
  fi

  local uid
  uid="$(id -u "$user")"
  mkdir -p "/etc/systemd/system/user-${uid}.slice.d"
  cat <<EOF > "/etc/systemd/system/user-${uid}.slice.d/limits.conf"
[Slice]
MemoryMax=4G
CPUQuota=400%
EOF
  echo "[OK] Isolated user '$user' (UID $uid, port $port, MemoryMax=4G, no sudo) ready."
}

create_colleague "qala_dev" "https://github.com/M4F-S/qala-agent.git" "qala-agent" "18092"
create_colleague "nibras_dev" "https://github.com/M4F-S/nibras-agent.git" "nibras-agent" "18093"
systemctl daemon-reload

echo "=== [4/5] Installing rclone & daily 02:00 UTC root backup systemd timer ==="
if ! command -v rclone >/dev/null 2>&1; then
  apt-get update -qq && apt-get install -y -qq rclone sqlite3
fi

mkdir -p /root/.config/rclone
chmod 700 /root/.config/rclone
if [[ -f /home/mo237/.config/rclone/rclone.conf && ! -f /root/.config/rclone/rclone.conf ]]; then
  cp /home/mo237/.config/rclone/rclone.conf /root/.config/rclone/rclone.conf
  chmod 600 /root/.config/rclone/rclone.conf
fi

cat <<'EOF' > /etc/systemd/system/dubai-rclone-backup.service
[Unit]
Description=Dubai AI Championship Daily Versioned Google Drive Backup (UM790 Pro)
After=network-online.target
Wants=network-online.target

[Service]
Type=oneshot
Environment="BACKUP_HOST_TAG=minipc_um790pro"
ExecStart=/bin/bash /home/mo237/championship/master/scripts/daily_rclone_backup.sh
StandardOutput=append:/var/log/dubai-rclone-backup.log
StandardError=append:/var/log/dubai-rclone-backup.log
EOF

cat <<'EOF' > /etc/systemd/system/dubai-rclone-backup.timer
[Unit]
Description=Run Dubai AI Championship Daily rclone Backup at 02:00 UTC

[Timer]
OnCalendar=*-*-* 02:00:00 UTC
Persistent=true

[Install]
WantedBy=timers.target
EOF

systemctl daemon-reload
systemctl enable --now dubai-rclone-backup.timer

echo "=== [5/5] Summary ==="
systemctl list-timers --all | grep dubai-rclone-backup || true
echo ""
echo "[NEXT] Add each colleague's SSH public key:"
echo "  echo '<COLLEAGUE_1_ED25519_PUB>' | sudo tee -a /home/qala_dev/.ssh/authorized_keys"
echo "  echo '<COLLEAGUE_2_ED25519_PUB>' | sudo tee -a /home/nibras_dev/.ssh/authorized_keys"
echo "[NEXT] Share agentsvps (100.122.195.39) in Tailscale Admin Console -> Machines -> Share."
