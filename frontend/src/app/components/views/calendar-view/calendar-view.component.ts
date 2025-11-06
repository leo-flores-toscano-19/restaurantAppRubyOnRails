import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ApiService } from '../../../services/api.service';

interface CalendarDay {
  date: string;
  day: string;
  isToday: boolean;
}

interface CalendarEvent {
  title: string;
  description: string;
  type: string;
  date: string;
}

interface CalendarData {
  monthName: string;
  year: number;
  days: CalendarDay[];
  events: CalendarEvent[];
}

@Component({
  selector: 'app-calendar-view',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './calendar-view.component.html',
  styleUrl: './calendar-view.component.css'
})
export class CalendarViewComponent implements OnInit {
  calendarData: CalendarData | null = null;
  loading = true;
  error: string | null = null;
  selectedEvent: CalendarEvent | null = null;
  weekDays = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
  
  constructor(private apiService: ApiService) {}
  
  ngOnInit() {
    this.loadCalendarData();
  }
  
  loadCalendarData() {
    this.loading = true;
    this.error = null;
    
    this.apiService.getCalendarData().subscribe({
      next: (data) => {
        this.calendarData = data;
        this.loading = false;
      },
      error: (err) => {
        this.error = 'Failed to load calendar data';
        this.loading = false;
        console.error(err);
      }
    });
  }
  
  getEventsForDate(date: string): CalendarEvent[] {
    if (!this.calendarData || !date) return [];
    return this.calendarData.events.filter(event => event.date === date);
  }
  
  onDateClick(date: string) {
    const events = this.getEventsForDate(date);
    if (events.length > 0) {
      this.selectedEvent = events[0]; // Show first event if multiple
    }
  }
  
  onEventClick(event: CalendarEvent, e: Event) {
    e.stopPropagation();
    this.selectedEvent = event;
  }
  
  closeModal() {
    this.selectedEvent = null;
  }
  
  formatDate(date: string): string {
    if (!date) return '';
    const d = new Date(date);
    return d.toLocaleDateString('en-US', {
      weekday: 'long',
      year: 'numeric',
      month: 'long',
      day: 'numeric'
    });
  }
  
  getEventTypeClass(type: string): string {
    switch(type) {
      case 'meeting':
        return 'bg-blue-100 text-blue-800';
      case 'task':
        return 'bg-yellow-100 text-yellow-800';
      case 'promo':
        return 'bg-green-100 text-green-800';
      default:
        return 'bg-gray-100 text-gray-800';
    }
  }
}
