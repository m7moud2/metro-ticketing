# Metro Ticketing Backend - API Documentation

## Base URL
```
http://localhost:3000/api/v1
```

## Authentication
All protected endpoints require a Bearer token in the Authorization header:
```
Authorization: Bearer <your_jwt_token>
```

---

## 🔐 Authentication Endpoints

### Register
```http
POST /auth/register
Content-Type: application/json

{
  "email": "user@example.com",
  "phone": "01234567890",
  "password": "password123",
  "fullName": "John Doe"
}
```

**Response:**
```json
{
  "success": true,
  "message": "User registered successfully",
  "data": {
    "user": {
      "id": "uuid",
      "email": "user@example.com",
      "fullName": "John Doe",
      "role": "USER"
    },
    "token": "jwt_token_here"
  }
}
```

### Login
```http
POST /auth/login
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "password123"
}
```

### Get Profile
```http
GET /auth/profile
Authorization: Bearer <token>
```

### Update Profile
```http
PUT /auth/profile
Authorization: Bearer <token>
Content-Type: application/json

{
  "fullName": "John Updated",
  "phone": "01234567890"
}
```

---

## 💰 Wallet Endpoints

### Get Balance
```http
GET /wallet/balance
Authorization: Bearer <token>
```

**Response:**
```json
{
  "success": true,
  "data": {
    "balance": 150.50,
    "lastUpdated": "2024-01-20T10:30:00Z"
  }
}
```

### Recharge Wallet
```http
POST /wallet/recharge
Authorization: Bearer <token>
Content-Type: application/json

{
  "amount": 100,
  "paymentMethod": "VISA",
  "paymentRef": "REF-123456"
}
```

### Transfer Money
```http
POST /wallet/transfer
Authorization: Bearer <token>
Content-Type: application/json

{
  "recipientEmail": "recipient@example.com",
  "amount": 50
}
```

### Get Transactions
```http
GET /wallet/transactions?page=1&limit=20&type=WALLET_RECHARGE
Authorization: Bearer <token>
```

---

## 🎫 Ticket Endpoints

### Purchase Ticket
```http
POST /tickets/purchase
Authorization: Bearer <token>
Content-Type: application/json

{
  "fromStation": "محطة السادات",
  "toStation": "محطة الشهداء",
  "type": "SINGLE"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Ticket purchased successfully",
  "data": {
    "id": "uuid",
    "type": "SINGLE",
    "fromStation": "محطة السادات",
    "toStation": "محطة الشهداء",
    "price": 5.0,
    "qrCode": "METRO-1234567890-ABCDEF",
    "status": "ACTIVE",
    "purchasedAt": "2024-01-20T10:30:00Z",
    "expiresAt": "2024-01-21T10:30:00Z"
  }
}
```

### Get Tickets
```http
GET /tickets?status=ACTIVE&page=1&limit=20
Authorization: Bearer <token>
```

### Get Single Ticket
```http
GET /tickets/:id
Authorization: Bearer <token>
```

### Validate Ticket
```http
POST /tickets/validate
Authorization: Bearer <token>
Content-Type: application/json

{
  "qrCode": "METRO-1234567890-ABCDEF"
}
```

---

## 👑 Admin Endpoints

**Note:** All admin endpoints require ADMIN role

### Get Dashboard Stats
```http
GET /admin/stats
Authorization: Bearer <admin_token>
```

**Response:**
```json
{
  "success": true,
  "data": {
    "users": {
      "total": 1000,
      "active": 950,
      "premium": 100
    },
    "revenue": {
      "total": 50000.00,
      "today": 1500.00
    },
    "tickets": {
      "total": 5000,
      "active": 500
    }
  }
}
```

### Get Weekly Revenue
```http
GET /admin/revenue/weekly
Authorization: Bearer <admin_token>
```

**Response:**
```json
{
  "success": true,
  "data": {
    "الأحد": 5000,
    "الإثنين": 6000,
    "الثلاثاء": 5500,
    "الأربعاء": 7000,
    "الخميس": 6500,
    "الجمعة": 4000,
    "السبت": 3500
  }
}
```

### Get Users
```http
GET /admin/users?page=1&limit=20&status=ACTIVE
Authorization: Bearer <admin_token>
```

### Suspend User
```http
POST /admin/users/:id/suspend
Authorization: Bearer <admin_token>
```

### Activate User
```http
POST /admin/users/:id/activate
Authorization: Bearer <admin_token>
```

---

## 🔥 Quick Start Testing

### 1. Register a User
```bash
curl -X POST http://localhost:3000/api/v1/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "password123",
    "fullName": "Test User"
  }'
```

### 2. Login
```bash
curl -X POST http://localhost:3000/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "password123"
  }'
```

### 3. Recharge Wallet (use token from login)
```bash
curl -X POST http://localhost:3000/api/v1/wallet/recharge \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -d '{
    "amount": 100
  }'
```

### 4. Purchase Ticket
```bash
curl -X POST http://localhost:3000/api/v1/tickets/purchase \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -d '{
    "fromStation": "محطة السادات",
    "toStation": "محطة الشهداء",
    "type": "SINGLE"
  }'
```

---

## Error Responses

All errors follow this format:
```json
{
  "success": false,
  "message": "Error description"
}
```

### Common Error Codes
- `400` - Bad Request (invalid input)
- `401` - Unauthorized (invalid/missing token)
- `403` - Forbidden (insufficient permissions)
- `404` - Not Found
- `409` - Conflict (duplicate resource)
- `500` - Internal Server Error

---

## Environment Variables

Required in `.env`:
```env
DATABASE_URL="postgresql://user:password@localhost:5432/metro_ticketing"
JWT_SECRET="your-secret-key"
JWT_EXPIRES_IN="7d"
PORT=3000
NODE_ENV=development
```
