# 2026年の安定版Pythonイメージを使用
FROM python:3.12-slim

# 標準出力・標準エラーのバッファリングを無効化（ログを即座に表示するため）
ENV PYTHONUNBUFFERED=1
ENV APP_HOME /app
WORKDIR $APP_HOME

# 依存関係のインストール
# キャッシュを活用するため，先にrequirements.txtのみをコピー
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# アプリケーションコードのコピー
COPY . .

# セキュリティ対策：非ルートユーザーを作成して実行
RUN adduser --disabled-password --gecos "" appuser
USER appuser

# Cloud Runはデフォルトで8080ポートを使用するため，PORT環境変数に対応させる
# 本番環境ではGunicornをプロセスマネージャーとして使用
CMD exec gunicorn --bind :$PORT --workers 1 --worker-class uvicorn.workers.UvicornWorker --threads 8 main:app