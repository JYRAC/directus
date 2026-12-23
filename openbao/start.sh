#!/bin/sh
# Agent が起動する。S3 の鍵が入れ替わると、Litestream ごと再起動する。
set -eu
node /netbird-forward.js --check
# 復元元が無いときは失敗して止まる（空の DB で起動しない）
litestream restore -config /etc/litestream.yml -if-db-not-exists "$DB_FILENAME"
exec litestream replicate -config /etc/litestream.yml -exec /app/gate
