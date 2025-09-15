# Smart Note & Task Management App

A comprehensive Android note-taking and task management application built with Kotlin, featuring calendar integration, smart scheduling, authentication, and modern UI design with Appwrite backend integration.

## 📱 Features

### Core Functionality
- **Note Management**: Create, edit, delete, and organize notes with rich text support
- **Task Management**: Complete todo system with status tracking (TODO, IN_PROGRESS, COMPLETED, CANCELLED, ON_HOLD)
- **Calendar Integration**: Day and week view calendar with task scheduling
- **Smart Scheduling**: Intelligent task scheduling with time slots and reminders
- **Authentication**: Secure user authentication via Appwrite
- **Statistics & Notifications**: Task completion tracking and notification system

### Calendar Features
- **Dual View Modes**: Switch between Day and Week views
- **Interactive Calendar**: Click to select dates and navigate through weeks
- **Task Visualization**: 
  - All-day tasks displayed horizontally
  - Timed tasks shown in timeline format
  - Event indicators on calendar days
- **Real-time Updates**: Live task updates and status changes

### Advanced Features
- **Status Management**: Comprehensive task status system
- **Time-based Organization**: Tasks organized by creation, due, and reminder times
- **Modern UI**: Material Design with custom styling and animations
- **Responsive Design**: Adaptive layouts for different screen sizes

## 🏗️ Architecture

### Project Structure
```
app/
├── src/main/java/com/example/noteapp/
│   ├── fragment/           # UI Fragments
│   │   ├── CalendarFragment.kt
│   │   ├── BottomDialogFragment.kt
│   │   └── [other fragments]
│   ├── adapter/            # RecyclerView Adapters
│   │   ├── CalendarTodoAdapter.kt
│   │   ├── TimeSlotAdapter.kt
│   │   ├── DayTaskAdapter.kt
│   │   └── TimelineScheduleAdapter.kt
│   ├── model/              # Data Models
│   │   ├── ToDo.kt
│   │   ├── TodoStatus.kt
│   │   └── TimeSlot.kt
│   ├── viewmodel/          # ViewModels
│   │   └── CalendarViewModel.kt
│   └── [other packages]
├── res/                    # Resources
│   ├── layout/             # XML layouts
│   ├── drawable/           # Graphics and icons
│   ├── values/             # Colors, strings, dimensions
│   └── [other resource folders]
└── build.gradle.kts        # Module build configuration
```

### Key Components

#### CalendarFragment.kt
The main calendar interface featuring:
- **ViewMode System**: Toggles between DAY and WEEK views
- **Date Navigation**: Week/day navigation with intuitive controls
- **Task Display**: Multiple RecyclerViews for different task types
- **Interactive Calendar**: Clickable day selection with visual feedback
- **Status Management**: Task status toggling and updates

```kotlin
enum class ViewMode {
    DAY, WEEK
}
```

#### Adapters
- **CalendarTodoAdapter**: Handles all-day tasks in horizontal layout
- **TimeSlotAdapter**: Manages time-based task slots
- **DayTaskAdapter**: Day view task display
- **TimelineScheduleAdapter**: Modern timeline view for scheduled tasks

#### Data Models
```kotlin
// Todo item with comprehensive status system
data class ToDo(
    val id: String,
    val title: String,
    val description: String?,
    val status: TodoStatus,
    val createdTime: String,
    val dueTime: String?,
    val reminderTime: String?
)

enum class TodoStatus {
    TODO, IN_PROGRESS, COMPLETED, CANCELLED, ON_HOLD
}
```

## 🚀 Getting Started

### Prerequisites
- Android Studio Arctic Fox or later
- Minimum SDK: API 21 (Android 5.0)
- Target SDK: API 34
- Kotlin 1.9+
- Gradle 8.0+

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd Lea_task
   ```

2. **Setup Appwrite Backend**
   ```bash
   # Run the Appwrite setup script
   setup-appwrite.bat
   ```

3. **Configure Appwrite**
   - Update `appwrite.config.json` with your project settings:
   ```json
   {
     "projectId": "your-project-id",
     "endpoint": "https://cloud.appwrite.io/v1",
     "databaseId": "your-database-id",
     "collectionId": "your-collection-id"
   }
   ```

4. **Open in Android Studio**
   - File → Open → Select the `Lea_task` directory
   - Sync project with Gradle files

5. **Build and Run**
   ```bash
   ./gradlew build
   ./gradlew installDebug
   ```

## 📋 Usage

### Calendar Navigation
1. **Switch Views**: Use Day/Week toggle buttons
2. **Navigate**: Use previous/next week buttons
3. **Select Dates**: Click on any day in the week view
4. **Add Tasks**: Use the floating action button (FAB)

### Task Management
1. **Create Tasks**: Tap FAB → Fill in task details
2. **Edit Tasks**: Tap on any existing task
3. **Change Status**: Use status toggle buttons
4. **Time Management**: Set due dates and reminder times

### Status Workflow
```
TODO → IN_PROGRESS → COMPLETED
  ↓         ↓           ↓
