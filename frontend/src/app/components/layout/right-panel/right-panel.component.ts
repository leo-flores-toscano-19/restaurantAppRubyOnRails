import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-right-panel',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './right-panel.component.html',
  styleUrl: './right-panel.component.css'
})
export class RightPanelComponent {
  // Code Red/Green section data
  codeRedItems = [
    { label: 'Critical Issues', count: 0, status: 'red' },
    { label: 'POS Issues', count: 0, status: 'red' }
  ];
  
  codeGreenItems = [
    { label: 'All Systems', count: 0, status: 'green' }
  ];
  
  // Promos per Store section
  promosPerStore = [
    { store: 'Downtown Flagship', count: 0 },
    { store: 'Westside Mall', count: 0 },
    { store: 'Eastside Plaza', count: 0 }
  ];
}


