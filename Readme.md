# Introduction 
This demonstration highlights a manager-centric application for restaurant operations, developed in collaboration with an AI agent.

This application serves as either a standalone tool or a manager's dashboard, complementing a larger system that handles comprehensive restaurant logistics. Its user interface is specifically designed for backend managers, offering easy access to reports and enabling communication with simulated AI agents for operational issue resolution.

Although this demo utilizes a simulated chat system interacting with three distinct AI agents, it clearly illustrates the intended user interaction.

Built with Ruby on Rails as the backend API, this application leverages Angular for its front-end framework and Tailwind CSS for styling. The architecture supports both development (separate servers) and production (single server) deployment patterns. Rails handles data processing, business logic, and API endpoints, while Angular manages the client-side interactions and user experience. Tailwind CSS ensures a beautiful and consistent design system.

The application follows a modern full-stack architecture where:
- **Development**: Frontend (Angular) and backend (Rails) run as separate servers, enabling faster iteration and hot-reload
- **Production**: Angular is built as static assets and can be served from Rails or deployed separately (e.g., CDN)
- This flexible approach supports both monolithic and microservices-style deployments

Services are being created to extract report data from JSON files produced by the AI, implemented as Rails service objects and Angular services. 

# Author
Leonardo Flores Toscano. May 7, 2025

