# Database Notes App (Android & iOS)

একটি সম্পূর্ণ ডাটাবেস-যুক্ত Notes অ্যাপ যা SQLite ব্যবহার করে এবং Android এবং iOS উভয় প্ল্যাটফর্মে কাজ করে।

## Features (বৈশিষ্ট্য)

- ✅ **SQLite Database** - স্থানীয় ডাটাবেসে ডাটা সংরক্ষণ
- ✅ **Create Notes** - নতুন নোট তৈরি করুন
- ✅ **Read Notes** - সব নোট দেখুন
- ✅ **Update Notes** - নোট সম্পাদনা করুন
- ✅ **Delete Notes** - নোট মুছুন
- ✅ **Date/Time Tracking** - প্রতিটি নোটের তারিখ এবং সময়
- ✅ **Modern UI** - আধুনিক এবং সুন্দর ইন্টারফেস
- ✅ **Android & iOS** - উভয় প্ল্যাটফর্মে কাজ করে

## Database Structure

```sql
CREATE TABLE notes (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  text TEXT,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
```

## Installation (ইনস্টলেশন)

### প্রয়োজনীয় সফটওয়্যার

1. Node.js (v14 বা তার উপরে)
2. npm বা yarn
3. Expo CLI
4. Android Studio (Android এর জন্য)
5. Xcode (iOS এর জন্য, শুধুমাত্র Mac এ)

### Setup Steps

1. **Database p1** ফোল্ডারে যান:
```bash
cd "Database p1"
```

2. Dependencies ইনস্টল করুন:
```bash
npm install
```

3. অ্যাপ চালু করুন:
```bash
npm start
```

4. Android এ চালানোর জন্য:
```bash
npm run android
```

5. iOS এ চালানোর জন্য (শুধুমাত্র Mac):
```bash
npm run ios
```

## Project Structure

```
Database p1/
├── App.js          # Main app component with database operations
├── package.json    # Dependencies (includes expo-sqlite)
├── app.json        # Expo configuration
├── babel.config.js # Babel configuration
└── README.md       # Documentation
```

## Database Operations

### Create (তৈরি করা)
- নতুন নোট তৈরি করতে input field এ text লিখুন
- "Add Note" বোতামে ক্লিক করুন
- নোট SQLite database এ সংরক্ষিত হবে

### Read (পড়া)
- সব নোট automatically load হবে
- নোটগুলো তারিখ অনুযায়ী সাজানো (নতুন থেকে পুরাতন)

### Update (আপডেট)
- কোন নোটের "Edit" বোতামে ক্লিক করুন
- Modal এ text সম্পাদনা করুন
- "Save" বোতামে ক্লিক করুন

### Delete (মুছা)
- কোন নোটের "Delete" বোতামে ক্লিক করুন
- Confirmation dialog এ "Delete" confirm করুন
- নোট database থেকে মুছে যাবে

## Technologies Used

- **React Native** - Cross-platform mobile framework
- **Expo** - Development platform
- **expo-sqlite** - SQLite database for React Native
- **JavaScript** - Programming language

## Database Features

- **Persistent Storage** - ডাটা device এ স্থায়ীভাবে সংরক্ষিত
- **SQL Queries** - Standard SQL queries ব্যবহার
- **Auto-increment ID** - প্রতিটি note এর unique ID
- **Timestamp** - প্রতিটি note এর creation date/time

## How to Use

1. **নোট তৈরি করুন**: উপরের input field এ text লিখে "Add Note" বোতামে ক্লিক করুন
2. **নোট দেখুন**: সব নোট list এ দেখাবে
3. **নোট সম্পাদনা করুন**: কোন নোটের "Edit" বোতামে ক্লিক করে text পরিবর্তন করুন
4. **নোট মুছুন**: কোন নোটের "Delete" বোতামে ক্লিক করে confirm করুন

## License

MIT License