CANCELLED ← ON_HOLD ←  TODO
```

## 🛠️ Technical Implementation

### Key Features Implementation

#### Calendar View Modes
```kotlin
private fun setViewMode(viewMode: ViewMode) {
    currentViewMode = viewMode
    
    if (viewMode == ViewMode.DAY) {
        selectedDate = Calendar.getInstance() // Reset to today
        currentWeekStart = getWeekStart(selectedDate)
        loadTodosForDate(selectedDate)
    }
    
    updateToggleButtons()
    updateUI()
}
```

#### Task Filtering by Time
```kotlin
private fun hasSpecificTime(todo: ToDo): Boolean {
    val timeString = when {
        !todo.reminderTime.isNullOrEmpty() -> todo.reminderTime
        !todo.dueTime.isNullOrEmpty() -> todo.dueTime
        else -> todo.createdTime
    }
    
    return timeString?.contains(" ") == true &&
            timeString.split(" ").size >= 2 &&
            timeString.split(" ")[1].contains(":")
}
```

#### Date Utilities
```kotlin
private val dateFormatter = SimpleDateFormat("dd/MM/yyyy", Locale.getDefault())
private val monthYearFormatter = SimpleDateFormat("MMMM, dd", Locale.getDefault())

private fun isSameDay(date1: Calendar, date2: Calendar): Boolean {
    return date1.get(Calendar.YEAR) == date2.get(Calendar.YEAR) &&
            date1.get(Calendar.DAY_OF_YEAR) == date2.get(Calendar.DAY_OF_YEAR)
}
```

## 🔧 Appwrite Backend Setup

### Authentication Integration
The app uses Appwrite for user authentication and data storage:

1. **User Registration & Login**
   - Email/password authentication
   - Session management
   - Secure token handling

2. **Database Configuration**
   - Collections for todos, users, and settings
   - Real-time synchronization
   - Offline support

3. **Security Rules**
   - User-specific data access
   - Proper permissions setup
   - Data validation

### Smart Scheduling System

#### Features
- **Intelligent Time Slots**: Automatic time slot generation
- **Conflict Detection**: Overlapping task detection
- **Priority Scheduling**: High-priority task placement
- **Reminder System**: Automated notifications

#### Implementation
```kotlin
private fun generateTimeSlots(): List<TimeSlot> {
    val slots = mutableListOf<TimeSlot>()
    for (hour in 0..23) {
        slots.add(TimeSlot(hour, formatHourToDisplayTime(hour)))
    }
    return slots
}
```

## 📊 Statistics & Notifications

### Task Analytics
- **Completion Rates**: Daily, weekly, monthly statistics
- **Productivity Metrics**: Task completion trends
- **Time Tracking**: Average completion times
- **Status Distribution**: Visual breakdown of task statuses

### Notification System
- **Reminder Notifications**: Time-based task reminders
- **Status Updates**: Task completion notifications
- **Daily Summaries**: End-of-day task summaries
- **Achievement Notifications**: Productivity milestones

## 🎨 UI/UX Features

### Visual Elements
- **Material Design**: Modern UI following Material Design principles
- **Custom Drawables**: Custom backgrounds for buttons and selections
- **Color Theming**: Consistent color scheme throughout the app
- **Responsive Layouts**: Adaptive UI for different screen sizes

### Interactive Elements
- **Toggle Buttons**: Smooth transitions between view modes
- **Day Selection**: Visual feedback for selected dates
- **Status Indicators**: Color-coded task status representation
- **Timeline View**: Modern timeline layout for scheduled tasks

### Custom UI Components
```kotlin
// Custom day selection with visual feedback
private fun updateWeekView() {
    dayLayouts.forEachIndexed { index, dayLayout ->
        // Highlight selected day
        if (isSameDay(tempDate, selectedDate)) {
            dayLayout.setBackgroundResource(R.drawable.bg_selected_day)
            dayNumberText.setTextColor(ContextCompat.getColor(requireContext(), android.R.color.white))
        }
        // Highlight current day
        else if (isSameDay(tempDate, today)) {
            dayNumberText.background = ContextCompat.getDrawable(requireContext(), R.drawable.bg_current_day)
        }
    }
}
```

## 🚦 Testing & Quality Assurance

### Test Coverage
- **Unit Tests**: ViewModel logic testing
- **UI Tests**: Critical user flow validation
- **Integration Tests**: Appwrite connectivity testing
- **Performance Tests**: Large dataset handling

### Running Tests
```bash
# Unit tests
./gradlew testDebugUnitTest

# Instrumented tests
./gradlew connectedDebugAndroidTest

