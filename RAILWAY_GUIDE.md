# 🚀 Railway Deployment - خطوة بخطوة

## ⏱️ الوقت: 15 دقيقة

---

## الخطوة 1: إنشاء حساب GitHub (إذا لم يكن موجود)

1. اذهب إلى https://github.com
2. Sign up (إذا لم يكن عندك حساب)
3. تأكد من تسجيل الدخول

---

## الخطوة 2: رفع الكود على GitHub

### في Terminal:

```bash
cd /Users/mahmoudabdelkawy/metro_ticketing

# Initialize git
git init

# Add all files
git add .

# Commit
git commit -m "Metro Ticketing - Complete App with Backend"
```

### على GitHub:

1. اذهب إلى https://github.com/new
2. Repository name: `metro-ticketing`
3. اجعله **Public** (للمستثمرين يقدروا يشوفوه)
4. **لا تضع** علامة على "Initialize with README"
5. اضغط "Create repository"

### ارجع للـ Terminal:

```bash
# استبدل YOUR_USERNAME باسم المستخدم بتاعك على GitHub
git remote add origin https://github.com/YOUR_USERNAME/metro-ticketing.git
git branch -M main
git push -u origin main
```

**✅ الكود الآن على GitHub!**

---

## الخطوة 3: إنشاء حساب Railway

1. اذهب إلى https://railway.app
2. اضغط "Start a New Project"
3. اضغط "Login with GitHub"
4. وافق على الأذونات

**✅ حساب Railway جاهز!**

---

## الخطوة 4: Deploy Backend

### في Railway Dashboard:

1. اضغط "New Project"
2. اختر "Deploy from GitHub repo"
3. اختر repository: `metro-ticketing`
4. Railway سيبدأ Deploy تلقائياً

### ⚠️ مهم: تعديل Root Directory

1. اضغط على الـ service اللي اتعمل
2. اذهب إلى "Settings"
3. في "Root Directory" اكتب: `backend`
4. اضغط "Save"
5. Railway سيعمل re-deploy

---

## الخطوة 5: إضافة PostgreSQL

1. في نفس المشروع، اضغط "New"
2. اختر "Database"
3. اختر "Add PostgreSQL"
4. Railway سيربط Database بالـ backend تلقائياً

**✅ Database جاهز!**

---

## الخطوة 6: إضافة Environment Variables

1. اضغط على backend service
2. اذهب إلى "Variables"
3. اضغط "New Variable"
4. أضف المتغيرات التالية:

```
NODE_ENV=production
JWT_SECRET=metro-ticketing-super-secret-production-key-2024
JWT_EXPIRES_IN=7d
PORT=3000
```

**ملاحظة:** `DATABASE_URL` موجود تلقائياً من PostgreSQL

---

## الخطوة 7: Run Database Migrations

### الطريقة 1: Railway CLI (موصى به)

```bash
# Install Railway CLI
npm install -g @railway/cli

# Login
railway login

# Link to your project
railway link

# Run migrations
railway run npm run prisma:migrate deploy
```

### الطريقة 2: من Dashboard

1. اذهب لـ backend service
2. Settings → Deploy
3. في "Custom Start Command" اكتب:
```
npm run prisma:migrate deploy && npm start
```
4. Save
5. Re-deploy

---

## الخطوة 8: احصل على URL

1. في backend service
2. اذهب إلى "Settings"
3. اضغط "Generate Domain"
4. انسخ الـ URL (مثل: `https://metro-backend-production.railway.app`)

---

## الخطوة 9: اختبار API

```bash
# استبدل URL_HERE بالـ URL بتاعك
curl https://YOUR_URL_HERE/health

# يجب أن يرجع:
# {"status":"ok","timestamp":"...","environment":"production"}
```

---

## الخطوة 10: تسجيل أول مستخدم (Admin)

```bash
# Register admin
curl -X POST https://YOUR_URL_HERE/api/v1/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "admin@metro.com",
    "password": "admin123",
    "fullName": "Admin User"
  }'
```

**احفظ الـ token من الرد!**

---

## 🎉 تم! Backend شغال على Railway

### الآن عندك:

✅ Backend يعمل 24/7
✅ PostgreSQL Database
✅ HTTPS مجاني
✅ URL ثابت
✅ Auto-deploy على كل git push

---

## 📱 الخطوة التالية: ربط Flutter

انسخ الـ Railway URL واستخدمه في Flutter:

```dart
// lib/core/config/api_config.dart
class ApiConfig {
  static const String baseUrl = 'https://YOUR_RAILWAY_URL_HERE';
}
```

---

## 🆘 Troubleshooting

### Build Failed
- تحقق من Logs في Railway Dashboard
- تأكد من Root Directory = `backend`

### Database Connection Error
- تأكد من إضافة PostgreSQL
- تأكد من run migrations

### 404 Not Found
- تأكد من الـ URL صحيح
- تأكد من `/api/v1` في الـ path

---

## 💰 التكلفة

**مجاني تماماً!**
- 500 ساعة/شهر
- PostgreSQL مجاني
- لا يحتاج بطاقة ائتمان

---

## 🚀 Ready to Deploy?

**ابدأ من الخطوة 1!**

أي سؤال؟ أنا هنا! 🎯
