# Architecture Explanation - Restaurant Manager Dashboard

## Learning Guide for Ruby on Rails/Angular/Tailwind CSS Stack

This document explains the architecture and code patterns used in this application, designed for developers building a restaurant manager dashboard with Ruby on Rails, Angular, and Tailwind CSS.

---

## Table of Contents

1. [Overview of the Stack](#overview-of-the-stack)
2. [Architecture Layers Explained](#architecture-layers-explained)
3. [Service and DAO Pattern Explained](#service-and-dao-pattern-explained)
4. [Frontend Patterns (Angular)](#frontend-patterns-angular)
5. [Backend Patterns (Rails)](#backend-patterns-rails)
6. [Data Flow Examples](#data-flow-examples)
7. [Key Concepts Explained](#key-concepts-explained)

---

## Overview of the Stack

### What is Ruby on Rails?

**Ruby on Rails** is a full-stack web application framework written in Ruby that provides:
- **Model-View-Controller (MVC)** architecture
- **Active Record ORM** for database operations
- **Convention over Configuration** - sensible defaults
- **RESTful routing** and request handling
- **Built-in security** features
- **API mode** for building JSON APIs

**Why use Rails instead of plain Ruby?**
- Batteries included - many features built-in
- Follows "Don't Repeat Yourself" (DRY) principle
- Large ecosystem (gems) and community
- Excellent documentation
- Production-ready out of the box
- Fast development with generators

**Think of it as:** A powerful framework that handles much of the boilerplate for you

### What is Rails API Mode?

**Rails API mode** is a lightweight version of Rails optimized for building JSON APIs:
- **No view rendering** - returns JSON only
- **Lighter middleware stack** - faster performance
- **CORS support** - built-in for cross-origin requests
- **RESTful conventions** - follows REST principles
- **Active Model Serializers** or **Jbuilder** - for JSON formatting

**Why use Rails API mode?**
- Perfect for SPA (Single Page Applications) backends
- Faster than full Rails stack
- Cleaner separation of concerns
- Better performance for API-only apps

### What is Angular?

**Angular** is a platform and framework for building single-page client applications using HTML and TypeScript:
- **Component-based architecture** - reusable UI components
- **TypeScript** - type safety and better tooling
- **Dependency injection** - built-in DI system
- **RxJS** - reactive programming with Observables
- **Built-in routing** - client-side routing
- **Forms handling** - template-driven and reactive forms
- **HTTP client** - for API communication

**Why use Angular?**
- Enterprise-grade framework
- Strong typing with TypeScript
- Comprehensive tooling (CLI, testing, etc.)
- Large ecosystem
- Excellent documentation
- Built-in best practices

**Think of it as:** A complete framework for building modern web applications

### What is Tailwind CSS?

**Tailwind CSS** is a utility-first CSS framework that provides:
- **Utility classes** - build designs without leaving HTML
- **Responsive design** - mobile-first utilities
- **Customizable** - configure design system
- **JIT compilation** - only includes used styles
- **Dark mode support** - built-in dark mode utilities

**Why use Tailwind CSS?**
- Rapid UI development
- Consistent design system
- No CSS file management
- Responsive by default
- Highly customizable

---

## Architecture Layers Explained

### Three-Layer Architecture

```
┌─────────────────────────────────────┐
│   Presentation Layer (Frontend)     │
│   Angular Components + Services    │
│   - User Interface                   │
│   - User Interactions                │
│   - State Management                 │
└──────────────┬──────────────────────┘
               │ HTTP Requests
               │ (REST API)
┌──────────────▼──────────────────────┐
│   Application Layer (Backend)        │
│   Rails Controllers + Services       │
│   - Request Handling                 │
│   - Business Logic                   │
│   - Data Processing                  │
└──────────────┬──────────────────────┘
               │ Data Access
               │
┌──────────────▼──────────────────────┐
│   Data Layer                         │
│   JSON Files → PostgreSQL → MongoDB  │
│   - Data Storage                     │
│   - Data Retrieval                   │
└──────────────────────────────────────┘
```

### Layer Responsibilities

#### 1. Presentation Layer (Frontend - Angular)
**What it does:**
- Displays data to users
- Handles user clicks, form submissions
- Manages UI state (what's visible, what's loading)
- Makes HTTP requests to backend via services

**Example:**
```typescript
// components/sales-view/sales-view.component.ts
import { Component, OnInit } from '@angular/core';
import { SalesService } from '../../services/sales.service';

@Component({
  selector: 'app-sales-view',
  templateUrl: './sales-view.component.html'
})
export class SalesViewComponent implements OnInit {
  stores: any[] = [];
  loading = false;

  constructor(private salesService: SalesService) {}

  ngOnInit(): void {
    this.loadSales();
  }

  loadSales(): void {
    this.loading = true;
    this.salesService.getStoreSales().subscribe({
      next: (data) => {
        this.stores = data.stores;
        this.loading = false;
      },
      error: (error) => {
        console.error('Error loading sales:', error);
        this.loading = false;
      }
    });
  }
}
```

```html
<!-- components/sales-view/sales-view.component.html -->
<div class="p-6">
  <h2 class="text-2xl font-bold mb-4">Store Sales</h2>
  
  <div *ngIf="loading" class="text-center">
    Loading...
  </div>
  
  <table *ngIf="!loading" class="min-w-full">
    <thead>
      <tr>
        <th>Store Name</th>
        <th>Current Sales</th>
        <th>Previous Year</th>
        <th>Change %</th>
      </tr>
    </thead>
    <tbody>
      <tr *ngFor="let store of stores">
        <td>{{ store.storeName }}</td>
        <td>${{ store.currentSales | number }}</td>
        <td>${{ store.previousYearSales | number }}</td>
        <td>{{ store.percentageChange }}%</td>
      </tr>
    </tbody>
  </table>
</div>
```

#### 2. Application Layer (Backend - Rails)
**What it does:**
- Receives HTTP requests
- Processes business logic (sorting, filtering, calculations)
- Coordinates data access
- Returns JSON responses

**Example:**
```ruby
# app/controllers/api/sales_controller.rb - Rails Controller
class Api::SalesController < ApplicationController
  def index
    sales_service = SalesService.new
    data = sales_service.get_all_store_sales
    
    render json: data
  end
  
  def sorted
    sort_by = params[:sort_by] || 'store_name'
    sort_direction = params[:sort_direction] || 'asc'
    
    sales_service = SalesService.new
    data = sales_service.get_sorted_store_sales(sort_by, sort_direction)
    
    render json: data
  end
end

# app/services/sales_service.rb - Service (Business Logic)
class SalesService
  def initialize
    @dao = SalesDaoJson.new  # DAO for data access
  end
  
  def get_all_store_sales
    @dao.get_all
  end
  
  def get_sorted_store_sales(sort_by, sort_direction)
    data = @dao.get_all
    stores = data['stores']
    
    # Business logic: Sort the data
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

#### 3. Data Layer (DAO Pattern)
**What it does:**
- Reads/writes data from storage
- Abstracts data source (JSON file, PostgreSQL, MongoDB)
- Provides consistent interface regardless of data source

**Example:**
```ruby
# app/daos/json/sales_dao_json.rb - JSON Implementation
class SalesDaoJson
  def initialize
    @data_path = Rails.root.join('data', 'salesByStore.json')
  end
  
  def get_all
    file = File.read(@data_path)
    JSON.parse(file)
  end
end
```

---

## Service and DAO Pattern Explained

### Why Separate Service and DAO?

**Service Layer (Business Logic):**
- Contains business rules
- Handles data transformation
- Coordinates multiple data sources
- Example: Sorting, filtering, calculations

**DAO Layer (Data Access Object):**
- Handles data storage/retrieval
- Abstracts data source (JSON file, PostgreSQL, MongoDB)
- Easy to swap data sources later

### Example: Service + DAO Pattern

```ruby
# ========== DAO Layer (Data Access) ==========
# app/daos/interfaces/sales_dao.rb - Interface (Module)
module SalesDao
  def get_all
    raise NotImplementedError, 'Subclass must implement get_all'
  end
  
  def get_by_id(store_id)
    raise NotImplementedError, 'Subclass must implement get_by_id'
  end
end

# app/daos/json/sales_dao_json.rb - JSON Implementation
require_relative '../interfaces/sales_dao'

class SalesDaoJson
  include SalesDao
  
  def initialize
    @data_path = Rails.root.join('data', 'salesByStore.json')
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

# ========== Service Layer (Business Logic) ==========
# app/services/sales_service.rb
class SalesService
  def initialize(dao = nil)
    @dao = dao || SalesDaoJson.new  # Default to JSON, but can inject
  end
  
  # Simple data retrieval
  def get_all_store_sales
    @dao.get_all
  end
  
  # Business logic: Sorting
  def get_sorted_store_sales(sort_by, sort_direction)
    data = @dao.get_all
    stores = data['stores']
    
    # Business logic: Sort the data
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

### The Magic: Switching Data Sources in 2-3 Lines!

**Current (JSON Files):**
```ruby
# app/services/sales_service.rb
class SalesService
  def initialize(dao = nil)
    @dao = dao || SalesDaoJson.new  # JSON implementation
  end
end
```

**Future (PostgreSQL):**
```ruby
# app/services/sales_service.rb - Change only this line!
class SalesService
  def initialize(dao = nil)
    @dao = dao || SalesDaoPostgresql.new  # Changed from SalesDaoJson
  end
end
```

**Future (MongoDB):**
```ruby
# app/services/sales_service.rb - Change only this line!
class SalesService
  def initialize(dao = nil)
    @dao = dao || SalesDaoMongodb.new  # Changed from SalesDaoJson
  end
end
```

**That's it!** All business logic in `SalesService` remains unchanged because it depends on the interface, not the implementation.

---

## Frontend Patterns (Angular)

### Component Structure

```typescript
// components/sales-view/sales-view.component.ts
import { Component, OnInit } from '@angular/core';
import { SalesService } from '../../services/sales.service';

@Component({
  selector: 'app-sales-view',
  templateUrl: './sales-view.component.html',
  styleUrls: ['./sales-view.component.css']
})
export class SalesViewComponent implements OnInit {
  stores: any[] = [];
  loading = false;
  error: string | null = null;

  constructor(private salesService: SalesService) {}

  ngOnInit(): void {
    this.loadSales();
  }

  loadSales(): void {
    this.loading = true;
    this.error = null;
    
    this.salesService.getStoreSales().subscribe({
      next: (data) => {
        this.stores = data.stores;
        this.loading = false;
      },
      error: (err) => {
        this.error = err.message;
        this.loading = false;
      }
    });
  }
}
```

```html
<!-- components/sales-view/sales-view.component.html -->
<div class="p-6">
  <h2 class="text-2xl font-bold mb-4">Store Sales</h2>
  
  <div *ngIf="loading" class="text-center">
    Loading...
  </div>
  
  <div *ngIf="error" class="text-red-500">
    Error: {{ error }}
  </div>
  
  <table *ngIf="!loading && !error" class="min-w-full">
    <thead>
      <tr>
        <th>Store Name</th>
        <th>Current Sales</th>
        <th>Previous Year</th>
        <th>Change %</th>
      </tr>
    </thead>
    <tbody>
      <tr *ngFor="let store of stores">
        <td>{{ store.storeName }}</td>
        <td>${{ store.currentSales | number }}</td>
        <td>${{ store.previousYearSales | number }}</td>
        <td>{{ store.percentageChange }}%</td>
      </tr>
    </tbody>
  </table>
</div>
```

### Key Angular Concepts

#### 1. Components
```typescript
@Component({
  selector: 'app-sales-view',  // Use in templates: <app-sales-view></app-sales-view>
  templateUrl: './sales-view.component.html',
  styleUrls: ['./sales-view.component.css']
})
export class SalesViewComponent implements OnInit {
  // Component logic
}
```

#### 2. Dependency Injection
```typescript
constructor(private salesService: SalesService) {}
// Angular automatically injects SalesService instance
```

#### 3. Lifecycle Hooks
```typescript
ngOnInit(): void {
  // Runs when component is initialized
  this.loadData();
}

ngOnDestroy(): void {
  // Runs when component is destroyed (cleanup)
}
```

#### 4. Services (HTTP Client)
```typescript
// services/sales.service.ts
import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

@Injectable({
  providedIn: 'root'
})
export class SalesService {
  private apiUrl = 'http://localhost:3000/api';

  constructor(private http: HttpClient) {}

  getStoreSales(): Observable<any> {
    return this.http.get(`${this.apiUrl}/sales`);
  }
  
  getSortedStoreSales(sortBy: string, sortDirection: string): Observable<any> {
    return this.http.get(`${this.apiUrl}/sales/sorted`, {
      params: { sort_by: sortBy, sort_direction: sortDirection }
    });
  }
}
```

#### 5. RxJS Observables
```typescript
// Observables handle async operations
this.salesService.getStoreSales().subscribe({
  next: (data) => {
    // Handle success
    this.stores = data.stores;
  },
  error: (error) => {
    // Handle error
    console.error(error);
  }
});
```

---

## Backend Patterns (Rails)

### Rails Controller Structure

```ruby
# app/controllers/api/sales_controller.rb
class Api::SalesController < ApplicationController
  before_action :set_sales_service
  
  def index
    data = @sales_service.get_all_store_sales
    render json: data
  end
  
  def sorted
    sort_by = params[:sort_by] || 'store_name'
    sort_direction = params[:sort_direction] || 'asc'
    
    data = @sales_service.get_sorted_store_sales(sort_by, sort_direction)
    render json: data
  end
  
  private
  
  def set_sales_service
    @sales_service = SalesService.new
  end
end
```

### URL Routing

```ruby
# config/routes.rb
Rails.application.routes.draw do
  namespace :api do
    resources :sales, only: [:index] do
      collection do
        get :sorted
      end
    end
    # ... other routes
  end
end
```

### Key Rails Concepts

#### 1. Controllers
```ruby
class Api::SalesController < ApplicationController
  # Handles HTTP requests
  # Returns JSON responses
end
```

#### 2. Params
```ruby
sort_by = params[:sort_by]  # Get query parameter
# URL: /api/sales/sorted?sort_by=store_name&sort_direction=asc
```

#### 3. Render JSON
```ruby
render json: data  # Automatically converts to JSON
```

#### 4. Services
```ruby
# app/services/sales_service.rb
class SalesService
  # Business logic here
end
```

#### 5. CORS Configuration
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

---

## Data Flow Examples

### Example 1: Loading Sales Data

```
User clicks "Sales" button
    ↓
Frontend: SalesViewComponent
    ↓
ngOnInit hook triggers
    ↓
salesService.getStoreSales()
    ↓
HTTP GET request to /api/sales
    ↓
Backend: Rails routing
    ↓
config/routes.rb → Api::SalesController#index
    ↓
Calls SalesService.get_all_store_sales()
    ↓
Service calls SalesDaoJson.get_all()
    ↓
DAO reads JSON file from filesystem
    ↓
Returns data back up the chain
    ↓
Service returns data to controller
    ↓
Controller sends JSON response
    ↓
Frontend receives JSON
    ↓
Observable subscription updates stores array
    ↓
Angular change detection updates view
    ↓
User sees sales table
```

### Example 2: Sorting Sales Data

```
User clicks table header "Store Name"
    ↓
Frontend: handleSort('storeName')
    ↓
Updates sortBy state
    ↓
salesService.getSortedStoreSales('storeName', 'asc')
    ↓
HTTP GET /api/sales/sorted?sort_by=storeName&sort_direction=asc
    ↓
Backend: Rails routing
    ↓
Extracts params: params[:sort_by]
    ↓
Calls SalesService.get_sorted_store_sales('storeName', 'asc')
    ↓
Service gets all data from DAO
    ↓
Service applies sorting logic (business logic)
    ↓
Returns sorted data
    ↓
Frontend receives sorted JSON
    ↓
Updates stores array
    ↓
Table re-renders with sorted data
```

---

## Key Concepts Explained

### 1. Ruby Syntax Basics

**Variables:**
```ruby
store_name = "Downtown"  # String
current_sales = 1250000   # Integer
percentage = 5.93        # Float
is_active = true          # Boolean
```

**Methods:**
```ruby
def get_all_store_sales
  @dao.get_all
end

# With parameters
def get_sorted_store_sales(sort_by, sort_direction)
  # ...
end
```

**Classes:**
```ruby
class SalesService
  def initialize
    @dao = SalesDaoJson.new
  end
  
  def get_all_store_sales
    @dao.get_all
  end
end
```

### 2. Ruby File Operations

**Reading JSON:**
```ruby
require 'json'

# Using Rails.root (in Rails)
data_path = Rails.root.join('data', 'salesByStore.json')
file = File.read(data_path)
data = JSON.parse(file)

# Using string path
file = File.read('/path/to/file.json')
data = JSON.parse(file)
```

### 3. Rails Conventions

**Convention over Configuration:**
- Controllers in `app/controllers/`
- Services in `app/services/`
- Models in `app/models/`
- Routes in `config/routes.rb`

**RESTful Routes:**
```ruby
resources :sales  # Creates standard REST routes
# GET    /sales          # index
# GET    /sales/:id      # show
# POST   /sales          # create
# PUT    /sales/:id      # update
# DELETE /sales/:id      # destroy
```

### 4. Angular TypeScript

**TypeScript Types:**
```typescript
stores: any[] = [];           // Array
loading: boolean = false;      // Boolean
error: string | null = null;   // String or null
```

**Interfaces:**
```typescript
interface Store {
  storeName: string;
  currentSales: number;
  previousYearSales: number;
  percentageChange: number;
}

stores: Store[] = [];
```

**Observables:**
```typescript
import { Observable } from 'rxjs';

getStoreSales(): Observable<Store[]> {
  return this.http.get<Store[]>(`${this.apiUrl}/sales`);
}
```

---

## Common Patterns Summary

### Pattern 1: Load Data on Component Init
```typescript
ngOnInit(): void {
  this.salesService.getStoreSales().subscribe({
    next: (data) => {
      this.stores = data.stores;
    }
  });
}
```

### Pattern 2: Handle Loading and Error States
```typescript
loadSales(): void {
  this.loading = true;
  this.error = null;
  
  this.salesService.getStoreSales().subscribe({
    next: (data) => {
      this.stores = data.stores;
      this.loading = false;
    },
    error: (err) => {
      this.error = err.message;
      this.loading = false;
    }
  });
}
```

### Pattern 3: Service Method Pattern
```ruby
class SalesService
  def get_all
    @dao.get_all
  end
  
  def get_sorted(sort_by, direction)
    data = get_all
    # Sort and return
    sorted_data
  end
end
```

### Pattern 4: Error Handling in Controllers
```ruby
def index
  begin
    data = @sales_service.get_all_store_sales
    render json: data
  rescue => e
    render json: { error: e.message }, status: :internal_server_error
  end
end
```

---

## Next Steps

1. **Start with simple examples** - Get one feature working end-to-end
2. **Understand the data flow** - Trace how data moves from JSON → Service → Controller → Component
3. **Practice with Ruby** - Learn basic syntax and file operations
4. **Learn Angular basics** - Understand components, services, dependency injection
5. **Build incrementally** - Add one feature at a time

---

## Resources

- **Ruby on Rails Documentation**: https://guides.rubyonrails.org/
- **Rails API Documentation**: https://api.rubyonrails.org/
- **Angular Documentation**: https://angular.io/docs
- **TypeScript Documentation**: https://www.typescriptlang.org/docs/
- **Tailwind CSS**: https://tailwindcss.com/
- **RxJS Documentation**: https://rxjs.dev/

---

This architecture maintains clean separation of concerns while using Rails/Angular patterns. The concepts are similar to other frameworks, just implemented with Ruby on Rails and Angular!

