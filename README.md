# AWS-SECURE-BASELINE

Secure deployment pipeline in the cloud (AWS) for a Python Application.


## API skeleton

Django 5.2 + Django REST Framework API with a health check and CRUD endpoints for `Item`.

### Setup

```bash
python -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
cp .env.example .env
.venv/bin/python manage.py migrate
.venv/bin/python manage.py runserver
```

Configuration is read from the environment: `DJANGO_SECRET_KEY`, `DJANGO_DEBUG`, `DJANGO_ALLOWED_HOSTS`, and `DJANGO_DB_NAME`. With `DJANGO_DEBUG=0`, `DJANGO_SECRET_KEY` is required.

### Endpoints

- `GET /api/health/`
- `GET`, `POST /api/items/`
- `GET`, `PUT`, `PATCH`, `DELETE /api/items/<id>/`

### Tests

```bash
.venv/bin/python manage.py test
```

---

## Dockerized version

Instead of installing/running locally we can run in dev using Dockerfile and docker compose. We use now a Postgres database as one of the services.

 1- The commands to run only dev:

```bash

docker compose --build -d

```

 2- In the first time, run the migrations

```bash
docker compose exec web python manage.py migrate

```

3 - When needed, you can run the static files collection again (but now it is done in the Dockerfile) so you probably won't need to do it
```bash

docker compose exec web python manage.py collectstatic --noinput
```


Once it is running, you can inspect the running container:

```bash
docker compose -f compose.yaml -f compose.prod.yaml ps
```


And view logs:

```bash
docker compose -f compose.yaml -f compose.prod.yaml logs -f web
```

---