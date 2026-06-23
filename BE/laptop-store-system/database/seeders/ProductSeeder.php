<?php

namespace Database\Seeders;

use App\Models\AttributeValue;
use App\Models\Category;
use App\Models\Product;
use App\Models\ProductVariation;
use App\Models\VariationAttribute;
use Illuminate\Database\Seeder;
use Illuminate\Support\Str;

class ProductSeeder extends Seeder
{
    public function run(): void
    {
        $categories = Category::all()->keyBy('slug');
        $attrValues = AttributeValue::all()->keyBy('display_value');

        $products = [
            // ===== LAPTOP GAMING =====
            [
                'name' => 'ASUS ROG Strix G16 2024',
                'category' => 'laptop-gaming',
                'base_price' => 32990000,
                'featured' => true,
                'description' => 'Laptop gaming ASUS ROG Strix G16 với hiệu năng vượt trội, màn hình 165Hz mượt mà, bàn phím RGB và hệ thống tản nhiệt tiên tiến. Phù hợp cho game thủ và người dùng cần hiệu năng cao.',
                'variations' => [
                    [
                        'sku' => 'ROG-G16-I7-16-512',
                        'price' => 32990000,
                        'discount_price' => 30990000,
                        'stock' => 15,
                        'is_default' => true,
                        'attrs' => ['Intel Core i7-13700H', '16GB DDR5', '512GB NVMe', 'NVIDIA RTX 4060 8GB', '16 inch 2.5K IPS 165Hz', 'Đen', 'Windows 11 Home'],
                    ],
                    [
                        'sku' => 'ROG-G16-I7-32-1TB',
                        'price' => 37990000,
                        'discount_price' => 35490000,
                        'stock' => 10,
                        'is_default' => false,
                        'attrs' => ['Intel Core i7-13700H', '32GB DDR5', '1TB NVMe', 'NVIDIA RTX 4060 8GB', '16 inch 2.5K IPS 165Hz', 'Đen', 'Windows 11 Home'],
                    ],
                ],
            ],
            [
                'name' => 'MSI Katana 15 B13VGK',
                'category' => 'laptop-gaming',
                'base_price' => 27990000,
                'featured' => true,
                'description' => 'MSI Katana 15 trang bị CPU Intel thế hệ 13 và card RTX 4070, mang đến trải nghiệm gaming đỉnh cao với giá thành hợp lý. Thiết kế mạnh mẽ, tản nhiệt Cooler Boost 5.',
                'variations' => [
                    [
                        'sku' => 'MSI-K15-I7-16-512',
                        'price' => 27990000,
                        'discount_price' => 25990000,
                        'stock' => 20,
                        'is_default' => true,
                        'attrs' => ['Intel Core i7-13700H', '16GB DDR5', '512GB NVMe', 'NVIDIA RTX 4070 8GB', '15.6 inch FHD IPS 144Hz', 'Đen', 'Windows 11 Home'],
                    ],
                    [
                        'sku' => 'MSI-K15-I7-32-1TB',
                        'price' => 32990000,
                        'discount_price' => 30490000,
                        'stock' => 8,
                        'is_default' => false,
                        'attrs' => ['Intel Core i7-13700H', '32GB DDR5', '1TB NVMe', 'NVIDIA RTX 4070 8GB', '15.6 inch FHD IPS 144Hz', 'Đen', 'Windows 11 Home'],
                    ],
                ],
            ],
            [
                'name' => 'Lenovo Legion 5 Pro 16IRX9',
                'category' => 'laptop-gaming',
                'base_price' => 35990000,
                'featured' => true,
                'description' => 'Lenovo Legion 5 Pro với màn hình 16 inch 2.5K 165Hz, CPU Intel Core i7 thế hệ 14 và RTX 4060. Hệ thống tản nhiệt Coldfront 4.0, bàn phím TrueStrike full-size.',
                'variations' => [
                    [
                        'sku' => 'LEGION5P-I7-16-512',
                        'price' => 35990000,
                        'discount_price' => 33990000,
                        'stock' => 12,
                        'is_default' => true,
                        'attrs' => ['Intel Core i7-14700HX', '16GB DDR5', '512GB NVMe', 'NVIDIA RTX 4060 8GB', '16 inch 2.5K IPS 165Hz', 'Xám', 'Windows 11 Home'],
                    ],
                    [
                        'sku' => 'LEGION5P-I7-32-1TB',
                        'price' => 41990000,
                        'discount_price' => 39490000,
                        'stock' => 6,
                        'is_default' => false,
                        'attrs' => ['Intel Core i7-14700HX', '32GB DDR5', '1TB NVMe', 'NVIDIA RTX 4060 8GB', '16 inch 2.5K IPS 165Hz', 'Xám', 'Windows 11 Home'],
                    ],
                ],
            ],
            [
                'name' => 'ASUS TUF Gaming F15 2024',
                'category' => 'laptop-gaming',
                'base_price' => 19990000,
                'featured' => false,
                'description' => 'ASUS TUF Gaming F15 bền bỉ chuẩn quân đội MIL-STD-810H, trang bị RTX 4050 và màn hình 144Hz. Lựa chọn gaming tầm trung đáng giá nhất.',
                'variations' => [
                    [
                        'sku' => 'TUF-F15-I5-8-512',
                        'price' => 19990000,
                        'discount_price' => 17990000,
                        'stock' => 25,
                        'is_default' => true,
                        'attrs' => ['Intel Core i5-13500H', '8GB DDR5', '512GB NVMe', 'NVIDIA RTX 4050 6GB', '15.6 inch FHD IPS 144Hz', 'Xám', 'Windows 11 Home'],
                    ],
                    [
                        'sku' => 'TUF-F15-I5-16-1TB',
                        'price' => 23990000,
                        'discount_price' => 21990000,
                        'stock' => 15,
                        'is_default' => false,
                        'attrs' => ['Intel Core i5-13500H', '16GB DDR5', '1TB NVMe', 'NVIDIA RTX 4050 6GB', '15.6 inch FHD IPS 144Hz', 'Xám', 'Windows 11 Home'],
                    ],
                ],
            ],
            [
                'name' => 'Acer Nitro V ANV15-51',
                'category' => 'laptop-gaming',
                'base_price' => 21990000,
                'featured' => false,
                'description' => 'Acer Nitro V với thiết kế mới, CPU Intel thế hệ 13, RTX 4050 và màn hình 165Hz. Tản nhiệt kép tiên tiến, giá thành phải chăng cho game thủ.',
                'variations' => [
                    [
                        'sku' => 'NITRO-V-I5-16-512',
                        'price' => 21990000,
                        'discount_price' => 19990000,
                        'stock' => 18,
                        'is_default' => true,
                        'attrs' => ['Intel Core i5-13500H', '16GB DDR5', '512GB NVMe', 'NVIDIA RTX 4050 6GB', '15.6 inch FHD IPS 165Hz', 'Đen', 'Windows 11 Home'],
                    ],
                    [
                        'sku' => 'NITRO-V-I7-16-1TB',
                        'price' => 26990000,
                        'discount_price' => 24990000,
                        'stock' => 10,
                        'is_default' => false,
                        'attrs' => ['Intel Core i7-13700H', '16GB DDR5', '1TB NVMe', 'NVIDIA RTX 4050 6GB', '15.6 inch FHD IPS 165Hz', 'Đen', 'Windows 11 Home'],
                    ],
                ],
            ],

            // ===== LAPTOP VĂN PHÒNG =====
            [
                'name' => 'HP Pavilion 15-eg3098TU',
                'category' => 'laptop-van-phong',
                'base_price' => 15990000,
                'featured' => false,
                'description' => 'HP Pavilion 15 thiết kế thanh lịch, hiệu năng ổn định với Intel Core i5, phù hợp cho công việc văn phòng và học tập hàng ngày.',
                'variations' => [
                    [
                        'sku' => 'HP-PAV15-I5-8-256',
                        'price' => 15990000,
                        'discount_price' => 14490000,
                        'stock' => 30,
                        'is_default' => true,
                        'attrs' => ['Intel Core i5-13500H', '8GB DDR5', '256GB NVMe', 'Intel Iris Xe', '15.6 inch FHD IPS 144Hz', 'Bạc', 'Windows 11 Home'],
                    ],
                    [
                        'sku' => 'HP-PAV15-I5-16-512',
                        'price' => 18990000,
                        'discount_price' => 17490000,
                        'stock' => 20,
                        'is_default' => false,
                        'attrs' => ['Intel Core i5-13500H', '16GB DDR5', '512GB NVMe', 'Intel Iris Xe', '15.6 inch FHD IPS 144Hz', 'Bạc', 'Windows 11 Home'],
                    ],
                ],
            ],
            [
                'name' => 'Lenovo ThinkPad E14 Gen 5',
                'category' => 'laptop-van-phong',
                'base_price' => 17990000,
                'featured' => false,
                'description' => 'Lenovo ThinkPad E14 dòng laptop doanh nhân bền bỉ, bàn phím thoải mái, bảo mật cao với vân tay và TPM 2.0. Lý tưởng cho doanh nghiệp.',
                'variations' => [
                    [
                        'sku' => 'TP-E14-I5-8-256',
                        'price' => 17990000,
                        'discount_price' => 16490000,
                        'stock' => 22,
                        'is_default' => true,
                        'attrs' => ['Intel Core i5-13500H', '8GB DDR5', '256GB NVMe', 'Intel Iris Xe', '14 inch FHD IPS', 'Đen', 'Windows 11 Pro'],
                    ],
                    [
                        'sku' => 'TP-E14-I5-16-512',
                        'price' => 21990000,
                        'discount_price' => 19990000,
                        'stock' => 14,
                        'is_default' => false,
                        'attrs' => ['Intel Core i5-13500H', '16GB DDR5', '512GB NVMe', 'Intel Iris Xe', '14 inch FHD IPS', 'Đen', 'Windows 11 Pro'],
                    ],
                ],
            ],
            [
                'name' => 'Acer Aspire 5 A515-58GM',
                'category' => 'laptop-van-phong',
                'base_price' => 14990000,
                'featured' => false,
                'description' => 'Acer Aspire 5 đa năng cho công việc và giải trí nhẹ, trang bị card đồ họa rời RTX 3050, màn hình FHD sáng đẹp.',
                'variations' => [
                    [
                        'sku' => 'ASPIRE5-I5-8-512',
                        'price' => 14990000,
                        'discount_price' => 13490000,
                        'stock' => 28,
                        'is_default' => true,
                        'attrs' => ['Intel Core i5-13500H', '8GB DDR5', '512GB NVMe', 'NVIDIA RTX 3050 6GB', '15.6 inch FHD IPS 144Hz', 'Xám', 'Windows 11 Home'],
                    ],
                    [
                        'sku' => 'ASPIRE5-I5-16-512',
                        'price' => 17490000,
                        'discount_price' => 15990000,
                        'stock' => 18,
                        'is_default' => false,
                        'attrs' => ['Intel Core i5-13500H', '16GB DDR5', '512GB NVMe', 'NVIDIA RTX 3050 6GB', '15.6 inch FHD IPS 144Hz', 'Xám', 'Windows 11 Home'],
                    ],
                ],
            ],
            [
                'name' => 'Dell Inspiron 15 3530',
                'category' => 'laptop-van-phong',
                'base_price' => 12990000,
                'featured' => false,
                'description' => 'Dell Inspiron 15 giá tốt, đáp ứng nhu cầu văn phòng cơ bản, thiết kế gọn gàng và bền bỉ theo tiêu chuẩn Dell.',
                'variations' => [
                    [
                        'sku' => 'DELL-INS15-I5-8-256',
                        'price' => 12990000,
                        'discount_price' => 11490000,
                        'stock' => 35,
                        'is_default' => true,
                        'attrs' => ['Intel Core i5-13500H', '8GB DDR5', '256GB NVMe', 'Intel Iris Xe', '15.6 inch FHD IPS 144Hz', 'Bạc', 'Windows 11 Home'],
                    ],
                    [
                        'sku' => 'DELL-INS15-I5-16-512',
                        'price' => 15990000,
                        'discount_price' => 14490000,
                        'stock' => 20,
                        'is_default' => false,
                        'attrs' => ['Intel Core i5-13500H', '16GB DDR5', '512GB NVMe', 'Intel Iris Xe', '15.6 inch FHD IPS 144Hz', 'Bạc', 'Windows 11 Home'],
                    ],
                ],
            ],

            // ===== LAPTOP ĐỒ HỌA =====
            [
                'name' => 'ASUS ProArt Studiobook 16 OLED',
                'category' => 'laptop-do-hoa',
                'base_price' => 45990000,
                'featured' => true,
                'description' => 'ASUS ProArt Studiobook với màn hình OLED 3.2K chuẩn màu Pantone, CPU Intel Core i9 và RTX 4070. Dành cho designer và content creator chuyên nghiệp.',
                'variations' => [
                    [
                        'sku' => 'PROART-I9-32-1TB',
                        'price' => 45990000,
                        'discount_price' => 43490000,
                        'stock' => 5,
                        'is_default' => true,
                        'attrs' => ['Intel Core i9-14900HX', '32GB DDR5', '1TB NVMe', 'NVIDIA RTX 4070 8GB', '16 inch WQXGA IPS', 'Đen', 'Windows 11 Pro'],
                    ],
                    [
                        'sku' => 'PROART-I9-64-2TB',
                        'price' => 52990000,
                        'discount_price' => 49990000,
                        'stock' => 3,
                        'is_default' => false,
                        'attrs' => ['Intel Core i9-14900HX', '64GB DDR5', '2TB NVMe', 'NVIDIA RTX 4070 8GB', '16 inch WQXGA IPS', 'Đen', 'Windows 11 Pro'],
                    ],
                ],
            ],
            [
                'name' => 'Dell XPS 16 9640',
                'category' => 'laptop-do-hoa',
                'base_price' => 42990000,
                'featured' => true,
                'description' => 'Dell XPS 16 viền siêu mỏng, màn hình OLED 4K+ rực rỡ, thiết kế premium với vỏ nhôm nguyên khối. Hoàn hảo cho sáng tạo nội dung.',
                'variations' => [
                    [
                        'sku' => 'XPS16-I7-32-1TB',
                        'price' => 42990000,
                        'discount_price' => 40490000,
                        'stock' => 7,
                        'is_default' => true,
                        'attrs' => ['Intel Core i7-14700HX', '32GB DDR5', '1TB NVMe', 'NVIDIA RTX 4060 8GB', '16 inch WQXGA IPS', 'Bạc', 'Windows 11 Pro'],
                    ],
                    [
                        'sku' => 'XPS16-I9-64-2TB',
                        'price' => 52990000,
                        'discount_price' => 49990000,
                        'stock' => 4,
                        'is_default' => false,
                        'attrs' => ['Intel Core i9-14900HX', '64GB DDR5', '2TB NVMe', 'NVIDIA RTX 4070 8GB', '16 inch WQXGA IPS', 'Bạc', 'Windows 11 Pro'],
                    ],
                ],
            ],
            [
                'name' => 'MSI Creator Z16 HX Studio',
                'category' => 'laptop-do-hoa',
                'base_price' => 39990000,
                'featured' => false,
                'description' => 'MSI Creator Z16 với màn hình Mini LED QHD+ 120Hz, Intel Core i7 HX và RTX 4060. Thiết kế sang trọng cho các nhà sáng tạo.',
                'variations' => [
                    [
                        'sku' => 'CREATOR-Z16-I7-32-1TB',
                        'price' => 39990000,
                        'discount_price' => 37490000,
                        'stock' => 6,
                        'is_default' => true,
                        'attrs' => ['Intel Core i7-14700HX', '32GB DDR5', '1TB NVMe', 'NVIDIA RTX 4060 8GB', '16 inch WQXGA IPS', 'Xám', 'Windows 11 Pro'],
                    ],
                    [
                        'sku' => 'CREATOR-Z16-I7-64-2TB',
                        'price' => 47990000,
                        'discount_price' => 44990000,
                        'stock' => 3,
                        'is_default' => false,
                        'attrs' => ['Intel Core i7-14700HX', '64GB DDR5', '2TB NVMe', 'NVIDIA RTX 4070 8GB', '16 inch WQXGA IPS', 'Xám', 'Windows 11 Pro'],
                    ],
                ],
            ],

            // ===== LAPTOP MỎNG NHẸ =====
            [
                'name' => 'MacBook Air M3 15 inch',
                'category' => 'laptop-mong-nhe',
                'base_price' => 32990000,
                'featured' => true,
                'description' => 'MacBook Air M3 15 inch siêu mỏng nhẹ, chip Apple M3 mạnh mẽ, pin cả ngày, màn hình Liquid Retina sắc nét. Hoàn hảo cho mọi nhu cầu.',
                'variations' => [
                    [
                        'sku' => 'MBA-M3-15-8-256',
                        'price' => 32990000,
                        'discount_price' => 31490000,
                        'stock' => 20,
                        'is_default' => true,
                        'attrs' => ['Apple M3', '8GB DDR5', '256GB NVMe', 'Apple GPU 10-core', '14.2 inch Liquid Retina XDR', 'Xám', 'macOS Sonoma'],
                    ],
                    [
                        'sku' => 'MBA-M3-15-16-512',
                        'price' => 37990000,
                        'discount_price' => 35990000,
                        'stock' => 15,
                        'is_default' => false,
                        'attrs' => ['Apple M3', '16GB DDR5', '512GB NVMe', 'Apple GPU 10-core', '14.2 inch Liquid Retina XDR', 'Bạc', 'macOS Sonoma'],
                    ],
                ],
            ],
            [
                'name' => 'MacBook Pro 16 M3 Pro',
                'category' => 'laptop-mong-nhe',
                'base_price' => 56990000,
                'featured' => true,
                'description' => 'MacBook Pro 16 inch chip M3 Pro, hiệu năng chuyên nghiệp với pin lên đến 22 giờ, màn hình Liquid Retina XDR, hệ thống loa 6 loa.',
                'variations' => [
                    [
                        'sku' => 'MBP16-M3P-18-512',
                        'price' => 56990000,
                        'discount_price' => 54490000,
                        'stock' => 8,
                        'is_default' => true,
                        'attrs' => ['Apple M3 Pro', '16GB DDR5', '512GB NVMe', 'Apple GPU 18-core', '14.2 inch Liquid Retina XDR', 'Xám', 'macOS Sonoma'],
                    ],
                    [
                        'sku' => 'MBP16-M3P-36-1TB',
                        'price' => 67990000,
                        'discount_price' => 64990000,
                        'stock' => 5,
                        'is_default' => false,
                        'attrs' => ['Apple M3 Pro', '32GB DDR5', '1TB NVMe', 'Apple GPU 18-core', '14.2 inch Liquid Retina XDR', 'Bạc', 'macOS Sonoma'],
                    ],
                ],
            ],
            [
                'name' => 'ASUS Zenbook 14 OLED UX3405',
                'category' => 'laptop-mong-nhe',
                'base_price' => 24990000,
                'featured' => false,
                'description' => 'ASUS Zenbook 14 OLED siêu mỏng 1.39kg, màn hình OLED 2.8K sắc nét, Intel Core Ultra, pin 75Wh. Thiết kế tinh tế cho người dùng di động.',
                'variations' => [
                    [
                        'sku' => 'ZENBOOK14-I5-16-512',
                        'price' => 24990000,
                        'discount_price' => 22990000,
                        'stock' => 18,
                        'is_default' => true,
                        'attrs' => ['Intel Core i5-13500H', '16GB DDR5', '512GB NVMe', 'Intel Iris Xe', '14 inch FHD IPS', 'Bạc', 'Windows 11 Home'],
                    ],
                    [
                        'sku' => 'ZENBOOK14-I7-16-1TB',
                        'price' => 29990000,
                        'discount_price' => 27990000,
                        'stock' => 10,
                        'is_default' => false,
                        'attrs' => ['Intel Core i7-13700H', '16GB DDR5', '1TB NVMe', 'Intel Iris Xe', '14 inch FHD IPS', 'Xám', 'Windows 11 Home'],
                    ],
                ],
            ],
            [
                'name' => 'HP Envy x360 14-fa0050TU',
                'category' => 'laptop-mong-nhe',
                'base_price' => 22990000,
                'featured' => false,
                'description' => 'HP Envy x360 14 laptop 2-in-1 xoay gập 360 độ, màn hình cảm ứng OLED 2.8K, thiết kế sang trọng. Linh hoạt giữa laptop và tablet.',
                'variations' => [
                    [
                        'sku' => 'ENVY-X360-I5-16-512',
                        'price' => 22990000,
                        'discount_price' => 20990000,
                        'stock' => 14,
                        'is_default' => true,
                        'attrs' => ['Intel Core i5-13500H', '16GB DDR5', '512GB NVMe', 'Intel Iris Xe', '14 inch FHD IPS', 'Bạc', 'Windows 11 Home'],
                    ],
                    [
                        'sku' => 'ENVY-X360-I7-16-1TB',
                        'price' => 27990000,
                        'discount_price' => 25490000,
                        'stock' => 8,
                        'is_default' => false,
                        'attrs' => ['Intel Core i7-13700H', '16GB DDR5', '1TB NVMe', 'Intel Iris Xe', '14 inch FHD IPS', 'Xám', 'Windows 11 Home'],
                    ],
                ],
            ],
            [
                'name' => 'Lenovo Yoga Slim 7i Pro',
                'category' => 'laptop-mong-nhe',
                'base_price' => 25990000,
                'featured' => false,
                'description' => 'Lenovo Yoga Slim 7i Pro mỏng nhẹ chỉ 1.28kg, màn hình 2.8K OLED 90Hz, Intel Evo Platform. Hoàn hảo cho doanh nhân và người dùng di động.',
                'variations' => [
                    [
                        'sku' => 'YOGA-SLIM7I-I7-16-512',
                        'price' => 25990000,
                        'discount_price' => 23990000,
                        'stock' => 12,
                        'is_default' => true,
                        'attrs' => ['Intel Core i7-13700H', '16GB DDR5', '512GB NVMe', 'Intel Iris Xe', '14 inch FHD IPS', 'Xám', 'Windows 11 Home'],
                    ],
                    [
                        'sku' => 'YOGA-SLIM7I-I7-16-1TB',
                        'price' => 28990000,
                        'discount_price' => 26990000,
                        'stock' => 7,
                        'is_default' => false,
                        'attrs' => ['Intel Core i7-13700H', '16GB DDR5', '1TB NVMe', 'Intel Iris Xe', '14 inch FHD IPS', 'Bạc', 'Windows 11 Home'],
                    ],
                ],
            ],

            // ===== LAPTOP GAMING (thêm) =====
            [
                'name' => 'HP Victus 16-r1024TX',
                'category' => 'laptop-gaming',
                'base_price' => 23990000,
                'featured' => false,
                'description' => 'HP Victus 16 laptop gaming giá rẻ với RTX 4060, CPU Intel Core i7, màn hình 16.1 inch FHD 144Hz. Thiết kế cá tính, hiệu năng mạnh mẽ.',
                'variations' => [
                    [
                        'sku' => 'VICTUS16-I7-16-512',
                        'price' => 23990000,
                        'discount_price' => 21990000,
                        'stock' => 16,
                        'is_default' => true,
                        'attrs' => ['Intel Core i7-13700H', '16GB DDR5', '512GB NVMe', 'NVIDIA RTX 4060 8GB', '16 inch WQXGA IPS', 'Đen', 'Windows 11 Home'],
                    ],
                    [
                        'sku' => 'VICTUS16-I7-32-1TB',
                        'price' => 28990000,
                        'discount_price' => 26990000,
                        'stock' => 8,
                        'is_default' => false,
                        'attrs' => ['Intel Core i7-13700H', '32GB DDR5', '1TB NVMe', 'NVIDIA RTX 4060 8GB', '16 inch WQXGA IPS', 'Đen', 'Windows 11 Home'],
                    ],
                ],
            ],
            [
                'name' => 'Lenovo IdeaPad Gaming 3 15IAH7',
                'category' => 'laptop-gaming',
                'base_price' => 16990000,
                'featured' => false,
                'description' => 'Lenovo IdeaPad Gaming 3 giá rẻ cho sinh viên, trang bị RTX 3050 và Intel Core i5, đủ sức chơi mọi tựa game phổ biến.',
                'variations' => [
                    [
                        'sku' => 'IDEAPAD-G3-I5-8-512',
                        'price' => 16990000,
                        'discount_price' => 14990000,
                        'stock' => 22,
                        'is_default' => true,
                        'attrs' => ['Intel Core i5-12450H', '8GB DDR5', '512GB NVMe', 'NVIDIA RTX 3050 6GB', '15.6 inch FHD IPS 165Hz', 'Đen', 'Windows 11 Home'],
                    ],
                    [
                        'sku' => 'IDEAPAD-G3-I5-16-512',
                        'price' => 19990000,
                        'discount_price' => 17990000,
                        'stock' => 14,
                        'is_default' => false,
                        'attrs' => ['Intel Core i5-12450H', '16GB DDR5', '512GB NVMe', 'NVIDIA RTX 3050 6GB', '15.6 inch FHD IPS 165Hz', 'Đen', 'Windows 11 Home'],
                    ],
                ],
            ],

            // ===== ĐIỆN THOẠI =====
            [
                'name' => 'Samsung Galaxy S24 256GB',
                'category' => 'dien-thoai',
                'base_price' => 21990000,
                'featured' => true,
                'description' => 'Samsung Galaxy S24 với màn hình sắc nét, hiệu năng mạnh mẽ và camera chất lượng cao cho nhu cầu chụp ảnh, giải trí và làm việc.',
                'variations' => [
                    [
                        'sku' => 'GALAXY-S24-256-BLACK',
                        'price' => 21990000,
                        'discount_price' => 20990000,
                        'stock' => 30,
                        'is_default' => true,
                        'attrs' => ['Apple M3', '8GB DDR5', '256GB NVMe', 'Intel UHD Graphics', '14 inch FHD IPS', 'Đen', 'Windows 11 Home'],
                    ],
                    [
                        'sku' => 'GALAXY-S24-256-WHITE',
                        'price' => 21990000,
                        'discount_price' => 20990000,
                        'stock' => 25,
                        'is_default' => false,
                        'attrs' => ['Apple M3', '8GB DDR5', '256GB NVMe', 'Intel UHD Graphics', '14 inch FHD IPS', 'Trắng', 'Windows 11 Home'],
                    ],
                ],
            ],
            [
                'name' => 'iPhone 15 128GB',
                'category' => 'dien-thoai',
                'base_price' => 19990000,
                'featured' => true,
                'description' => 'iPhone 15 thiết kế cao cấp, hiệu năng ổn định và camera tốt, phù hợp cho người dùng cần một chiếc điện thoại bền bỉ và mượt mà.',
                'variations' => [
                    [
                        'sku' => 'IPHONE15-128-BLACK',
                        'price' => 19990000,
                        'discount_price' => 18990000,
                        'stock' => 20,
                        'is_default' => true,
                        'attrs' => ['Apple M3', '8GB DDR5', '256GB NVMe', 'Apple GPU 10-core', '14 inch FHD IPS', 'Đen', 'macOS Sonoma'],
                    ],
                    [
                        'sku' => 'IPHONE15-128-SILVER',
                        'price' => 19990000,
                        'discount_price' => 18990000,
                        'stock' => 18,
                        'is_default' => false,
                        'attrs' => ['Apple M3', '8GB DDR5', '256GB NVMe', 'Apple GPU 10-core', '14 inch FHD IPS', 'Bạc', 'macOS Sonoma'],
                    ],
                ],
            ],

            // ===== TABLET =====
            [
                'name' => 'iPad Air M2 11 inch WiFi 128GB',
                'category' => 'tablet',
                'base_price' => 17990000,
                'featured' => true,
                'description' => 'iPad Air M2 mỏng nhẹ, màn hình đẹp, hiệu năng mạnh, phù hợp ghi chú, học tập và làm việc di động.',
                'variations' => [
                    [
                        'sku' => 'IPAD-AIR-M2-128-BLUE',
                        'price' => 17990000,
                        'discount_price' => 16990000,
                        'stock' => 22,
                        'is_default' => true,
                        'attrs' => ['Apple M3', '8GB DDR5', '256GB NVMe', 'Apple GPU 10-core', '14 inch FHD IPS', 'Xám', 'macOS Sonoma'],
                    ],
                    [
                        'sku' => 'IPAD-AIR-M2-256-GRAY',
                        'price' => 20990000,
                        'discount_price' => 19990000,
                        'stock' => 16,
                        'is_default' => false,
                        'attrs' => ['Apple M3', '8GB DDR5', '512GB NVMe', 'Apple GPU 10-core', '14 inch FHD IPS', 'Bạc', 'macOS Sonoma'],
                    ],
                ],
            ],
            [
                'name' => 'Samsung Galaxy Tab S9 WiFi 128GB',
                'category' => 'tablet',
                'base_price' => 16990000,
                'featured' => false,
                'description' => 'Galaxy Tab S9 màn hình AMOLED sắc nét, bút S Pen đi kèm, phù hợp làm việc, học tập và giải trí đa phương tiện.',
                'variations' => [
                    [
                        'sku' => 'TAB-S9-128-GRAY',
                        'price' => 16990000,
                        'discount_price' => 15990000,
                        'stock' => 24,
                        'is_default' => true,
                        'attrs' => ['Intel Core i5-12450H', '8GB DDR5', '256GB NVMe', 'Intel UHD Graphics', '14 inch FHD IPS', 'Xám', 'Windows 11 Home'],
                    ],
                    [
                        'sku' => 'TAB-S9-256-BLACK',
                        'price' => 18990000,
                        'discount_price' => 17990000,
                        'stock' => 15,
                        'is_default' => false,
                        'attrs' => ['Intel Core i5-12450H', '8GB DDR5', '512GB NVMe', 'Intel UHD Graphics', '14 inch FHD IPS', 'Đen', 'Windows 11 Home'],
                    ],
                ],
            ],

            // ===== PHỤ KIỆN =====
            [
                'name' => 'Chuột Gaming Logitech G502 X',
                'category' => 'phu-kien-laptop',
                'base_price' => 1890000,
                'featured' => false,
                'description' => 'Chuột gaming Logitech G502 X cảm biến HERO 25K, 13 nút lập trình, trọng lượng 89g. Thiết kế ergonomic thoải mái cho gaming dài.',
                'variations' => [
                    [
                        'sku' => 'G502X-DEN',
                        'price' => 1890000,
                        'discount_price' => 1590000,
                        'stock' => 50,
                        'is_default' => true,
                        'attrs' => ['Đen'],
                    ],
                ],
            ],
            [
                'name' => 'Bàn Phím Cơ Razer BlackWidow V4',
                'category' => 'phu-kien-laptop',
                'base_price' => 2490000,
                'featured' => false,
                'description' => 'Bàn phím cơ Razer BlackWidow V4 switch Razer Green, RGB Chroma, macro keys. Bàn phím gaming cao cấp với độ bền 100 triệu lần nhấn.',
                'variations' => [
                    [
                        'sku' => 'RAZER-BW-V4',
                        'price' => 2490000,
                        'discount_price' => 2190000,
                        'stock' => 35,
                        'is_default' => true,
                        'attrs' => ['Đen'],
                    ],
                ],
            ],
            [
                'name' => 'Tai Nghe Gaming HyperX Cloud III',
                'category' => 'phu-kien-laptop',
                'base_price' => 1990000,
                'featured' => false,
                'description' => 'Tai nghe gaming HyperX Cloud III âm thanh DTS Headphone:X, mic khử ồn, đệm tai memory foam thoải mái. Tương thích PC, PS5, Xbox.',
                'variations' => [
                    [
                        'sku' => 'HYPERX-CLOUD3-DEN',
                        'price' => 1990000,
                        'discount_price' => 1690000,
                        'stock' => 40,
                        'is_default' => true,
                        'attrs' => ['Đen'],
                    ],
                ],
            ],
            [
                'name' => 'Balo Laptop ASUS ROG Ranger BP1500G',
                'category' => 'phu-kien-laptop',
                'base_price' => 1290000,
                'featured' => false,
                'description' => 'Balo laptop ASUS ROG Ranger chứa laptop đến 17 inch, chống nước, nhiều ngăn tiện dụng. Thiết kế gaming phong cách.',
                'variations' => [
                    [
                        'sku' => 'ROG-BALO-DEN',
                        'price' => 1290000,
                        'discount_price' => 990000,
                        'stock' => 30,
                        'is_default' => true,
                        'attrs' => ['Đen'],
                    ],
                ],
            ],
            [
                'name' => 'Đế Tản Nhiệt Laptop Cooler Master NotePal X3',
                'category' => 'phu-kien-laptop',
                'base_price' => 790000,
                'featured' => false,
                'description' => 'Đế tản nhiệt Cooler Master NotePal X3 với quạt 200mm LED xanh, hỗ trợ laptop đến 17 inch. Giảm nhiệt hiệu quả khi gaming.',
                'variations' => [
                    [
                        'sku' => 'NOTEPAL-X3',
                        'price' => 790000,
                        'discount_price' => 590000,
                        'stock' => 45,
                        'is_default' => true,
                        'attrs' => ['Đen'],
                    ],
                ],
            ],
        ];

        foreach ($products as $productData) {
            $category = $categories[$productData['category']];

            $product = Product::create([
                'name' => $productData['name'],
                'slug' => Str::slug($productData['name']),
                'category_id' => $category->id,
                'base_price' => $productData['base_price'],
                'description' => $productData['description'],
                'featured' => $productData['featured'],
                'status' => true,
            ]);

            foreach ($productData['variations'] as $varData) {
                $variation = ProductVariation::create([
                    'product_id' => $product->id,
                    'sku' => $varData['sku'],
                    'price' => $varData['price'],
                    'discount_price' => $varData['discount_price'],
                    'stock_quantity' => $varData['stock'],
                    'is_default' => $varData['is_default'],
                    'status' => true,
                ]);

                foreach ($varData['attrs'] as $attrDisplayValue) {
                    $attrValue = $attrValues[$attrDisplayValue] ?? null;
                    if ($attrValue) {
                        VariationAttribute::create([
                            'product_variation_id' => $variation->id,
                            'attribute_value_id' => $attrValue->id,
                        ]);
                    }
                }
            }
        }
    }
}
