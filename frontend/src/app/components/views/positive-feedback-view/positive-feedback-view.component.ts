import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ApiService } from '../../../services/api.service';

interface Feedback {
  id?: number;
  storeName?: string;
  customerName?: string;
  rating?: number;
  comment?: string;
  date?: string;
}

@Component({
  selector: 'app-positive-feedback-view',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './positive-feedback-view.component.html',
  styleUrl: './positive-feedback-view.component.css'
})
export class PositiveFeedbackViewComponent implements OnInit {
  feedbacks: Feedback[] = [];
  loading = true;
  error: string | null = null;
  sortBy: string = 'storeName';
  sortDirection: 'asc' | 'desc' = 'asc';
  
  constructor(private apiService: ApiService) {}
  
  ngOnInit() {
    this.loadFeedback();
  }
  
  loadFeedback() {
    this.loading = true;
    this.error = null;
    
    if (this.sortBy && this.sortDirection) {
      this.apiService.getPositiveFeedbackSorted(this.sortBy, this.sortDirection).subscribe({
        next: (data) => {
          this.feedbacks = data.feedback || data.positiveFeedback || [];
          this.loading = false;
        },
        error: (err) => {
          this.error = 'Failed to load positive feedback';
          this.loading = false;
          console.error(err);
        }
      });
    } else {
      this.apiService.getPositiveFeedback().subscribe({
        next: (data) => {
          this.feedbacks = data.feedback || data.positiveFeedback || [];
          this.loading = false;
        },
        error: (err) => {
          this.error = 'Failed to load positive feedback';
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
    this.loadFeedback();
  }
}

