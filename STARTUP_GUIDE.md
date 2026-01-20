# Haramaya University School System - Startup Guide

## 🚀 Quick Start

### 1. Prerequisites
- ✅ Java 8 or higher installed
- ✅ PostgreSQL database (optional - app works with demo data)
- ✅ JavaFX libraries in classpath

### 2. Database Setup (Optional)
```sql
-- Run this in PostgreSQL to set up database
-- File: database_setup.sql

CREATE DATABASE school_management;
-- Then run the full database_setup.sql script
```

### 3. Start Application
```bash
# Navigate to project directory
cd your-project-directory

# Compile (if needed)
javac -cp "lib/*" src/Main.java src/controllers/*.java src/services/*.java src/models/*.java

# Run application
java -cp "src;lib/*" Main
```

## 🔐 Login Credentials

### Demo Accounts (Always Work)
| Role | Username | Password |
|------|----------|----------|
| **Student** | `student` | `student123` |
| **Teacher** | `teacher` | `teacher123` |
| **Administrator** | `admin` | `admin123` |

### Database Accounts (If Database Connected)
| Role | Username | Password | Student ID |
|------|----------|----------|------------|
| Student | `ahmed.hassan` | `password123` | STU001 |
| Student | `fatima.ali` | `password123` | STU002 |
| Student | `mohammed.ibrahim` | `password123` | STU003 |

## 🎯 Features by Role

### 👨‍🎓 Student Dashboard
- **My Courses**: View enrolled courses with teacher info
- **My Marks**: Check grades and academic performance
- **My Profile**: View personal information and GPA
- **Real-time Data**: Connected to database for live updates

### 👨‍🏫 Teacher Dashboard
- **Manage Classes**: View assigned courses
- **Student Management**: Add/view students
- **Grade Entry**: Enter and update student marks
- **Reports**: Generate academic reports

### 👨‍💼 Administrator Dashboard
- **User Management**: Add students and teachers
- **System Overview**: View statistics and counts
- **Database Management**: Monitor system health
- **Reports**: Generate comprehensive reports

## 🔧 Troubleshooting

### Login Issues
**Problem**: Login button doesn't work
**Solution**: 
1. Check console for error messages
2. Verify FXML files exist in `src/ui/` directory
3. Ensure JavaFX is in classpath

**Problem**: "FXML file not found"
**Solution**:
1. Verify file structure:
   ```
   src/
   ├── ui/
   │   ├── login.fxml
   │   ├── student.fxml
   │   ├── admin.fxml
   │   └── teacher.fxml
   └── controllers/
       └── LoginController.java
   ```

### Database Issues
**Problem**: Database connection failed
**Solution**: App will work with demo data. To fix:
1. Install PostgreSQL
2. Create database: `school_management`
3. Run `database_setup.sql`
4. Update credentials in `DBConnection.java`

**Problem**: No courses/marks showing
**Solution**:
1. Run database setup script
2. Check if sample data was inserted
3. Verify student grade matches course grade levels

### Application Crashes
**Problem**: JavaFX errors
**Solution**:
1. Ensure JavaFX is in classpath
2. Check Java version compatibility
3. Verify all FXML files are valid XML

## 📁 Project Structure

```
Haramaya-University-School-System/
├── src/
│   ├── Main.java                    # Application entry point
│   ├── controllers/                 # UI Controllers
│   │   ├── LoginController.java     # ✅ Fixed login system
│   │   ├── StudentController.java   # ✅ Complete student dashboard
│   │   ├── AdminController.java     # ✅ Admin management
│   │   └── TeacherController.java   # Teacher functionality
│   ├── services/                    # Business Logic
│   │   ├── ServiceManager.java      # ✅ Service provider
│   │   ├── SchoolService.java       # ✅ Database operations
│   │   └── DBConnection.java        # Database connection
│   ├── models/                      # Data Models
│   │   ├── Student.java            # Student entity
│   │   ├── Teacher.java            # Teacher entity
│   │   ├── Course.java             # Course entity
│   │   └── Mark.java               # Mark entity
│   ├── ui/                         # FXML Files
│   │   ├── login.fxml              # ✅ Fixed login interface
│   │   ├── student.fxml            # ✅ Complete student dashboard
│   │   ├── admin.fxml              # Admin interface
│   │   └── teacher.fxml            # Teacher interface
│   └── test/                       # Test Classes
│       ├── LoginSystemTest.java    # ✅ Login system tests
│       └── StudentDashboardTest.java # Student functionality tests
├── database_setup.sql              # ✅ Complete database setup
├── lib/                           # External libraries
│   └── postgresql-42.7.3.jar     # PostgreSQL driver
└── README.md                      # Project documentation
```

## ✅ What's Fixed

### 🔐 Login System
- ✅ **Complete rewrite** of LoginController
- ✅ **Modern UI** with proper styling
- ✅ **Error handling** with clear messages
- ✅ **Demo credentials** pre-filled
- ✅ **Database integration** with fallback to demo data
- ✅ **Proper navigation** to role-specific dashboards

### 👨‍🎓 Student Dashboard
- ✅ **Tabbed interface** (Courses, Marks, Profile)
- ✅ **Real-time data** from database
- ✅ **GPA calculation** and display
- ✅ **Course enrollment** by grade level
- ✅ **Academic performance** tracking
- ✅ **Professional UI** design

### 🗄️ Database Integration
- ✅ **ServiceManager** for centralized service access
- ✅ **Enhanced SchoolService** with student-specific methods
- ✅ **Automatic connection testing** on startup
- ✅ **Sample data** for immediate testing
- ✅ **Error handling** with graceful fallbacks

### 🎨 User Interface
- ✅ **Modern design** with consistent styling
- ✅ **Responsive layouts** that work on different screen sizes
- ✅ **Professional color scheme** (Blue/Purple theme)
- ✅ **Clear navigation** and user feedback
- ✅ **Error messages** and status indicators

## 🚀 Running the Application

### Method 1: Direct Java Execution
```bash
# From project root directory
java -cp "src;lib/postgresql-42.7.3.jar" Main
```

### Method 2: IDE Execution
1. Open project in your IDE (NetBeans, IntelliJ, Eclipse)
2. Add `postgresql-42.7.3.jar` to classpath
3. Run `Main.java`

### Method 3: Test First
```bash
# Test the system before running
java -cp "src;lib/*" test.LoginSystemTest
java -cp "src;lib/*" test.StudentDashboardTest
```

## 📞 Support

If you encounter issues:

1. **Check Console Output**: Look for error messages
2. **Run Tests**: Use provided test classes
3. **Verify Setup**: Follow this guide step by step
4. **Database Optional**: App works without database

## 🎉 Success Indicators

When everything works correctly, you should see:

```
=== Starting Haramaya University School System ===
✅ Database connection successful!
Loading login interface...
✅ Login interface loaded successfully!
```

Then you can login with any demo credentials and access the full system!

---

**The login system and student dashboard are now fully functional! 🎉**