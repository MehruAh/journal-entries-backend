# Journal Entries Application

A full-stack Journal Entries application built with a **Ruby on Rails backend** and a **Vite React TypeScript frontend**, using **PostgreSQL** as the database. The project includes a CSV import functionality for loading journal entries into the database.

---

## Features
- Import journal entries from a CSV file into the database.
- API endpoints to fetch and aggregate journal entry data.
- Frontend interface for viewing journal entries and selecting a month.
- RESTful API architecture for seamless backend communication.
- PostgreSQL database for data storage.
- Styled with Tailwind CSS for modern UI.
- React Icons for improved visual elements.

---

## Directory Structure
```
.
├── app/controllers                # Rails controllers
│   ├── journal_entries_controller.rb  # Controller handling journal entries API
├── data/orders.csv                # CSV file containing journal entry data
├── lib/tasks/import_csv.rake      # Rake task to import CSV data into the database
├── config/database.yml            # Database configuration for PostgreSQL
├── Gemfile                        # Rails dependencies
```

---

## Setup Instructions

### 1. Prerequisites
- Ruby installed(ruby 3.4.1).
- Rails installed(Rails 8.0.1).
- PostgreSQL installed and running(postgres (PostgreSQL) 16.6).
- Node.js and npm installed (for frontend setup).

### 2. Clone the Repository
```bash
git clone https://github.com/MehruAh/journal-entries-backend.git
cd journal-entries-backend
```

### 3. Setup the Backend (Rails API)
1. Install dependencies:
   ```bash
   bundle install
   ```
2. Set up the database:
   ```bash
   rails db:create db:migrate
   ```
3. Import data from CSV:
   ```bash
   rake import:orders
   ```
4. Start the Rails server:
   ```bash
   rails server
   ```
   - The backend API will be available at `http://localhost:3000`.

### 4. Setup the Frontend (Vite React TypeScript App)
The frontend repository is hosted separately. Clone and set it up using the following steps:

1. Clone the frontend repository:
   ```bash
   git clone https://github.com/MehruAh/journal-entries-frontend.git
   cd journal-entries-frontend
   ```
2. Install dependencies:
   ```bash
   npm install
   ```
3. Start the Vite development server:
   ```bash
   npm run dev
   ```
   - The frontend will be accessible at `http://localhost:5173` (or as configured).

---


## Tech Stack
### Backend
- Ruby on Rails
- PostgreSQL
- Rake for task automation (CSV import)

### Frontend
- Vite + React.js + TypeScript
- Tailwind CSS for styling
- Axios for API calls
- React Icons for enhanced UI

---

## Documentation
- The project follows RESTful API principles for easy integration.
- The CSV import task can be rerun using `rake import:orders`.
- PostgreSQL is used for efficient data handling and retrieval.

---

## Future Enhancements
- Implement user authentication for secure journal management.
- Enhance UI/UX with filters and search functionality.
- Deploy the application using Docker or a cloud service.

---

Feel free to submit issues or feature requests via GitHub!

