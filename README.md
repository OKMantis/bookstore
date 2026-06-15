# Bookstore

A Rails 8.1 practice app exploring Active Record associations, N+1 query detection, counter caches, and caching patterns.

## Domain

Three models with a simple hierarchy:

```
Author
  └── has_many :books
        └── has_many :reviews (counter_cache: true)
```

- **Author** — name, bio
- **Book** — title, year, author_id, reviews_count (counter cache)
- **Review** — body, rating, book_id

## Tech Stack

- **Ruby** 3.3.5
- **Rails** 8.1
- **Database** SQLite (development), Solid Cache / Solid Queue / Solid Cable
- **Frontend** Hotwire (Turbo + Stimulus), Importmap, Propshaft
- **N+1 detection** Bullet (development)

## Setup

```bash
bundle install
bin/rails db:create db:migrate db:seed
bin/dev
```

App runs at `http://localhost:3000`.

## Key Concepts Practiced

- `includes` eager loading to avoid N+1 queries (`Author.includes(:books).all`)
- `counter_cache: true` on `Review` to maintain `books.reviews_count` without counting queries
- `dependent: :destroy` cascade on associations
- Russian Doll / fragment caching on reviews

## Tests

```bash
bin/rails test
```

## Routes

| Path | Controller#Action | Description |
|------|-------------------|-------------|
| `GET /` | `authors#index` | List all authors with books |
| `GET /up` | `rails/health#show` | Health check |
