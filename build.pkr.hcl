build {
  name = "web-app"
  sources = [
    "source.amazon-ebs.web-app"
  ]

  provisioner "file" {
    source      = "scripts/setup.sh"
    destination = "/tmp/setup.sh"
  }

  provisioner "file" {
    source      = "config/nginx/default.conf"
    destination = "/tmp/default.conf"
  }

  provisioner "file" {
    source      = "config/systemd/fastapi_app.service"
    destination = "/tmp/fastapi_app.service"
  }

  provisioner "file" {
    source      = "config/systemd/backup_db.service"
    destination = "/tmp/backup_db.service"
  }

  provisioner "file" {
    source      = "config/systemd/backup_db.timer"
    destination = "/tmp/backup_db.timer"
  }

  provisioner "file" {
    source      = "config/systemd/certbot-renew.service"
    destination = "/tmp/certbot-renew.service"
  }

  provisioner "file" {
    source      = "config/systemd/certbot-renew.timer"
    destination = "/tmp/certbot-renew.timer"
  }

  provisioner "file" {
    content = templatefile("scripts/backup_db.sh", {
      s3_backup_bucket = local.s3_backup_bucket,
      s3_backup_key    = var.s3_backup_key
    })
    destination = "/tmp/backup_db.sh"
  }

  provisioner "shell" {
    inline = [
      "sudo bash /tmp/setup.sh",
      "sudo mv /tmp/default.conf /etc/nginx/conf.d/default.conf",
      "sudo mv /tmp/fastapi_app.service /etc/systemd/system/fastapi_app.service",
      "sudo mv /tmp/backup_db.service /etc/systemd/system/backup_db.service",
      "sudo mv /tmp/backup_db.timer /etc/systemd/system/backup_db.timer",
      "sudo mv /tmp/certbot-renew.service /etc/systemd/system/certbot-renew.service",
      "sudo mv /tmp/certbot-renew.timer /etc/systemd/system/certbot-renew.timer",
      "sudo mv /tmp/backup_db.sh /home/deploy/backup_db.sh",
      "sudo chown deploy:deploy /home/deploy/backup_db.sh",
      "sudo chmod +x /home/deploy/backup_db.sh",
      "sudo systemctl daemon-reload",
      "sudo systemctl enable fastapi_app.service",
      "sudo systemctl enable backup_db.timer",
      "sudo systemctl enable certbot-renew.timer",
      "sudo systemctl enable nginx.service"
    ]
  }
}
