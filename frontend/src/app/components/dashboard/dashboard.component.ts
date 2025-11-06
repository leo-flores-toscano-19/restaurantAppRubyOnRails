import { Component, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { LeftPanelComponent } from '../layout/left-panel/left-panel.component';
import { RightPanelComponent } from '../layout/right-panel/right-panel.component';
import { SalesViewComponent } from '../views/sales-view/sales-view.component';

@Component({
  selector: 'app-dashboard',
  standalone: true,
  imports: [CommonModule, LeftPanelComponent, RightPanelComponent, SalesViewComponent],
  templateUrl: './dashboard.component.html',
  styleUrl: './dashboard.component.css'
})
export class DashboardComponent {
  currentView = signal<string>('sales');
  
  setView(view: string) {
    this.currentView.set(view);
  }
}


