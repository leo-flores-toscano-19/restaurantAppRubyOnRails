import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ApiService } from '../../../services/api.service';

interface Performance {
  storeName?: string;
  metric?: string;
  value?: number;
  target?: number;
  month?: string;
}

@Component({
  selector: 'app-performance-view',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './performance-view.component.html',
  styleUrl: './performance-view.component.css'
})
export class PerformanceViewComponent implements OnInit {
  performances: Performance[] = [];
  loading = true;
  error: string | null = null;
  sortBy: string = 'storeName';
  sortDirection: 'asc' | 'desc' = 'asc';
  
  constructor(private apiService: ApiService) {}
  
  ngOnInit() {
    this.loadPerformance();
  }
  
  loadPerformance() {
    this.loading = true;
    this.error = null;
    
    if (this.sortBy && this.sortDirection) {
      this.apiService.getStorePerformanceSorted(this.sortBy, this.sortDirection).subscribe({
        next: (data) => {
          this.performances = data.stores || data.performance || [];
          this.loading = false;
        },
        error: (err) => {
          this.error = 'Failed to load performance data';
          this.loading = false;
          console.error(err);
        }
      });
    } else {
      this.apiService.getStorePerformance().subscribe({
        next: (data) => {
          this.performances = data.stores || data.performance || [];
          this.loading = false;
        },
        error: (err) => {
          this.error = 'Failed to load performance data';
          this.loading = false;
          console.error(err);
        }
      });
    }
  }
  
  sort(column: string) {
    if (this.sortBy === column) {
      this.sortDirection = this.sortDirection === 'asc' ? 'desc' : 'asc';
    } else {
      this.sortBy = column;
      this.sortDirection = 'asc';
    }
    this.loadPerformance();
  }
}

