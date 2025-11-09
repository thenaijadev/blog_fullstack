# Installation Instructions

## Fix Import Errors

The import errors you're seeing are because the dependencies haven't been installed yet. Follow these steps:

## Step 1: Install Dependencies

Open your terminal in the `blog_backend` directory and run:

```bash
cd "/Users/okwor/Documents/Flutter Projects/blog_backend"
npm install --legacy-peer-deps
```

**Alternative if the above doesn't work:**
```bash
npm install --force
```

## Step 2: Verify Installation

After installation, check if `node_modules` folder was created:

```bash
ls -la | grep node_modules
```

## Step 3: Restart Your IDE

After installing dependencies, restart your IDE/editor to refresh the TypeScript language server and clear the import errors.

## What This Will Install

- All NestJS core packages (@nestjs/common, @nestjs/core, etc.)
- TypeORM and database drivers
- Authentication packages (JWT, Passport, bcrypt)
- Swagger for API documentation
- All other required dependencies

## Troubleshooting

If you still see errors after installation:

1. **Clear TypeScript cache:**
   - In VS Code: `Cmd+Shift+P` → "TypeScript: Restart TS Server"
   - Or close and reopen your IDE

2. **Verify node_modules exists:**
   ```bash
   ls node_modules/@nestjs
   ```

3. **Check npm version:**
   ```bash
   npm --version
   ```

4. **Try cleaning and reinstalling:**
   ```bash
   rm -rf node_modules package-lock.json
   npm install --legacy-peer-deps
   ```

