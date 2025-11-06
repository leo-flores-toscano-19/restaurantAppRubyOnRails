import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ApiService } from '../../../services/api.service';

interface Issue {
  id?: number;
  storeName?: string;
  severity?: string;
  description?: string;
  status?: string;
  affectedUsers?: number;
  rating?: number;
}

@Component({
  selector: 'app-critical-issues-view',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './critical-issues-view.component.html',
  styleUrl: './critical-issues-view.component.css'
})
export class CriticalIssuesViewComponent implements OnInit {
  issues: Issue[] = [];
  loading = true;
  error: string | null = null;
  sortBy: string = 'storeName';
  sortDirection: 'asc' | 'desc' = 'asc';
  
  constructor(private apiService: ApiService) {}
  
  ngOnInit() {
    this.loadIssues();
  }
  
  loadIssues() {
    this.loading = true;
    this.error = null;
    
    if (this.sortBy && this.sortDirection) {
      this.apiService.getCriticalIssuesSorted(this.sortBy, this.sortDirection).subscribe({
        next: (data) => {
          this.issues = data.issues || [];
          this.loading = false;
        },
        error: (err) => {
          this.error = 'Failed to load critical issues';
          this.loading = false;
          console.error(err);
        }
      });
    } else {
      this.apiService.getCriticalIssues().subscribe({
        next: (data) => {
          this.issues = data.issues || [];
          this.loading = false;
        },
        error: (err) => {
          this.error = 'Failed to load critical issues';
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
    this.loadIssues();
  }
  
  getSeverityColor(severity: string | undefined): string {
    if (!severity) return 'bg-gray-500';
    const s = severity.toLowerCase();
    if (s === 'high' || s === 'critical') return 'bg-red-600';
    if (s === 'medium') return 'bg-yellow-600';
    return 'bg-green-600';
  }
}

