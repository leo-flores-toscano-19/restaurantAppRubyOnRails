# Restaurant Manager Dashboard - Implementation Plan

## Project Overview

This document outlines the implementation plan for recreating the restaurant manager dashboard application using **Ruby on Rails, Angular, and Tailwind CSS** (starting with JSON files, easily switchable to PostgreSQL or MongoDB).

### Technology Stack Versions

- **Ruby**: 3.4.7
- **Ruby on Rails**: 8.1.1
- **RSpec**: 3.13.6 (rspec-rails 8.0.2)
- **FactoryBot**: 6.5.6
- **SimpleCov**: 0.22.0
- **Angular**: 20.3.0
- **Angular CLI**: 20.3.9
- **Tailwind CSS**: 4.1.17
- **PostCSS**: 8.5.6
- **Autoprefixer**: 10.4.21
- **Node.js**: 25.1.0 (npm 11.6.2)

---

## Architecture Overview

### Technology Stack Mapping

| Original (Boxlang/ColdBox) | New Stack (Rails/Angular) |
|---------------------------|---------------------------|
| **Handlers** (Controllers) | Rails Controllers (API) |
| **Services** (Business Logic) | Ruby Service Classes |
| **Views** (Templates) | Angular Components |
| **Layouts** | Angular Layout Components |
| **Data Files** (JSON) | JSON files → Future PostgreSQL/MongoDB |
| **Dependency Injection** | Rails autoloading + Angular DI |
| **CSS Framework** | Tailwind CSS (Build-time) |

### Architecture Pattern: Service-Oriented Architecture (SOA)

The Rails/Angular stack uses a **Service-Oriented Architecture** that maintains clean separation of concerns:

```
┌─────────────────────────────────────────────────┐
│           Frontend (Angular + Tailwind)          │
│  ┌───────────────────────────────────────────┐  │
│  │  Components (UI + State Management)      │  │
│  │  Services (HTTP Client)                   │  │
│  └───────────────────────────────────────────┘  │
└───────────────────┬─────────────────────────────┘
                    │ HTTP/REST API
┌───────────────────▼─────────────────────────────┐
│         Backend (Rails API)                      │
│  ┌───────────────────────────────────────────┐  │
│  │  Controllers (Request Handling)            │  │
│  │  └─ Services (Business Logic)             │  │
│  │      └─ DAOs (Data Access Layer)         │  │
│  └───────────────────────────────────────────┘  │
└─────────────────────────────────────────────────┘
```

---

## Directory Structure

**Principle: One file = One responsibility. Keep files clean, focused, and small.**

### Rails Conventions Note

This structure follows Rails conventions with some additions:
- **Standard Rails directories**: `app/controllers/`, `app/models/`, `config/`, `db/`, `lib/`
- **Common Rails pattern**: `app/services/` (not standard but widely used in Rails apps)
- **Custom directory**: `app/repositories/` (Repository pattern, similar to DAO pattern)
  - Alternative: You can use `app/daos/` if you prefer the DAO terminology
  - Both patterns serve the same purpose: abstracting data access
- **Data files**: Placed in `lib/data/` (standard Rails location for app data)
  - Alternative locations: `db/data/` or root `data/` directory

