import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ApiService } from '../../../services/api.service';

interface WeeklyEvent {
  id?: number;
  eventName?: string;
  date?: string;
  storeName?: string;
  description?: string;
  type?: string;
}

@Component({
  selector: 'app-weekly-events-view',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './weekly-events-view.component.html',
  styleUrl: './weekly-events-view.component.css'
})
export class WeeklyEventsViewComponent implements OnInit {
  events: WeeklyEvent[] = [];
  loading = true;
  error: string | null = null;
  
  constructor(private apiService: ApiService) {}
  
  ngOnInit() {
    this.loadEvents();
  }
  
  loadEvents() {
    this.loading = true;
    this.error = null;
    
    this.apiService.getWeeklyEvents().subscribe({
      next: (data) => {
        this.events = data.events || data.weeklyEvents || [];
        this.loading = false;
      },
      error: (err) => {
        this.error = 'Failed to load weekly events';
        this.loading = false;
        console.error(err);
      }
    });
  }
}

