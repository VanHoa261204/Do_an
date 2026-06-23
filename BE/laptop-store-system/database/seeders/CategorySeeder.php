<?php

namespace Database\Seeders;

use App\Models\Category;
use Illuminate\Database\Seeder;

class CategorySeeder extends Seeder
{
    public function run(): void
    {
        $categories = [
            [
                'name' => 'Laptop Gaming',
                'slug' => 'laptop-gaming',
                'description' => 'Laptop chơi game hiệu năng cao, card đồ họa rời mạnh mẽ',
            ],
            [
                'name' => 'Laptop Văn Phòng',
                'slug' => 'laptop-van-phong',
                'description' => 'Laptop phù hợp cho công việc văn phòng, học tập',
            ],
            [
                'name' => 'Laptop Đồ Họa',
                'slug' => 'laptop-do-hoa',
                'description' => 'Laptop chuyên dụng cho thiết kế đồ họa, dựng phim',
            ],
            [
                'name' => 'Laptop Mỏng Nhẹ',
                'slug' => 'laptop-mong-nhe',
                'description' => 'Laptop siêu mỏng nhẹ, di động tiện lợi',
            ],
            [
                'name' => 'Phụ Kiện Laptop',
                'slug' => 'phu-kien-laptop',
                'description' => 'Chuột, bàn phím, tai nghe, balo và các phụ kiện laptop',
            ],
            [
                'name' => 'Điện Thoại',
                'slug' => 'dien-thoai',
                'description' => 'Điện thoại thông minh phục vụ công việc, học tập và giải trí',
            ],
            [
                'name' => 'Tablet',
                'slug' => 'tablet',
                'description' => 'Máy tính bảng màn hình lớn, pin tốt cho học tập và làm việc di động',
            ],
        ];

        foreach ($categories as $category) {
            // Bypass auto-slug generation by using forceCreate or setting slug explicitly
            $cat = new Category();
            $cat->name = $category['name'];
            $cat->description = $category['description'];
            $cat->slug = $category['slug'];
            $cat->saveQuietly(); // Skip model events to avoid auto-slug overwrite
        }
    }
}
