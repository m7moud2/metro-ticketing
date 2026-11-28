# 🎯 الحل الأسرع - تشغيل محلي + Ngrok

## ⚡ الوقت: 10 دقائق فقط

---

## الخطوة 1: تثبيت PostgreSQL (إذا لم يكتمل)

```bash
# تحقق إذا PostgreSQL مثبت
psql --version

# إذا لم يكن مثبت، انتظر التثبيت الحالي أو:
brew services start postgresql@14
```

---

## الخطوة 2: إنشاء Database

```bash
# Create database
createdb metro_ticketing

# Test connection
psql metro_ticketing -c "SELECT 1"
```

---

## الخطوة 3: تحديث .env

```bash
cd /Users/mahmoudabdelkawy/metro_ticketing/backend

# Edit .env
echo 'DATABASE_URL="postgresql://$(whoami)@localhost:5432/metro_ticketing"' > .env
echo 'NODE_ENV=development' >> .env
echo 'JWT_SECRET=metro-secret-2024' >> .env
echo 'JWT_EXPIRES_IN=7d' >> .env
echo 'PORT=3000' >> .env
```

---

## الخطوة 4: تثبيت Dependencies وتشغيل Backend

```bash
cd /Users/mahmoudabdelkawy/metro_ticketing/backend

# Install
npm install

# Generate Prisma Client
npm run prisma:generate

# Run Migrations
npm run prisma:migrate deploy

# Start Server
npm run dev
```

**Backend سيعمل على:** `http://localhost:3000`

---

## الخطوة 5: تثبيت Ngrok

```bash
# Install ngrok
brew install ngrok

# في terminal جديد
ngrok http 3000
```

**انسخ الـ URL** (مثل: `https://abc123.ngrok-free.app`)

---

## الخطوة 6: تشغيل Flutter

```bash
# في terminal جديد
cd /Users/mahmoudabdelkawy/metro_ticketing
flutter run
```

---

## ✅ تم! التطبيق شغال

### الآن عندك:
- ✅ Backend شغال محلياً
- ✅ Ngrok يعطيك URL عام
- ✅ Flutter يعمل على الموبايل

---

## 📝 ملاحظات:

### Ngrok URL:
- يتغير كل مرة تشغله
- مجاني لكن مؤقت
- ممتاز للتجربة

### للاستخدام الدائم:
- استخدم Railway من Dashboard (مش CLI)
- أو استخدم Render.com
- أو استخدم Vercel

---

## 🚀 ابدأ من الخطوة 1!
