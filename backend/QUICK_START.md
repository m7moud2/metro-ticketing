# 🚀 تشغيل Backend بدون Docker - الطريقة الأسهل

## المشكلة
`docker-compose` غير موجود على جهازك.

## الحل: استخدام PostgreSQL محلي أو Ngrok

---

## ✅ **الخيار 1: استخدام Ngrok (الأسرع - 5 دقائق)**

### الخطوة 1: تثبيت PostgreSQL محلياً
```bash
# Install PostgreSQL
brew install postgresql@14

# Start PostgreSQL
brew services start postgresql@14

# Create database
createdb metro_ticketing
```

### الخطوة 2: تحديث .env
```bash
# Edit backend/.env
DATABASE_URL="postgresql://$(whoami)@localhost:5432/metro_ticketing"
```

### الخطوة 3: تشغيل Backend
```bash
cd backend
npm install
npm run prisma:generate
npm run prisma:migrate
npm run dev
```

### الخطوة 4: تثبيت وتشغيل Ngrok
```bash
# Install ngrok
brew install ngrok

# في terminal جديد
ngrok http 3000
```

**انسخ الـ URL من Ngrok** (مثل: `https://abc123.ngrok.io`)

---

## ✅ **الخيار 2: استخدام Railway (موصى به - 15 دقيقة)**

لا يحتاج PostgreSQL محلي!

### الخطوة 1: رفع على GitHub
```bash
cd /Users/mahmoudabdelkawy/metro_ticketing
git init
git add .
git commit -m "Metro Ticketing App"

# Create repo on github.com then:
git remote add origin https://github.com/YOUR_USERNAME/metro-ticketing.git
git push -u origin main
```

### الخطوة 2: Deploy على Railway
1. اذهب إلى https://railway.app
2. Sign in with GitHub
3. New Project → Deploy from GitHub
4. اختر repo: metro-ticketing
5. في Settings → Root Directory: `backend`
6. Add PostgreSQL database
7. Deploy!

**انسخ الـ URL من Railway**

---

## ✅ **الخيار 3: Docker الجديد**

```bash
# استخدم docker compose (بدون شرطة)
docker compose up -d

# إذا لم يعمل، شغل PostgreSQL يدوياً:
docker run --name metro-postgres \
  -e POSTGRES_PASSWORD=postgres \
  -e POSTGRES_DB=metro_ticketing \
  -p 5432:5432 \
  -d postgres:14
```

---

## 🎯 **التوصية**

**للتجربة السريعة:**
→ الخيار 1 (PostgreSQL محلي + Ngrok)

**للاستخدام الدائم:**
→ الخيار 2 (Railway)

---

## 📱 **بعد تشغيل Backend**

### إذا استخدمت Ngrok:
```dart
// في Flutter: lib/core/config/api_config.dart
static const String baseUrl = 'https://YOUR_NGROK_URL';
```

### إذا استخدمت Railway:
```dart
static const String baseUrl = 'https://your-app.railway.app';
```

---

## 🆘 **مساعدة سريعة**

### تثبيت PostgreSQL:
```bash
brew install postgresql@14
brew services start postgresql@14
createdb metro_ticketing
```

### تثبيت Ngrok:
```bash
brew install ngrok
```

### اختبار Backend:
```bash
curl http://localhost:3000/health
```

---

**أي خيار تختار؟** 🚀
