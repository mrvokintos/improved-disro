# vim: set ft=make :

# Add current user to docker group
[group('system')]
docker-group:
    #!/usr/bin/env bash
    if ! grep -q "^docker:" /etc/group; then
        echo "Appending docker to /etc/group"
        grep "^docker:" /usr/lib/group | sudo tee -a /etc/group > /dev/null
    fi
    sudo usermod -aG docker "$USER"
    echo "User $USER added to docker group. Relog or reboot to apply changes."
