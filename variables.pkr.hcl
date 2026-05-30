variable "project_name" {
  type        = string
  description = "プロジェクト名"
  default     = "cri-study-linux"
}

variable "environment" {
  type        = string
  description = "環境名"
  default     = "prod"
}

variable "account_id" {
  type        = string
  description = "AWSアカウントID"
}

variable "s3_backup_key" {
  type        = string
  description = "データベースバックアップ格納用のS3キー（パス）"
  default     = "backup/"
}

locals {
  ami_prefix       = "${var.project_name}-${var.environment}"
  timestamp        = regex_replace(timestamp(), "[- TZ:]", "")
  s3_backup_bucket = "${var.account_id}-${var.project_name}-${var.environment}-db-backup"
}
