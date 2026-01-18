import firebase_admin
from firebase_admin import credentials, firestore

# 初期化済みの確認（重複初期化エラー防止）
if not firebase_admin._apps:
    # Cloud Run環境では引数なしで自動認証
    firebase_admin.initialize_app()

db = firestore.client()