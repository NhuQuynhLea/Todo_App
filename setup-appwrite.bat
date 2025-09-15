@echo off
echo ========================================
echo Appwrite Database Migration Setup
echo ========================================
echo.

echo Step 1: Login to Appwrite
echo Please enter your Appwrite credentials when prompted
appwrite login

echo.
echo Step 2: Set project context
appwrite init project --project-id 68c4f888002605267704

echo.
echo Step 3: Push collections to Appwrite
echo This will create the todos, notes, and users collections
appwrite push collections

echo.
echo ========================================
echo Migration Complete!
echo ========================================
echo.
echo Your collections have been created in Appwrite:
echo - todos (Collection ID: todos)
echo - notes (Collection ID: notes) 
echo - users (Collection ID: users)
echo.
echo You can now run your Android app and it will connect to Appwrite!
pause