```
restaurantAppRailsAngular/
├── backend/                           # Rails API server
│   ├── app/
│   │   ├── controllers/               # Standard Rails directory
│   │   │   └── api/                    # API namespace
│   │   │       ├── sales_controller.rb
│   │   │       ├── deliveries_controller.rb
│   │   │       ├── critical_issues_controller.rb
│   │   │       └── ... (one controller per feature)
│   │   ├── models/                     # Standard Rails directory (for future DB)
│   │   │   └── application_record.rb   # Base model class
│   │   ├── services/                  # Business logic layer (common Rails pattern)
│   │   │   ├── sales_service.rb       # Sales business logic
│   │   │   ├── delivery_service.rb    # Delivery business logic
│   │   │   ├── critical_issues_service.rb
│   │   │   ├── pos_service.rb
│   │   │   ├── promotion_service.rb
│   │   │   ├── performance_service.rb
│   │   │   ├── response_time_service.rb
│   │   │   ├── weekly_events_service.rb
│   │   │   ├── application_issue_service.rb
│   │   │   ├── ticket_status_service.rb
│   │   │   ├── feedback_service.rb
│   │   │   └── configuration_service.rb
│   │   ├── repositories/              # Data Access Objects (Repository/DAO pattern)
│   │   │   │                           # Note: Rails doesn't have standard DAO pattern,
│   │   │   │                           # but repositories are a common alternative
│   │   │   ├── interfaces/             # Abstract base classes (interfaces)
│   │   │   │   ├── sales_repository.rb
│   │   │   │   ├── delivery_repository.rb
│   │   │   │   └── ... (one interface per feature)
│   │   │   ├── json/                  # JSON implementations (current)
│   │   │   │   ├── sales_repository_json.rb
│   │   │   │   ├── delivery_repository_json.rb
│   │   │   │   └── ... (one repository per feature)
│   │   │   ├── postgresql/            # PostgreSQL implementations (future)
│   │   │   │   ├── sales_repository_postgresql.rb
│   │   │   │   └── ... (one repository per feature)
│   │   │   └── mongodb/               # MongoDB implementations (future)
│   │   │       ├── sales_repository_mongodb.rb
│   │   │       └── ... (one repository per feature)
│   │   └── serializers/               # JSON serializers (optional, for active_model_serializers)
│   │       └── ... (if using serializers gem)
│   ├── lib/                            # Standard Rails directory for custom libraries
│   │   └── data/                       # JSON data files (alternative: db/data/ or root data/)
│   │       ├── salesByStore.json
│   │       ├── storeDeliveries.json
│   │       ├── criticalIssues.json
│   │       ├── posIssues.json
│   │       ├── promotions.json
│   │       ├── performanceByStore.json
│   │       ├── responseTimes.json
│   │       ├── weeklyEvents.json
│   │       ├── applicationIssues.json
│   │       ├── ticketStatus.json
│   │       ├── feedback.json
│   │       ├── positiveFeedback.json
│   │       └── configuration.json
│   ├── config/                         # Standard Rails directory
│   │   ├── routes.rb                   # URL routing
│   │   ├── application.rb              # Application configuration
│   │   ├── database.yml                # Database configuration
│   │   └── initializers/
│   │       └── cors.rb                 # CORS configuration
│   ├── db/                             # Standard Rails directory
│   │   ├── migrate/                    # Database migrations
│   │   └── schema.rb                   # Database schema
│   ├── spec/                           # RSpec test directory
│   │   ├── spec_helper.rb              # RSpec configuration
│   │   ├── rails_helper.rb             # Rails-specific RSpec config
│   │   ├── support/                    # Test helpers and shared examples
│   │   │   ├── request_helpers.rb
│   │   │   └── factory_helpers.rb
│   │   ├── factories/                  # FactoryBot factories
│   │   ├── fixtures/                   # Test data files
│   │   ├── repositories/                # Repository unit tests
│   │   │   └── json/
│   │   │       ├── sales_repository_json_spec.rb
│   │   │       └── ...
│   │   ├── services/                   # Service unit tests
│   │   │   ├── sales_service_spec.rb
│   │   │   └── ...
│   │   ├── requests/                   # Controller/request specs (MVC tests)
│   │   │   └── api/
│   │   │       ├── sales_spec.rb
│   │   │       └── ...
│   │   └── integration/                # Integration tests
│   ├── Gemfile                         # Ruby dependencies (standard Rails)
│   ├── Gemfile.lock                    # Locked dependencies
│   ├── config.ru                       # Rack configuration
│   └── Rakefile                        # Rake tasks
│
├── frontend/                           # Angular application
│   ├── angular.json                   # Angular configuration
│   ├── package.json
│   ├── tailwind.config.js             # Tailwind CSS configuration
│   ├── tsconfig.json                   # TypeScript configuration
│   ├── proxy.conf.json                 # API proxy configuration
│   └── src/
│       ├── main.ts                     # Angular app entry point
│       ├── app/
│       │   ├── app.component.ts        # Main SPA container
│       │   ├── app.component.html
│       │   ├── app.component.css
│       │   ├── components/            # Angular components
│       │   │   ├── dashboard/
│       │   │   │   ├── dashboard.component.ts
│       │   │   │   └── dashboard.component.html
│       │   │   ├── left-panel/
│       │   │   │   ├── left-panel.component.ts
│       │   │   │   └── left-panel.component.html
│       │   │   ├── right-panel/
│       │   │   │   ├── right-panel.component.ts
│       │   │   │   └── right-panel.component.html
│       │   │   ├── views/             # View components
│       │   │   │   ├── sales-view/
│       │   │   │   │   ├── sales-view.component.ts
│       │   │   │   │   └── sales-view.component.html
│       │   │   │   ├── deliveries-view/
│       │   │   │   │   └── ...
│       │   │   │   ├── critical-issues-view/
│       │   │   │   │   └── ...
│       │   │   │   └── ... (one component per view)
│       │   │   └── chat-view/
│       │   │       ├── chat-view.component.ts
│       │   │       └── chat-view.component.html
│       │   ├── services/              # Frontend API services
│       │   │   ├── sales.service.ts
│       │   │   ├── delivery.service.ts
│       │   │   ├── critical-issues.service.ts
│       │   │   └── ... (one service per feature)
│       │   ├── models/                # TypeScript interfaces/models
│       │   │   ├── store.interface.ts
│       │   │   ├── delivery.interface.ts
│       │   │   └── ...
│       │   └── app-routing.module.ts  # Angular routing
│       └── assets/                    # Static assets
│
├── IMPLEMENTATION_PLAN.md
├── ARCHITECTURE_EXPLANATION.md
└── README.md
```

---

## Code Organization Principles

### Clean Code Philosophy

**Core Principle: One file = One responsibility. Keep files small, focused, and readable.**

### File Organization Rules

