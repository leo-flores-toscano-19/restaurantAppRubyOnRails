import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ApiService } from '../../../services/api.service';

interface ResponseTime {
  storeName?: string;
  averageResponseTime?: number;
  targetTime?: number;
  month?: string;
}

@Component({
  selector: 'app-response-time-view',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './response-time-view.component.html',
  styleUrl: './response-time-view.component.css'
})
export class ResponseTimeViewComponent implements OnInit {
  responseTimes: ResponseTime[] = [];
  loading = true;
  error: string | null = null;
  sortBy: string = 'storeName';
  sortDirection: 'asc' | 'desc' = 'asc';
  
  constructor(private apiService: ApiService) {}
  
  ngOnInit() {
    this.loadResponseTimes();
  }
  
  loadResponseTimes() {
    this.loading = true;
    this.error = null;
    
    if (this.sortBy && this.sortDirection) {
      this.apiService.getResponseTimesSorted(this.sortBy, this.sortDirection).subscribe({
        next: (data) => {
          this.responseTimes = data.responseTimes || data.stores || [];
          this.loading = false;
        },
        error: (err) => {
          this.error = 'Failed to load response time data';
          this.loading = false;
          console.error(err);
        }
      });
    } else {
      this.apiService.getResponseTimes().subscribe({
        next: (data) => {
          this.responseTimes = data.responseTimes || data.stores || [];
          this.loading = false;
        },
        error: (err) => {
          this.error = 'Failed to load response time data';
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
    this.loadResponseTimes();
  }
  
  formatTime(ms: number | undefined): string {
    if (!ms) return 'N/A';
    return `${ms}ms`;
  }
}