# How it all started.
This project was initiated as part of the AI Challenge Week hosted by [Valsoft](https://www.valsoftcorp.com/) and backed of by [Monkey Soft Solutions](https://www.monkeysoftsolutions.com/) 

This project is driven by the desire to effectively illustrate the capabilities of modern web technologies to my colleagues within the organization. The choice of Ruby on Rails, Angular, and Tailwind CSS represents a powerful combination of mature, battle-tested frameworks that enable rapid development while maintaining code quality and scalability.

The development process commenced with setting up a Rails API backend and an Angular frontend that can run independently during development. This separation allows for faster development cycles with hot-reload capabilities. For production, the Angular frontend can be built as static assets and served from Rails or deployed separately. During this collaborative development with the AI agent, we integrated Tailwind CSS for a modern, utility-first styling approach that ensures consistent design and rapid UI development.

The application architecture is flexible: during development, Rails and Angular run as separate services (similar to a microservices approach), enabling independent development and testing. For production, the Angular frontend is compiled into static assets that can be served from Rails or deployed to a CDN, while Rails provides RESTful API endpoints. This approach supports both monolithic and microservices deployment patterns, giving you the best of both worlds.

## Screenshots

![Application Screenshot](app_look.png)
![Application Screenshot](calendar_page.png)
![Application Screenshot](critical_issues.png)
![Application Screenshot](store_sales.png)
![Application Screenshot](code_preview.png)

## Videos

I have created 2 videos to showcase the app. Please look for them in root directory

* appintro-may-7-2025.mp4
* codeLook-may-7-2025.mp4

## Pre-Installation

Before you can run this application, you'll need to set up your development environment. Follow these simple steps based on your operating system if you need to. You might already have this on your systems.

### For Mac Users
1. Install Homebrew (package manager):
   - Open Terminal (press Cmd + Space, type "Terminal" and press Enter)
   - Copy and paste this command:
   ```bash
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   ```

2. Install Git:
   - Open Terminal
   - Type: `brew install git`

3. Install Visual Studio Code:
   - Visit [https://code.visualstudio.com/](https://code.visualstudio.com/)
   - Click the Mac download button
   - Open the downloaded file and drag VS Code to your Applications folder

### For Windows Users
1. Install Git:
   - Visit [https://git-scm.com/download/win](https://git-scm.com/download/win)
   - Download and run the installer
   - Use the default settings during installation

2. Install Visual Studio Code:
   - Visit [https://code.visualstudio.com/](https://code.visualstudio.com/)
   - Click the Windows download button
   - Run the installer and follow the prompts

### Downloading the Project
You have three options to download this project:

1. **Using VS Code (Easiest)**:
   - Open VS Code
   - Press `Cmd+Shift+P` (Mac) or `Ctrl+Shift+P` (Windows)
   - Type "Git: Clone" and press Enter
   - Paste this URL: `https://dev.azure.com/MonkeyMediaSoftware/msi/_git/mms-Leo`
   - Choose where to save the project

2. **Using Terminal/Command Prompt**:
   - Open Terminal (Mac) or Command Prompt (Windows)
   - Navigate to where you want to save the project
   - Type: `git clone https://dev.azure.com/MonkeyMediaSoftware/msi/_git/mms-Leo`

3. **Using Git Bash (Windows)**:
   - Open Git Bash
   - Navigate to where you want to save the project
   - Type: `git clone https://dev.azure.com/MonkeyMediaSoftware/msi/_git/mms-Leo`

## Installation

### Prerequisites

Before installing, ensure you have the following installed on your system:

- **Ruby** (version 3.4.7 or higher) - [Install Ruby](https://www.ruby-lang.org/en/documentation/installation/)
  - If installed via Homebrew, add to PATH: `export PATH="/opt/homebrew/opt/ruby/bin:/opt/homebrew/lib/ruby/gems/3.4.0/bin:$PATH"`
- **Ruby on Rails** (version 8.1.1 or higher) - Install via: `gem install rails`
- **Node.js** (version 18 or higher, tested with 25.1.0) - [Install Node.js](https://nodejs.org/)
- **Angular CLI** (version 20.3.9) - Install via: `npm install -g @angular/cli`
- **Tailwind CSS** (version 4.1.17) - Installed as dev dependency
- **npm** (comes with Node.js) or **yarn** - [Install Yarn](https://yarnpkg.com/getting-started/install)
- **PostgreSQL** or **SQLite** (for database) - [Install PostgreSQL](https://www.postgresql.org/download/) or SQLite comes with most systems

### Setup Instructions (Recommended: Separate Servers)

This is the recommended setup for development, providing hot-reload and faster iteration.

1. **Clone this repository**:
   ```bash
   git clone https://dev.azure.com/MonkeyMediaSoftware/msi/_git/mms-Leo
   cd mms-Leo
   ```

2. **Backend Setup (Rails API)**:
   
   Navigate to the Rails backend directory:
   ```bash
   cd backend  # or wherever your Rails app is located
   ```
   
   Install Ruby dependencies:
   ```bash
   bundle install
   ```
   
   Set up the database:
   ```bash
   rails db:create
   rails db:migrate
   rails db:seed  # Optional: if you have seed data
   ```
   
   **Configure CORS** (if not already configured):
   
   Make sure CORS is enabled in Rails to allow the Angular frontend to make API requests. In `config/initializers/cors.rb` or `config/application.rb`, ensure CORS is configured:
   ```ruby
   # config/initializers/cors.rb
   Rails.application.config.middleware.insert_before 0, Rack::Cors do
     allow do
       origins 'http://localhost:3011'  # Angular dev server
       resource '*',
         headers: :any,
         methods: [:get, :post, :put, :patch, :delete, :options, :head]
     end
   end
   ```
   
   Start the Rails API server:
   ```bash
   rails server
   # or
   rails s
   ```
   
   The API will be available at `http://localhost:3010`

3. **Frontend Setup (Angular)**:
   
   Open a new terminal and navigate to the Angular frontend directory:
   ```bash
   cd frontend  # or wherever your Angular app is located
   ```
   
   Install Node dependencies:
   ```bash
   npm install
   # or
   yarn install
   ```
   
   **Configure API Proxy** (if not already configured):
   
   Create or update `proxy.conf.json` in the Angular project root:
   ```json
   {
     "/api": {
       "target": "http://localhost:3010",
       "secure": false,
       "changeOrigin": true
     }
   }
   ```
   
   Update `angular.json` to use the proxy:
   ```json
   "serve": {
     "options": {
       "proxyConfig": "proxy.conf.json"
     }
   }
   ```
   
   Start the Angular development server:
   ```bash
   ng serve
   # or
   npm start
   ```
   
   The frontend will be available at `http://localhost:3011` and will automatically proxy API requests to the Rails backend.

**You're all set!** The application is now running with:
- Frontend: `http://localhost:3011` (Angular)
- Backend API: `http://localhost:3010` (Rails)

### Alternative Setup: Single Server (Option 1)

If you prefer to run everything from a single Rails server (useful for production-like testing):

1. **Build the Angular frontend**:
   ```bash
   cd frontend
   ng build --configuration production
   # or
   npm run build
   ```

2. **Copy Angular build to Rails public directory**:
   ```bash
   # From the frontend directory
   cp -r dist/* ../public/
   # or on Windows
   xcopy /E /I dist\* ..\public\
   ```

3. **Configure Rails to serve Angular**:
   
   In `config/routes.rb`, add a catch-all route at the end:
   ```ruby
   # Serve Angular app for all non-API routes
   get '*path', to: 'application#index', constraints: ->(request) do
     !request.path.start_with?('/api')
   end
   ```
   
   Create an `index` action in your `ApplicationController`:
   ```ruby
   def index
     render file: Rails.root.join('public', 'index.html'), layout: false
   end
   ```

4. **Start the Rails server**:
   ```bash
   rails s
   ```
   
   Access at `http://localhost:3010` - Rails serves both frontend and API.

**Note:** This approach requires rebuilding and copying the frontend after every change, so it's slower for development but useful for production testing.

### Understanding the Approaches

**What are "Static Assets"?**
When Angular builds your application, it compiles your TypeScript, templates, and styles into plain HTML, CSS, and JavaScript files. These are called "static assets" because they're just files that can be served directly without any server-side processing. They're the same files you'd deploy to a CDN or static hosting service.

**Single Server vs. Separate Servers:**

**Separate Servers (Option 2) - Better for Development:**
- ✅ **Hot Reload**: Changes to Angular code instantly refresh in the browser
- ✅ **Faster Iteration**: No need to rebuild and copy files after every change
- ✅ **Independent Development**: Frontend and backend teams can work separately
- ✅ **Better Debugging**: Easier to debug frontend and backend separately
- ✅ **Microservices-Ready**: This architecture aligns with microservices patterns where services are independently deployable
- ⚠️ Requires CORS configuration in Rails
- ⚠️ Need to manage two servers

**Single Server (Option 1) - Better for Production:**
- ✅ **Simpler Deployment**: One server to deploy and manage
- ✅ **No CORS Issues**: Everything served from same origin
- ✅ **Better Performance**: No network overhead between frontend and backend
- ✅ **Easier Scaling**: Single point of scaling
- ❌ **Slower Development**: Must rebuild and copy frontend after every change
- ❌ **No Hot Reload**: Changes require manual rebuild

**Microservices Architecture:**
Running frontend and backend separately is similar to a microservices approach where:
- Each service (frontend, backend) can be developed, tested, and deployed independently
- Services communicate via well-defined APIs
- This separation allows for better scalability and team autonomy
- In a true microservices setup, you might have multiple backend services, each serving different purposes

**Recommendation:**
- **Development**: Use **Option 2 (Separate Servers)** for faster development and better developer experience
- **Production**: Use **Option 1 (Single Server)** for simpler deployment and better performance
- **Microservices**: If you're building a microservices architecture, separate servers is the natural choice, and you may want to deploy the frontend to a CDN or static hosting service

## Post-Installation & Troubleshooting

### Managing the Servers

**Rails API Server:**
- To stop: Press `Ctrl+C` in the terminal running Rails
- To restart: Stop the server and run `rails s` again
- Running on: `http://localhost:3010`

**Angular Development Server:**
- To stop: Press `Ctrl+C` in the terminal running Angular
- To restart: Stop the server and run `ng serve` again
- Running on: `http://localhost:3011`
- Hot reload: Changes automatically refresh in the browser

### Common Tasks

**Rails:**
- Run database migrations: `rails db:migrate`
- Open Rails console: `rails console` or `rails c`
- Check routes: `rails routes`
- Run tests: `rails test` or `rspec` (if using RSpec)

**Angular (for development):**
- Build for production: `ng build --configuration production` or `ng build --prod`
- Build for development: `ng build`
- Run tests: `ng test`
- Generate a new component: `ng generate component component-name`
- Lint code: `ng lint`
- After building, remember to copy `dist/*` to Rails `public/` directory

**Updating Frontend:**
With separate servers (recommended setup), changes to Angular code automatically reload in the browser thanks to hot-reload. No rebuild needed during development!

**For Production Build:**
If you need to build the frontend for production (e.g., for single-server deployment):
1. Build the Angular app: `cd frontend && ng build --configuration production`
2. Copy to Rails public (if using single server): `cp -r dist/* ../public/`

### Troubleshooting Tips

If you encounter any issues:

1. **Rails Server Won't Start**
   - Check if port 3010 is already in use: `lsof -ti:3010` (Mac/Linux) or check Task Manager (Windows)
   - Kill the process if needed: `kill -9 $(lsof -ti:3010)` (Mac/Linux)
   - Make sure the database is running and accessible
   - Check `config/database.yml` for correct database credentials
   - Try running `bundle install` again to ensure all gems are installed

2. **Angular Server Won't Start**
   - Check if port 3011 is already in use
   - Make sure Node.js and npm are properly installed: `node --version` and `npm --version`
   - Delete `node_modules` and `package-lock.json`, then run `npm install` again
   - Check for TypeScript errors: `ng build`

3. **API Connection Issues**
   - Verify Rails server is running on the expected port (default: 3010)
   - Check Angular proxy configuration (`proxy.conf.json`) points to correct Rails URL
   - Check CORS settings in Rails `config/application.rb` or `config/initializers/cors.rb`
   - Verify API endpoints are correct in Angular services

4. **Database Issues**
   - Ensure database server is running (PostgreSQL/SQLite)
   - Run `rails db:reset` to drop, create, and migrate the database (⚠️ This will delete all data)
   - Check database credentials in `config/database.yml`

5. **Tailwind CSS Not Working**
   - Ensure Tailwind is properly configured in `tailwind.config.js`
   - Check that Tailwind directives are in your main CSS file: `@tailwind base;`, `@tailwind components;`, `@tailwind utilities;`
   - Rebuild the Angular app: `ng serve` or `ng build`

If problems persist, try these steps in order:

1. **For Rails:**
   ```bash
   bundle install
   rails db:reset  # ⚠️ Warning: This deletes all data
   rails s
   ```

2. **For Angular:**
   ```bash
   rm -rf node_modules package-lock.json
   npm install
   ng serve
   ```

3. Check logs for both servers for specific error messages
4. Ensure all prerequisites are installed and up to date

## References for Ruby on Rails

Ruby on Rails is a full-stack web application framework written in Ruby. It follows the MVC (Model-View-Controller) architectural pattern and emphasizes convention over configuration, making it highly productive for web development.

* [Ruby on Rails Official Website](https://rubyonrails.org/)
* [Rails Guides - Comprehensive Documentation](https://guides.rubyonrails.org/)
* [Rails API Documentation](https://api.rubyonrails.org/)
* [Rails Tutorial - Learn Rails](https://www.railstutorial.org/)
* [Rails Best Practices](https://rails-bestpractices.com/)

Key Rails Features:
* Convention over configuration
* RESTful routing and APIs
* Active Record ORM for database interactions
* Built-in security features
* Extensive gem ecosystem
* Strong community support

## References for Angular

Angular is a platform and framework for building single-page client applications using HTML and TypeScript. Angular is written in TypeScript and implements core and optional functionality as a set of TypeScript libraries that you import into your apps.

* [Angular Official Website](https://angular.io/)
* [Angular Documentation](https://angular.io/docs)
* [Angular CLI](https://angular.io/cli)
* [Angular Tutorial](https://angular.io/tutorial)
* [Angular Style Guide](https://angular.io/guide/styleguide)

Key Angular Features:
* Component-based architecture
* TypeScript for type safety
* Dependency injection
* RxJS for reactive programming
* Built-in routing
* Forms handling
* HTTP client for API communication

## References for Tailwind CSS

Tailwind CSS is a utility-first CSS framework that provides low-level utility classes to build custom designs without leaving your HTML.

* [Tailwind CSS Official Website](https://tailwindcss.com/)
* [Tailwind CSS Documentation](https://tailwindcss.com/docs)
* [Tailwind UI Components](https://tailwindui.com/)
* [Tailwind Play - Try it online](https://play.tailwindcss.com/)

Key Tailwind Features:
* Utility-first approach
* Responsive design utilities
* Customizable design system
* JIT (Just-In-Time) compilation
* Dark mode support
* Extensive plugin ecosystem

### THE DAILY BREAD
 > "I am the way, and the truth, and the life; no one comes to the Father, but by me (JESUS)" Jn 14:1-12

## Thanks for Open Source

This project is built with amazing open-source technologies:

* **Ruby on Rails** - A powerful web framework that makes development productive and enjoyable
* **Angular** - A comprehensive platform for building modern web applications
* **Tailwind CSS** - A utility-first CSS framework for rapid UI development

We're grateful to the open-source community for these incredible tools and frameworks that make projects like this possible.


