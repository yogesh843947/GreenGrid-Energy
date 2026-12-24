FROM python:3.10-slim

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt gunicorn

COPY app/ ./app/

EXPOSE 5000

ENV APP_VERSION=1.0.0

CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app.app:app"]