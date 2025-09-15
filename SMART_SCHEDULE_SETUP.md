# Smart Schedule - AI Todo Creation Setup Guide

## 🚀 Overview
The Smart Schedule feature allows users to create todos using natural language prompts powered by Google Gemini AI. Simply describe what you want to schedule, and the AI will automatically extract and create structured todo items.

## 📋 Features Implemented

### ✅ Core Functionality
- **Natural Language Processing**: Convert prompts like "Study math for 2 hours tomorrow at 3pm" into structured todos
- **Google Gemini AI**: Free AI provider for natural language understanding
- **Batch Todo Creation**: Generate multiple tasks from a single prompt
- **Smart Field Extraction**: Automatically extracts title, description, due time, duration, priority, and category
- **Conflict Detection**: Identifies scheduling conflicts with existing todos
- **Voice Input**: Use speech-to-text for hands-free todo creation

### ✅ UI Components
- **Smart Schedule Tab**: New 5th tab in main navigation
- **AI Input Interface**: Text input with quick action buttons and voice support
- **Preview System**: Review and edit AI-generated todos before creation
- **Configuration Panel**: Secure API key management for AI providers
- **Error Handling**: User-friendly error messages and loading states

### ✅ Integration
- **MVVM Architecture**: Follows existing app patterns with SmartScheduleViewModel
- **Appwrite Integration**: Uses existing repository for batch todo creation
- **Authentication**: Integrates with current user authentication system

## 🔧 Setup Instructions

### 1. Google Gemini API Key Setup
1. Visit [Google AI Studio](https://makersuite.google.com/app/apikey)
2. Sign in with your Google account
3. Create a new API key (it's free!)
4. Copy the API key

### 2. In-App Configuration
1. Open the app and navigate to the "AI Schedule" tab
2. Tap "Setup Gemini AI" button
3. Tap "🔗 Get Free Gemini API Key" to open the website
4. Enter your Gemini API key
5. Tap "Save Configuration"

### 3. Start Creating Todos!
Once configured, you can start using natural language to create todos:
- "Meeting with John tomorrow at 2pm for 1 hour"
- "Study for math exam next Friday evening, high priority"
- "Buy groceries this weekend, should take 30 minutes"

### Advanced Examples
- "High priority: Finish project proposal by Friday 5pm, estimated 3 hours"
- "Schedule weekly team standup every Monday at 9am, 30 minutes, work category"
- "Plan study sessions for finals: Math on Tuesday 2pm, Physics on Wednesday 3pm, Chemistry on Thursday 2pm"

### Voice Input
1. Tap the 🎤 Voice button
2. Grant microphone permission if prompted
3. Speak your scheduling request clearly
4. Review the transcribed text and generate tasks

## 🎯 AI Prompt Tips

### What Works Well
- **Include time references**: "tomorrow", "next Monday", "at 3pm"
- **Specify duration**: "for 2 hours", "30 minutes", "1.5 hours"
- **Mention priority**: "high priority", "urgent", "low priority"
- **Add categories**: "study", "work", "personal", "health"
- **Be specific**: "Study chapter 5-7 for economics exam"

### What to Avoid
- Vague requests: "do something later"
- Missing time context: "study math" (when?)
- Conflicting information: "tomorrow yesterday at 3pm"

## 🔍 Features in Detail

### Smart Field Extraction
The AI automatically extracts:
- **Title**: Main task description
- **Description**: Additional context and details
- **Due Time**: When the task should be completed (ISO format)
- **Estimated Duration**: How long the task will take (in minutes)
- **Priority**: LOW, MEDIUM, HIGH, or URGENT
- **Category**: Subject/type classification
- **Reminder Time**: When to notify the user

### Preview and Edit System
1. AI generates todos from your prompt
2. Review all extracted information in the preview
3. Tap any task to edit details (future enhancement)
4. Confirm to create all tasks at once

### Conflict Detection
- Automatically checks for scheduling conflicts
- Warns if new tasks overlap with existing ones
- Shows conflicting tasks for user review
- Allows proceeding with creation despite conflicts

## 🛠️ Technical Implementation

### Dependencies Added
```kotlin
// AI and HTTP
implementation 'com.squareup.okhttp3:okhttp:4.12.0'
implementation 'com.google.code.gson:gson:2.10.1'

// Voice Input
implementation 'androidx.activity:activity-ktx:1.8.2'
```

### Key Components

#### 1. AI Services (`service/`)
- **AIService.kt**: Interface defining AI provider contract
- **GeminiService.kt**: Google Gemini Pro integration  
- **AIServiceFactory.kt**: Gemini API key management and service creation

#### 2. UI Components (`fragment/`, `adapter/`)
- **SmartScheduleFragment.kt**: Main UI with input, preview, and Gemini configuration
- **TodoPreviewAdapter.kt**: RecyclerView adapter for AI-generated todo preview

#### 3. ViewModel (`viewmodel/`)
- **SmartScheduleViewModel.kt**: Business logic, Gemini AI interaction, and state management

#### 4. Repository Extension (`appwrite/`)
- **AppwriteRepository.kt**: Added batch todo creation and conflict detection methods

### Security Considerations
- API keys stored in encrypted SharedPreferences
- No hardcoded credentials in source code
- User authentication required for todo creation
- Input validation and sanitization AI services

## 🚨 Troubleshooting

### Common Issues

#### "Please configure your AI API key first"
- Ensure you've entered a valid API key in the configuration panel
- Check that the API key has sufficient credits/quota

#### "Failed to generate todos"
- Try rephrasing your prompt more clearly
- Check your internet connection
- Verify API key is still valid

#### "Network Error"
- Check internet connectivity
- Verify firewall/proxy settings
- Try switching between WiFi and mobile data

#### Voice input not working
- Grant microphone permission in app settings
- Ensure device has speech recognition capability
- Try speaking more clearly and slowly

### Performance Tips
- Keep prompts concise but descriptive
- Use common time references (tomorrow, Monday, 3pm)
- Specify durations in hours/minutes
- Include priority and category keywords

## 🔄 Future Enhancements
- Individual task editing in preview mode
- Recurring task pattern recognition
- Smart scheduling optimization
- Integration with calendar apps
- Offline prompt queuing
- Custom AI prompt templates

## 📞 Support
If you encounter issues:
1. Check this setup guide
2. Verify API key configuration
3. Try different prompt phrasing
4. Check app permissions
5. Restart the app if needed

---

**The Smart Schedule feature is now fully integrated and ready to use! Start creating todos with natural language and experience the power of AI-assisted productivity.** 🎉
