#!/bin/bash
set -e

echo "Starting EC2 setup for AMI..."

# システムのアップデート
sudo dnf update -y

# 必要なパッケージのインストール
sudo dnf install -y nginx python3.11 augeas-libs git

# Certbotのインストール（dnfではCertbotが提供されていないため、Python仮想環境を使用）
sudo python3 -m venv /opt/certbot/
sudo /opt/certbot/bin/pip install --upgrade pip
sudo /opt/certbot/bin/pip install certbot certbot-nginx
sudo ln -s /opt/certbot/bin/certbot /usr/bin/certbot

# deployユーザーの作成
sudo adduser deploy
sudo usermod -aG wheel deploy
echo 'deploy ALL=(ALL) NOPASSWD:ALL' | sudo tee /etc/sudoers.d/deploy >/dev/null
sudo chmod 440 /etc/sudoers.d/deploy

# アプリケーション配置用ディレクトリの作成
sudo mkdir -p /var/www/cri-study-linux-web-app
sudo chown -R deploy:deploy /var/www/cri-study-linux-web-app
sudo chmod -R 755 /var/www/cri-study-linux-web-app

echo "Setup completed successfully."
