# Database Connection Guide

## ✅ FIXED - Connection Issue Resolved

### The Problem
Your database connection was failing because you were using the wrong port number.

### The Solution
MAMP uses port **8889** by default for MySQL, not port 3306 (which is the standard MySQL port).

## Correct Connection String

```
mysql://root:root@localhost:8889/dms_db
```

### Two Ways to Configure the Database

#### Option 1: Using .env File (Recommended)
The `.env` file has been created with the correct settings:

```env
DATABASE_URL="mysql://root:root@localhost:8889/dms_db"
```

This will work automatically when you start your Next.js app.

#### Option 2: Using Settings Page (Browser localStorage)
1. Open your app at http://localhost:3000/settings
2. Enter the database URL: `mysql://root:root@localhost:8889/dms_db`
3. Click "Test Connection" to verify
4. Click "Save to Browser" to store in localStorage
5. Refresh the page

## How to Verify Connection

### Method 1: Test via Terminal
```bash
cd /Applications/MAMP/htdocs/email-data-management
npx prisma db pull
```

If successful, you should see: `✔ Introspected 3 models`

### Method 2: Test via App
1. Start your development server: `npm run dev` or `pnpm dev`
2. Visit: http://localhost:3000/api/verify-db
3. You should see JSON with `"connection": true`

## Common Port Numbers

- **Standard MySQL**: 3306
- **MAMP Default**: 8889
- **XAMPP**: 3306
- **Docker**: Usually 3306

## Troubleshooting

### If connection still fails:
1. **Check MAMP is running**: Open MAMP and ensure MySQL server is started
2. **Verify port**: MAMP might be configured for a different port
3. **Check credentials**: Default is username `root` and password `root`
4. **Verify database exists**: The database `dms_db` should exist

### To check your MAMP MySQL port:
```bash
/Applications/MAMP/Library/bin/mysql -u root -proot -e "SHOW VARIABLES LIKE 'port';"
```

## Next Steps

1. ✅ Database connection is now configured correctly
2. Start your dev server: `pnpm dev` or `npm run dev`
3. Access your app at: http://localhost:3000
4. Test the connection at: http://localhost:3000/verify-db

## Database Status

- ✅ Database `dms_db` exists
- ✅ Tables created: `brands`, `email_contacts`, `journals`
- ✅ Prisma client generated
- ✅ Connection verified

You're all set! 🎉
