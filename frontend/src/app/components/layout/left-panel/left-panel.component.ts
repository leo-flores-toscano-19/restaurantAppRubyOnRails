import { Component, EventEmitter, Output } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-left-panel',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './left-panel.component.html',
  styleUrl: './left-panel.component.css'
})
export class LeftPanelComponent {
  @Output() viewSelected = new EventEmitter<string>();
  
  menuItems = [
    { id: 'sales', label: 'Sales by Store', icon: '📊' },
    { id: 'deliveries', label: 'Deliveries', icon: '🚚' },
    { id: 'critical-issues', label: 'Critical Issues', icon: '⚠️' },
    { id: 'pos-issues', label: 'POS Issues', icon: '💳' },
    { id: 'promotions', label: 'Active Promotions', icon: '🎯' },
    { id: 'performance', label: 'Performance', icon: '⚡' },
    { id: 'response-time', label: 'Response Time', icon: '⏱️' },
    { id: 'weekly-events', label: 'Weekly Events', icon: '📅' },
    { id: 'positive-feedback', label: 'Positive Feedback', icon: '👍' },
    { id: 'calendar', label: 'Calendar', icon: '📆' }
  ];
  
  selectView(viewId: string) {
    this.viewSelected.emit(viewId);
  }
}


