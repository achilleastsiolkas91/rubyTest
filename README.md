# RubyTest Rails API (Users + Articles)

Small Rails API for interview practice.

## Tech

- Ruby (via Docker)
- Rails API-only
- PostgreSQL (via Docker)

## Run locally (Docker)

From the repo root:

```bash
docker compose up --build
```

API will be available at `http://localhost:3000`.

To stop:

```bash
docker compose down
```

If you want a clean database:

```bash
docker compose down -v
docker compose up --build
```

## Endpoints

- `GET /up` (health)
- `GET /users`
- `POST /users`
- `GET /users/:id` (includes user articles)
- `PATCH /users/:id`
- `DELETE /users/:id`
- `GET /articles`
- `GET /articles/:id`
- `PATCH /articles/:id`
- `DELETE /articles/:id`
- `GET /users/:user_id/articles`
- `POST /users/:user_id/articles`

## Quick curl smoke test

Create a user:

```bash
curl -s -X POST "http://localhost:3000/users" \
  -H "Content-Type: application/json" \
  -d '{"user":{"first_name":"Grace","last_name":"Hopper","email":"grace.hopper@example.com"}}'
```

Create an article for that user:

```bash
curl -s -X POST "http://localhost:3000/users/1/articles" \
  -H "Content-Type: application/json" \
  -d '{"article":{"title":"Hello","body":"Interview API"}}'
```

List users / articles:

```bash
curl -s "http://localhost:3000/users"
curl -s "http://localhost:3000/articles"
```

