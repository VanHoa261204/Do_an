-- ============================================
-- Laptop Store DATABASE SEED DATA
-- Sản phẩm Laptop & Phụ Kiện
-- Import script for MySQL
-- ============================================

USE laptop_store;

SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE TABLE invoices;
TRUNCATE TABLE order_items;
TRUNCATE TABLE orders;
TRUNCATE TABLE review_replies;
TRUNCATE TABLE reviews;
TRUNCATE TABLE variation_images;
TRUNCATE TABLE variation_attributes;
TRUNCATE TABLE product_variations;
TRUNCATE TABLE product_images;
TRUNCATE TABLE products;
TRUNCATE TABLE attribute_values;
TRUNCATE TABLE attribute_types;
TRUNCATE TABLE categories;
TRUNCATE TABLE users;

SET FOREIGN_KEY_CHECKS = 1;

SET FOREIGN_KEY_CHECKS = 0;

-- ============================================
-- CATEGORIES
-- ============================================
INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `image`, `created_at`, `updated_at`) VALUES
(1, 'Laptop Gaming', 'laptop-gaming', 'Laptop chuyên dụng cho game thủ với card đồ họa mạnh mẽ và tản nhiệt hiệu quả', 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(2, 'Laptop Văn Phòng', 'laptop-van-phong', 'Laptop mỏng nhẹ, phù hợp cho công việc văn phòng và học tập', 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(3, 'Laptop Cao Cấp', 'laptop-cao-cap', 'Laptop cao cấp với thiết kế sang trọng, màn hình và hiệu năng đỉnh cao', 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(4, 'Laptop Đồ Họa', 'laptop-do-hoa', 'Laptop chuyên dụng cho thiết kế đồ họa, render video và sáng tạo nội dung', 'https://images.unsplash.com/photo-1593642702821-c8da6771f0c6?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(5, 'Phụ Kiện Laptop', 'phu-kien-laptop', 'Phụ kiện đi kèm laptop: chuột, bàn phím, túi chống sốc, đế tản nhiệt...', 'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', '2025-01-01 00:00:00', '2025-01-01 00:00:00');

-- ============================================
-- ATTRIBUTE TYPES
-- ============================================
INSERT INTO `attribute_types` (`id`, `name`, `display_name`, `created_at`, `updated_at`) VALUES
(1, 'cpu', 'CPU', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(2, 'ram', 'RAM', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(3, 'storage', 'Ổ cứng', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(4, 'screen_size', 'Màn hình', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(5, 'gpu', 'Card đồ họa', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(6, 'color', 'Màu sắc', '2025-01-01 00:00:00', '2025-01-01 00:00:00');

-- ============================================
-- ATTRIBUTE VALUES
-- ============================================
INSERT INTO `attribute_values` (`id`, `attribute_type_id`, `value`, `display_value`, `created_at`, `updated_at`) VALUES
-- CPU (attribute_type_id = 1)
(1, 1, 'intel-core-i5-13500h', 'Intel Core i5-13500H', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(2, 1, 'intel-core-i7-13700h', 'Intel Core i7-13700H', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(3, 1, 'intel-core-i9-13900hx', 'Intel Core i9-13900HX', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(4, 1, 'amd-ryzen-5-7535hs', 'AMD Ryzen 5 7535HS', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(5, 1, 'amd-ryzen-7-7840hs', 'AMD Ryzen 7 7840HS', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(6, 1, 'amd-ryzen-9-7945hx', 'AMD Ryzen 9 7945HX', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(7, 1, 'apple-m2', 'Apple M2', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(8, 1, 'apple-m3-pro', 'Apple M3 Pro', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(9, 1, 'apple-m3-max', 'Apple M3 Max', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(10, 1, 'intel-core-i3-1315u', 'Intel Core i3-1315U', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),

-- RAM (attribute_type_id = 2)
(11, 2, '8gb', '8GB', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(12, 2, '16gb', '16GB', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(13, 2, '32gb', '32GB', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(14, 2, '64gb', '64GB', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),

-- Storage (attribute_type_id = 3)
(15, 3, '256gb-ssd', '256GB SSD', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(16, 3, '512gb-ssd', '512GB SSD', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(17, 3, '1tb-ssd', '1TB SSD', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(18, 3, '2tb-ssd', '2TB SSD', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),

-- Screen Size (attribute_type_id = 4)
(19, 4, '13.3-inch', '13.3 inch', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(20, 4, '14-inch', '14 inch', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(21, 4, '15.6-inch', '15.6 inch', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(22, 4, '16-inch', '16 inch', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(23, 4, '17.3-inch', '17.3 inch', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),

-- GPU (attribute_type_id = 5)
(24, 5, 'nvidia-rtx-4050', 'NVIDIA RTX 4050', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(25, 5, 'nvidia-rtx-4060', 'NVIDIA RTX 4060', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(26, 5, 'nvidia-rtx-4070', 'NVIDIA RTX 4070', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(27, 5, 'nvidia-rtx-4080', 'NVIDIA RTX 4080', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(28, 5, 'nvidia-rtx-4090', 'NVIDIA RTX 4090', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(29, 5, 'intel-iris-xe', 'Intel Iris Xe', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(30, 5, 'apple-gpu-10-core', 'Apple GPU 10-core', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(31, 5, 'apple-gpu-18-core', 'Apple GPU 18-core', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(32, 5, 'apple-gpu-40-core', 'Apple GPU 40-core', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(33, 5, 'amd-radeon-rx-7600s', 'AMD Radeon RX 7600S', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),

-- Color (attribute_type_id = 6)
(34, 6, 'black', 'Đen', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(35, 6, 'silver', 'Bạc', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(36, 6, 'space-gray', 'Xám', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(37, 6, 'white', 'Trắng', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(38, 6, 'blue', 'Xanh Dương', '2025-01-01 00:00:00', '2025-01-01 00:00:00');

-- ============================================
-- PRODUCTS
-- ============================================
INSERT INTO `products` (`id`, `category_id`, `name`, `slug`, `description`, `base_price`, `featured`, `status`, `created_at`, `updated_at`) VALUES
-- Laptop Gaming (category_id = 1)
(1, 1, 'ASUS ROG Strix G16', 'asus-rog-strix-g16', 'Laptop gaming ASUS ROG Strix G16 với Intel Core i7-13700H, RTX 4060, màn hình 16 inch 165Hz QHD. Tản nhiệt hiệu quả, bàn phím RGB per-key.', 32990000, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(2, 1, 'MSI Katana 15', 'msi-katana-15', 'Laptop gaming MSI Katana 15 với Intel Core i7-13700H, RTX 4050, màn hình 15.6 inch 144Hz FHD. Thiết kế mạnh mẽ, hiệu năng gaming ổn định.', 24990000, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(3, 1, 'Lenovo Legion 5 Pro', 'lenovo-legion-5-pro', 'Laptop gaming Lenovo Legion 5 Pro với AMD Ryzen 7 7840HS, RTX 4070, màn hình 16 inch 240Hz QHD+. Thiết kế cao cấp, hiệu năng vượt trội.', 38990000, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(4, 1, 'Acer Nitro 5', 'acer-nitro-5', 'Laptop gaming Acer Nitro 5 với AMD Ryzen 5 7535HS, RTX 4050, màn hình 15.6 inch 144Hz FHD. Laptop gaming giá tốt cho sinh viên.', 19990000, 0, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(5, 1, 'ASUS TUF Gaming A15', 'asus-tuf-gaming-a15', 'Laptop gaming ASUS TUF Gaming A15 với AMD Ryzen 7 7840HS, RTX 4060, màn hình 15.6 inch 144Hz FHD. Bền bỉ theo tiêu chuẩn quân đội.', 27990000, 0, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),

-- Laptop Văn Phòng (category_id = 2)
(6, 2, 'Lenovo ThinkPad E14 Gen 5', 'lenovo-thinkpad-e14-gen5', 'Laptop văn phòng Lenovo ThinkPad E14 Gen 5 với Intel Core i5-13500H, màn hình 14 inch FHD IPS. Bàn phím thoải mái, bảo mật tốt.', 16990000, 0, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(7, 2, 'HP Pavilion 15', 'hp-pavilion-15', 'Laptop văn phòng HP Pavilion 15 với Intel Core i5-13500H, màn hình 15.6 inch FHD IPS. Thiết kế thanh lịch, phù hợp học tập và làm việc.', 14990000, 0, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(8, 2, 'Dell Inspiron 14', 'dell-inspiron-14', 'Laptop văn phòng Dell Inspiron 14 với Intel Core i3-1315U, màn hình 14 inch FHD. Giá tốt, phù hợp nhu cầu cơ bản.', 11990000, 0, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(9, 2, 'Acer Aspire 5', 'acer-aspire-5', 'Laptop văn phòng Acer Aspire 5 với AMD Ryzen 5 7535HS, màn hình 15.6 inch FHD IPS. Hiệu năng tốt trong tầm giá.', 13990000, 0, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),

-- Laptop Cao Cấp (category_id = 3)
(10, 3, 'MacBook Air M2', 'macbook-air-m2', 'MacBook Air M2 với chip Apple M2, màn hình Liquid Retina 13.6 inch. Siêu mỏng nhẹ, pin cả ngày, hiệu năng vượt trội.', 27990000, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(11, 3, 'MacBook Pro 16 M3 Pro', 'macbook-pro-16-m3-pro', 'MacBook Pro 16 M3 Pro với chip Apple M3 Pro, màn hình Liquid Retina XDR 16 inch. Hiệu năng chuyên nghiệp, pin lên đến 22 giờ.', 62990000, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(12, 3, 'Dell XPS 15', 'dell-xps-15', 'Laptop cao cấp Dell XPS 15 với Intel Core i7-13700H, RTX 4050, màn hình OLED 15.6 inch 3.5K. Thiết kế sang trọng, viền siêu mỏng.', 45990000, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(13, 3, 'HP Spectre x360 14', 'hp-spectre-x360-14', 'Laptop cao cấp HP Spectre x360 14 với Intel Core i7-13700H, màn hình OLED 14 inch 2.8K cảm ứng xoay 360°. Thiết kế đẳng cấp.', 42990000, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),

-- Laptop Đồ Họa (category_id = 4)
(14, 4, 'MacBook Pro 16 M3 Max', 'macbook-pro-16-m3-max', 'MacBook Pro 16 M3 Max với chip Apple M3 Max, GPU 40-core, màn hình Liquid Retina XDR 16 inch. Hiệu năng đồ họa khủng cho chuyên gia.', 89990000, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(15, 4, 'ASUS ProArt Studiobook 16', 'asus-proart-studiobook-16', 'Laptop đồ họa ASUS ProArt Studiobook 16 với Intel Core i9-13900HX, RTX 4080, màn hình OLED 3.2K 16 inch. Dành cho nhà sáng tạo nội dung.', 69990000, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(16, 4, 'Dell Precision 5680', 'dell-precision-5680', 'Laptop workstation Dell Precision 5680 với Intel Core i7-13700H, RTX 4070, màn hình OLED 16 inch. Hiệu năng chuyên nghiệp cho đồ họa 3D.', 55990000, 0, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(17, 4, 'Lenovo ThinkPad P16s Gen 2', 'lenovo-thinkpad-p16s-gen2', 'Laptop workstation Lenovo ThinkPad P16s Gen 2 với AMD Ryzen 7 7840HS, RTX 4050, màn hình 16 inch 2.5K. Bền bỉ, tin cậy.', 35990000, 0, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),

-- Phụ Kiện Laptop (category_id = 5)
(18, 5, 'Chuột Logitech MX Master 3S', 'chuot-logitech-mx-master-3s', 'Chuột không dây Logitech MX Master 3S, cảm biến 8000 DPI, kết nối Bluetooth và USB receiver. Thiết kế ergonomic, cuộn MagSpeed.', 2490000, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(19, 5, 'Bàn Phím Cơ Keychron K8 Pro', 'ban-phim-co-keychron-k8-pro', 'Bàn phím cơ Keychron K8 Pro, switch Gateron G Pro, kết nối Bluetooth/USB-C. Tương thích Mac và Windows, hot-swappable.', 2190000, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(20, 5, 'Túi Chống Sốc Tomtoc 360', 'tui-chong-soc-tomtoc-360', 'Túi chống sốc Tomtoc 360 cho laptop 15.6 inch, bảo vệ 360° với lớp đệm CornerArmor. Chống nước, nhiều ngăn tiện dụng.', 690000, 0, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(21, 5, 'Đế Tản Nhiệt Laptop Cooler Master NotePal X3', 'de-tan-nhiet-cooler-master-notepal-x3', 'Đế tản nhiệt Cooler Master NotePal X3 với quạt 200mm, LED xanh, hỗ trợ laptop đến 17 inch. Giảm nhiệt hiệu quả khi gaming.', 890000, 0, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(22, 5, 'Hub USB-C Anker PowerExpand 8-in-1', 'hub-usb-c-anker-powerexpand-8in1', 'Hub USB-C Anker PowerExpand 8-in-1 với HDMI 4K, USB-A 3.0, USB-C PD 100W, khe đọc thẻ SD/microSD, Ethernet. Mở rộng kết nối toàn diện.', 1590000, 0, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(23, 5, 'Tai Nghe Sony WH-1000XM5', 'tai-nghe-sony-wh-1000xm5', 'Tai nghe chống ồn Sony WH-1000XM5, driver 30mm, pin 30 giờ. Chống ồn hàng đầu thế giới, âm thanh Hi-Res Audio.', 7990000, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(24, 5, 'Balo Laptop Tomtoc Premium H62', 'balo-laptop-tomtoc-premium-h62', 'Balo laptop Tomtoc Premium H62 cho laptop 16 inch, chống nước, ngăn laptop chống sốc, nhiều ngăn chứa đồ. Thiết kế hiện đại.', 1490000, 0, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(25, 5, 'Chuột Gaming Razer DeathAdder V3', 'chuot-gaming-razer-deathadder-v3', 'Chuột gaming Razer DeathAdder V3, cảm biến Focus Pro 30K, 59g siêu nhẹ. Switch quang học Gen-3, thiết kế ergonomic huyền thoại.', 1890000, 0, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00');

-- ============================================
-- PRODUCT IMAGES
-- ============================================
INSERT INTO `product_images` (`id`, `product_id`, `image_path`, `is_primary`, `created_at`, `updated_at`) VALUES
-- ASUS ROG Strix G16
(1, 1, 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(2, 1, 'https://images.unsplash.com/photo-1593642702821-c8da6771f0c6?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 0, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- MSI Katana 15
(3, 2, 'https://images.unsplash.com/photo-1593642702821-c8da6771f0c6?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(4, 2, 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 0, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Lenovo Legion 5 Pro
(5, 3, 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(6, 3, 'https://images.unsplash.com/photo-1593642702821-c8da6771f0c6?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 0, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Acer Nitro 5
(7, 4, 'https://images.unsplash.com/photo-1593642702821-c8da6771f0c6?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- ASUS TUF Gaming A15
(8, 5, 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Lenovo ThinkPad E14
(9, 6, 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- HP Pavilion 15
(10, 7, 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Dell Inspiron 14
(11, 8, 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Acer Aspire 5
(12, 9, 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- MacBook Air M2
(13, 10, 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(14, 10, 'https://images.unsplash.com/photo-1611186871348-b1ce696e52c9?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 0, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- MacBook Pro 16 M3 Pro
(15, 11, 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(16, 11, 'https://images.unsplash.com/photo-1611186871348-b1ce696e52c9?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 0, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Dell XPS 15
(17, 12, 'https://images.unsplash.com/photo-1593642702821-c8da6771f0c6?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- HP Spectre x360 14
(18, 13, 'https://images.unsplash.com/photo-1593642702821-c8da6771f0c6?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- MacBook Pro 16 M3 Max
(19, 14, 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- ASUS ProArt Studiobook 16
(20, 15, 'https://images.unsplash.com/photo-1593642702821-c8da6771f0c6?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Dell Precision 5680
(21, 16, 'https://images.unsplash.com/photo-1593642702821-c8da6771f0c6?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Lenovo ThinkPad P16s Gen 2
(22, 17, 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Chuột Logitech MX Master 3S
(23, 18, 'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Bàn Phím Keychron K8 Pro
(24, 19, 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Túi Chống Sốc Tomtoc
(25, 20, 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Đế Tản Nhiệt
(26, 21, 'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Hub USB-C Anker
(27, 22, 'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Tai Nghe Sony WH-1000XM5
(28, 23, 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Balo Tomtoc Premium
(29, 24, 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Chuột Razer DeathAdder V3
(30, 25, 'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00');

-- ============================================
-- PRODUCT VARIATIONS
-- ============================================
INSERT INTO `product_variations` (`id`, `product_id`, `sku`, `price`, `discount_price`, `stock_quantity`, `is_default`, `status`, `created_at`, `updated_at`) VALUES
-- ASUS ROG Strix G16 (2 variations)
(1, 1, 'ROG-STRIX-G16-001', 32990000, 30990000, 15, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(2, 1, 'ROG-STRIX-G16-002', 38990000, 36990000, 10, 0, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- MSI Katana 15
(3, 2, 'MSI-KATANA15-001', 24990000, 22990000, 20, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Lenovo Legion 5 Pro (2 variations)
(4, 3, 'LEGION-5PRO-001', 38990000, 36990000, 12, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(5, 3, 'LEGION-5PRO-002', 44990000, 42990000, 8, 0, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Acer Nitro 5
(6, 4, 'ACER-NITRO5-001', 19990000, 18490000, 25, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- ASUS TUF Gaming A15
(7, 5, 'ASUS-TUF-A15-001', 27990000, 25990000, 18, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Lenovo ThinkPad E14
(8, 6, 'THINKPAD-E14-001', 16990000, 15490000, 30, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- HP Pavilion 15
(9, 7, 'HP-PAVILION15-001', 14990000, 13990000, 35, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Dell Inspiron 14
(10, 8, 'DELL-INSPIRON14-001', 11990000, 10990000, 40, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Acer Aspire 5
(11, 9, 'ACER-ASPIRE5-001', 13990000, 12990000, 30, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- MacBook Air M2 (2 variations)
(12, 10, 'MBA-M2-001', 27990000, 26490000, 15, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(13, 10, 'MBA-M2-002', 32990000, 31490000, 10, 0, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- MacBook Pro 16 M3 Pro (2 variations)
(14, 11, 'MBP-16-M3PRO-001', 62990000, 60990000, 8, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(15, 11, 'MBP-16-M3PRO-002', 72990000, 70990000, 5, 0, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Dell XPS 15
(16, 12, 'DELL-XPS15-001', 45990000, 43990000, 10, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- HP Spectre x360 14
(17, 13, 'HP-SPECTRE-X360-001', 42990000, 40990000, 8, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- MacBook Pro 16 M3 Max
(18, 14, 'MBP-16-M3MAX-001', 89990000, 87990000, 5, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(19, 14, 'MBP-16-M3MAX-002', 109990000, 107990000, 3, 0, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- ASUS ProArt Studiobook 16
(20, 15, 'PROART-STUDIO16-001', 69990000, 67990000, 6, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Dell Precision 5680
(21, 16, 'DELL-PREC-5680-001', 55990000, 53990000, 7, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Lenovo ThinkPad P16s Gen 2
(22, 17, 'THINKPAD-P16S-001', 35990000, 33990000, 10, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Chuột Logitech MX Master 3S (2 màu)
(23, 18, 'LOGI-MX3S-001', 2490000, 2290000, 50, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(24, 18, 'LOGI-MX3S-002', 2490000, 2290000, 40, 0, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Bàn Phím Keychron K8 Pro
(25, 19, 'KEYCHRON-K8PRO-001', 2190000, 1990000, 35, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Túi Chống Sốc Tomtoc
(26, 20, 'TOMTOC-360-001', 690000, 590000, 60, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Đế Tản Nhiệt
(27, 21, 'CM-NOTEPAL-X3-001', 890000, 790000, 45, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Hub USB-C Anker
(28, 22, 'ANKER-HUB-8IN1-001', 1590000, 1390000, 40, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Tai Nghe Sony WH-1000XM5 (2 màu)
(29, 23, 'SONY-XM5-001', 7990000, 7490000, 20, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(30, 23, 'SONY-XM5-002', 7990000, 7490000, 15, 0, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Balo Tomtoc Premium
(31, 24, 'TOMTOC-H62-001', 1490000, 1290000, 30, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Chuột Razer DeathAdder V3
(32, 25, 'RAZER-DAV3-001', 1890000, 1690000, 25, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00');

-- ============================================
-- VARIATION ATTRIBUTES
-- ============================================

-- ASUS ROG Strix G16 - Variation 1 (i7/16GB/512GB/RTX4060)
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(1, 2, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),  -- Intel Core i7-13700H
(1, 12, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 16GB RAM
(1, 16, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 512GB SSD
(1, 22, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 16 inch
(1, 25, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- RTX 4060
(1, 34, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Đen

-- ASUS ROG Strix G16 - Variation 2 (i7/32GB/1TB/RTX4070)
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(2, 2, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),  -- Intel Core i7-13700H
(2, 13, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 32GB RAM
(2, 17, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 1TB SSD
(2, 22, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 16 inch
(2, 26, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- RTX 4070
(2, 36, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Xám

-- MSI Katana 15 - Variation 3 (i7/16GB/512GB/RTX4050)
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(3, 2, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),  -- Intel Core i7-13700H
(3, 12, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 16GB RAM
(3, 16, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 512GB SSD
(3, 21, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 15.6 inch
(3, 24, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- RTX 4050
(3, 34, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Đen

-- Lenovo Legion 5 Pro - Variation 4 (R7/16GB/512GB/RTX4070)
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(4, 5, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),  -- AMD Ryzen 7 7840HS
(4, 12, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 16GB RAM
(4, 16, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 512GB SSD
(4, 22, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 16 inch
(4, 26, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- RTX 4070
(4, 36, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Xám

-- Lenovo Legion 5 Pro - Variation 5 (R7/32GB/1TB/RTX4070)
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(5, 5, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),  -- AMD Ryzen 7 7840HS
(5, 13, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 32GB RAM
(5, 17, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 1TB SSD
(5, 22, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 16 inch
(5, 26, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- RTX 4070
(5, 34, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Đen

-- Acer Nitro 5 - Variation 6 (R5/16GB/512GB/RTX4050)
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(6, 4, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),  -- AMD Ryzen 5 7535HS
(6, 12, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 16GB RAM
(6, 16, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 512GB SSD
(6, 21, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 15.6 inch
(6, 24, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- RTX 4050
(6, 34, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Đen

-- ASUS TUF Gaming A15 - Variation 7 (R7/16GB/512GB/RTX4060)
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(7, 5, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),  -- AMD Ryzen 7 7840HS
(7, 12, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 16GB RAM
(7, 16, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 512GB SSD
(7, 21, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 15.6 inch
(7, 25, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- RTX 4060
(7, 36, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Xám

-- Lenovo ThinkPad E14 - Variation 8 (i5/8GB/256GB/Iris Xe)
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(8, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),  -- Intel Core i5-13500H
(8, 11, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 8GB RAM
(8, 15, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 256GB SSD
(8, 20, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 14 inch
(8, 29, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- Intel Iris Xe
(8, 34, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Đen

-- HP Pavilion 15 - Variation 9 (i5/8GB/512GB/Iris Xe)
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(9, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),  -- Intel Core i5-13500H
(9, 11, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 8GB RAM
(9, 16, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 512GB SSD
(9, 21, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 15.6 inch
(9, 29, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- Intel Iris Xe
(9, 35, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Bạc

-- Dell Inspiron 14 - Variation 10 (i3/8GB/256GB/Iris Xe)
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(10, 10, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- Intel Core i3-1315U
(10, 11, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 8GB RAM
(10, 15, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 256GB SSD
(10, 20, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 14 inch
(10, 29, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- Intel Iris Xe
(10, 35, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Bạc

-- Acer Aspire 5 - Variation 11 (R5/8GB/512GB)
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(11, 4, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),  -- AMD Ryzen 5 7535HS
(11, 11, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 8GB RAM
(11, 16, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 512GB SSD
(11, 21, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 15.6 inch
(11, 29, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- Intel Iris Xe
(11, 35, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Bạc

-- MacBook Air M2 - Variation 12 (M2/8GB/256GB)
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(12, 7, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),  -- Apple M2
(12, 11, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 8GB RAM
(12, 15, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 256GB SSD
(12, 19, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 13.3 inch
(12, 30, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- Apple GPU 10-core
(12, 36, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Xám

-- MacBook Air M2 - Variation 13 (M2/16GB/512GB)
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(13, 7, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),  -- Apple M2
(13, 12, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 16GB RAM
(13, 16, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 512GB SSD
(13, 19, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 13.3 inch
(13, 30, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- Apple GPU 10-core
(13, 35, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Bạc

-- MacBook Pro 16 M3 Pro - Variation 14 (M3 Pro/18GB/512GB)
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(14, 8, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),  -- Apple M3 Pro
(14, 12, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 16GB RAM
(14, 16, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 512GB SSD
(14, 22, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 16 inch
(14, 31, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- Apple GPU 18-core
(14, 36, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Xám

-- MacBook Pro 16 M3 Pro - Variation 15 (M3 Pro/36GB/1TB)
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(15, 8, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),  -- Apple M3 Pro
(15, 13, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 32GB RAM
(15, 17, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 1TB SSD
(15, 22, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 16 inch
(15, 31, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- Apple GPU 18-core
(15, 34, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Đen

-- Dell XPS 15 - Variation 16 (i7/16GB/512GB/RTX4050)
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(16, 2, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),  -- Intel Core i7-13700H
(16, 12, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 16GB RAM
(16, 16, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 512GB SSD
(16, 21, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 15.6 inch
(16, 24, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- RTX 4050
(16, 35, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Bạc

-- HP Spectre x360 14 - Variation 17 (i7/16GB/1TB/Iris Xe)
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(17, 2, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),  -- Intel Core i7-13700H
(17, 12, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 16GB RAM
(17, 17, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 1TB SSD
(17, 20, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 14 inch
(17, 29, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- Intel Iris Xe
(17, 34, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Đen

-- MacBook Pro 16 M3 Max - Variation 18 (M3 Max/36GB/1TB)
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(18, 9, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),  -- Apple M3 Max
(18, 13, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 32GB RAM
(18, 17, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 1TB SSD
(18, 22, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 16 inch
(18, 32, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- Apple GPU 40-core
(18, 36, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Xám

-- MacBook Pro 16 M3 Max - Variation 19 (M3 Max/64GB/2TB)
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(19, 9, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),  -- Apple M3 Max
(19, 14, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 64GB RAM
(19, 18, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 2TB SSD
(19, 22, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 16 inch
(19, 32, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- Apple GPU 40-core
(19, 34, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Đen

-- ASUS ProArt Studiobook 16 - Variation 20 (i9/32GB/1TB/RTX4080)
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(20, 3, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),  -- Intel Core i9-13900HX
(20, 13, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 32GB RAM
(20, 17, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 1TB SSD
(20, 22, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 16 inch
(20, 27, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- RTX 4080
(20, 34, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Đen

-- Dell Precision 5680 - Variation 21 (i7/32GB/1TB/RTX4070)
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(21, 2, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),  -- Intel Core i7-13700H
(21, 13, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 32GB RAM
(21, 17, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 1TB SSD
(21, 22, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 16 inch
(21, 26, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- RTX 4070
(21, 35, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Bạc

-- Lenovo ThinkPad P16s Gen 2 - Variation 22 (R7/16GB/512GB/RTX4050)
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(22, 5, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),  -- AMD Ryzen 7 7840HS
(22, 12, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 16GB RAM
(22, 16, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 512GB SSD
(22, 22, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 16 inch
(22, 24, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- RTX 4050
(22, 34, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Đen

-- Chuột Logitech MX Master 3S - Variation 23 (Đen)
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(23, 34, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Đen

-- Chuột Logitech MX Master 3S - Variation 24 (Trắng)
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(24, 37, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Trắng

-- Bàn Phím Keychron K8 Pro - Variation 25
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(25, 36, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Xám

-- Túi Chống Sốc Tomtoc - Variation 26
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(26, 34, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Đen

-- Đế Tản Nhiệt - Variation 27
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(27, 34, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Đen

-- Hub USB-C Anker - Variation 28
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(28, 36, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Xám

-- Tai Nghe Sony WH-1000XM5 - Variation 29 (Đen)
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(29, 34, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Đen

-- Tai Nghe Sony WH-1000XM5 - Variation 30 (Bạc)
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(30, 35, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Bạc

-- Balo Tomtoc Premium - Variation 31
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(31, 34, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Đen

-- Chuột Razer DeathAdder V3 - Variation 32
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(32, 34, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Đen

-- ============================================
-- VARIATION IMAGES
-- ============================================
INSERT INTO `variation_images` (`id`, `product_variation_id`, `image_path`, `is_primary`, `created_at`, `updated_at`) VALUES
(1, 1, 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(2, 2, 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(3, 3, 'https://images.unsplash.com/photo-1593642702821-c8da6771f0c6?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(4, 4, 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(5, 5, 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(6, 6, 'https://images.unsplash.com/photo-1593642702821-c8da6771f0c6?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(7, 7, 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(8, 8, 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(9, 9, 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(10, 10, 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(11, 11, 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(12, 12, 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(13, 13, 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(14, 14, 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(15, 15, 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(16, 16, 'https://images.unsplash.com/photo-1593642702821-c8da6771f0c6?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(17, 17, 'https://images.unsplash.com/photo-1593642702821-c8da6771f0c6?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(18, 18, 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(19, 19, 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(20, 20, 'https://images.unsplash.com/photo-1593642702821-c8da6771f0c6?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(21, 21, 'https://images.unsplash.com/photo-1593642702821-c8da6771f0c6?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(22, 22, 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(23, 23, 'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(24, 24, 'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(25, 25, 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(26, 26, 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(27, 27, 'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(28, 28, 'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(29, 29, 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(30, 30, 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(31, 31, 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(32, 32, 'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00');

-- ============================================
-- USERS
-- ============================================
-- Password for all users: "password" (hashed with bcrypt)
INSERT INTO `users` (`id`, `name`, `email`, `password`, `phone`, `address`, `role`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Admin User', 'admin@laptopstore.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0901234567', '123 Admin Street, Ho Chi Minh City', 'admin', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(2, 'Nguyễn Văn A', 'nguyenvana@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0912345678', '456 Customer Street, Hanoi', 'customer', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(3, 'Trần Thị B', 'tranthib@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0923456789', '789 User Avenue, Da Nang', 'customer', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(4, 'Lê Văn C', 'levanc@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0934567890', '321 Buyer Road, Can Tho', 'customer', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(5, 'Phạm Thị D', 'phamthid@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0945678901', '654 Shopper Lane, Hai Phong', 'customer', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00');

-- ============================================
-- REVIEWS
-- ============================================
INSERT INTO `reviews` (`id`, `user_id`, `product_id`, `rating`, `comment`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 1, 5, 'Laptop gaming cực đỉnh! Chơi game AAA mượt mà ở 1440p, màn hình 165Hz rất mượt. Tản nhiệt tốt, không bị throttle.', 'approved', '2025-01-15 10:30:00', '2025-01-15 10:30:00'),
(2, 3, 1, 4, 'ROG Strix G16 hiệu năng rất tốt, bàn phím RGB đẹp. Nhưng hơi nặng khi mang đi.', 'approved', '2025-01-16 14:20:00', '2025-01-16 14:20:00'),
(3, 4, 3, 5, 'Lenovo Legion 5 Pro xứng đáng đồng tiền bát gạo. RTX 4070 chiến mọi game, màn hình QHD+ 240Hz cực đẹp.', 'approved', '2025-01-17 09:15:00', '2025-01-17 09:15:00'),
(4, 2, 10, 5, 'MacBook Air M2 quá nhẹ và mỏng, pin cả ngày không lo hết. Dùng cho công việc văn phòng và code rất tuyệt!', 'approved', '2025-01-18 16:45:00', '2025-01-18 16:45:00'),
(5, 5, 11, 5, 'MacBook Pro 16 M3 Pro mạnh khủng khiếp. Render video 4K nhanh gấp đôi máy cũ. Màn hình XDR đẹp không tì vết.', 'approved', '2025-01-19 11:30:00', '2025-01-19 11:30:00'),
(6, 3, 7, 4, 'HP Pavilion 15 dùng cho học tập và văn phòng rất ổn. Thiết kế đẹp, nhẹ, pin khá. Giá hợp lý cho sinh viên.', 'approved', '2025-01-20 13:20:00', '2025-01-20 13:20:00'),
(7, 4, 18, 5, 'Chuột MX Master 3S quá ngon! Cuộn MagSpeed siêu mượt, kết nối 3 thiết bị cùng lúc. Dùng cả ngày không mỏi tay.', 'approved', '2025-01-21 15:10:00', '2025-01-21 15:10:00'),
(8, 2, 23, 5, 'Tai nghe Sony WH-1000XM5 chống ồn cực tốt. Ngồi quán cafe mà như trong phòng cách âm. Âm thanh chi tiết, bass sâu.', 'approved', '2025-01-22 10:45:00', '2025-01-22 10:45:00'),
(9, 5, 4, 4, 'Acer Nitro 5 giá tốt cho sinh viên muốn chơi game. RTX 4050 chạy được hầu hết game ở medium-high settings.', 'approved', '2025-01-23 08:30:00', '2025-01-23 08:30:00'),
(10, 3, 14, 5, 'MacBook Pro M3 Max quái vật render! Export video 8K, chạy After Effects, Blender mượt như bơ. Đáng từng đồng.', 'approved', '2025-01-24 17:00:00', '2025-01-24 17:00:00');

-- ============================================
-- REVIEW REPLIES
-- ============================================
INSERT INTO `review_replies` (`id`, `review_id`, `admin_id`, `content`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'Cảm ơn bạn đã đánh giá! ROG Strix G16 là lựa chọn tuyệt vời cho game thủ. Chúc bạn có những trải nghiệm gaming tuyệt vời!', '2025-01-15 11:00:00', '2025-01-15 11:00:00'),
(2, 4, 1, 'Cảm ơn bạn đã chọn MacBook Air M2! Đây thực sự là chiếc laptop mỏng nhẹ hoàn hảo cho công việc hàng ngày.', '2025-01-18 17:00:00', '2025-01-18 17:00:00'),
(3, 5, 1, 'Cảm ơn bạn đã tin tưởng MacBook Pro 16 M3 Pro! Chip M3 Pro thực sự mang lại hiệu năng vượt trội cho công việc sáng tạo.', '2025-01-19 12:00:00', '2025-01-19 12:00:00'),
(4, 7, 1, 'Cảm ơn bạn! MX Master 3S là chuột văn phòng hàng đầu hiện nay. Rất vui khi bạn hài lòng với sản phẩm!', '2025-01-21 16:00:00', '2025-01-21 16:00:00');

-- Re-enable foreign key checks
SET FOREIGN_KEY_CHECKS = 1;