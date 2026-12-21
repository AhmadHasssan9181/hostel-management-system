# Hostel Management System (HMS)

Final Year Project — Department of Computer Science, Federal Urdu University of Arts,
Science & Technology, Islamabad.

- **Student:** Ms. Insha Murtaza — BS CS SP-2023-Eve-0212
- **Supervisor:** Ms. Shamsa Bano
- **Project Coordinator:** Dr. Fakhra Kashif

The FYP proposal is `HMS_fyp (1).pdf`.

---

## Repository layout

```
G:\hms
├── HMS_fyp (1).pdf        proposal document
├── README.md              this file
└── backend\               Laravel 13 REST API (all modules implemented)
    ├── API.md             endpoint reference for the frontend team
    ├── app\Enums\         Role, statuses, priorities as PHP enums
    ├── app\Models\        13 domain models
    ├── app\Services\      booking / swap / complaint / fee business rules
    ├── database\migrations\  domain schema
    └── database\seeders\  DemoSeeder with realistic demo data
```

## Status

| Layer | Status |
|---|---|
| Database schema | Done — 12 domain tables + auth/session tables |
| Auth & roles | Done — Sanctum tokens, `student` / `employee` |
| Room allocation & booking | Done — transactional, concurrency-safe |
| Room swap | Done — approval moves the allocation |
| Complaints | Done — tickets, priority, photos, assignment, 48 h escalation |
| Fees | Done — invoices, receipt upload, verification, overdue flagging |
| Facilities | Done — statuses + emergency broadcast |
| Inventory | Done — stock levels, low-stock alerts |
| Student requests | Done — leave / room change / facility |
| Notifications | Done — in-app feed |
| Dashboard | Done — role-aware statistics |
| Web frontend | Done - HTML/CSS/JavaScript + Bootstrap 5, light + dark theme, responsive |
| Printable documents | Done — fee vouchers (3 copies), batch vouchers, receipts, allocation slips, complaint tickets |
| Mobile app | Future work |

## Run it

The project follows the proposal stack: **PHP 8.3 + Laravel**, **MySQL**, **Apache (XAMPP/WAMP)**, frontend **HTML/CSS/JavaScript + Bootstrap 5**.

1. Start **Apache** and **MySQL** from the XAMPP/WAMP control panel.
2. Create a MySQL database named hms (phpMyAdmin or CREATE DATABASE hms;).
3. Point Apache's document root to `backend/public`.
4. From `backend` run:

```powershell
php artisan storage:link
php artisan migrate:fresh --seed
```

Open `http://localhost:8080` (Apache port) or your configured virtual host.
Bootstrap, CSS, JS and fonts are static assets in `backend/public` - no npm build is needed.
Demo accounts:

| Role | Email | Password |
|---|---|---|
| Employee | warden@hms.test | Staff@1234 |
| Student | student1@hms.test | Student@123 |

Full setup, module notes and MySQL migration steps: [`backend/README.md`](backend/README.md).
Endpoint reference: [`backend/API.md`](backend/API.md).

## How the proposal gaps were resolved

The original document had inconsistencies; these decisions are now implemented:

1. **Payment flow** — the proposal mixed "upload receipt" with a PCI-DSS card
   gateway. Implemented the manual flow (receipt upload → staff verification),
   which is realistic for a university hostel. A gateway can be added later without
   schema changes.
2. **Room swap** — was a headline feature with no module or table. Now a full module
   (`room_swap_requests`) with approval that updates both rooms atomically.
3. **Roles** - simplified to two roles: `employee` (permanent hostel staff with full management access) and `student`. Staff handle user provisioning, deletions and all operational data.
4. **Missing tables** — added `facilities`, `inventory_items`, `student_requests`,
   `app_notifications`, `room_swap_requests`; complaints gained `priority`,
   `assigned_to`, `photo_path`, `resolved_at`.
5. **Duplicate use-case ID** — the API now treats each module as an independent
   resource, so the UC numbering issue does not leak into the implementation.
6. **Laravel vs plain PHP** — implemented with Laravel, as listed in §4.6 of the
   proposal.

## Tests

```powershell
cd backend
php artisan test
```

73 feature tests / 344 assertions cover login, password reset, role guards, bookings,
complaints, fees, room swaps, requests, students, blocks, rooms, facilities, inventory,
user provisioning, document printing, photo uploads and API CRUD.