1. **Separate Concerns**
   - **Components**: Only template and minimal logic
   - **Services**: Business logic only
   - **DAOs**: Data access only
   - **Interfaces**: TypeScript/Ruby type definitions in dedicated files
   - **Styles**: Tailwind CSS classes (no inline styles)

2. **Component Structure**
   ```typescript
   // ✅ GOOD: Clean component
   // components/views/sales-view/sales-view.component.ts (~50 lines)
   @Component({
     selector: 'app-sales-view',
     templateUrl: './sales-view.component.html'
   })
   export class SalesViewComponent implements OnInit {
     stores: Store[] = [];
     
     constructor(private salesService: SalesService) {}
     
     ngOnInit(): void {
       this.loadSales();
     }
     
     loadSales(): void {
       this.salesService.getStoreSales().subscribe({
         next: (data) => this.stores = data.stores
       });
     }
   }
   ```

3. **Service Structure**
   ```ruby
   # ✅ GOOD: Clean service
   # app/services/sales_service.rb (business logic only)
   class SalesService
     def initialize(dao = nil)
       @dao = dao || SalesDaoJson.new
     end
     
     def get_all_store_sales
       @dao.get_all
     end
     
     def get_sorted_store_sales(sort_by, sort_direction)
       data = @dao.get_all
       # Business logic: sorting
       sorted_data
     end
   end
   ```

4. **File Naming Conventions**
   - **Ruby**: `snake_case.rb` (e.g., `sales_service.rb`)
   - **Angular Components**: `kebab-case.component.ts` (e.g., `sales-view.component.ts`)
   - **Services**: `feature_service.rb` (e.g., `sales_service.rb`)
   - **Repositories**: `feature_repository_source.rb` (e.g., `sales_repository_json.rb`)
     - Note: Can also use `feature_dao_source.rb` if you prefer DAO terminology

---

## Service and Repository Pattern - Easy Data Source Switching

### Design Goal: 2-3 Line Code Change to Switch from JSON to Database

**Critical Requirement:** The architecture must allow switching from JSON files to PostgreSQL or MongoDB with minimal code changes - ideally just 2-3 lines.

### Understanding Service vs Repository Pattern

**Note on Terminology:** This document uses "Repository" pattern (common in Rails), which is equivalent to "DAO" (Data Access Object) pattern. Both terms refer to the same concept: abstracting data access.

**Service Layer (Business Logic):**
- Contains business rules and data transformation
- **NEVER directly accesses files or database**
- Uses Repository interface for all data operations
- Example: `SalesService.get_sorted_store_sales(sort_by, sort_direction)`

**Repository Layer (Data Access) - The Abstraction:**
- **Abstracts data source completely**
- Defines interface that Services depend on
- Implementation can be JSON files, PostgreSQL, MongoDB, etc.
- Provides methods like `get_all()`, `get_by_id()`, `save()`, `delete()`
- **This is the key to easy switching!**

### Implementation Strategy: Interface-Based Repository

**Step 1: Define the Repository Interface (Contract)**
```ruby
# app/repositories/interfaces/sales_repository.rb - The contract that both implementations follow
module SalesRepository
  def get_all
    raise NotImplementedError, 'Subclass must implement get_all'
  end
  
  def get_by_id(store_id)
    raise NotImplementedError, 'Subclass must implement get_by_id'
  end
end
```

**Step 2: JSON File Implementation**
```ruby
# app/repositories/json/sales_repository_json.rb - JSON file implementation
require_relative '../interfaces/sales_repository'
require 'json'

class SalesRepositoryJson
  include SalesRepository
  
  def initialize
    @data_path = Rails.root.join('lib', 'data', 'salesByStore.json')
  end
  
  def get_all
    file = File.read(@data_path)
    JSON.parse(file)
  end
  
  def get_by_id(store_id)
    data = get_all
    data['stores'].find { |s| s['id'] == store_id }
  end
end
```

**Step 3: PostgreSQL Implementation (Future)**
```ruby
# app/repositories/postgresql/sales_repository_postgresql.rb - PostgreSQL implementation
require_relative '../interfaces/sales_repository'

class SalesRepositoryPostgresql
  include SalesRepository
  
  def get_all
    # Query from PostgreSQL using ActiveRecord or raw SQL
    stores = Store.all
    { 'stores' => stores.map(&:to_hash) }
  end
  
  def get_by_id(store_id)
    store = Store.find(store_id)
    store.to_hash
  end
end
```

**Step 4: MongoDB Implementation (Future)**
```ruby
# app/repositories/mongodb/sales_repository_mongodb.rb - MongoDB implementation
require_relative '../interfaces/sales_repository'
require 'mongo'

class SalesRepositoryMongodb
  include SalesRepository
  
  def initialize(client = nil)
    @client = client || Mongo::Client.new(['127.0.0.1:27017'], database: 'restaurant_db')
    @collection = @client[:stores]
  end
  
  def get_all
    stores = @collection.find.to_a
    { 'stores' => stores }
  end
  
  def get_by_id(store_id)
    @collection.find(_id: store_id).first
  end
end
```

