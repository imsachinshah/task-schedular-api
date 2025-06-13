# 🗓️ Task Scheduler Backend (Ruby on Rails)

This is the **backend** of the Task Scheduler application, built with **Ruby on Rails** and **SQLite**. It provides a set of **RESTful APIs** to manage tasks, including support for filtering, sorting, validation, and UUID-based task identifiers.

---

## 🚀 Features

- CRUD operations for tasks
- Filtering by `priority` and `status`
- Sorting by `due_date` or `priority`
- Validation of inputs (title, due date, status, priority)
- JSON-based API responses
- Error handling (404s, validation errors)
- UUID as primary key
- Bonus: Reminder flag support (`reminder: true`)

---

## 🧰 Tech Stack

- **Backend**: Ruby on Rails (API Mode)
- **Database**: SQLite (with ActiveRecord)
- **Primary Key**: UUID (via `securerandom`)
- **Validation**: Rails Model Validations

---

## 🛠️ Setup Instructions

### 1. Clone the repository

```bash
git clone <your-repo-url>
cd task_scheduler_backend
````

### 2. Install dependencies

```bash
bundle install
```

### 3. Setup the database

```bash
rails db:create db:migrate db:seed
```

### 4. Start the Rails server

```bash
rails server
# or shorthand
rails s
```

Server will run at: [http://localhost:3000](http://localhost:3000)

---

## 🔌 API Endpoints

All responses are in **JSON**.

| Method | Endpoint         | Description       |
| ------ | ---------------- | ----------------- |
| GET    | `/api/tasks`     | Get all tasks     |
| GET    | `/api/tasks/:id` | Get a task by ID  |
| POST   | `/api/tasks`     | Create a new task |
| PATCH  | `/api/tasks/:id` | Update a task     |
| DELETE | `/api/tasks/:id` | Delete a task     |

---

## 📥 Request Fields (POST/PATCH)

```json
{
  "task": {
    "title": "Finish Assignment",
    "description": "Backend part using Rails",
    "priority": "High",
    "due_date": "2025-06-15",
    "status": "Pending",
    "reminder": true
  }
}
```

---

## 🔍 Filtering & Sorting

* Filter by priority: `/api/tasks?priority=High`
* Filter by status: `/api/tasks?status=Pending`
* Sort by priority: `/api/tasks?sort=priority` (default is by `due_date`)

---

## ✅ Validations

* `title`: required
* `due_date`: required
* `priority`: must be one of `Low`, `Medium`, `High`
* `status`: must be `Pending` or `Completed`

---

## ❗ Error Handling

All errors are returned as JSON with appropriate HTTP status codes.

### 404 Not Found

```json
{
  "error": "Task not found"
}
```

### 422 Validation Error

```json
{
  "errors": [
    "Title can't be blank",
    "Priority is not included in the list"
  ]
}
```

---

## 🌱 Sample Seed Data

The app seeds 2 sample tasks:

* "Buy groceries" (High priority, reminder set)
* "Read a book" (Low priority)

You can edit these in `db/seeds.rb`.

---

## 📌 Notes

* UUIDs are generated using `SecureRandom.uuid` in the model.
* SQLite doesn’t support UUID natively, so we set `id` manually before creation.

---

## 🧪 Sample Curl Commands

```bash
# Create a task
curl -X POST http://localhost:3000/api/tasks \
  -H "Content-Type: application/json" \
  -d '{"task":{"title":"Test","due_date":"2025-06-12"}}'

# Get all tasks
curl http://localhost:3000/api/tasks

# Filter tasks
curl http://localhost:3000/api/tasks?priority=High

# Update task
curl -X PATCH http://localhost:3000/api/tasks/<id> \
  -H "Content-Type: application/json" \
  -d '{"task":{"status":"Completed"}}'
```

---

## 👨‍💻 Author
- Sachin Shah

Built with ❤️ using Rails.
