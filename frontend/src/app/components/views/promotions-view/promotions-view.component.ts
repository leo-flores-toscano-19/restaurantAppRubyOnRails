import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ApiService } from '../../../services/api.service';

interface Promotion {
  id?: number;
  storeName?: string;
  promotionName?: string;
  discount?: number;
  startDate?: string;
  endDate?: string;
  status?: string;
}

@Component({
  selector: 'app-promotions-view',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './promotions-view.component.html',
  styleUrl: './promotions-view.component.css'
})
export class PromotionsViewComponent implements OnInit {
  promotions: Promotion[] = [];
  loading = true;
  error: string | null = null;
  sortBy: string = 'storeName';
  sortDirection: 'asc' | 'desc' = 'asc';
  
  constructor(private apiService: ApiService) {}
  
  ngOnInit() {
    this.loadPromotions();
  }
  
  loadPromotions() {
    this.loading = true;
    this.error = null;
    
    if (this.sortBy && this.sortDirection) {
      this.apiService.getPromotionsSorted(this.sortBy, this.sortDirection).subscribe({
        next: (data) => {
          this.promotions = data.promotions || [];
          this.loading = false;
        },
        error: (err) => {
          this.error = 'Failed to load promotions';
          this.loading = false;
          console.error(err);
        }
      });
    } else {
      this.apiService.getPromotions().subscribe({
        next: (data) => {
          this.promotions = data.promotions || [];
          this.loading = false;
        },
        error: (err) => {
          this.error = 'Failed to load promotions';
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
    this.loadPromotions();
  }
  
  formatPercentage(value: number | undefined): string {
    if (value === undefined || value === null) return '0%';
    return `${value}%`;
  }
}

