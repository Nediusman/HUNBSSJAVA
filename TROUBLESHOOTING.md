# Troubleshooting Guide - FXML Not Found Error

## 🚨 Problem: "FXML file not found: /ui/login.fxml"

This error occurs when the application can't locate the FXML files. Here are the solutions:

## ✅ Solution 1: Check Your Current Directory

**Make sure you're running from the project root directory:**

```bash
# Check current directory
pwd  # Linux/Mac
echo %CD%  # Windows

# You should see something like:
# /path/to/Haramaya-University-School-System
# or
# C:\path\to\Haramaya-University-School-System
```

**The directory should contain:**
```
├── src/
│   ├── Main.java
│   ├── ui/
│   │   ├── login.fxml
│   │   ├── student.fxml
│   │   └── ...
│   └── controllers/
└── other files...
```

## ✅ Solution 2: Use the Simple Launcher

I've created a backup launcher that uses direct file paths:

```bash
# Compile
javac -cp src src/SimpleLauncher.java src/controllers/*.java src/services/*.java src/models/*.java

# Run
java -cp src SimpleLauncher
```

## ✅ Solution 3: Use the Batch File (Windows)

```bash
# Just double-click or run:
run.bat
```

## ✅ Solution 4: Test FXML Files First

```bash
# Test if files exist and can be loaded
javac -cp src src/test/FXMLTest.java
java -cp src test.FXMLTest
```

## ✅ Solution 5: Manual Verification

**Check if files exist:**

```bash
# Windows
dir src\ui\*.fxml

# Linux/Mac  
ls -la src/ui/*.fxml
```

**You should see:**
```
login.fxml
student.fxml
admin.fxml
teacher.fxml
add_student.fxml
add_teacher.fxml
dashboard.fxml
```

## ✅ Solution 6: Alternative Running Methods

### Method A: From Project Root
```bash
javac -cp src src/Main.java src/controllers/*.java src/services/*.java src/models/*.java
java -cp src Main
```

### Method B: Using Simple Launcher
```bash
javac -cp src src/SimpleLauncher.java src/controllers/*.java src/services/*.java src/models/*.java
java -cp src SimpleLauncher
```

### Method C: IDE Setup
1. **NetBeans**: Right-click project → Run
2. **IntelliJ**: Make sure working directory is project root
3. **Eclipse**: Check Run Configuration → Working Directory

## 🔍 Diagnostic Commands

### Check File Structure
```bash
# Windows
tree src /F

# Linux/Mac
find src -name "*.fxml" -type f
```

### Check Java Classpath
```bash
java -cp src test.FXMLTest
```

### Verify FXML Content
```bash
# Check if login.fxml is valid
type src\ui\login.fxml  # Windows
cat src/ui/login.fxml   # Linux/Mac
```

## 🛠️ Common Issues & Fixes

### Issue 1: Wrong Working Directory
**Symptom**: "src directory not found"
**Fix**: Navigate to project root before running

### Issue 2: FXML Files Missing
**Symptom**: "File not found" even from correct directory
**Fix**: Re-create FXML files or check if they were moved

### Issue 3: Classpath Issues
**Symptom**: Classes not found
**Fix**: Use `-cp src` in java command

### Issue 4: JavaFX Not Found
**Symptom**: JavaFX runtime errors
**Fix**: Ensure JavaFX is installed and in classpath

## 📋 Step-by-Step Fix

1. **Open Command Prompt/Terminal**
2. **Navigate to project directory:**
   ```bash
   cd path/to/your/project
   ```

3. **Verify files exist:**
   ```bash
   # Windows
   dir src\ui\login.fxml
   
   # Linux/Mac
   ls src/ui/login.fxml
   ```

4. **Compile everything:**
   ```bash
   javac -cp src src/SimpleLauncher.java src/controllers/*.java src/services/*.java src/models/*.java
   ```

5. **Run the simple launcher:**
   ```bash
   java -cp src SimpleLauncher
   ```

## 🎯 Expected Output

When working correctly, you should see:
```
=== Simple Launcher for Haramaya University System ===
Working directory: C:\your\project\path
⚠️ Database connection failed - using demo data
Loading login interface...
Looking for FXML at: C:\your\project\path\src\ui\login.fxml
✅ FXML file found, loading...
✅ Application started successfully!
```

## 🆘 If Nothing Works

1. **Download fresh FXML files** (I can recreate them)
2. **Check Java version** (Java 8+ required)
3. **Verify JavaFX installation**
4. **Try running from IDE** instead of command line

## 📞 Quick Test Commands

```bash
# Test 1: Check directory
echo %CD%  # Should show project root

# Test 2: Check files
dir src\ui\*.fxml  # Should list FXML files

# Test 3: Test launcher
java -cp src SimpleLauncher

# Test 4: Run diagnostics
java -cp src test.FXMLTest
```

## ✅ Success Indicators

- ✅ Files exist in src/ui/ directory
- ✅ Working directory is project root  
- ✅ Java compilation succeeds
- ✅ SimpleLauncher starts without errors
- ✅ Login window appears

Try the **SimpleLauncher** first - it's designed to work around resource loading issues!