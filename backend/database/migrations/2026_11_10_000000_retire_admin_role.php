<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    public function up(): void
    {
        DB::table('users')
            ->where('role', 'admin')
            ->update(['role' => 'employee']);
    }

    public function down(): void
    {
        // The admin role was retired; existing employees stay employees.
    }
};