**Step 5: Service Uses Repository Interface (No Direct File/Database Access)**
```ruby
# app/services/sales_service.rb - Uses interface, not implementation
class SalesService
  # Accept Repository via constructor (Dependency Injection)
  def initialize(repository = nil)
    @repository = repository || SalesRepositoryJson.new  # Default to JSON
  end
  
  def get_all_store_sales
    # Service doesn't know if it's JSON or PostgreSQL or MongoDB!
    @repository.get_all
  end
  
  def get_sorted_store_sales(sort_by, sort_direction)
    data = @repository.get_all
    # Business logic: sorting (same regardless of data source)
    stores = data['stores']
    reverse = sort_direction == 'desc'
    
    if ['currentSales', 'previousYearSales', 'percentageChange'].include?(sort_by)
      stores.sort_by! { |s| s[sort_by] }
      stores.reverse! if reverse
    else
      stores.sort_by! { |s| s[sort_by].downcase }
      stores.reverse! if reverse
    end
    
    data
  end
end
```

**Step 6: Wire Up in Controllers (THIS IS WHERE YOU SWITCH!)**
```ruby
# app/controllers/api/sales_controller.rb - Change implementation here (2-3 lines!)
class Api::SalesController < ApplicationController
  before_action :set_sales_service
  
  def index
    data = @sales_service.get_all_store_sales
    render json: data
  end
  
  private
  
  def set_sales_service
    # ========== JSON FILE VERSION (Current) ==========
    repository = SalesRepositoryJson.new
    @sales_service = SalesService.new(repository)
    
    # ========== POSTGRESQL VERSION (Future - just swap the 2 lines above) ==========
    # repository = SalesRepositoryPostgresql.new
    # @sales_service = SalesService.new(repository)
    
    # ========== MONGODB VERSION (Future - just swap the 2 lines above) ==========
    # repository = SalesRepositoryMongodb.new
    # @sales_service = SalesService.new(repository)
  end
end
```

### The Magic: Switching in 2-3 Lines!

**Current (JSON Files):**
```ruby
# app/controllers/api/sales_controller.rb - Lines in set_sales_service
repository = SalesRepositoryJson.new
@sales_service = SalesService.new(repository)
```

**Future (PostgreSQL):**
```ruby
# app/controllers/api/sales_controller.rb - Lines in set_sales_service (just change these!)
repository = SalesRepositoryPostgresql.new
@sales_service = SalesService.new(repository)
```

**Future (MongoDB):**
```ruby
# app/controllers/api/sales_controller.rb - Lines in set_sales_service (just change these!)
repository = SalesRepositoryMongodb.new
@sales_service = SalesService.new(repository)
```

**That's it!** The Service layer doesn't change at all because it depends on the interface, not the implementation.

---

## Implementation Phases

### Phase 1: Project Setup ✅

**Goal:** Set up Rails API backend and Angular frontend projects

#### Task 1.1: Set up Rails Backend
- [ ] Create Rails API project: `rails new backend --api`
- [ ] Configure `Gemfile`:
  - [ ] Add `rack-cors` for CORS support
  - [ ] Add `active_model_serializers` (optional, for JSON formatting)
  - [ ] Add RSpec gems (for testing):
    - [ ] `rspec-rails` (in `:development, :test` group)
    - [ ] `factory_bot_rails` (in `:development, :test` group)
    - [ ] `shoulda-matchers` (in `:development, :test` group)
    - [ ] `simplecov` (in `:test` group)
    - [ ] `database_cleaner-active_record` (in `:test` group)
- [ ] Run `bundle install`
- [ ] Run `rails generate rspec:install` to set up RSpec
- [ ] Configure `config/application.rb`:
  - [ ] Enable CORS middleware
- [ ] Create `config/initializers/cors.rb`:
  - [ ] Configure CORS to allow Angular frontend origin
- [ ] Create `app/services/` directory
- [ ] Create `app/repositories/` directory structure
- [ ] Create `spec/` directory structure (if not created by RSpec)
- [ ] Test Rails server runs: `rails s`
- [ ] Test RSpec runs: `bundle exec rspec`

#### Task 1.2: Set up Angular Frontend
- [ ] Create Angular project: `ng new frontend`
- [ ] Install dependencies
- [ ] Configure `proxy.conf.json` for API proxy
- [ ] Update `angular.json` to use proxy config
- [ ] Set up Tailwind CSS:
  - [ ] Install Tailwind CSS, PostCSS, Autoprefixer
  - [ ] Create `tailwind.config.js`
  - [ ] Create `postcss.config.js`
  - [ ] Add Tailwind directives to main CSS file
- [ ] Test frontend runs: `ng serve`

#### Task 1.3: Copy JSON Data Files
- [ ] Copy all JSON files from original project to `backend/data/`
- [ ] Verify JSON files are valid
- [ ] Document data structure for each file

---

### Phase 2: Data Layer (DAO Pattern) ✅

**Goal:** Create DAO interfaces and JSON implementations

