import { Component, Input, Output, EventEmitter } from '@angular/core';
import { CommonModule, NgClass } from '@angular/common';

export interface ChatMessage {
  type: 'user' | 'bot' | 'error';
  agent?: string;
  question?: string;
  response?: string;
  message?: string;
  timestamp: Date;
}

@Component({
  selector: 'app-chat-view',
  standalone: true,
  imports: [CommonModule, NgClass],
  templateUrl: './chat-view.component.html',
  styleUrl: './chat-view.component.css'
})
export class ChatViewComponent {
  @Input() chatHistory: ChatMessage[] = [];
  @Output() clearChatEvent = new EventEmitter<void>();
  
  clearChat() {
    this.clearChatEvent.emit();
  }
  
  formatTime(timestamp: Date): string {
    return new Date(timestamp).toLocaleTimeString();
  }
}

