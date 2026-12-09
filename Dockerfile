# ---- build ----
FROM python:3.11-slim AS build
WORKDIR /w
COPY requirements.txt .
RUN pip install --no-cache-dir --prefix=/install -r requirements.txt "werkzeug==2.2.3"

# ---- runtime ----
FROM python:3.11-slim
ENV PYTHONUNBUFFERED=1 PORT=8002
WORKDIR /app
COPY --from=build /install /usr/local
COPY app.py .
RUN useradd -u 10001 -m app
USER app
EXPOSE 8002
CMD ["sh", "-c", "gunicorn --bind 0.0.0.0:$PORT --workers 2 --threads 2 app:app"]
