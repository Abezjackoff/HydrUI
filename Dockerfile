FROM python:3.12-slim
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/
COPY . /app
WORKDIR /app
RUN uv sync --frozen --no-dev
CMD ["uv", "run", "app.py", "--host=0.0.0.0", "--port=5000"]
