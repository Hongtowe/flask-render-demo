# 1. 轻量级基础镜像
FROM python:3.12-slim
# 2. 配置环境变量（内置清华源防墙，配置 Poetry 行为）
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    POETRY_VERSION=1.8.3 \
    POETRY_VIRTUALENVS_IN_PROJECT=true \
    POETRY_NO_INTERACTION=1 \
    PIP_INDEX_URL=https://pypi.tuna.tsinghua.edu.cn/simple \
    PIP_TRUSTED_HOST=pypi.tuna.tsinghua.edu.cn
# 3. 安装 Poetry（使用上面配置的清华源）
RUN pip install "poetry==$POETRY_VERSION"
# 4. 设置工作目录
WORKDIR /app
# 5. 先复制依赖文件（利用 Docker 缓存层）
COPY pyproject.toml poetry.lock* ./
# 6. 安装依赖
RUN poetry install --no-root
# 7. 复制项目代码
COPY . .
# 8. 暴露端口
EXPOSE 8000
# 9. 启动命令（生产环境用 gunicorn，读取 PORT 变量）
CMD ["sh", "-c", "poetry run gunicorn app:app --bind 0.0.0.0:${PORT:-8000}"]
