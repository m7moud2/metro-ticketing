# Metro Ticketing Backend

## 🚀 Quick Start

### Prerequisites
- Node.js 18+
- PostgreSQL 14+
- npm or yarn

### Installation

1. **Install dependencies**
```bash
npm install
```

2. **Setup environment**
```bash
cp .env.example .env
# Edit .env with your database credentials
```

3. **Setup database**
```bash
# Option A: Using Docker (recommended)
docker-compose up -d

# Option B: Local PostgreSQL
createdb metro_ticketing
```

4. **Run migrations**
```bash
npm run prisma:generate
npm run prisma:migrate
```

5. **Start development server**
```bash
npm run dev
```

Server will run on `http://localhost:3000`

---

## 📁 Project Structure

```
backend/
├── prisma/
│   └── schema.prisma       # Database schema
├── src/
│   ├── config/
│   │   └── database.ts     # Prisma client
│   ├── controllers/        # Request handlers
│   │   ├── auth.controller.ts
│   │   ├── wallet.controller.ts
│   │   ├── ticket.controller.ts
│   │   └── admin.controller.ts
│   ├── middlewares/        # Express middlewares
│   │   ├── auth.ts         # Authentication
│   │   └── errorHandler.ts
│   ├── routes/             # API routes
│   │   ├── auth.routes.ts
│   │   ├── wallet.routes.ts
│   │   ├── ticket.routes.ts
│   │   └── admin.routes.ts
│   ├── utils/              # Utilities
│   │   ├── jwt.ts
│   │   ├── password.ts
│   │   └── ticket.ts
│   └── server.ts           # Express app
├── .env                    # Environment variables
├── package.json
└── tsconfig.json
```

---

## 🔌 API Endpoints

See [API_DOCS.md](./API_DOCS.md) for complete API documentation.

### Quick Overview

- **Auth**: `/api/v1/auth/*`
  - POST `/register` - Register new user
  - POST `/login` - Login
  - GET `/profile` - Get profile
  
- **Wallet**: `/api/v1/wallet/*`
  - GET `/balance` - Get balance
  - POST `/recharge` - Recharge wallet
  - POST `/transfer` - Transfer money
  - GET `/transactions` - Transaction history

- **Tickets**: `/api/v1/tickets/*`
  - POST `/purchase` - Purchase ticket
  - GET `/` - List tickets
  - POST `/validate` - Validate ticket

- **Admin**: `/api/v1/admin/*`
  - GET `/stats` - Dashboard statistics
  - GET `/revenue/weekly` - Weekly revenue
  - GET `/users` - List users

---

## 🗄️ Database Schema

### Main Tables
- **users** - User accounts
- **wallets** - User wallets
- **transactions** - All transactions
- **tickets** - Metro tickets
- **subscriptions** - Monthly subscriptions
- **stations** - Metro stations
- **pricing** - Ticket pricing
- **revenues** - Revenue tracking

---

## 🧪 Testing

### Manual Testing
```bash
# Register
curl -X POST http://localhost:3000/api/v1/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"test@test.com","password":"123456","fullName":"Test User"}'

# Login
curl -X POST http://localhost:3000/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"test@test.com","password":"123456"}'
```

---

## 🐳 Docker Setup

```bash
# Start PostgreSQL
docker-compose up -d

# Stop
docker-compose down
```

---

## 📝 Scripts

```bash
npm run dev          # Start development server
npm run build        # Build for production
npm start            # Start production server
npm run prisma:generate  # Generate Prisma client
npm run prisma:migrate   # Run migrations
npm run prisma:studio    # Open Prisma Studio
```

---

## 🔐 Environment Variables

```env
# Database
DATABASE_URL="postgresql://user:password@localhost:5432/metro_ticketing"

# JWT
JWT_SECRET="your-secret-key"
JWT_EXPIRES_IN="7d"

# Server
PORT=3000
NODE_ENV=development
ALLOWED_ORIGINS="http://localhost:8080"
```

---

## 🚀 Deployment

### Using Railway/Render (Free Tier)

1. Push to GitHub
2. Connect to Railway/Render
3. Add environment variables
4. Deploy!

### Using Docker

```bash
docker build -t metro-backend .
docker run -p 3000:3000 metro-backend
```

---

## 📊 Features

✅ User Authentication (JWT)
✅ Wallet System
✅ Ticket Purchase & Validation
✅ Transaction History
✅ Admin Dashboard
✅ Revenue Tracking
✅ QR Code Generation
✅ Role-based Access Control

---

## 🛠️ Tech Stack

- **Runtime**: Node.js
- **Framework**: Express.js
- **Language**: TypeScript
- **Database**: PostgreSQL
- **ORM**: Prisma
- **Authentication**: JWT
- **Password**: bcrypt

---

## 📞 Support

For issues or questions, check:
- API Documentation: `API_DOCS.md`
- Database Schema: `prisma/schema.prisma`
- Progress: `PROGRESS.md`

---

**Status: ✅ Production Ready**
