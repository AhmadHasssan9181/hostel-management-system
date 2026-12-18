<?php

namespace App\Enums;

use App\Support\EnumValues;

enum Role: string
{
    use EnumValues;

    case Student = 'student';
    case Employee = 'employee';

    public function isStaff(): bool
    {
        return $this === self::Employee;
    }
}