#### Task 2.1: Create DAO Interfaces
- [ ] Create `app/daos/interfaces/` directory
- [ ] Define interface modules for each feature:
  - [ ] `sales_dao.rb`
  - [ ] `delivery_dao.rb`
  - [ ] `critical_issues_dao.rb`
  - [ ] `pos_issues_dao.rb`
  - [ ] `promotion_dao.rb`
  - [ ] `performance_dao.rb`
  - [ ] `response_time_dao.rb`
  - [ ] `weekly_events_dao.rb`
  - [ ] `application_issue_dao.rb`
  - [ ] `ticket_status_dao.rb`
  - [ ] `feedback_dao.rb`
  - [ ] `configuration_dao.rb`

#### Task 2.2: Create JSON DAO Implementations
- [ ] Create `app/daos/json/` directory
- [ ] Implement JSON DAOs for each feature:
  - [ ] `sales_dao_json.rb`
  - [ ] `delivery_dao_json.rb`
  - [ ] `critical_issues_dao_json.rb`
  - [ ] `pos_issues_dao_json.rb`
  - [ ] `promotion_dao_json.rb`
  - [ ] `performance_dao_json.rb`
  - [ ] `response_time_dao_json.rb`
  - [ ] `weekly_events_dao_json.rb`
  - [ ] `application_issue_dao_json.rb`
  - [ ] `ticket_status_dao_json.rb`
  - [ ] `feedback_dao_json.rb`
  - [ ] `configuration_dao_json.rb`
- [ ] Test each DAO reads JSON files correctly

---

### Phase 3: Service Layer ✅

**Goal:** Create service classes with business logic

#### Task 3.1: Create Service Classes
- [ ] Create `app/services/` directory
- [ ] Implement services for each feature:
  - [ ] `sales_service.rb` - `get_all_store_sales()`, `get_sorted_store_sales()`
  - [ ] `delivery_service.rb` - `get_all_deliveries()`, `get_sorted_deliveries()`
  - [ ] `critical_issues_service.rb` - `get_all_issues()`, `get_sorted_issues()`
  - [ ] `pos_service.rb` - `get_all_pos_issues()`, `get_sorted_pos_issues()`
  - [ ] `promotion_service.rb` - `get_all_promotions()`, `get_sorted_promotions()`
  - [ ] `performance_service.rb` - `get_all_performance()`, `get_sorted_performance()`
  - [ ] `response_time_service.rb` - `get_all_response_times()`, `get_sorted_response_times()`
  - [ ] `weekly_events_service.rb` - `get_all_events()`
  - [ ] `application_issue_service.rb` - `get_random_issue()`, `get_all_issues()`
  - [ ] `ticket_status_service.rb` - `get_ticket_status()`, `get_all_ticket_statuses()`
  - [ ] `feedback_service.rb` - `get_feedback()`, `get_all_feedback()`
  - [ ] `configuration_service.rb` - `get_configuration()`, `get_all_configuration()`
- [ ] Each service should:
  - [ ] Accept DAO in constructor (dependency injection)
  - [ ] Implement business logic (sorting, filtering, calculations)
  - [ ] Return data in consistent format

#### Task 3.2: Implement Sorting Logic
- [ ] Create utility function for sorting (or implement in each service)
- [ ] Handle numeric sorting (sales, percentages, counts)
- [ ] Handle string sorting (store names, dates)
- [ ] Support ascending/descending order

---

### Phase 4: Backend API (Rails Controllers) ✅

**Goal:** Create REST API endpoints

#### Task 4.1: Create API Controllers
- [ ] Create `app/controllers/api/` directory
- [ ] Create controllers for each feature:
  - [ ] `sales_controller.rb` - `index`, `sorted`
  - [ ] `deliveries_controller.rb` - `index`, `sorted`
  - [ ] `critical_issues_controller.rb` - `index`, `sorted`
  - [ ] `pos_issues_controller.rb` - `index`, `sorted`
  - [ ] `promotions_controller.rb` - `index`, `sorted`
  - [ ] `performance_controller.rb` - `index`, `sorted`
  - [ ] `response_times_controller.rb` - `index`, `sorted`
  - [ ] `weekly_events_controller.rb` - `index`
  - [ ] `application_issues_controller.rb` - `index`, `random`
  - [ ] `ticket_statuses_controller.rb` - `index`, `show`
  - [ ] `feedback_controller.rb` - `index`, `show`
  - [ ] `configuration_controller.rb` - `index`, `show`
- [ ] Each controller should:
  - [ ] Use `before_action` to set up service
  - [ ] Call service method
  - [ ] Return `render json: data`
  - [ ] Handle errors with rescue blocks

#### Task 4.2: Configure URL Routing
- [ ] Update `config/routes.rb` with API namespace
- [ ] Add routes for each controller
- [ ] Test all endpoints with Postman/Thunder Client

#### Task 4.3: Configure CORS
- [ ] Ensure `rack-cors` is in Gemfile
- [ ] Configure CORS in `config/initializers/cors.rb`
- [ ] Allow Angular frontend origin

---

### Phase 5: Frontend Core (Angular Setup) ✅

**Goal:** Set up main dashboard structure

