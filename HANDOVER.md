# Client Setup Guide — Hostel Management System (HMS)

This repository is a complete handover package. It already includes:

- `backend/vendor` — PHP dependencies (no Composer install needed)
- `backend/node_modules` and `backend/public/build` — frontend assets (no npm build needed)
- `backend/.env` — local configuration with an application key
- `backend/database/database.sqlite` — a seeded demo database
- All room, hostel and facility photos

The only thing the client laptop needs is **PHP 8.3** (with a few extensions).

---

## 1. Install PHP 8.3 (Windows)

Open **PowerShell** and run:

```powershell
winget install --id PHP.PHP.8.3 --accept-source-agreements --accept-package-agreements
```

Close and reopen PowerShell (so `php` is on the PATH). Then create a `php.ini` with the required extensions:

```powershell
$phpDir = (Get-ChildItem "$env:LOCALAPPDATA\Microsoft\WinGet\Packages" -Filter php.exe -Recurse |
    Select-Object -First 1).DirectoryName

$ini = @"
[PHP]
extension_dir = "$($phpDir -replace '\\','/')/ext"
memory_limit = 512M
upload_max_filesize = 10M
post_max_size = 12M
date.timezone = Asia/Karachi

extension=curl
extension=fileinfo
extension=gd
extension=intl
extension=mbstring
extension=openssl
extension=pdo_mysql
extension=pdo_sqlite
extension=sqlite3
extension=zip
extension=sodium
"@

Set-Content "$phpDir\php.ini" $ini -Encoding ASCII
php -v
php -m
```

`php -m` must list `pdo_sqlite`, `sqlite3`, `mbstring`, `openssl`, `fileinfo`, `curl`, `zip`.

> Already have PHP 8.3 installed (XAMPP/WAMP or manual)? Just make sure the same
> extensions are enabled in its `php.ini`.

---

## 2. Get the project onto the laptop

### Option A — Git (recommended)

```powershell
cd C:\
git clone https://github.com/AhmadHasssan9181/hostel-management-system.git
cd hostel-management-system\backend
```

### Option B — No Git installed

1. Open https://github.com/AhmadHasssan9181/hostel-management-system
2. Click **Code → Download ZIP**
3. Extract to e.g. `C:\hostel-management-system`
4. Open PowerShell in `C:\hostel-management-system\backend`

---

## 3. Start the application

From the `backend` folder:

```powershell
php artisan storage:link
php artisan serve
```

Open **http://127.0.0.1:8000** in Chrome / Edge / Firefox.

`storage:link` is a one-time step that lets uploaded photos (room images, receipts,
complaint photos) display correctly. If it says the link already exists, that is fine.

No Composer install, no `npm install`, no `npm run build`, and no migration are needed.

---

## 4. Sign in

| Role     | Email              | Password    |
|----------|--------------------|-------------|
| Employee | warden@hms.test    | Staff@1234  |
| Employee | clerk@hms.test     | Staff@1234  |
| Student  | student1@hms.test  | Student@123 |
| Student  | student2@hms.test  | Student@123 |

The login screen also has **Quick sign-in** buttons that fill the Student and Employee
credentials for you.

- **Employees** manage students, blocks, rooms, bookings, complaints, fees, facilities,
  inventory, requests, swaps and user accounts.
- **Students** browse rooms, book, pay fees, file complaints, request swaps/leaves and
  update their profile.
- New students and employees are created by an employee from **User accounts**.

---

## Day-to-day commands

Run everything from the `backend` folder:

| Task | Command |
|---|---|
| Start the app | `php artisan serve` |
| Start on a different port | `php artisan serve --port=8080` |
| Share on the local network | `php artisan serve --host=0.0.0.0 --port=8000` |
| Reset demo data | `php artisan migrate:fresh --seed` |
| Clear caches | `php artisan optimize:clear` |
| Check installation | `php artisan about` |
| Run the test suite | `php artisan test` |

> `migrate:fresh --seed` wipes all data and restores the demo accounts/rooms. Use it
> when you want a clean demo. It does **not** delete uploaded files in `storage/app/public`.

---

## Troubleshooting

| Problem | Fix |
|---|---|
| `php` is not recognised | Close and reopen PowerShell, or run `php` using the full path to `php.exe` |
| `could not find driver` | Enable `pdo_sqlite` and `sqlite3` in `php.ini`, then reopen the terminal |
| `No application encryption key` | `.env` is missing: copy `.env.example` to `.env`, then run `php artisan key:generate` |
| `Vite manifest not found` | `public/build` is missing: restore it from the repo, or run `npm install` + `npm run build` |
| Uploaded images do not show | Run `php artisan storage:link` |
| Page looks broken / old | `php artisan optimize:clear` then hard-refresh the browser (Ctrl+F5) |
| Port 8000 already in use | `php artisan serve --port=8080` and open `http://127.0.0.1:8080` |
| Login says account not active | Sign in as an employee → **User accounts** → set the account status to Active |
| Forgot password email not arriving | Local mail is written to `storage/logs/laravel.log`; open the log to copy the reset link |

---

## Optional: switch to MySQL

The handover uses SQLite so it runs with zero setup. For a MySQL-backed installation:

1. Create a database named `hms` in MySQL / phpMyAdmin.
2. Edit `backend/.env`:

```dotenv
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=hms
DB_USERNAME=root
DB_PASSWORD=
```

3. Run:

```powershell
php artisan migrate:fresh --seed
```

---

## If the client wants it on a real server

For a permanent deployment (Apache/Nginx + MySQL):

1. Point the web server **document root** to `backend/public`.
2. Set `.env` to `APP_ENV=production` and `APP_DEBUG=false`.
3. Set `APP_URL` to the real domain and configure a MySQL database.
4. Run `php artisan migrate --force --seed` and `php artisan storage:link`.
5. Serve compiled assets from `public/build` (already included).
