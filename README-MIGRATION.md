# Appwrite Database Migration Guide

This guide will help you migrate your database collections from your local code to Appwrite using the Appwrite CLI.

## Prerequisites

✅ **Completed:**
- Appwrite CLI installed
- `appwrite.config.json` created with your database schema
- Setup script (`setup-appwrite.bat`) ready

## Migration Steps

### 1. Run the Setup Script

Execute the setup script to automatically configure your Appwrite database:

```bash
./setup-appwrite.bat
```

**OR** run the commands manually:

### 2. Manual Setup (Alternative)

#### Step 1: Login to Appwrite
```bash
appwrite login
```
- Enter your Appwrite email and password when prompted
- This will authenticate your CLI with your Appwrite account

#### Step 2: Set Project Context
```bash
appwrite init project --project-id 68c4f888002605267704
```

#### Step 3: Push Collections
```bash
appwrite push collections
```
- Review the changes that will be applied
- Type `YES` to confirm and create the collections

## What Gets Created

The migration will create **3 collections** in your Appwrite database:

### 📋 **todos** Collection
- `title` (String, required)
- `createdTime` (String, required)
- `dueTime` (String, optional)
- `completedDate` (String, optional)
- `userId` (String, required)
- `isCompleted` (Boolean, required, default: false)

### 📝 **notes** Collection
- `title` (String, required)
- `description` (String, required)
- `createdTime` (String, required)
- `userId` (String, required)

### 👤 **users** Collection
- `name` (String, required)
- `email` (String, required)
- `createdAt` (String, required)

## Security & Permissions

All collections are configured with:
- **Document Security**: Enabled
- **Permissions**: Only authenticated users can create, read, update, and delete their own data

## Indexes Created

**Performance indexes** for faster queries:
- `userId` indexes on all collections
- `createdTime` indexes for sorting
- `email` unique index for users
- `title` index for note search functionality

## Verification

After migration, verify in your Appwrite Console:
1. Go to your project dashboard
2. Navigate to Databases → NoteAppDatabase
3. Confirm all 3 collections exist with correct attributes

## Troubleshooting

**PowerShell Execution Policy Error:**
```bash
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

**Authentication Issues:**
- Ensure you're using the correct Appwrite credentials
- Check your project ID matches: `68c4f888002605267704`

**Collection Push Fails:**
- Verify your `appwrite.config.json` syntax is valid
- Check database ID matches: `68c4fcae001413391023`

## Next Steps

Once migration is complete:
1. ✅ Your Android app will automatically connect to Appwrite
2. ✅ All CRUD operations will work with cloud database
3. ✅ User authentication and data isolation is configured
4. ✅ Build and test your app!

---

**Note:** Your app is already configured to use these exact collection IDs and database structure, so no code changes are needed after migration.
