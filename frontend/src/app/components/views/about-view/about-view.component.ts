import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-about-view',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './about-view.component.html',
  styleUrl: './about-view.component.css'
})
export class AboutViewComponent {
  activeTab: string = 'frontend';
  
  tabs = [
    { id: 'frontend', label: 'Frontend', icon: '💻' },
    { id: 'backend', label: 'Backend', icon: '⚙️' },
    { id: 'tools', label: 'Dev Tools', icon: '🛠️' },
    { id: 'architecture', label: 'Architecture', icon: '🏗️' }
  ];
  
  frontendTech = [
    { name: 'Angular', version: '20.3.0', description: 'Modern web framework for building dynamic single-page applications' },
    { name: 'Angular CLI', version: '20.3.9', description: 'Command-line interface for Angular development' },
    { name: 'Tailwind CSS', version: '3.4.1', description: 'Utility-first CSS framework for rapid UI development' },
    { name: 'TypeScript', version: '5.9.2', description: 'Typed superset of JavaScript for better code quality' },
    { name: 'RxJS', version: '7.8.0', description: 'Reactive programming library for handling asynchronous operations' }
  ];
  
  backendTech = [
    { name: 'Ruby', version: '3.4.7', description: 'Dynamic, object-oriented programming language' },
    { name: 'Ruby on Rails', version: '8.1.1', description: 'Full-stack web application framework' },
    { name: 'RSpec', version: '3.13.6', description: 'Behavior-driven development testing framework' },
    { name: 'FactoryBot', version: '6.5.6', description: 'Library for creating test data' },
    { name: 'SimpleCov', version: '0.22.0', description: 'Code coverage analysis tool' },
    { name: 'Rack CORS', version: '3.0.0', description: 'Cross-Origin Resource Sharing middleware' }
  ];
  
  devTools = [
    { name: 'Node.js', version: '25.1.0', description: 'JavaScript runtime environment' },
    { name: 'npm', version: '11.6.2', description: 'Package manager for Node.js' },
    { name: 'PostCSS', version: '8.5.6', description: 'Tool for transforming CSS with JavaScript plugins' },
    { name: 'Autoprefixer', version: '10.4.21', description: 'PostCSS plugin to parse CSS and add vendor prefixes' },
    { name: 'Puma', version: '7.1.0', description: 'Ruby web server for Rails applications' }
  ];
  
  architecture = [
    { name: 'Service-Oriented Architecture (SOA)', description: 'Separation of concerns with service layer for business logic' },
    { name: 'Repository Pattern', description: 'Data access abstraction layer for easy data source switching' },
    { name: 'RESTful API', description: 'JSON-based API endpoints for data retrieval and manipulation' },
    { name: 'Dependency Injection', description: 'Loose coupling through constructor injection' },
    { name: 'Component-Based UI', description: 'Modular Angular components for reusable UI elements' },
    { name: 'JSON Data Storage', description: 'File-based data storage, easily switchable to PostgreSQL/MongoDB' }
  ];
  
  selectTab(tabId: string) {
    this.activeTab = tabId;
  }
}

