# Quick Deploy Guide (দ্রুত Deploy করার গাইড)

## সবচেয়ে সহজ উপায় - Vercel (5 মিনিটে)

### Step 1: Vercel Account তৈরি করুন
- https://vercel.com/signup এ যান
- GitHub/GitLab/Email দিয়ে sign up করুন

### Step 2: Vercel CLI Install করুন
```bash
npm install -g vercel
```

### Step 3: Deploy করুন
```bash
cd "Database p1"
npm install
npm run build:web
cd web-build
vercel
```

### Step 4: Follow Instructions
- Vercel আপনাকে কিছু প্রশ্ন করবে
- সব default এ accept করুন
- আপনার app live হয়ে যাবে! 🎉

## Alternative: Netlify (সহজ)

### Step 1: Netlify Account
- https://app.netlify.com/signup

### Step 2: Netlify CLI
```bash
npm install -g netlify-cli
```

### Step 3: Deploy
```bash
cd "Database p1"
npm install
npm run build:web
netlify deploy --prod --dir=web-build
```

## Mobile App (Android/iOS) - App Store

### Android APK/AAB Build:
```bash
cd "Database p1"
npm install
npm install -g eas-cli
eas login
eas build:configure
eas build --platform android
```

### iOS Build (Mac প্রয়োজন):
```bash
eas build --platform ios
```

## Important Note ⚠️

**Web Version এ SQLite কাজ করবে না!**

Web এর জন্য App.js এ পরিবর্তন করতে হবে:
- SQLite এর পরিবর্তে localStorage বা IndexedDB ব্যবহার করতে হবে
- আমি web-compatible version তৈরি করতে পারি, চাইলে জানান!

## সবচেয়ে দ্রুত Deploy:

```bash
# Vercel (সবচেয়ে সহজ)
cd "Database p1"
npm install
npm run deploy:vercel
```

**5 মিনিটে আপনার app online!** 🚀

