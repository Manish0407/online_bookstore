# 📚 Online Bookstore – Ruby on Rails 7

A production-ready Online Bookstore application built with **Ruby on Rails 7**, implementing books, categories, authors, tags (without gems), user reviews, Active Storage cover photos, background jobs, Turbo Streams live updates, custom pagination, middleware enforcement, and N+1 query prevention.

---

## 🚀 Features

✅ Books, Categories, Authors  
✅ Tags system (No tagging gems)  
✅ Cover Photos (Active Storage)  
✅ User Authentication (Devise)  
✅ Reviews with validations  
✅ Custom Rack Middleware for security  
✅ Background Jobs (Active Job)  
✅ Email Notifications  
✅ Live Updates (Turbo Streams / WebSockets)  
✅ Server-Side Pagination (No gems)  
✅ N+1 Query Prevention  
✅ Full RSpec Test Suite  

---

## 🛠 Tech Stack

- **Ruby** 3.2.2
- **Rails** 7.1.6
- **Database** PostgreSQL
- **Authentication** Devise
- **File Storage** Active Storage
- **Background Jobs** Active Job
- **WebSockets** Turbo Streams / Action Cable
- **Testing** RSpec

---

## ⚙️ Setup Instructions

### 1️⃣ Clone Repository

```bash
git clone https://github.com/Manish0407/online_bookstore.git
cd online_bookstore
```

---

### 2️⃣ Install Dependencies

```bash
bundle install
```

---

### 3️⃣ Database Setup

Update `config/database.yml` with your DB credentials.

Then run:

```bash
rails db:create
rails db:migrate
rails db:seed
```

---

### 4️⃣ Active Storage Setup

```bash
rails active_storage:install
rails db:migrate
```

---

### 5️⃣ Start Server

```bash
rails server
```

Visit:

```
http://localhost:3000
```

---

## 🔐 Authentication

User authentication is handled via **Devise**.

Only authenticated users can:

✅ Submit Reviews  
✅ Access protected review endpoints  

---

## 🛡 Middleware Enforcement

A custom Rack middleware blocks unauthenticated review submissions:

```
POST /books/:book_id/reviews → 401 Unauthorized
```

Controller-level authentication is also applied for defense-in-depth.

---

## 📖 Pagination

Custom server-side pagination implemented using:

- `LIMIT / OFFSET`
- Query params:

```
?page=1&per_page=12
```

Controls:

✅ Prev / Next  
✅ Numeric Page Window  

No pagination gems used.

---

## 🏷 Tags System (No Gems)

Tags implemented manually using:

- `Tag` model  
- `BookTag` join table  

Supports:

✅ Many-to-many relation  
✅ Tag filtering  
✅ Unique normalization  

---

## 🖼 Cover Photos

Handled using **Active Storage**:

✅ Variant resizing  
✅ Placeholder fallback  

---

## ⭐ Reviews

Validations:

- Rating → Required (1..5)
- Review → Required (min length 5)

Live updates via **Turbo Streams**:

✅ New reviews appended live  
✅ Average rating updated live  

---

## 📬 Background Jobs & Emails

On successful review creation:

✅ `ReviewNotificationJob` is enqueued  
✅ Authors receive email notifications  

Mailer:

- `AuthorMailer`

---

## ⚡ Live Updates (WebSockets)

Turbo Streams used for:

✅ Real-time review updates  
✅ Real-time rating updates  

No page reload required.

---

## 🚀 Performance Optimizations

✅ Eager Loading (`includes`)  
✅ Active Storage eager loading  
✅ N+1 Query Prevention  

RSpec spec verifies query counts remain bounded.

---

## 🧪 Running Tests

```bash
bundle exec rspec
```

Test Coverage:

✅ Model Specs  
✅ Request Specs  
✅ Job Specs  
✅ System Specs  
✅ N+1 Query Specs  

---

## 🌱 Seed Data

Seeds include:

✅ Categories  
✅ Authors  
✅ Tags  
✅ Books  
✅ Reviews  
✅ Cover Photos  

---

## 📂 Project Structure

Standard Rails MVC architecture:

- Models
- Controllers
- Views (ERB + Turbo Streams)
- Jobs
- Mailers
- Middleware
- Services
- Specs

---

## ✅ Assignment Constraints Compliance

✔ No pagination gems  
✔ No tagging gems  
✔ Middleware implemented  
✔ Turbo Streams live updates  
✔ Background jobs & mailers  
✔ Fully N+1 safe  
✔ Clean Rails conventions  

---

## 👨‍💻 Author

**Manish**
