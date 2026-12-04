FROM python:3.13-slim

# Python configuration
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

RUN groupadd --system app && \
    useradd --system --gid app app

RUN mkdir -p /data/staticfiles && chown app:app /data/staticfiles

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY --chown=app:app . .

RUN chown -R app:app /app

RUN python manage.py collectstatic --noinput

USER app

EXPOSE 8000

# Default production command
CMD ["gunicorn", "config.wsgi:application", \
     "--bind", "0.0.0.0:8000", \
     "--workers", "1"]