# Generate coverage report
./gradlew createDebugCoverageReport
```

### Code Quality
- **Lint Checks**: Android lint rules enforcement
- **Code Style**: Kotlin coding conventions
- **Static Analysis**: Code smell detection
- **Performance Monitoring**: Memory and CPU usage tracking

## 🔒 Security & Privacy

### Authentication Security
- **Encrypted Sessions**: Secure token storage
- **Password Security**: Bcrypt hashing
- **Session Management**: Automatic timeout handling
- **API Security**: Request validation and rate limiting

### Data Protection
- **Local Encryption**: SQLite database encryption
- **Network Security**: HTTPS enforcement
- **Privacy Compliance**: GDPR-ready data handling
- **User Consent**: Clear privacy policy implementation

## 📱 Platform Compatibility

### Android Support
- **Minimum SDK**: API 21 (Android 5.0 Lollipop)
- **Target SDK**: API 34 (Android 14)
- **Architecture Support**: ARM64, x86_64
- **Screen Sizes**: Phone, tablet, foldable support

### Performance Optimizations
- **Memory Management**: Efficient bitmap handling
- **Background Processing**: WorkManager integration
- **Database Optimization**: Indexed queries
- **Network Efficiency**: Request caching and batching

## 🔄 Migration & Updates

### Data Migration
The app includes automatic migration support for:
- **Database Schema Updates**: Seamless version upgrades
- **User Data Preservation**: Zero data loss migration
- **Backward Compatibility**: Support for older app versions
- **Cloud Sync**: Automatic cloud data synchronization

### Version Management
```kotlin
// Database version management
private const val DATABASE_VERSION = 3

override fun onUpgrade(db: SQLiteDatabase, oldVersion: Int, newVersion: Int) {
    when (oldVersion) {
        1 -> upgradeToVersion2(db)
        2 -> upgradeToVersion3(db)
    }
}
```

## 🤝 Contributing

### Development Workflow
1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Code Guidelines
- Follow Kotlin coding standards
- Add comprehensive documentation
- Include unit tests for new features
- Ensure UI/UX consistency
- Update README for significant changes

### Development Setup
```bash
# Install pre-commit hooks
./gradlew installGitHooks

# Run code formatting
./gradlew ktlintFormat

# Validate code style
./gradlew ktlintCheck
```

## 📖 API Documentation

### Appwrite Integration
```kotlin
// Initialize Appwrite client
private val client = Client(context)
    .setEndpoint("https://cloud.appwrite.io/v1")
    .setProject("your-project-id")

// Database operations
private val databases = Databases(client)
private val account = Account(client)
```

### Local Database Schema
```sql
CREATE TABLE todos (
    id TEXT PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    status TEXT NOT NULL,
    created_time TEXT NOT NULL,
    due_time TEXT,
    reminder_time TEXT,
    user_id TEXT NOT NULL
);
```

## 🐛 Troubleshooting

### Common Issues

#### Calendar Not Loading
- **Issue**: Tasks not appearing in calendar view
- **Solution**: Check Appwrite connection and sync status
- **Debug**: Enable logging in CalendarViewModel

#### Authentication Problems
- **Issue**: Login failures or session timeouts
- **Solution**: Verify Appwrite project configuration
- **Debug**: Check network connectivity and API keys

#### Performance Issues
- **Issue**: Slow calendar scrolling or task loading
- **Solution**: Enable database indexing and optimize queries
- **Debug**: Use Android Profiler to identify bottlenecks

### Debug Mode
```kotlin
// Enable debug logging
private const val DEBUG_MODE = BuildConfig.DEBUG

if (DEBUG_MODE) {
    Log.d("CalendarFragment", "Loading todos for date: $dateString")
}
```

## 📄 License

This project is licensed under the MIT License:

```
MIT License

Copyright (c) 2025 Smart Note App

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

## 📞 Support & Contact

### Getting Help
- 📚 **Documentation**: Check this README and inline code comments
- 🐛 **Bug Reports**: Create an issue with detailed reproduction steps
- 💡 **Feature Requests**: Open an issue with your enhancement proposal
- 📧 **Direct Contact**: [your-email@example.com]

### Community
- **Contributors**: Open source contributors welcome
- **Feedback**: User feedback and suggestions appreciated
- **Updates**: Follow the repository for latest updates

## 🔄 Roadmap & Future Features

### Planned Enhancements
- **Recurring Tasks**: Support for repeating todos
- **Task Categories**: Organizational tagging system
- **Advanced Notifications**: Smart notification scheduling
- **Offline Mode**: Complete offline functionality
- **Multi-language**: Internationalization support
- **Team Collaboration**: Shared todo lists and calendars
- **Voice Commands**: Voice-to-text task creation
- **Widget Support**: Home screen widgets
- **Export/Import**: Data backup and restore features
- **Dark Mode**: Complete dark theme implementation

### Version History
- **v1.0** (Current): Core calendar and task management
- **v1.1** (Planned): Enhanced notifications and statistics
- **v2.0** (Future): Team collaboration features

---

**Built with ❤️ using Kotlin and Android Jetpack**

*Last updated: September 15, 2025*