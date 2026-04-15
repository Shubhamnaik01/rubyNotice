# Public Notice Board

A full-stack Ruby on Rails application for managing community notices, featuring prioritized pinning and category‑based organization.

---

## Prerequisites

- Ruby 3.2+
- PostgreSQL
- Bundler
- Rails: 8.1.3

---

## Setup

1. **Clone and enter the repository:**

   ```bash
   git clone https://github.com/Shubhamnaik01/rubyNotice
   cd rubyNotice
   ```

2. **Install dependencies:**

   ```bash
   bundle install
   ```

3. **Environment Variables (Optional):**
   The application uses default PostgreSQL settings. If your local setup differs, you can set the following:
   - `DB_USER`
   - `DB_PASSWORD`
   - `DB_PORT`

4. **Database and server setup:**

   ```bash
   ruby bin/rails db:create
   ruby bin/rails db:migrate
   ruby bin/rails db:seed
   ruby bin/rails server
   ```

5. Access the application:
   Once the server is running, open your browser and navigate to:
   http://localhost:3000
   (The root route is configured to lead directly to the Notices dashboard)

6. **Run tests:**

   ```bash
   ruby bin/rails test
   ```

---

## AI Usage Log

- Used Gemini to design the custom ordered scope in the `Notice` model to ensure pinned notices appear first.
- Asked Gemini to troubleshoot and fix `ActiveRecord::RecordInvalid` errors by syncing the test fixtures with model validations.
- Used Gemini to implement Tailwind CSS 4.0 styling for the notice cards and responsive grid layout.
- Collaborated with Gemini to resolve Windows‑specific environment issues regarding `bin/rails` script execution.
- Used Gemini to generate a comprehensive Minitest suite covering character‑limit and category‑inclusion rules.
