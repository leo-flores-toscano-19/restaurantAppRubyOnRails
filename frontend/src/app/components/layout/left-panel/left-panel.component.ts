import { Component, EventEmitter, Output } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ApiService } from '../../../services/api.service';
import { ChatMessage } from '../../views/chat-view/chat-view.component';

@Component({
  selector: 'app-left-panel',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './left-panel.component.html',
  styleUrl: './left-panel.component.css'
})
export class LeftPanelComponent {
  @Output() viewSelected = new EventEmitter<string>();
  @Output() chatMessageAdded = new EventEmitter<ChatMessage>();
  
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
  
  // Virtual Agent state
  selectedAgent: string = 'Application Issues';
  previousAgent: string = 'Application Issues';
  question: string = '';
  agents: string[] = ['Application Issues', 'Ticket Status', 'Help with configuration'];
  isProcessing: boolean = false;
  lastResponse: string = '';
  
  constructor(private apiService: ApiService) {}
  
  selectView(viewId: string) {
    this.viewSelected.emit(viewId);
  }
  
  async submitQuestion() {
    if (!this.question.trim()) return;
    
    // Clear chat if agent has changed since last submission
    if (this.selectedAgent !== this.previousAgent) {
      this.chatMessageAdded.emit({
        type: 'bot',
        agent: 'System',
        response: 'Agent changed. Chat cleared.',
        timestamp: new Date()
      });
      this.previousAgent = this.selectedAgent;
    }
    
    this.isProcessing = true;
    this.selectView('chat'); // Switch to chat view
    
    // Add user message to chat
    const userMessage: ChatMessage = {
      type: 'user',
      agent: this.selectedAgent,
      question: this.question,
      timestamp: new Date()
    };
    this.chatMessageAdded.emit(userMessage);
    
    try {
      const timestamp = Date.now();
      let response: any;
      
      // Route to appropriate endpoint based on selected agent
      let responseObservable;
      switch(this.selectedAgent) {
        case 'Application Issues':
          responseObservable = this.apiService.getApplicationIssue();
          break;
        case 'Ticket Status':
          responseObservable = this.apiService.getTicketStatus();
          break;
        case 'Help with configuration':
          responseObservable = this.apiService.getConfiguration();
          break;
        default:
          responseObservable = this.apiService.getApplicationIssue();
      }
      
      response = await new Promise((resolve, reject) => {
        responseObservable.subscribe({
          next: (data) => resolve(data),
          error: (err) => reject(err)
        });
      });
      
      // Parse response based on agent type
      let responseText = 'I apologize, but I could not process your request at this time.';
      
      if (this.selectedAgent === 'Application Issues') {
        responseText = response?.response || responseText;
      } else if (this.selectedAgent === 'Ticket Status') {
        responseText = response?.response || responseText;
      } else if (this.selectedAgent === 'Help with configuration') {
        responseText = response?.response || responseText;
      }
      
      // Retry if same response (only for Application Issues which can return random)
      if (responseText === this.lastResponse && this.selectedAgent === 'Application Issues') {
        const retryResponse = await new Promise((resolve, reject) => {
          this.apiService.getApplicationIssue().subscribe({
            next: (data) => resolve(data),
            error: (err) => reject(err)
          });
        }) as any;
        responseText = retryResponse?.response || responseText;
      }
      
      this.lastResponse = responseText;
      
      // Add bot message to chat
      const botMessage: ChatMessage = {
        type: 'bot',
        agent: this.selectedAgent,
        response: responseText,
        timestamp: new Date()
      };
      this.chatMessageAdded.emit(botMessage);
    } catch (error: any) {
      console.error('Error:', error);
      const errorMessage: ChatMessage = {
        type: 'error',
        message: 'Sorry, there was an error processing your request.',
        timestamp: new Date()
      };
      this.chatMessageAdded.emit(errorMessage);
    } finally {
      this.isProcessing = false;
      this.question = '';
    }
  }
}