#### Task 5.1: Create Main Dashboard Component
- [ ] Create `app.component.ts` - Main SPA container
- [ ] Set up 4-panel layout:
  - [ ] Left Panel (Reports section - Sky/Blue theme)
  - [ ] Middle Panel (Main content area)
  - [ ] Right Panel (Code Red/Green section - Red/Green theme)
  - [ ] Right Panel (Promos per Store section - Purple/Pink theme)
- [ ] Implement view switching logic
- [ ] Add state management (services or RxJS)

#### Task 5.2: Create Panel Components
- [ ] Create `left-panel.component.ts`:
  - [ ] Reports section (Sky/Blue gradient)
  - [ ] Virtual Agent chat interface (Blue/Indigo gradient)
  - [ ] Navigation menu items
- [ ] Create `right-panel.component.ts`:
  - [ ] Code Red/Green section (Red/Green gradient)
  - [ ] Promos per Store section (Purple/Pink gradient)
- [ ] Create `dashboard.component.ts` - Main container

#### Task 5.3: Create API Service Layer
- [ ] Create `services/` directory
- [ ] Create service files for each feature:
  - [ ] `sales.service.ts`
  - [ ] `delivery.service.ts`
  - [ ] `critical-issues.service.ts`
  - [ ] `pos-issues.service.ts`
  - [ ] `promotion.service.ts`
  - [ ] `performance.service.ts`
  - [ ] `response-time.service.ts`
  - [ ] `weekly-events.service.ts`
  - [ ] `application-issue.service.ts`
  - [ ] `ticket-status.service.ts`
  - [ ] `feedback.service.ts`
  - [ ] `configuration.service.ts`
- [ ] Each service should:
  - [ ] Use `HttpClient` for API calls
  - [ ] Return `Observable` for async operations
  - [ ] Handle errors appropriately

---

### Phase 6: Frontend Views (Angular Components) ✅

**Goal:** Create view components for each feature

#### Task 6.1: Create View Components
- [ ] Create `components/views/` directory
- [ ] Create view components:
  - [ ] `sales-view.component.ts` - Sales by Store table
  - [ ] `deliveries-view.component.ts` - Deliveries table
  - [ ] `critical-issues-view.component.ts` - Critical Issues table
  - [ ] `pos-issues-view.component.ts` - POS Issues table
  - [ ] `promotions-view.component.ts` - Active Promotions table
  - [ ] `performance-view.component.ts` - Performance Metrics table
  - [ ] `response-time-view.component.ts` - Response Time table
  - [ ] `weekly-events-view.component.ts` - Weekly Events list/calendar
  - [ ] `calendar-view.component.ts` - Promo Calendar
  - [ ] `positive-feedback-view.component.ts` - Positive Feedback table
- [ ] Each view should:
  - [ ] Fetch data on init (`ngOnInit`)
  - [ ] Display data in table format
  - [ ] Show loading state
  - [ ] Show error state
  - [ ] Implement sorting functionality

#### Task 6.2: Implement Table Sorting
- [ ] Add sortable table headers
- [ ] Implement client-side or server-side sorting
- [ ] Show sort direction indicators (arrows)
- [ ] Handle numeric and string sorting

#### Task 6.3: Create Chat View Component
- [ ] Create `chat-view.component.ts`
- [ ] Implement chat interface:
  - [ ] Agent selection dropdown
  - [ ] Question input field
  - [ ] Chat history display
  - [ ] Send message functionality
  - [ ] Clear chat functionality
- [ ] Connect to Application Issue, Ticket Status, Configuration endpoints

---

### Phase 7: Styling (Tailwind CSS) ✅

**Goal:** Style all components to match original app

#### Task 7.1: Configure Tailwind Theme
- [ ] Update `tailwind.config.js`:
  - [ ] Add custom colors matching original app
  - [ ] Configure gradients (Sky/Blue, Red/Green, Purple/Pink)
  - [ ] Set up spacing and typography

#### Task 7.2: Style Dashboard Layout
- [ ] Style 4-panel layout:
  - [ ] Left Panel: Sky/Blue gradient theme
  - [ ] Middle Panel: White background
  - [ ] Right Panel: Red/Green and Purple/Pink gradient themes
- [ ] Add responsive design (mobile, tablet, desktop)
- [ ] Add transitions and animations

#### Task 7.3: Style Components
- [ ] Style navigation menu items
- [ ] Style tables (headers, rows, hover states)
- [ ] Style buttons and form inputs
- [ ] Style chat interface
- [ ] Add loading spinners
- [ ] Add error messages

#### Task 7.4: Match Original Design
- [ ] Match color scheme (gray/blue tones)
- [ ] Match typography
- [ ] Match spacing and layout
- [ ] Match button styles
- [ ] Match table styles

---

### Phase 8: Advanced Features ✅

**Goal:** Add advanced functionality

#### Task 8.1: Implement Calendar View
- [ ] Create calendar component
- [ ] Display weekly events
- [ ] Add event details
- [ ] Style calendar to match original

#### Task 8.2: Enhance Chat Interface
- [ ] Add typing indicators
- [ ] Add message timestamps
- [ ] Add agent avatars/icons
- [ ] Improve error handling

