FROM python:3.14-slim
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
RUN groupadd --system lbwus && useradd --system --gid lbwus lbwus
COPY . .
RUN mkdir -p media staticfiles && chown lbwus:lbwus media staticfiles
USER lbwus
EXPOSE 8000
CMD ["gunicorn", "lbwus.wsgi:application", "--bind", "0.0.0.0:8000", "--worker-class", "gthread", "--threads", "4", "--timeout", "120"]
