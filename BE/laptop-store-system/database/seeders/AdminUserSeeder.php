<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class AdminUserSeeder extends Seeder
{
    public function run(): void
    {
        User::create([
            'name' => 'Admin',
            'email' => 'admin@laptopstore.vn',
            'password' => Hash::make('admin123'),
            'phone' => '0901234567',
            'address' => 'Hà Nội, Việt Nam',
            'role' => 'admin',
            'status' => true,
        ]);

        User::create([
            'name' => 'Khách Hàng',
            'email' => 'customer@laptopstore.vn',
            'password' => Hash::make('customer123'),
            'phone' => '0912345678',
            'address' => 'TP. Hồ Chí Minh, Việt Nam',
            'role' => 'customer',
            'status' => true,
        ]);
    }
}
