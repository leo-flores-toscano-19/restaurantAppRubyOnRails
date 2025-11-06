import { Component, EventEmitter, Output, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ApiService } from '../../../services/api.service';

@Component({
  selector: 'app-right-panel',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './right-panel.component.html',
  styleUrl: './right-panel.component.css'
})
export class RightPanelComponent implements OnInit {
  @Output() viewSelected = new EventEmitter<string>();
  
  // Code Red/Green section data
  codeRedItems = [
    { label: 'Critical Issues', count: 0, status: 'red', view: 'critical-issues' },
    { label: 'POS Issues', count: 0, status: 'red', view: 'pos-issues' }
  ];
  
  codeGreenItems = [
    { label: 'All Systems', count: 0, status: 'green', view: 'performance' }
  ];
  
  constructor(private apiService: ApiService) {}
  
  ngOnInit() {
    this.loadCounts();
  }
  
  loadCounts() {
    // Load Critical Issues count
    this.apiService.getCriticalIssues().subscribe({
      next: (data: any) => {
        const issues = data.issues || [];
        const criticalIssuesItem = this.codeRedItems.find(item => item.label === 'Critical Issues');
        if (criticalIssuesItem) {
          criticalIssuesItem.count = issues.length;
        }
      },
      error: (err: any) => {
        console.error('Error loading critical issues count:', err);
      }
    });
    
    // Load POS Issues count
    this.apiService.getPosIssues().subscribe({
      next: (data: any) => {
        const issues = data.issues || [];
        const posIssuesItem = this.codeRedItems.find(item => item.label === 'POS Issues');
        if (posIssuesItem) {
          posIssuesItem.count = issues.length;
        }
      },
      error: (err: any) => {
        console.error('Error loading POS issues count:', err);
      }
    });
    
    // Load All Systems count (using sales data to get store count)
    this.apiService.getStoreSales().subscribe({
      next: (data: any) => {
        const stores = data.stores || [];
        const allSystemsItem = this.codeGreenItems.find(item => item.label === 'All Systems');
        if (allSystemsItem) {
          allSystemsItem.count = stores.length;
        }
      },
      error: (err: any) => {
        console.error('Error loading stores count:', err);
      }
    });
  }
  
  selectItem(item: any) {
    this.viewSelected.emit(item.view);
  }
  
  selectPromotions() {
    this.viewSelected.emit('promotions');
  }
  
  selectCalendar() {
    this.viewSelected.emit('calendar');
  }
  
  selectAbout() {
    this.viewSelected.emit('about');
  }
}


