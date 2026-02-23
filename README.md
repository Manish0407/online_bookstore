# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version

* System dependencies

* Configuration

* Database creation

* Database initialization

* How to run the test suite

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

* ...



# Assignment: Online Bookstore (Ruby on Rails)

## Objective

Build a production-ready online bookstore web application using Ruby on Rails that supports books, categories, authors, user reviews, tags (no gem), cover photos, authentication-gated reviews, background jobs for notifications, WebSockets for live updates, server-side pagination (no gem), and N+1 query prevention.

---

## Deliverables

- A Rails 7.x application in a public Git repository.
- README with setup steps, environment variables, and run/test commands.
- Database schema and migrations.
- Complete implementation of models, controllers, views, jobs, mailers, middleware, and WebSockets.
- RSpec test suite.
- Seed data sufficient to demonstrate all features.
- Screenshots or short screen capture demonstrating:
  - Pagination on the Books index.
  - Live review updates on the Book show page.
  - Email notification evidence in development (e.g., mail preview/log).

---

## Technology & Constraints

- **Language/Framework**: Ruby 3.2+ / Rails 7.x
- **Database**: MySQL **or** PostgreSQL
- **Authentication**: Devise
- **File Storage**: Active Storage (local in development)
- **Background Jobs**: Active Job (adapter of choice)
- **WebSockets**: Turbo Streams / Action Cable
- **Testing**: RSpec (+ FactoryBot/Shoulda-Matchers permitted)
- **Pagination**: Implement server-side pagination **without** pagination gems
- **Tags**: Implement tags feature **without** any tags/acts-as-taggable gems
- **N+1**: Avoid N+1 queries via eager loading

---

## Data Model

### Tables

- `categories`: `id`, `name`, `created_at`, `updated_at`
- `authors`: `id`, `name`, `created_at`, `updated_at`
- `books`: `id`, `title`, `description`, `price:decimal`, `category_id`, `created_at`, `updated_at`
- `book_authors`: `book_id`, `author_id`, `created_at`, `updated_at` (unique index on `[book_id, author_id]`)
- `reviews`: `id`, `user_id`, `book_id`, `rating:int`, `review:text`, `created_at`, `updated_at`
- `users`: Devise-generated
- `active_storage_*`: Active Storage tables
- `tags`: `id`, `name`, `created_at`, `updated_at` (unique index on `name`)
- `book_tags`: `book_id`, `tag_id`, `created_at`, `updated_at` (unique index on `[book_id, tag_id]`)

### Relationships

- Category **has many** Books
- Book **belongs to** Category
- Book **has many** Reviews
- User **has many** Reviews
- Book **has and belongs to many** Authors through `book_authors`
- Book **has and belongs to many** Tags through `book_tags`
- Book **has one attached** cover photo (Active Storage)

---

## Functional Requirements

### 1) Authentication

- Use Devise for `User`.
- Only authenticated users can submit reviews.

### 2) Middleware Enforcement for Reviews

- Implement a custom Rack middleware that rejects unauthenticated `POST /books/:book_id/reviews` with `401 Unauthorized`.
- Keep a controller-level `before_action :authenticate_user!` for defense-in-depth.

### 3) Books Index

- Display list of books showing:
  - cover photo (or placeholder)
  - title
  - description (truncated)
  - price
  - category name
  - authors (comma-separated)
  - tags (linked)
- Implement **server-side pagination**:
  - Query parameters: `page` (default `1`) and `per_page` (default `12`, max `50`)
  - Show Prev/Next controls and a small window of numeric pages.
- Add optional filters:
  - `category_id`
  - `tag` (filter by tag name)
- Must be **N+1 safe** (see Performance Constraints).

### 4) Book Show

- Show:
  - cover photo
  - title, description, price
  - category, authors, tags
  - average rating (computed from reviews; rounding to 2 decimals)
  - list of reviews
- Show a review form only to authenticated users.
- Reviews must update **live** via WebSockets:
  - Newly created review appears without page reload.
  - Average rating updates live.

### 5) Reviews

- Validations:
  - `rating` required, integer 1..5
  - `review` text required, minimum length 5
- On successful creation:
  - Enqueue a job to notify all authors via email.

### 6) Background Jobs & Email

- Implement an `ActiveJob` that:
  - Loads the review, book, authors, reviewer
  - Sends email notifications to all authors
- Provide HTML email template.

### 7) WebSockets

- Use Turbo Streams for real‑time:
  - Append new reviews
  - Replace average rating

### 8) Cover Photos

- Each Book supports a cover photo using Active Storage.
- Display resized variants.

### 9) Tags (No Gem)

- Implement `Tag` and `BookTag` models.
- Books can have many tags.
- Tags visible on index/show.
- Filter books by tag.

### 10) Array Import

- Implement a service object that loads an array of complex hashes and upserts:
  - Category
  - Authors
  - Tags
  - Book
  - Cover photo
- Should be transactional and idempotent.

---

## Routing

- `root` → Books index
- `devise_for :users`
- Book resources with nested reviews
- Action Cable mounted at `/cable`

---

## Pagination Specification

- Params: `page`, `per_page`
- Use LIMIT/OFFSET
- Provide total pages
- Prev/Next + page number window

---

## Performance Constraints

- Index and Show must eager load category, authors, tags, and cover photo attachment.
- Must avoid N+1 queries.
- Provide RSpec spec verifying query count is bounded.

---

## Validation Rules

- Category: name present, unique
- Author: name present
- Tag: name unique, normalized
- Book: title and price present; price >= 0; belongs to category
- Review: rating 1..5; text min 5 chars

---

## Required Components

### Models

- Category, Author, Book, BookAuthor, Review, User, Tag, BookTag
- Active Storage attachment

### Controllers

- BooksController: index, show
- ReviewsController: create

### Middleware

- Custom middleware rejecting unauthenticated review POSTs

### Jobs & Mailers

- ReviewNotificationJob
- AuthorMailer

### Services

- BookUpsertService

### Views

- ERB templates with partials
- Turbo Stream templates
- Mailer templates

### WebSockets

- Turbo Streams subscriptions

---

## Testing Requirements

- Model specs
- Request specs
- Job specs
- System spec for live updates
- N+1 query spec

---

## Seed Data

- Provide categories, authors, tags, books, reviews, and cover photos

---

## Submission Checklist

- Database works (MySQL or PostgreSQL)
- Middleware works
- Pagination implemented without gems
- Tags implemented without gems
- N+1 prevented
- Turbo Streams live updates
- Background jobs send email
- RSpec suite complete
- README included

---

## Non-Functional Requirements

- Clean code, Rails conventions
- RESTful structure
- No pagination/tag gems
- Fully N+1 safe
