import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ApiService } from '../../../services/api.service';

interface Store {
  storeName: string;
  currentSales: number;
  previousYearSales: number;
  percentageChange: number;
  transactions: number;
}

@Component({
  selector: 'app-sales-view',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './sales-view.component.html',
  styleUrl: './sales-view.component.css'
})
export class SalesViewComponent implements OnInit {
  stores: Store[] = [];
  loading = true;
  error: string | null = null;
  sortBy: string = 'storeName';
  sortDirection: 'asc' | 'desc' = 'asc';
  
  constructor(private apiService: ApiService) {}
  
  ngOnInit() {
    this.loadSales();
  }
  
  loadSales() {
    this.loading = true;
    this.error = null;
    
    if (this.sortBy && this.sortDirection) {
      this.apiService.getStoreSalesSorted(this.sortBy, this.sortDirection).subscribe({
        next: (data) => {
          this.stores = data.stores || [];
          this.loading = false;
        },
        error: (err) => {
          this.error = 'Failed to load sales data';
          this.loading = false;
          console.error(err);
        }
      });
    } else {
      this.apiService.getStoreSales().subscribe({
        next: (data) => {
          this.stores = data.stores || [];
          this.loading = false;
        },
        error: (err) => {
          this.error = 'Failed to load sales data';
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
    this.loadSales();
  }
  
  formatCurrency(value: number): string {
    return new Intl.NumberFormat('en-US', {
      style: 'currency',
      currency: 'USD',
      minimumFractionDigits: 0
    }).format(value);
  }
  
  formatPercentage(value: number): string {
    return `${value >= 0 ? '+' : ''}${value.toFixed(2)}%`;
  }
}


