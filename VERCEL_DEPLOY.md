# Vercel Deployment Guide (Vercel Deploy করার গাইড)

## 🚀 Step-by-Step Vercel Deploy

### Method 1: Vercel CLI (সবচেয়ে সহজ)

#### Step 1: Vercel Account তৈরি করুন
1. https://vercel.com/signup এ যান
2. GitHub/GitLab/Email দিয়ে sign up করুন (Free!)

#### Step 2: Vercel CLI Install করুন
```bash
npm install -g vercel
```

#### Step 3: Project Folder এ যান
```bash
cd "Database p1"
```

#### Step 4: Dependencies Install করুন
```bash
npm install
```

#### Step 5: Web Build করুন
```bash
npm run build:web
```

#### Step 6: Vercel Login করুন
```bash
vercel login
```
- Browser এ login করুন

#### Step 7: Deploy করুন
```bash
vercel
```

**অথবা production deploy:**
```bash
vercel --prod
```

#### Step 8: Follow Prompts
- "Set up and deploy?" → **Y** (Yes)
- "Which scope?" → আপনার account select করুন
- "Link to existing project?" → **N** (No)
- "What's your project's name?" → **Enter** press করুন (default)
- "In which directory is your code located?" → **./** (Enter press করুন)

#### Step 9: Done! 🎉
- Vercel আপনাকে একটি URL দেবে
- Example: `https://your-app-name.vercel.app`
- আপনার app এখন live!

---

### Method 2: Vercel Dashboard (GUI - আরো সহজ)

#### Step 1: Vercel Account
- https://vercel.com/signup

#### Step 2: GitHub Repository তৈরি করুন
```bash
cd "Database p1"
git init
git add .
git commit -m "Initial commit"
# GitHub এ repository তৈরি করুন এবং push করুন
```

#### Step 3: Vercel Dashboard
1. https://vercel.com/dashboard এ যান
2. "Add New Project" click করুন
3. GitHub repository select করুন
4. Settings:
   - **Framework Preset**: Other
   - **Build Command**: `npm run build:web`
   - **Output Directory**: `web-build`
   - **Install Command**: `npm install`
5. "Deploy" click করুন

#### Step 4: Automatic Deploy! 🎉
- Vercel automatically build এবং deploy করবে
- আপনার app live হয়ে যাবে!

---

## 📝 Quick Commands

```bash
# সব একসাথে
cd "Database p1"
npm install
npm install -g vercel
npm run build:web
vercel --prod
```

## 🔄 Update/Re-deploy

আপনার app update করতে:
```bash
cd "Database p1"
npm run build:web
vercel --prod
```

## 🌐 Custom Domain (Optional)

1. Vercel Dashboard → Your Project → Settings → Domains
2. আপনার domain add করুন
3. DNS settings follow করুন

## ⚙️ Environment Variables (যদি প্রয়োজন হয়)

1. Vercel Dashboard → Your Project → Settings → Environment Variables
2. Variables add করুন

## 📊 Monitoring

- Vercel Dashboard এ analytics দেখতে পারবেন
- Deployments history
- Performance metrics

## 🆘 Troubleshooting

### Error: "Cannot find module"
```bash
npm install
npm run build:web
```

### Error: "Build failed"
- `package.json` check করুন
- `npm run build:web` manually চালান
- Error message দেখুন

### Web build না হলে:
```bash
npx expo export:web
```

## ✅ Checklist

- [ ] Vercel account তৈরি হয়েছে
- [ ] Vercel CLI installed
- [ ] `npm install` completed
- [ ] `npm run build:web` successful
- [ ] `vercel` command successful
- [ ] App live URL পাওয়া গেছে

## 🎯 Success!

আপনার app এখন online! 🚀

**Example URL**: `https://database-notes-app.vercel.app`

---

**Need Help?** Vercel documentation: https://vercel.com/docs

