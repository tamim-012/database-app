# Online Hosting Guide (অনলাইন হোস্টিং গাইড)

আপনার React Native/Expo app অনলাইনে host করার বিভিন্ন উপায়:

## Option 1: Expo Hosting (Web Version) - সবচেয়ে সহজ

### Steps:

1. **Expo Account তৈরি করুন**:
   - https://expo.dev/signup এ যান
   - Free account তৈরি করুন

2. **Expo CLI Install করুন**:
```bash
npm install -g expo-cli
```

3. **Login করুন**:
```bash
expo login
```

4. **Web Build করুন**:
```bash
cd "Database p1"
npm install
npx expo export:web
```

5. **Deploy করুন**:
```bash
npx expo publish
```

অথবা

```bash
npx expo export --platform web
npx serve dist
```

## Option 2: EAS Build (Android/iOS App Stores)

### Android Play Store & iOS App Store এর জন্য:

1. **EAS CLI Install করুন**:
```bash
npm install -g eas-cli
```

2. **Login করুন**:
```bash
eas login
```

3. **EAS Configure করুন**:
```bash
eas build:configure
```

4. **Android APK/AAB Build করুন**:
```bash
eas build --platform android
```

5. **iOS Build করুন** (Mac প্রয়োজন):
```bash
eas build --platform ios
```

6. **App Store এ Submit করুন**:
```bash
eas submit --platform android
eas submit --platform ios
```

## Option 3: Web Hosting (Vercel, Netlify, GitHub Pages)

### Vercel (সবচেয়ে সহজ):

1. **Vercel Account**: https://vercel.com/signup

2. **Vercel CLI Install**:
```bash
npm install -g vercel
```

3. **Deploy**:
```bash
cd "Database p1"
npx expo export:web
cd web-build
vercel
```

### Netlify:

1. **Netlify Account**: https://app.netlify.com/signup

2. **Netlify CLI Install**:
```bash
npm install -g netlify-cli
```

3. **Deploy**:
```bash
cd "Database p1"
npx expo export:web
cd web-build
netlify deploy --prod
```

### GitHub Pages:

1. **GitHub Repository তৈরি করুন**

2. **Build এবং Deploy**:
```bash
cd "Database p1"
npx expo export:web
# GitHub Pages এ upload করুন
```

## Option 4: Firebase Hosting

1. **Firebase Account**: https://firebase.google.com

2. **Firebase CLI Install**:
```bash
npm install -g firebase-tools
```

3. **Login**:
```bash
firebase login
```

4. **Initialize**:
```bash
firebase init hosting
```

5. **Build এবং Deploy**:
```bash
npx expo export:web
firebase deploy
```

## Quick Start Commands

### Web Version Deploy:
```bash
cd "Database p1"
npm install
npx expo export:web
# তারপর hosting service ব্যবহার করুন
```

### Mobile App Build:
```bash
cd "Database p1"
npm install
eas build --platform android  # Android
eas build --platform ios       # iOS
```

## Important Notes (গুরুত্বপূর্ণ নোট)

⚠️ **SQLite Database**: 
- Web version এ SQLite কাজ করবে না (browser এ SQLite support নেই)
- Web এর জন্য IndexedDB বা localStorage ব্যবহার করতে হবে
- Mobile app এ SQLite ঠিকভাবে কাজ করবে

✅ **Best Options**:
- **Web Hosting**: Vercel বা Netlify (সবচেয়ে সহজ)
- **Mobile App**: EAS Build (Google Play & App Store)

## Free Hosting Options

1. **Vercel** - Free tier available
2. **Netlify** - Free tier available  
3. **GitHub Pages** - Free
4. **Expo** - Free hosting
5. **Firebase Hosting** - Free tier available

## Next Steps

1. কোন hosting service ব্যবহার করবেন?
2. Web version নাকি Mobile app?
3. আমি setup করতে সাহায্য করতে পারি!

