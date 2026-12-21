# Hostel Management System (HMS)

Laravel 13 + PHP 8.3 web application implementing the FYP proposal
(`HMS_fyp (1).pdf`): rooms, bookings, room swaps, complaints, fees, facilities,
inventory, student records, requests and notifications — with a light-themed
HTML/CSS/JavaScript + Bootstrap frontend and a versioned JSON API.

- **Backend:** PHP 8.3 + Laravel 13.40
- **Frontend:** HTML, CSS, JavaScript + Bootstrap 5 (static assets in `public/`)
- **Database:** MySQL (MariaDB 10.4+ compatible), database `hms`
- **Server:** Apache 2.4 (XAMPP / WAMP), document root `backend/public`
- **Auth:** session auth for the web app, Sanctum bearer tokens for the API
- **Theme:** light + dark, persisted switch, custom SVG illustrations
- **Tests:** 73 feature tests, `php artisan test`

## Quick start (Apache + MySQL)

1. Start **Apache** and **MySQL** from the XAMPP/WAMP control panel.
2. Point Apache's document root to `backend/public`.
3. Create a MySQL database named `hms` and run the setup once:

```powershell
cd backend
php artisan storage:link
php artisan migrate:fresh --seed
```

Open `http://localhost:8080/login` (or your Apache port).

Web app: `http://localhost:8080/login`
API root: `http://localhost:8080/api/v1`

Frontend assets are plain CSS/JS served from `public/css`, `public/js` and
`public/vendor/bootstrap` — there is no Node/npm build step.

### Printable documents

- Fee voucher / receipt — three copies (student, bank, office) with a PAID watermark
- Batch voucher printing for every unpaid or overdue invoice
- Room allocation slips for approved bookings
- Maintenance complaint tickets with an office-use section

### Photos

Room, block and facility photos are fully editable by staff (including replacement uploads). Bookings, invoices, complaints, rooms, students, inventory, facilities and user accounts all have edit screens.

Room, hostel-block and facility photos are served from `public/images` in the seed
data. Staff can replace any photo from the create/edit forms; uploads are stored on
the public disk under `storage/app/public`. Run `php artisan storage:link` once after
deploying.

### Demo accounts (after seeding)

| Role     | Email               | Password      |
|----------|---------------------|---------------|
| Employee | warden@hms.test     | Staff@1234    |
| Employee | clerk@hms.test      | Staff@1234    |
| Student  | student1@hms.test   | Student@123    |
| Student  | student2@hms.test   | Student@123    |

## Login example

```powershell
$body = '{"email":"student1@hms.test","password":"Student@123"}'
$res = Invoke-RestMethod -Method Post -Uri http://127.0.0.1:8000/api/v1/auth/login `
  -ContentType 'application/json' -Body $body
$res.token
Invoke-RestMethod -Uri http://127.0.0.1:8000/api/v1/dashboard `
  -Headers @{ Authorization = "Bearer $($res.token)" }
```

Full endpoint reference: [`API.md`](API.md).

## What is implemented

| Module | Highlights |
|---|---|
| Auth & accounts | Login/logout, me, change password, forgot/reset password, profile updates; accounts are provisioned by staff through user management |
| Users & roles | Staff user management, role middleware, self-service profile |
| Students | Staff directory with filters, full student record, own profile editing |
| Hostels & rooms | CRUD, bed capacity tracking, `available_beds` computed field, availability filter |
| Bookings | Student request, staff approve/reject, check-in/check-out, automatic bed release |
| Room swaps | Request with reason, approval moves the allocation and adjusts both rooms |
| Complaints | Ticket numbers, priority, photo upload (5 MB), assignment, status workflow, 48 h auto-escalation |
| Fees | Invoice generation, receipt upload, staff verification, waivers, overdue flagging |
| Facilities | CRUD, visibility toggle, operational status, emergency broadcast to students |
| Inventory | Stock tracking, low-stock detection, condition flags, stock adjustments |
| Requests | Leave / room change / facility requests with staff review |
| Notifications | In-app feed, unread counts, mark read |
| Dashboard | Role-aware stats for students and staff |

## Database tables

`users`, `student_profiles`, `hostels`, `rooms`, `bookings`, `room_swap_requests`,
`fees`, `complaints`, `facilities`, `inventory_items`, `student_requests`,
`app_notifications`, plus Laravel's `personal_access_tokens`, cache/jobs/sessions.

## Design notes

- **Bed accounting is transactional.** Approving a booking or a room swap runs inside
  `DB::transaction()` with `lockForUpdate()`, so two concurrent approvals cannot claim
  the same bed. This covers the "Room Full" concurrency requirement in UC-HMS-03.
- **Statuses are PHP enums** (`app/Enums`) cast on models — no magic strings in code.
- **Money is `decimal(10,2)`** and serialized as strings by Eloquent; totals use SQL `SUM`.
- **Complaint SLA:** `php artisan complaints:escalate` runs hourly and escalates tickets
  unassigned for 48 h, notifying all staff.
- **Overdue fees:** `php artisan fees:mark-overdue` runs daily at 00:10.
- **Notifications** are stored in `app_notifications` and pushed from services, so the
  same code path works for the future web/mobile frontend.

### Scheduler

```powershell
php artisan schedule:work   # local
```

On a server, add the standard cron entry:

```
* * * * * cd /path/to/backend && php artisan schedule:run >> /dev/null 2>&1
```

## Database (MySQL)

The application uses MySQL (MariaDB 10.4+ works identically). The connection is
already configured in `backend/.env`:

```dotenv
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=hms
DB_USERNAME=root
DB_PASSWORD=
```

Setup / reset:

1. Start MySQL (XAMPP/WAMP control panel).
2. Create the database: `CREATE DATABASE hms CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;` (or import `backend/database/hms.sql`).
3. Run `php artisan migrate:fresh --seed` for a clean seeded database.

### Frontend assets

Bootstrap 5, the compiled HMS stylesheet, fonts and page JavaScript live directly in
`backend/public/css`, `backend/public/js` and `backend/public/vendor/bootstrap` — no
Node.js, npm or bundler is required.

## Tests

Tests use a dedicated MySQL database `hms_testing` (configured in `phpunit.xml`).
Create it once in MySQL:

```sql
CREATE DATABASE hms_testing CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

```powershell
cd backend
php artisan test          # 73 tests / 344 assertions
vendor\bin\pint          # code style
```

## Frontend contract

- Send `Authorization: Bearer <token>` on every authenticated request.
- Paginated endpoints return Laravel's `{ data, current_page, last_page, total, ... }`.
- Validation failures return `422` with `{ message, errors }`.
- Role failures return `403`; missing auth returns `401`.
- File uploads use `multipart/form-data` (`photo` for complaints, `receipt` for fees).
