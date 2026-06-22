# Project Board API

A Trello-like Project Management REST API built with Ruby on Rails.

## Features

- JWT Authentication
- Multi-user Project Boards
- Projects
- Boards
- Lists
- Cards
- File Uploads (Active Storage)
- Swagger API Documentation
- Docker Support
- PostgreSQL
- RSpec Testing
- Sentry Error Monitoring
- Rate Limiting (Rack Attack)
- Pagination (Kaminari)
- API Versioning

---

## Tech Stack

- Ruby 3.2.2
- Rails 8
- PostgreSQL
- JWT
- Active Storage
- RSpec
- Swagger (Rswag)
- Docker
- Sentry

---

## System Design

User
└── Projects
    └── Boards
        └── Lists
            └── Cards
                └── Files (Active Storage)

---

## API Versioning

- All public API endpoints are namespaced under `/api/v1/`.
- Backward-compatible changes should remain within the current version.
- Breaking changes require a new major namespace, such as `/api/v2/`.
- Swagger documentation is updated per API version.

---

## Database Schema

### Users

| Field | Type |
|---------|---------|
| id | bigint |
| name | string |
| email | string |
| password_digest | string |

### Projects

| Field | Type |
|---------|---------|
| id | bigint |
| title | string |
| description | text |
| user_id | bigint |

### Boards

| Field | Type |
|---------|---------|
| id | bigint |
| name | string |
| project_id | bigint |

### Lists

| Field | Type |
|---------|---------|
| id | bigint |
| title | string |
| board_id | bigint |

### Cards

| Field | Type |
|---------|---------|
| id | bigint |
| title | string |
| description | text |
| due_date | date |
| list_id | bigint |
| assigned_user_id | bigint |

### File uploads

| Field | Type |
|---------|---------|
| id | bigint |
| blob_id | bigint |
| record_type | string |
| record_id | bigint |

---

# API Endpoints

## Authentication

### Signup

POST /api/v1/signup

Request

```json
{
  "user": {
    "name": "Raj",
    "email": "raj@example.com",
    "password": "password123",
    "password_confirmation": "password123"
  }
}
```

Response

```json
{
  "token": "jwt_token"
}
```

---

### Login

POST /api/v1/login

Request

```json
{
  "email": "raj@example.com",
  "password": "password123"
}
```

Response

```json
{
  "token": "jwt_token"
}
```

---

## Projects

### List Projects

GET /api/v1/projects

### Create Project

POST /api/v1/projects

### Show Project

GET /api/v1/projects/:id

### Update Project

PATCH /api/v1/projects/:id

### Delete Project

DELETE /api/v1/projects/:id

---

## Boards

### List Boards

GET /api/v1/projects/:project_id/boards

Query parameters:

- `page`: page number
- `per_page`: items per page

Example:

GET /api/v1/projects/2/boards?page=1&per_page=10

### Create Board

POST /api/v1/projects/:project_id/boards

---

## Lists

### List Lists

GET /api/v1/boards/:board_id/lists

Query parameters:

- `page`: page number
- `per_page`: items per page

Example:

GET /api/v1/boards/1/lists?page=1&per_page=10

### Create List

POST /api/v1/boards/:board_id/lists

---

## Cards

### List Cards

GET /api/v1/lists/:list_id/cards

Query parameters:

- `page`: page number
- `per_page`: items per page

Example:

GET /api/v1/lists/1/cards?page=1&per_page=10

### Create Card

POST /api/v1/lists/:list_id/cards

### Update Card

PATCH /api/v1/cards/:id

### Delete Card

DELETE /api/v1/cards/:id

---

## Upload Files

POST /api/v1/cards/:id/upload_files

Content-Type:

multipart/form-data

---

# Local Development Setup

## Clone Repository

```bash
git clone <repository-url>
cd project_board_api
```

---

## Install Gems

```bash
bundle install
```

---

## Create Database

```bash
rails db:create
rails db:migrate
```

---

## Start Server

```bash
rails server
```

Application runs at:

```text
http://localhost:3000
```

---

# Docker Setup

Build containers

```bash
docker compose build
```

Start containers

```bash
docker compose up
```

Run migrations

```bash
docker compose exec web rails db:migrate

