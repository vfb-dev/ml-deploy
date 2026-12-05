FROM python:3.12.16-slim

RUN pip install uv

WORKDIR /app
COPY ["pyproject.toml", "uv.lock", "./"]

RUN uv sync --locked --no-dev

COPY ["predict.py", "model_C1.0.bin", "./"]

EXPOSE 9696
ENTRYPOINT ["/app/.venv/bin/gunicorn", "--bind=0.0.0.0:9696", "predict:app"]
