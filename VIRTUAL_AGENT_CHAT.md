# Virtual Agent Chat Implementation

## Overview

The Virtual Agent chat feature has been fully implemented to match the original Boxlang application. This document explains the implementation details and how the chat system works.

## Architecture

### Components

1. **Left Panel Component** (`left-panel.component.ts`)
   - Contains the Virtual Agent form
   - Handles user input and form submission
   - Manages agent selection and question submission
   - Emits events to dashboard for chat management

2. **Chat View Component** (`chat-view.component.ts`)
   - Displays chat history
   - Shows user messages, bot responses, and error messages
   - Provides clear chat functionality
   - Receives chat history as input from dashboard

3. **Dashboard Component** (`dashboard.component.ts`)
   - Manages chat history state
   - Routes between different views including chat view
   - Handles chat message events from left panel
   - Clears chat history when requested

## Virtual Agent Form (Left Panel)

### Location
The Virtual Agent section is located at the bottom of the left panel, below the Reports navigation menu.

### Form Fields

1. **Agent Selection Dropdown**
   - Options:
     - "Application Issues" - For application-related questions
     - "Ticket Status" - For ticket status inquiries
     - "Help with configuration" - For configuration assistance
   - Default: "Application Issues"

2. **Question Input Field**
   - Text input for user questions
   - Disabled during processing
   - Placeholder: "Type your question here..."

3. **Submit Button**
   - Label: "Start Chat"
   - Shows loading spinner when processing
   - Disabled during processing

### Form Behavior

- **On Submit:**
  1. Validates that question is not empty
  2. Checks if agent has changed (clears chat if changed)
  3. Switches view to "chat" automatically
  4. Adds user message to chat history
  5. Calls appropriate API endpoint based on selected agent
  6. Adds bot response to chat history
  7. Clears question input field
  8. Handles errors gracefully

- **Agent Change Detection:**
  - If user changes agent between submissions, chat history is cleared
  - System message is added: "Agent changed. Chat cleared."

## API Endpoints

### Application Issues
- **Endpoint:** `POST /api/ApplicationIssue/getApplicationIssue`
- **Returns:** Random application issue response from JSON data
- **Response Format:** `{ "response": "..." }`
- **Retry Logic:** If same response is returned, automatically retries once

### Ticket Status
- **Endpoint:** `POST /api/TicketStatus/getTicketStatus`
- **Returns:** First ticket status from JSON data
- **Response Format:** `{ "response": "...", "type": "...", "id": ... }`

### Help with Configuration
- **Endpoint:** `POST /api/Configuration/getConfiguration`
- **Returns:** First configuration entry from JSON data
- **Response Format:** `{ "response": "...", "type": "...", "id": ... }`

## Chat View

### Display Features

1. **Chat History List**
   - Scrollable container showing all messages
   - Messages displayed in chronological order
   - Color-coded by message type:
     - **Blue background:** User messages
     - **Green background:** Bot responses
     - **Red background:** Error messages

2. **Message Format**
   - **Header:** Shows sender name and timestamp
     - User messages: "You" + timestamp
     - Bot messages: Agent name + timestamp
     - Error messages: "System" + timestamp
   - **Body:** Message content
     - User: Question text
     - Bot: Response text
     - Error: Error message

3. **Empty State**
   - Shows message when no chat history exists
   - Text: "No chat messages yet. Start a conversation from the Virtual Agent section."

4. **Clear Chat Button**
   - Located in header
   - Clears all chat history
   - Resets chat to empty state

## Data Flow

```
User Input (Left Panel)
    ↓
Form Submission
    ↓
Agent Selection Check
    ↓
Switch to Chat View
    ↓
Add User Message to History
    ↓
API Call (based on agent)
    ↓
Parse Response
    ↓
Add Bot Message to History
    ↓
Display in Chat View
```

## Chat Message Interface

```typescript
interface ChatMessage {
  type: 'user' | 'bot' | 'error';
  agent?: string;           // Agent name (for bot messages)
  question?: string;        // User question (for user messages)
  response?: string;        // Bot response (for bot messages)
  message?: string;         // Error message (for error messages)
  timestamp: Date;         // Message timestamp
}
```

## Error Handling

1. **API Errors:**
   - Catches and logs errors
   - Displays error message in chat
   - Error messages have red background
   - User can continue chatting after errors

2. **Empty Responses:**
   - Default fallback message: "I apologize, but I could not process your request at this time."
   - Handles missing response fields gracefully

3. **Network Issues:**
   - Error message displayed to user
   - Processing state cleared
   - User can retry submission

## Styling

### Left Panel Virtual Agent Section
- **Background:** Gradient from indigo-500 to blue-600
- **Form Fields:** White/50 opacity background with blue borders
- **Submit Button:** Blue to indigo gradient
- **Hover Effects:** Enhanced opacity on interactive elements

### Chat View
- **Container:** White background with shadow
- **Messages:** Color-coded backgrounds with borders
- **Typography:** Clear hierarchy with timestamps
- **Spacing:** Comfortable padding and margins

## Key Features

1. **Automatic View Switching**
   - Automatically switches to chat view when user submits question
   - User doesn't need to manually navigate to chat

2. **Agent-Specific Responses**
   - Each agent type calls different API endpoint
   - Responses are contextually appropriate

3. **Chat Persistence**
   - Chat history persists during session
   - Cleared only when:
     - User clicks "Clear Chat" button
     - User changes agent type

4. **Loading States**
   - Submit button shows spinner during processing
   - Input field disabled during processing
   - Prevents duplicate submissions

5. **Retry Logic**
   - Application Issues agent retries if same response returned
   - Ensures variety in responses

## Usage Example

1. User selects "Application Issues" from dropdown
2. User types: "Why is my app slow?"
3. User clicks "Start Chat"
4. View automatically switches to chat
5. User message appears: "Why is my app slow?"
6. API is called and response received
7. Bot message appears with response from Application Issues data
8. User can continue conversation or change agent

## Technical Details

### Component Communication
- **Left Panel → Dashboard:** `chatMessageAdded` event
- **Dashboard → Chat View:** `chatHistory` input property
- **Chat View → Dashboard:** `clearChatEvent` output event

### State Management
- Chat history stored in Dashboard component
- Single source of truth for chat state
- Events used for communication between components

### API Service Integration
- Uses existing `ApiService` for HTTP calls
- Handles Observable to Promise conversion
- Proper error handling and response parsing

## Files Modified/Created

### Created Files
- `frontend/src/app/components/views/chat-view/chat-view.component.ts`
- `frontend/src/app/components/views/chat-view/chat-view.component.html`
- `frontend/src/app/components/views/chat-view/chat-view.component.css`

### Modified Files
- `frontend/src/app/components/layout/left-panel/left-panel.component.ts`
- `frontend/src/app/components/layout/left-panel/left-panel.component.html`
- `frontend/src/app/components/dashboard/dashboard.component.ts`
- `frontend/src/app/components/dashboard/dashboard.component.html`

## Testing the Chat

1. Start both servers (Rails on 3010, Angular on 3011)
2. Navigate to the application
3. Scroll to bottom of left panel
4. Select an agent from dropdown
5. Type a question
6. Click "Start Chat"
7. Verify chat view appears with messages
8. Try different agents
9. Test clear chat functionality
10. Test error handling (stop backend server temporarily)

## Future Enhancements (Optional)

- Add message timestamps with full date/time
- Add typing indicators
- Add message animations
- Add chat export functionality
- Add conversation history persistence (localStorage)
- Add multiple conversation threads
- Add agent avatars/icons

