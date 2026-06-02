# DineCraft — Restaurant Management System

**Grand Aura** — *Where Every Celebration Becomes a Memory*

A full-stack luxury restaurant management platform with customer ordering, table reservations, event bookings, and a secure admin dashboard.

## Tech Stack

| Layer | Technologies |
|-------|-------------|
| Frontend | React 18, React Router, Tailwind CSS, Axios, React Hook Form |
| Backend | Node.js, Express.js, JWT, Multer |
| Database | MySQL |

## Project Structure

```
Grand Aura/
├── database/
│   ├── schema.sql          # MySQL schema (all tables)
│   └── seed.sql            # Sample categories, dishes, services
├── backend/
│   ├── config/             # Database connection
│   ├── controllers/        # Route handlers
│   ├── middleware/         # Auth, upload, validation
│   ├── routes/             # REST API routes
│   ├── scripts/seed.js     # Admin user seeder
│   └── server.js
└── frontend/
    └── src/
        ├── components/     # Navbar, Footer, etc.
        ├── context/        # Auth & Cart state
        ├── layouts/        # Main & Dashboard layouts
        ├── pages/          # Public, auth, customer & admin pages
        └── services/api.js # API client
```

## Prerequisites

- **Node.js** 18+
- **MySQL** 8.0+
- npm

## Setup Instructions

### 1. Database Setup

**Easiest (no MySQL CLI needed)** — after setting `DB_PASSWORD` in `backend/.env`:

```bash
cd backend
npm run init-db    # creates dinecraft DB + tables + sample data
npm run setup      # creates your admin user from .env
```

**Or with MySQL command line:**

```bash
mysql -u root -p < database/schema.sql
mysql -u root -p dinecraft < database/seed.sql
```

Or use MySQL Workbench to run `database/schema.sql` then `database/seed.sql`.

### 2. Configure MySQL & Admin (IMPORTANT)

Login/register fail with `Access denied for user 'root'@'localhost' (using password: NO)` when **DB_PASSWORD** is empty in `backend/.env`.

**Option A — Interactive setup (Windows, recommended):**

```powershell
cd "Grand Aura"
.\setup.ps1
```

You will be prompted for:
- MySQL username & password
- Admin email & password (for admin dashboard)
- Optional: import database schema

**Option B — Manual edit:**

Open `backend/.env` and set:

```env
DB_PASSWORD=your_mysql_password

ADMIN_EMAIL=you@example.com
ADMIN_PASSWORD=YourAdminPass123
```

Then:

```bash
cd backend
npm run check-db    # test MySQL connection
npm run setup       # create/update admin user
npm run dev
```

**Customer accounts:** Use **Register** on the website with any email/password you choose (no .env needed).

API runs at **http://localhost:5000**

### 3. Frontend Setup

```bash
cd frontend
npm install
npm run dev
```

App runs at **http://localhost:5173**

## Admin Credentials

Set in `backend/.env` (`ADMIN_EMAIL` / `ADMIN_PASSWORD`), then run `npm run setup`.

There are no default admin credentials — you choose your own email and password during setup.

## API Endpoints

### Authentication
- `POST /api/auth/register` — Customer registration
- `POST /api/auth/login` — Login
- `POST /api/auth/logout` — Logout (JWT required)
- `POST /api/auth/refresh` — Refresh access token
- `POST /api/auth/forgot-password` — Forgot password
- `POST /api/auth/reset-password` — Reset password
- `GET /api/auth/me` — Current user

### Public
- `GET /api/menu/categories` — Categories
- `GET /api/menu/dishes` — Dishes (search, filter, pagination)
- `GET /api/services` — Event services
- `GET /api/reviews` — Testimonials
- `POST /api/contact` — Contact form

### Customer (JWT)
- `GET /api/users/dashboard` — Dashboard stats
- `PUT /api/users/profile` — Update profile + avatar
- `POST /api/orders` — Place order
- `GET /api/orders/my` — Order history
- `POST /api/reservations` — Book table
- `GET /api/reservations/my` — Reservations

### Admin (JWT + admin role)
- `GET /api/admin/dashboard` — Stats overview
- `GET/POST/PUT/DELETE /api/menu/admin/dishes` — Menu CRUD
- `GET/POST/PUT/DELETE /api/menu/admin/categories` — Categories
- `GET /api/orders/admin` — All orders
- `PUT /api/orders/admin/:id/status` — Update order status
- `GET /api/reservations/admin` — All reservations
- `GET/POST/PUT/DELETE /api/reservations/admin/tables` — Tables
- `GET /api/admin/event-bookings` — Event inquiries
- `GET /api/admin/customers` — Customer management

## Features

### Customer
- Home page with hero, featured dishes, testimonials
- Menu with search & category filters + cart
- Table reservations (create, modify, cancel)
- Online ordering with checkout (payment-ready)
- Profile dashboard with orders & reservations
- Services & events with inquiry forms

### Admin
- Dashboard with revenue, orders, popular dishes
- Menu & category management with image upload
- Order status management & refund tracking
- Reservation approve/reject & table assignment
- Event booking management
- Customer search & status control

## Environment Variables

See `backend/.env.example` for all options:

- `DB_HOST`, `DB_USER`, `DB_PASSWORD`, `DB_NAME`
- `JWT_SECRET`, `JWT_REFRESH_SECRET`
- `FRONTEND_URL` — CORS origin
- `UPLOAD_PATH` — Image upload directory

## Production Build

```bash
cd frontend && npm run build
cd backend && npm start
```

Serve frontend `dist/` via nginx or similar; proxy `/api` and `/uploads` to the backend.

## License

MIT — Built for educational and commercial use.
