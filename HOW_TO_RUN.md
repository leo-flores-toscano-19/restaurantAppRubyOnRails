## How to Run the Project

This repository contains a Ruby on Rails API backend (`backend/`) and an Angular SPA frontend (`frontend/`). The typical development workflow runs them in separate terminals with the Angular dev server proxying API calls to Rails.

---

### 1. Prerequisites
- `ruby 3.4.7` (matches `backend/.ruby-version`) and Bundler 2.x  
  Check: `ruby -v` and `bundle -v`
- `node >= 20` (tested with Node 20/22/25) and `npm >= 10`  
  Check: `node -v` and `npm -v`
- Angular CLI `@angular/cli@20.3.9` installed globally  
  Install: `npm install -g @angular/cli@20.3.9`
- SQLite 3 (default database) or another adapter configured in `backend/config/database.yml`

Optional but handy: `direnv`/`asdf` for version management, `foreman` or a terminal multiplexer for running both servers.

---

### 2. Quick Start (Recommended)

The easiest way to run the application is using the provided start/stop scripts:

#### Mac/Linux:
```bash
./start.sh    # Starts both servers and opens the browser
./stop.sh     # Stops both servers
```

#### Windows:
```cmd
start.bat     # Starts both servers and opens the browser
stop.bat      # Stops both servers
```

The start scripts will:
- Start the Rails backend server on port 3010
- Start the Angular frontend server on port 3011
- Automatically open your browser to `http://localhost:3011`
- Store logs in `tmp/rails.log` and `tmp/angular.log`

**Note:** Make sure you've completed the initial setup (section 3) before using these scripts.

---

### 3. Initial Setup
```bash
git clone https://dev.azure.com/MonkeyMediaSoftware/msi/_git/mms-Leo
cd RubyOnRails
```

#### Backend dependencies
```bash
cd backend
bundle install
# one-time database prep (SQLite databases are stored under backend/storage/)
bin/rails db:prepare
```

> Tip: you can replace the previous three commands with `bin/setup --skip-server` if you prefer the bundled setup script.

#### Frontend dependencies
```bash
cd ../frontend
npm install
```

---

### 4. Manual Setup (Alternative to Scripts)

If you prefer to run the servers manually or need more control:

#### Run the Rails API (port 3010)
```bash
cd backend
bin/rails server
```
- Puma is configured in `config/puma.rb` to listen on `http://localhost:3010`.
- Logs stream in the same terminal; stop with `Ctrl+C`.

If you need to reseed or reset the database, use:
```bash
bin/rails db:seed      # if you add seed data later
bin/rails db:reset     # drops & recreates (⚠️ destructive)
```

#### Run the Angular Frontend (port 3011 with API proxy)
Open a second terminal:
```bash
cd frontend
npm start -- --port 3011
```
- The Angular dev server defaults to port 4200; specifying `--port 3011` aligns with the CORS policy in `backend/config/initializers/cors.rb`.
- The development configuration automatically loads `proxy.conf.json`, forwarding any request that starts with `/api` to `http://localhost:3010`.
- Access the UI at `http://localhost:3011`. Stop with `Ctrl+C`.

If you prefer the default Angular port (`4200`), either adjust Rails CORS origins or run:
```bash
npm start            # serves on http://localhost:4200
```

---

### 5. Production-style Build (optional single server flow)
1. Build the Angular app:
   ```bash
   cd frontend
   npm run build
   ```
2. Serve the compiled assets from Rails:
   ```bash
   rm -rf ../backend/public/*
   cp -R dist/frontend/browser/* ../backend/public/
   ```
3. Ensure Rails has a catch-all route for non-API paths (see `backend/config/routes.rb`) and start `bin/rails server`. The app will be available at `http://localhost:3010`.

---

### 6. Tests & Tooling
- Rails specs (RSpec): `cd backend && bundle exec rspec`
- Rails linting & audits (optional gems):
  ```bash
  bundle exec rubocop        # style
  bundle exec brakeman       # basic security scan
  bundle exec bundler-audit  # dependency CVEs
  ```
- Angular unit tests: `cd frontend && npm test`
- Angular build verification: `npm run build`

---

### 7. Troubleshooting
- **Port already in use**: 
  - Use the stop scripts (`./stop.sh` or `stop.bat`) to kill processes on ports 3010 and 3011
  - Or manually: `lsof -ti:3010 | xargs kill -9` (Mac/Linux) or use Task Manager on Windows
  - Or change ports via `PORT=xxxx bin/rails server` / `ng serve --port xxxx`
- **CORS errors**: ensure the Angular origin matches the value in `backend/config/initializers/cors.rb`.
- **Proxy not working**: confirm Angular started with the default development configuration so `proxy.conf.json` is applied; alternatively pass `--proxy-config proxy.conf.json`.
- **Missing gems or packages**: rerun `bundle install` or `rm -rf node_modules && npm install`.

You now have both services running locally with hot reload for the frontend and a REST API provided by Rails. Happy hacking!


