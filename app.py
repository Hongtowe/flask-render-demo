import os
from flask import Flask
app = Flask(__name__)
@app.route("/")
def home():
    return "<h1>Hello, Render!</h1><p>Deployed with Flask + Poetry + Docker.</p>"
if __name__ == "__main__":
    # Render 会注入 PORT 环境变量，本地默认用 8000
    port = int(os.environ.get("PORT", 8000))
    app.run(host="0.0.0.0", port=port)
