<?php

namespace Database\Seeders;

use App\Models\AttributeType;
use App\Models\AttributeValue;
use Illuminate\Database\Seeder;

class AttributeSeeder extends Seeder
{
    public function run(): void
    {
        $attributes = [
            'CPU' => [
                'Intel Core i5-12450H',
                'Intel Core i5-13500H',
                'Intel Core i7-13700H',
                'Intel Core i7-14700HX',
                'Intel Core i9-14900HX',
                'AMD Ryzen 5 7535HS',
                'AMD Ryzen 7 7735HS',
                'AMD Ryzen 7 7840HS',
                'AMD Ryzen 9 7945HX',
                'Apple M3',
                'Apple M3 Pro',
            ],
            'RAM' => [
                '8GB DDR5',
                '16GB DDR5',
                '32GB DDR5',
                '64GB DDR5',
            ],
            'SSD' => [
                '256GB NVMe',
                '512GB NVMe',
                '1TB NVMe',
                '2TB NVMe',
            ],
            'Card Đồ Họa' => [
                'Intel UHD Graphics',
                'Intel Iris Xe',
                'NVIDIA RTX 3050 6GB',
                'NVIDIA RTX 4050 6GB',
                'NVIDIA RTX 4060 8GB',
                'NVIDIA RTX 4070 8GB',
                'NVIDIA RTX 4080 12GB',
                'AMD Radeon RX 7600M',
                'Apple GPU 10-core',
                'Apple GPU 18-core',
            ],
            'Màn Hình' => [
                '14 inch FHD IPS',
                '15.6 inch FHD IPS 144Hz',
                '15.6 inch FHD IPS 165Hz',
                '16 inch WQXGA IPS',
                '16 inch 2.5K IPS 165Hz',
                '14.2 inch Liquid Retina XDR',
            ],
            'Màu Sắc' => [
                'Đen',
                'Bạc',
                'Xám',
                'Trắng',
            ],
            'Hệ Điều Hành' => [
                'Windows 11 Home',
                'Windows 11 Pro',
                'macOS Sonoma',
            ],
        ];

        foreach ($attributes as $typeName => $values) {
            $type = AttributeType::create([
                'name' => strtolower(str_replace(' ', '_', $this->removeVietnamese($typeName))),
                'display_name' => $typeName,
            ]);

            foreach ($values as $value) {
                AttributeValue::create([
                    'attribute_type_id' => $type->id,
                    'value' => strtolower(str_replace(' ', '_', $this->removeVietnamese($value))),
                    'display_value' => $value,
                ]);
            }
        }
    }

    private function removeVietnamese(string $str): string
    {
        $str = preg_replace('/[àáạảãâầấậẩẫăằắặẳẵ]/u', 'a', $str);
        $str = preg_replace('/[èéẹẻẽêềếệểễ]/u', 'e', $str);
        $str = preg_replace('/[ìíịỉĩ]/u', 'i', $str);
        $str = preg_replace('/[òóọỏõôồốộổỗơờớợởỡ]/u', 'o', $str);
        $str = preg_replace('/[ùúụủũưừứựửữ]/u', 'u', $str);
        $str = preg_replace('/[ỳýỵỷỹ]/u', 'y', $str);
        $str = preg_replace('/đ/u', 'd', $str);
        $str = preg_replace('/[ÀÁẠẢÃÂẦẤẬẨẪĂẰẮẶẲẴ]/u', 'A', $str);
        $str = preg_replace('/[ÈÉẸẺẼÊỀẾỆỂỄ]/u', 'E', $str);
        $str = preg_replace('/[ÌÍỊỈĨ]/u', 'I', $str);
        $str = preg_replace('/[ÒÓỌỎÕÔỒỐỘỔỖƠỜỚỢỞỠ]/u', 'O', $str);
        $str = preg_replace('/[ÙÚỤỦŨƯỪỨỰỬỮ]/u', 'U', $str);
        $str = preg_replace('/[ỲÝỴỶỸ]/u', 'Y', $str);
        $str = preg_replace('/Đ/u', 'D', $str);
        return $str;
    }
}
