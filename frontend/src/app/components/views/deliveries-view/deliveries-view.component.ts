import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ApiService } from '../../../services/api.service';

interface Delivery {
  storeName?: string;
  location?: string;
  deliveries?: number;
  month?: string;
  provider?: string;
  orderId?: number;
  deliveryTime?: number;
  distance?: number;
  cost?: number;
}

@Component({
  selector: 'app-deliveries-view',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './deliveries-view.component.html',
  styleUrl: './deliveries-view.component.css'
})
export class DeliveriesViewComponent implements OnInit {
  deliveries: Delivery[] = [];
  loading = true;
  error: string | null = null;
  sortBy: string = 'storeName';
  sortDirection: 'asc' | 'desc' = 'asc';
  
  constructor(private apiService: ApiService) {}
  
  ngOnInit() {
    this.loadDeliveries();
  }
  
  loadDeliveries() {
    this.loading = true;
    this.error = null;
    
    if (this.sortBy && this.sortDirection) {
      this.apiService.getStoreDeliveriesSorted(this.sortBy, this.sortDirection).subscribe({
        next: (data) => {
          this.deliveries = data.deliveries || [];
          this.loading = false;
        },
        error: (err) => {
          this.error = 'Failed to load deliveries data';
          this.loading = false;
          console.error(err);
        }
      });
    } else {
      this.apiService.getStoreDeliveries().subscribe({
        next: (data) => {
          this.deliveries = data.deliveries || [];
          this.loading = false;
        },
        error: (err) => {
          this.error = 'Failed to load deliveries data';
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
    this.loadDeliveries();
  }
  
  formatCurrency(value: number): string {
    if (!value) return '$0';
    return new Intl.NumberFormat('en-US', {
      style: 'currency',
      currency: 'USD',
      minimumFractionDigits: 2
    }).format(value);
  }
}