#### Task 8.3: Add Filtering/Search
- [ ] Add search functionality to tables
- [ ] Add filter dropdowns
- [ ] Implement client-side filtering

---

### Phase 9: Testing ✅

**Goal:** Write comprehensive tests for backend and frontend using RSpec

#### Task 9.1: Set up RSpec for Rails Backend
- [ ] Add RSpec gems to `Gemfile`:
  - [ ] `rspec-rails` (RSpec for Rails)
  - [ ] `factory_bot_rails` (Test data factories)
  - [ ] `shoulda-matchers` (Additional matchers)
  - [ ] `simplecov` (Code coverage)
  - [ ] `database_cleaner-active_record` (Clean database between tests)
- [ ] Run `rails generate rspec:install`
- [ ] Configure `spec/spec_helper.rb`:
  - [ ] Set up SimpleCov for coverage
  - [ ] Configure database cleaner
  - [ ] Set up shoulda-matchers
- [ ] Configure `spec/rails_helper.rb`:
  - [ ] Include FactoryBot methods
  - [ ] Configure test database
- [ ] Create `spec/support/` directory for shared test helpers
- [ ] Create `spec/factories/` directory for test data factories
- [ ] Verify RSpec runs: `bundle exec rspec`

#### Task 9.2: Unit Tests for Repositories
- [ ] Create `spec/repositories/` directory
- [ ] Write unit tests for JSON repositories:
  - [ ] `spec/repositories/json/sales_repository_json_spec.rb`
    - [ ] Test `get_all` method returns correct data
    - [ ] Test `get_by_id` method finds correct record
    - [ ] Test error handling for missing files
    - [ ] Test error handling for invalid JSON
  - [ ] `spec/repositories/json/delivery_repository_json_spec.rb`
  - [ ] `spec/repositories/json/critical_issues_repository_json_spec.rb`
  - [ ] ... (one spec file per repository)
- [ ] Use RSpec `describe` and `it` blocks
- [ ] Use `let` and `let!` for test data
- [ ] Use `before` and `after` hooks for setup/teardown
- [ ] Mock file system operations where appropriate

#### Task 9.3: Unit Tests for Services
- [ ] Create `spec/services/` directory
- [ ] Write unit tests for each service:
  - [ ] `spec/services/sales_service_spec.rb`
    - [ ] Test `get_all_store_sales` method
    - [ ] Test `get_sorted_store_sales` with different sort parameters
    - [ ] Test sorting ascending/descending
    - [ ] Test numeric vs string sorting
    - [ ] Mock repository dependencies
  - [ ] `spec/services/delivery_service_spec.rb`
  - [ ] `spec/services/critical_issues_service_spec.rb`
  - [ ] ... (one spec file per service)
- [ ] Use RSpec doubles/mocks for repository dependencies
- [ ] Test business logic in isolation
- [ ] Test edge cases and error conditions

#### Task 9.4: Controller/Request Specs (MVC Tests)
- [ ] Create `spec/requests/api/` directory
- [ ] Write request specs for API controllers:
  - [ ] `spec/requests/api/sales_spec.rb`
    - [ ] Test `GET /api/sales` endpoint
      - [ ] Returns 200 status
      - [ ] Returns JSON format
      - [ ] Returns correct data structure
      - [ ] Handles errors gracefully
    - [ ] Test `GET /api/sales/sorted` endpoint
      - [ ] Accepts query parameters
      - [ ] Returns sorted data
      - [ ] Validates sort parameters
  - [ ] `spec/requests/api/deliveries_spec.rb`
  - [ ] `spec/requests/api/critical_issues_spec.rb`
  - [ ] ... (one spec file per controller)
- [ ] Use RSpec request specs (`type: :request`)
- [ ] Test HTTP methods (GET, POST, etc.)
- [ ] Test response status codes
- [ ] Test JSON response structure
- [ ] Test query parameters
- [ ] Test error responses

#### Task 9.5: Integration Tests
- [ ] Create `spec/integration/` directory
- [ ] Write integration tests for complete workflows:
  - [ ] Test full request flow: Controller → Service → Repository
  - [ ] Test data flow through all layers
  - [ ] Test error propagation
  - [ ] Test multiple endpoints working together
- [ ] Use real JSON files in test fixtures
- [ ] Test end-to-end scenarios

#### Task 9.6: Test Coverage and Quality
- [ ] Configure SimpleCov to generate coverage reports
- [ ] Set coverage threshold (aim for 80%+)
- [ ] Run `bundle exec rspec` to generate coverage
- [ ] Review coverage reports in `coverage/` directory
- [ ] Add tests for uncovered code
- [ ] Ensure all critical paths are tested
- [ ] Document test coverage goals

#### Task 9.7: Test Helpers and Utilities
- [ ] Create `spec/support/request_helpers.rb`:
  - [ ] Helper methods for API requests
  - [ ] JSON response parsing helpers
- [ ] Create `spec/support/factory_helpers.rb`:
  - [ ] Custom factory methods
- [ ] Create `spec/fixtures/` directory:
  - [ ] Test JSON data files
  - [ ] Mock data for testing
- [ ] Create shared examples for common test patterns

