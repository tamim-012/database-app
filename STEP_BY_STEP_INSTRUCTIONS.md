# 📋 Step-by-Step Instructions (পূর্ণাঙ্গ নির্দেশনা)

## Prerequisites (প্রয়োজনীয় জিনিস)

### ✅ Check List:
- [ ] Node.js installed (https://nodejs.org/)
- [ ] Internet connection
- [ ] Terminal/Command Prompt access

---

## PART 1: Setup & Installation (প্রথম অংশ)

### Step 1: Open Terminal/Command Prompt
- **Windows**: Press `Win + R`, type `cmd`, press Enter
- **OR**: Right-click on "Database p1" folder → "Open in Terminal"

### Step 2: Navigate to Project Folder
```bash
cd "C:\Users\ahamm\OneDrive\Desktop\Database p1"
```

**Verify**: You should see the folder path in your terminal

### Step 3: Check Node.js Installation
```bash
node --version
npm --version
```

**Expected**: Should show version numbers (e.g., v18.0.0, 9.0.0)
**If Error**: Install Node.js from https://nodejs.org/

### Step 4: Install Project Dependencies
```bash
npm install
```

**Wait**: This may take 2-5 minutes
**Success**: Should see "added X packages" message
**If Error**: 
- Check internet connection
- Try: `npm install --legacy-peer-deps`

---

## PART 2: Test Locally (দ্বিতীয় অংশ - Local Test)

### Step 5: Test the App Locally
```bash
npm start
```

**What happens**: 
- Expo DevTools will open in browser
- QR code will appear
- You can test on phone using Expo Go app

**To Stop**: Press `Ctrl + C` in terminal

### Step 6: Test Web Build (Optional but Recommended)
```bash
npm run build:web
```

**Wait**: This may take 1-3 minutes
**Success**: Should see "web-build" folder created
**If Error**: Check error message and fix issues

---

## PART 3: Vercel Deployment (তৃতীয় অংশ - Deploy)

### Step 7: Create Vercel Account
1. Open browser
2. Go to: https://vercel.com/signup
3. Click "Sign Up"
4. Choose one:
   - **GitHub** (Recommended - easiest)
   - **GitLab**
   - **Email** (use email and password)
5. Complete signup process
6. **Verify**: You should be logged into Vercel dashboard

### Step 8: Install Vercel CLI
```bash
npm install -g vercel
```

**Wait**: May take 1-2 minutes
**Success**: Should see "added 1 package" message
**If Error**: Try: `npm install -g vercel --force`

### Step 9: Login to Vercel
```bash
vercel login
```

**What happens**:
- Browser will open automatically
- Click "Continue" or "Authorize"
- Return to terminal
- **Success**: Should see "Success! Logged in as [your-email]"

**If browser doesn't open**:
- Copy the URL shown in terminal
- Paste in browser manually

### Step 10: Build Web Version
```bash
npm run build:web
```

**Wait**: 1-3 minutes
**Check**: Should see "web-build" folder
**Success**: No errors in terminal

### Step 11: Deploy to Vercel
```bash
vercel --prod
```

**OR** (first time, without --prod):
```bash
vercel
```

**What happens**:
- Vercel will ask questions:
  1. **"Set up and deploy?"** → Type `Y` and press Enter
  2. **"Which scope?"** → Select your account (usually option 1), press Enter
  3. **"Link to existing project?"** → Type `N` and press Enter
  4. **"What's your project's name?"** → Press Enter (use default)
  5. **"In which directory is your code located?"** → Press Enter (use `./`)

**Wait**: 2-5 minutes for deployment
**Success**: You'll see:
```
✅ Production: https://your-app-name.vercel.app [copied to clipboard]
```

### Step 12: Verify Deployment
1. Copy the URL from terminal
2. Open in browser
3. **Check**: Your app should be live!

---

## PART 4: Troubleshooting (সমস্যা সমাধান)

### Problem 1: "npm is not recognized"
**Solution**:
1. Install Node.js: https://nodejs.org/
2. Restart terminal
3. Try again

### Problem 2: "npm install" fails
**Solution**:
```bash
npm cache clean --force
npm install --legacy-peer-deps
```

### Problem 3: "vercel: command not found"
**Solution**:
```bash
npm install -g vercel --force
# OR
npx vercel --prod
```

### Problem 4: Build fails
**Solution**:
```bash
# Check what's wrong
npm run build:web

# If expo-sqlite error (for web), that's normal
# Web version uses App.web.js (localStorage)
```

### Problem 5: "Cannot find module"
**Solution**:
```bash
rm -rf node_modules
npm install
```

### Problem 6: Vercel login fails
**Solution**:
1. Go to: https://vercel.com/login
2. Login in browser
3. Get token: https://vercel.com/account/tokens
4. Use: `vercel login --token YOUR_TOKEN`

---

## Quick Reference Commands

```bash
# Full deployment (copy-paste all at once)
cd "C:\Users\ahamm\OneDrive\Desktop\Database p1"
npm install
npm install -g vercel
npm run build:web
vercel login
vercel --prod
```

---

## Success Checklist ✅

After completing all steps, you should have:

- [ ] Node.js installed and working
- [ ] Dependencies installed (`npm install` successful)
- [ ] Vercel account created
- [ ] Vercel CLI installed
- [ ] Logged into Vercel
- [ ] Web build successful (`web-build` folder exists)
- [ ] Deployed to Vercel
- [ ] Live URL received
- [ ] App working in browser

---

## Next Steps (Deployment এর পর)

### Update Your App:
1. Make changes to code
2. Run: `npm run build:web`
3. Run: `vercel --prod`
4. Changes will be live!

### View Deployments:
- Go to: https://vercel.com/dashboard
- Click on your project
- See all deployments

### Add Custom Domain:
1. Vercel Dashboard → Your Project → Settings → Domains
2. Add your domain
3. Follow DNS instructions

---

## Need Help?

If stuck at any step:
1. Check error message carefully
2. Read the troubleshooting section above
3. Check Vercel docs: https://vercel.com/docs
4. Check Expo docs: https://docs.expo.dev

---

**Good Luck! 🚀**

