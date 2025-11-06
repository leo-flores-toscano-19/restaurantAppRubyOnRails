import { Component, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { LeftPanelComponent } from '../layout/left-panel/left-panel.component';
import { RightPanelComponent } from '../layout/right-panel/right-panel.component';
import { SalesViewComponent } from '../views/sales-view/sales-view.component';
import { DeliveriesViewComponent } from '../views/deliveries-view/deliveries-view.component';
import { CriticalIssuesViewComponent } from '../views/critical-issues-view/critical-issues-view.component';
import { PosIssuesViewComponent } from '../views/pos-issues-view/pos-issues-view.component';
import { PromotionsViewComponent } from '../views/promotions-view/promotions-view.component';
import { PerformanceViewComponent } from '../views/performance-view/performance-view.component';
import { ResponseTimeViewComponent } from '../views/response-time-view/response-time-view.component';
import { WeeklyEventsViewComponent } from '../views/weekly-events-view/weekly-events-view.component';
import { PositiveFeedbackViewComponent } from '../views/positive-feedback-view/positive-feedback-view.component';
import { CalendarViewComponent } from '../views/calendar-view/calendar-view.component';
import { ChatViewComponent, ChatMessage } from '../views/chat-view/chat-view.component';
import { AboutViewComponent } from '../views/about-view/about-view.component';

@Component({
  selector: 'app-dashboard',
  standalone: true,
  imports: [
    CommonModule,
    LeftPanelComponent,
    RightPanelComponent,
    SalesViewComponent,
    DeliveriesViewComponent,
    CriticalIssuesViewComponent,
    PosIssuesViewComponent,
    PromotionsViewComponent,
    PerformanceViewComponent,
    ResponseTimeViewComponent,
    WeeklyEventsViewComponent,
    PositiveFeedbackViewComponent,
    CalendarViewComponent,
    ChatViewComponent,
    AboutViewComponent
  ],
  templateUrl: './dashboard.component.html',
  styleUrl: './dashboard.component.css'
})
export class DashboardComponent {
  currentView = signal<string>('sales');
  chatHistory: ChatMessage[] = [];
  
  setView(view: string) {
    this.currentView.set(view);
  }
  
  onChatMessageAdded(message: ChatMessage) {
    // If agent changed message, clear history first
    if (message.agent === 'System' && message.response === 'Agent changed. Chat cleared.') {
      this.chatHistory = [message];
    } else {
      this.chatHistory.push(message);
    }
  }
  
  onClearChat() {
    this.chatHistory = [];
  }
}


