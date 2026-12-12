#!/bin/bash
# One-time setup of a fresh Ubuntu droplet, run as root. Afterwards:
#   git clone https://github.com/jurajmajerik/rides.git /home/juraj/rides
#   create /home/juraj/rides/.env, then run prod_deploy.sh as juraj
set -e

curl -fsSL https://get.docker.com | sh
usermod -aG docker juraj

# cAdvisor can't map containers when Docker uses the containerd image store (default since Docker 29)
echo '{"features":{"containerd-snapshotter":false}}' > /etc/docker/daemon.json
systemctl restart docker

ufw allow OpenSSH
ufw allow 80/tcp
ufw allow 443/tcp
ufw --force enable
