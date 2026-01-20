# Student Dashboard Guide

## Overview

The Student Dashboard provides a comprehensive view for students to:
- ✅ View enrolled courses with teacher information
- ✅ Check marks and grades for all subjects
- ✅ Monitor GPA and academic performance
- ✅ Access profile information
- ✅ Real-time data from PostgreSQL database

## Features

### 1. Course Management
- **View Courses**: See all courses for your grade level
- **Teacher Information**: Know who teaches each course
- **Credit Hours**: View course credit information
- **Real-time Updates**: Data refreshes from database

### 2. Academic Performance
- **Marks Display**: View all your marks in a table format
- **Grade Letters**: See letter grades (A+, A, B+, etc.)
- **GPA Calculation**: Automatic GPA calculation
- **Semester Tracking**: Organized by semester and academic year

### 3. User Interface
- **Tabbed Interface**: Easy navigation between Courses, Marks, and Profile
- **Responsive Design**: Clean, modern interface
- **Color-coded Elements**: Visual hierarchy for better UX
- **Refresh Functionality**: Manual data refresh option

## Database Structure

### Tables Used
```sql
-- Students table
students (student_id, name, grade, section, username, password)

-- Courses table  
courses (course_id, course_name, teacher_id, grade_level, credits)

-- Marks table
marks (student_id, course_id, mark, grade_letter, semester, academic_year)

-- Teachers table
teachers (teacher_id, name, education_level, username, password)
```

### Key Relationships
- Students see courses matching their grade level
- Marks link students to courses with scores
- Teachers are associated with courses

## How to Use

### 1. Login as Student
```
Username: student
Password: student123
Role: Student
```

### 2. Navigate Dashboard
- **My Courses Tab**: View enrolled courses
- **My Marks Tab**: Check academic performance  
- **My Profile Tab**: Access profile and settings

### 3. View Data
- All data loads automatically from database
- Use "Refresh" button to update information
- Tables are sortable and searchable

## Technical Implementation

### Controller Features
```java
// Automatic service injection
@FXML
public void initialize() {
    this.schoolService = ServiceManager.getInstance().getSchoolService();
    setupTables();
    loadStudentData();
}

// Dynamic data loading
private void loadCourses() {
    List<Course> courses = schoolService.getCoursesForStudent(studentId);
    coursesTable.setItems(FXCollections.observableArrayList(courses));
}
```

### Database Integration
- **SchoolService Methods**:
  - `getCoursesForStudent(studentId)` - Get courses by grade
  - `getMarksForStudent(studentId)` - Get all student marks
  - `calculateGPA(studentId)` - Calculate current GPA
  - `getStudentByUsername(username)` - Login integration

### FXML Structure
```xml
<TabPane>
    <Tab text="My Courses">
        <TableView fx:id="coursesTable">
            <!-- Course columns -->
        </TableView>
    </Tab>
    <Tab text="My Marks">
        <TableView fx:id="marksTable">
            <!-- Mark columns -->
        </TableView>
    </Tab>
</TabPane>
```

## Testing

### Run Tests
```bash
# Test database connection and student data
java test.StudentDashboardTest

# Test full database functionality  
java test.DatabaseConnectionTest
```

### Expected Output
```
✅ Student Dashboard is ready!
✅ Courses: 3 found
✅ Marks: 3 found  
✅ GPA: 85.17
```

## Troubleshooting

### No Courses Showing
1. Check if `grade_level` column exists in courses table
2. Verify student's grade matches course grade levels
3. Run database setup script with sample data

### No Marks Displaying
1. Ensure marks table has data for the student
2. Check foreign key relationships (student_id, course_id)
3. Verify marks table structure matches expected schema

### GPA Shows 0.00
1. Check if marks exist for the student
2. Verify mark values are numeric (not null)
3. Ensure proper data types in database

### Login Issues
1. Verify student exists in database
2. Check username/password combination
3. Ensure LoginController passes student data correctly

## Sample Data

The system includes sample data for testing:

**Students:**
- STU001: Ahmed Hassan (Grade 10)
- STU002: Fatima Ali (Grade 11)  
- STU003: Mohammed Ibrahim (Grade 12)

**Courses by Grade:**
- Grade 10: MATH101, PHYS101, ENG101
- Grade 11: MATH201, PHYS201, ENG201
- Grade 12: MATH301, PHYS301, ENG301

**Sample Marks:**
- All students have marks in their respective courses
- Grades range from B+ to A+
- GPA automatically calculated

## Future Enhancements

Potential improvements:
- 📊 Grade analytics and trends
- 📅 Assignment due dates
- 💬 Teacher messaging system
- 📱 Mobile-responsive design
- 🔔 Notification system
- 📈 Performance charts

The Student Dashboard is now fully functional with real database integration!