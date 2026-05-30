# CRI Study Linux Web App AMI

本リポジトリは、Packerを使用して「CRI Study Linux Web App」を稼働させるためのカスタムAMI（Amazon Linux 2023ベース）を自動生成する。

## ビルド構成
Packerのビルドプロセスで、以下の初期セットアップが自動で行われる：

* **パッケージのインストール:** Nginx、Python3.11 等の基本ミドルウェア
* **Certbotのセットアップ:** SSL証明書取得・更新ツールの準備と自動更新用タイマー（Systemd）の登録
* **ユーザー・ディレクトリ:** デプロイ専用ユーザー（`deploy`）の作成と、アプリケーション動作ルート(`/var/www/cri-study-linux-web-app`)の作成
* **Systemd・タイマー:** FastAPIの常駐化プロセス (`fastapi_app.service`) と、SQliteバックアップ処理の定期実行 (`backup_db.timer`)
* **Nginxの構成:** 80番ポートでの待ち受けと、バックエンド(FastAPI: 8000ポート)へのリバースプロキシ設定

## ビルド方法
ビルド前に、`packer.auto.pkrvars.hcl`内の変数値を自身のAWS環境に合わせて編集する。
```hcl
# AWSアカウントIDを設定する
account_id = "123456789012"
```

リポジトリルートで以下のコマンドを実行してAMIをビルドする。
```bash
# バリデーションチェック
packer validate .
# ビルド
packer build .
```

## 次のステップ
ビルドしたAMIを展開後、IaCリポジトリ（`cri-study-linux-web-app-infra`）のTerraformコードでアプリインフラ構築を行う。
