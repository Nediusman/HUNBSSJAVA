# Database Connection Setup Guide

## Prerequisites

1. **PostgreSQL Database** - Install PostgreSQL on your system
2. **PostgreSQL JDBC Driver** - Download `postgresql-42.7.3.jar` and add to your project classpath

## Step 1: Database Configuration

Update the database credentials in `src/services/DBConnection.java`:

```java
private static final String URL = "jdbc:postgresql://localhost:5432/school_management";
private static final String USERNAME = "postgres";
private static final String PASSWORD = "your_actual_password"; // CHANGE THIS!
```

## Step 2: Create Database and Tables

1. Open PostgreSQL command line or pgAdmin
2. Create the database:
   ```sql
   CREATE DATABASE school_management;
   ```
3. Run the SQL script: `database_setup.sql`

## Step 3: Add PostgreSQL Driver to Project

### For NetBeans:
1. Right-click your project → Properties
2. Go to Libraries → Classpath
3. Add JAR/Folder → Select `postgresql-42.7.3.jar`

### For IntelliJ IDEA:
1. File → Project Structure → Libraries
2. Add → Java → Select `postgresql-42.7.3.jar`

### For Eclipse:
1. Right-click project → Properties → Java Build Path
2. Libraries → Add External JARs → Select `postgresql-42.7.3.jar`

## Step 4: Test Connection

Run the test class to verify everything works:

```bash
java test.DatabaseConnectionTest
```

## How It Works

### Architecture Overview

```
Controllers (UI) 
    ↓
ServiceManager (Singleton)
    ↓
SchoolService (Database Operations)
    ↓
DBConnection (PostgreSQL Connection)
```

### Automatic Service Injection

Your controllers now automatically get database access:

1. **ServiceManager** - Singleton that provides services
2. **Auto-initialization** - Controllers get `SchoolService` in their `initialize()` method
3. **Real-time data** - Admin dashboard shows actual database counts

### Key Files Updated

- `AddStudentController.java` - Now connects to database automatically
- `AdminController.java` - Shows real database statistics
- `ServiceManager.java` - NEW: Manages all services
- `Main.java` - Tests database connection on startup

## Troubleshooting

### Connection Failed
- Check PostgreSQL is running
- Verify database name, username, password
- Ensure PostgreSQL driver is in classpath

### Tables Don't Exist
- Run `database_setup.sql` script
- Check database name matches in connection string

### Permission Denied
- Verify PostgreSQL user has correct permissions
- Try connecting with pgAdmin first

## Usage

Once connected, your application will:
- ✅ Save students to PostgreSQL database
- ✅ Display real student/teacher counts
- ✅ Persist data between application runs
- ✅ Show connection status on startup

The `AddStudentController` is now fully connected to your database!