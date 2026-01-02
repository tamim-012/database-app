# Online Hosting Instructions (অনলাইন হোস্টিং নির্দেশনা)

## 🚀 সবচেয়ে সহজ উপায় - Vercel (5 মিনিট)

### Step-by-Step:

1. **Vercel Account তৈরি করুন**:
   - https://vercel.com/signup
   - GitHub/GitLab/Email দিয়ে sign up

2. **Terminal এ commands চালান**:
```bash
cd "Database p1"
npm install
npm install -g vercel
```

3. **Web build করুন**:
```bash
npm run build:web
```

4. **Deploy করুন**:
```bash
cd web-build
vercel
```

5. **Follow prompts**:
   - "Set up and deploy?" → Yes
   - "Which scope?" → আপনার account select করুন
   - "Link to existing project?" → No
   - "Project name?" → Enter press করুন (default)
   - "Directory?" → Enter press করুন (current directory)

6. **Done!** 🎉
   - Vercel আপনাকে একটি URL দেবে
   - আপনার app এখন online!

## 📱 Mobile App (Android/iOS) - App Store

### Android APK/AAB:

```bash
cd "Database p1"
npm install
npm install -g eas-cli
eas login
eas build:configure
eas build --platform android
```

### iOS (Mac প্রয়োজন):

```bash
eas build --platform ios
```

## 🌐 Alternative: Netlify

```bash
cd "Database p1"
npm install
npm install -g netlify-cli
npm run build:web
netlify deploy --prod --dir=web-build
```

## ⚠️ গুরুত্বপূর্ণ নোট

**Web Version এর জন্য:**
- `App.js` এ SQLite আছে (mobile এর জন্য)
- Web এর জন্য `App.web.js` ব্যবহার করুন (localStorage)
- Expo automatically web platform এ `App.web.js` ব্যবহার করবে

**Web build করার সময়:**
- Expo automatically `App.web.js` detect করবে
- যদি না করে, তাহলে `App.js` rename করে `App.native.js` করুন
- এবং `App.web.js` rename করে `App.js` করুন

## 🎯 Quick Commands Summary

```bash
# Web Deploy (Vercel)
cd "Database p1"
npm install
npm run build:web
cd web-build
vercel

# Mobile Build (Android)
eas build --platform android

# Mobile Build (iOS)
eas build --platform ios
```

## 📝 Free Hosting Options

1. ✅ **Vercel** - সবচেয়ে সহজ, free
2. ✅ **Netlify** - সহজ, free
3. ✅ **GitHub Pages** - free
4. ✅ **Firebase Hosting** - free tier
5. ✅ **Expo** - free hosting

## 🆘 Help

কোনো সমস্যা হলে:
1. `npm install` আবার চালান
2. `npm run build:web` error check করুন
3. Vercel/Netlify documentation দেখুন

**সবচেয়ে সহজ: Vercel!** 🚀

