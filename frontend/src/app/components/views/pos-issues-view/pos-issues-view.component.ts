import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ApiService } from '../../../services/api.service';

interface PosIssue {
  id?: number;
  storeName?: string;
  issue?: string;
  status?: string;
  priority?: string;
  reportedDate?: string;
}

@Component({
  selector: 'app-pos-issues-view',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './pos-issues-view.component.html',
  styleUrl: './pos-issues-view.component.css'
})
export class PosIssuesViewComponent implements OnInit {
  issues: PosIssue[] = [];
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
      this.apiService.getPosIssuesSorted(this.sortBy, this.sortDirection).subscribe({
        next: (data) => {
          this.issues = data.issues || [];
          this.loading = false;
        },
        error: (err) => {
          this.error = 'Failed to load POS issues';
          this.loading = false;
          console.error(err);
        }
      });
    } else {
      this.apiService.getPosIssues().subscribe({
        next: (data) => {
          this.issues = data.issues || [];
          this.loading = false;
        },
        error: (err) => {
          this.error = 'Failed to load POS issues';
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
}

