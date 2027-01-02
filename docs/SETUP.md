# 開発環境のセットアップ

## 動作環境

- Ruby 3.4.13（`.ruby-version` で固定）
- Rails 8.1
- PostgreSQL 16（Docker で起動）

## 必要なもの

- [rbenv](https://github.com/rbenv/rbenv)
- [Docker Desktop](https://www.docker.com/products/docker-desktop/)
- libpq（`pg` gem のビルドに必要）

## セットアップ

```bash
# Ruby
rbenv install 3.4.13

# pg gem のビルド用に libpq を入れる（macOS）
brew install libpq
bundle config build.pg --with-pg-config=$(brew --prefix libpq)/bin/pg_config

# DB（PostgreSQL）を起動
docker compose up -d

# gem のインストール・DB 作成・サーバー起動
bin/setup
```

http://localhost:3000 で確認できます。

## よく使うコマンド

| やること | コマンド |
| --- | --- |
| サーバー起動 | `bin/dev` |
| DB 起動 / 停止 | `docker compose up -d` / `docker compose down` |
| マイグレーション | `bin/rails db:migrate` |
| テスト | `bundle exec rspec` |
| カバレッジを見る | `bundle exec rspec` のあとに `open coverage/index.html` |
| Lint | `bin/rubocop` |

### カバレッジの見方

カバレッジは、テストが通ったコードの行の割合です。`coverage/index.html` でファイルを選ぶと、通っていない行が分かります。

数字が高くても、正しく確かめられているとは限りません。足りないテストを探すために使います。

## サンプルデータ

```bash
bin/rails db:seed
```

ユーザー3人と募集12件が入ります。何回実行しても増えません。

- 開発環境では `sample1@example.com`〜`sample3@example.com`、パスワード `password` でログインできます。
- 管理者は、環境変数 `ADMIN_EMAIL` と `ADMIN_PASSWORD` を付けて実行したときだけ作られます。

### 本番（Render）で実行する

1. Render の Environment に `RUN_SEEDS`（値は `true`）、`ADMIN_EMAIL`、`ADMIN_PASSWORD` を追加する
2. デプロイが終わり、管理者でログインできることを確認する
3. `RUN_SEEDS` と `ADMIN_PASSWORD` を削除する

- `ADMIN_EMAIL` には、まだ登録していないメールアドレスを使います。登録済みだと管理者になりません。
- `ADMIN_PASSWORD` は、ほかで使っていない長いものにします。
- データベースを新しく作り直したときは、`RUN_SEEDS` がなくてもサンプルデータが入ります。

## DB 接続設定

開発・テスト環境は `config/database.yml` で以下の環境変数を参照します（未設定ならデフォルト値）。
5432 番ポートが他で使われている場合は `DB_PORT` を変えてください。

| 変数 | デフォルト |
| --- | --- |
| `DB_HOST` | `localhost` |
| `DB_PORT` | `5432` |
| `DB_USERNAME` | `postgres` |
| `DB_PASSWORD` | `password` |

## ブランチ運用

- `main`: リリース用
- `develop`: 開発の統合ブランチ
- 作業は `develop` から `feature/xxx` などを切り、`develop` へ PR を出す