#### Task 9.8: Frontend Tests (Angular)
- [ ] Set up Jasmine/Karma or Jest for Angular
- [ ] Configure test environment
- [ ] Write component tests:
  - [ ] Test component initialization
  - [ ] Test data binding
  - [ ] Test user interactions
  - [ ] Test service integration
- [ ] Write service tests:
  - [ ] Test HTTP calls
  - [ ] Test error handling
  - [ ] Mock HTTP responses
- [ ] Write integration tests:
  - [ ] Test component interactions
  - [ ] Test routing
  - [ ] Test form submissions

#### Task 9.9: Continuous Testing Setup
- [ ] Configure RSpec to run automatically on file changes
- [ ] Set up guard-rspec or similar for auto-testing
- [ ] Configure CI/CD pipeline (optional):
  - [ ] Run tests on every commit
  - [ ] Generate coverage reports
  - [ ] Fail build if tests fail
- [ ] Document how to run tests
- [ ] Document test coverage requirements

---

### Phase 10: Documentation & Polish ✅

**Goal:** Finalize documentation and polish

#### Task 10.1: Code Documentation
- [ ] Add YARD comments to Ruby methods/classes
- [ ] Add JSDoc comments to TypeScript functions/classes
- [ ] Document API endpoints
- [ ] Document data structures

#### Task 10.2: Update README
- [ ] Add setup instructions
- [ ] Add running instructions
- [ ] Add development guidelines
- [ ] Add troubleshooting section

#### Task 10.3: Final Polish
- [ ] Fix any bugs
- [ ] Optimize performance
- [ ] Add error boundaries
- [ ] Improve user experience

---

## Migration Path to PostgreSQL/MongoDB

### When Ready to Switch Data Sources

**Step 1: Create Database DAO Implementations**
- [ ] Create `app/daos/postgresql/` directory
- [ ] Implement PostgreSQL DAOs for each feature
- [ ] OR create `app/daos/mongodb/` directory
- [ ] Implement MongoDB DAOs for each feature

**Step 2: Update Rails Settings (for PostgreSQL)**
- [ ] Update `config/database.yml` for PostgreSQL
- [ ] Install `pg` gem
- [ ] Run migrations: `rails db:migrate`

**Step 3: Switch DAO Implementation (2-3 Lines!)**
- [ ] In controller `before_action`, change DAO instantiation
- [ ] Test endpoints work correctly
- [ ] Services and business logic remain unchanged!

**Step 4: Seed Database (One-time)**
- [ ] Create Rake task to load JSON data into database
- [ ] Run seed task once
- [ ] Verify data is loaded correctly

---

## Key Design Decisions

### 1. Separation of Concerns
- **Controllers**: Handle HTTP requests/responses only
- **Services**: All business logic and data processing
- **DAOs**: Data access only (abstracted)
- **Components**: Presentation and user interaction only

### 2. DAO Pattern for Easy Switching
- **Interface-Based**: Services depend on interfaces, not implementations
- **Easy Switching**: Change 2-3 lines to switch data sources
- **No Service Changes**: Business logic stays the same
- **Testable**: Easy to mock DAOs for testing

### 3. Ruby Conventions
- **Ruby Style Guide**: Follow Ruby style conventions
- **Rails Conventions**: Follow Rails conventions (convention over configuration)
- **One Class Per File**: Keep files focused
- **Service Objects**: Use service objects for business logic

### 4. Angular Conventions
- **TypeScript**: Use TypeScript for type safety
- **Component Structure**: Template, component, style files
- **Services**: Use Angular services for API calls
- **RxJS**: Use Observables for async operations

### 5. Tailwind CSS Strategy
- **Utility-First**: Use Tailwind utility classes
- **Component Classes**: Create reusable classes in CSS
- **Responsive**: Mobile-first design
- **Match Original**: Match original app's design

### 6. Testing Strategy (RSpec)
- **RSpec Framework**: Use RSpec for all backend tests
- **Unit Tests**: Test repositories and services in isolation
- **Request Specs**: Test controllers/API endpoints (MVC tests)
- **Integration Tests**: Test complete workflows end-to-end
- **Test Coverage**: Aim for 80%+ code coverage
- **Mocking**: Use RSpec doubles/mocks to isolate units
- **FactoryBot**: Use factories for test data
- **Test-Driven Development**: Write tests alongside or before implementation
- **Continuous Testing**: Run tests automatically during development

---

## Next Steps

1. **Review this implementation plan**
2. **Start with Phase 1: Project Setup**
3. **Follow phases sequentially**
4. **Test each phase before moving to next**
5. **Document any deviations or decisions**

---

## Questions or Clarifications Needed?

- Do you want to use Rails API mode or full Rails?
- Preferred state management for Angular? (Services, NgRx, Akita)
- UI component library? (Tailwind CSS only, or add Angular Material?)

**Decisions Made:**
- ✅ **Testing Framework**: RSpec for backend (unit tests, request specs, integration tests)
- ✅ **Repository Pattern**: Using `app/repositories/` directory (can also use `app/daos/` if preferred)

Let's discuss and proceed with implementation!

