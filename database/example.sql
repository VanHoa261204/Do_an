-- ============================================
-- Laptop Store DATABASE SEED DATA
-- Import script for MySQL with Real Product Images
-- ============================================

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

-- Disable foreign key checks temporarily
SET FOREIGN_KEY_CHECKS = 0;

-- ============================================
-- CATEGORIES
-- ============================================
INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `image`, `created_at`, `updated_at`) VALUES
(1, 'Điện Thoại Gaming', 'dien-thoai-gaming', 'Điện thoại chuyên dụng cho game thủ với hiệu năng mạnh mẽ', 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(2, 'Điện Thoại Phổ Thông', 'dien-thoai-pho-thong', 'Điện thoại phù hợp cho nhu cầu cơ bản, giá cả phải chăng', 'https://images.unsplash.com/photo-1598327105666-5b89351aff97?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(3, 'Điện Thoại Cao Cấp', 'dien-thoai-cao-cap', 'Điện thoại cao cấp với camera và màn hình đỉnh cao', 'https://images.unsplash.com/photo-1592286927505-b0501ae2b0a3?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(4, 'Điện Thoại Gập', 'dien-thoai-gap', 'Điện thoại màn hình gập - công nghệ tương lai', 'https://images.unsplash.com/photo-1610945415295-d9bbf067e59c?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', '2025-01-01 00:00:00', '2025-01-01 00:00:00');

-- ============================================
-- ATTRIBUTE TYPES
-- ============================================
INSERT INTO `attribute_types` (`id`, `name`, `display_name`, `created_at`, `updated_at`) VALUES
(1, 'chipset', 'Chipset', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(2, 'ram', 'RAM', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(3, 'storage', 'Bộ nhớ', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(4, 'screen_size', 'Màn hình', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(5, 'battery', 'Pin', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(6, 'color', 'Màu sắc', '2025-01-01 00:00:00', '2025-01-01 00:00:00');

-- ============================================
-- ATTRIBUTE VALUES
-- ============================================
INSERT INTO `attribute_values` (`id`, `attribute_type_id`, `value`, `display_value`, `created_at`, `updated_at`) VALUES
(1, 1, 'snapdragon-8-gen-2', 'Snapdragon 8 Gen 2', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(2, 1, 'snapdragon-8-gen-3', 'Snapdragon 8 Gen 3', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(3, 1, 'apple-a17-pro', 'Apple A17 Pro', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(4, 1, 'mediatek-dimensity-9200', 'MediaTek Dimensity 9200', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(5, 1, 'snapdragon-778g', 'Snapdragon 778G', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(6, 1, 'mediatek-helio-g99', 'MediaTek Helio G99', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(7, 2, '6gb', '6GB', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(8, 2, '8gb', '8GB', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(9, 2, '12gb', '12GB', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(10, 2, '16gb', '16GB', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(11, 3, '128gb', '128GB', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(12, 3, '256gb', '256GB', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(13, 3, '512gb', '512GB', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(14, 3, '1tb', '1TB', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(15, 4, '6.1-inch', '6.1 inch', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(16, 4, '6.5-inch', '6.5 inch', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(17, 4, '6.7-inch', '6.7 inch', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(18, 4, '6.8-inch', '6.8 inch', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(19, 5, '4500mah', '4500mAh', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(20, 5, '5000mah', '5000mAh', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(21, 5, '5500mah', '5500mAh', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(22, 6, 'black', 'Đen', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(23, 6, 'white', 'Trắng', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(24, 6, 'blue', 'Xanh Dương', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(25, 6, 'purple', 'Tím', '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(26, 6, 'gold', 'Vàng', '2025-01-01 00:00:00', '2025-01-01 00:00:00');

-- ============================================
-- PRODUCTS
-- ============================================
INSERT INTO `products` (`id`, `category_id`, `name`, `slug`, `description`, `base_price`, `featured`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'ASUS ROG Phone 7', 'asus-rog-phone-7', 'Điện thoại gaming ASUS ROG Phone 7 với Snapdragon 8 Gen 2, màn hình AMOLED 165Hz, pin 6000mAh. Phù hợp cho game thủ chuyên nghiệp.', 21990000, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(2, 1, 'Xiaomi Black Shark 5 Pro', 'xiaomi-black-shark-5-pro', 'Điện thoại gaming Xiaomi Black Shark 5 Pro với Snapdragon 8 Gen 1, màn hình AMOLED 144Hz, tản nhiệt tốt.', 16990000, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(3, 1, 'Red Magic 8 Pro', 'red-magic-8-pro', 'Điện thoại gaming Red Magic 8 Pro với Snapdragon 8 Gen 2, quạt tản nhiệt tích hợp, màn hình 120Hz.', 18990000, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(4, 2, 'Samsung Galaxy A54', 'samsung-galaxy-a54', 'Điện thoại phổ thông Samsung Galaxy A54 với Exynos 1380, màn hình Super AMOLED 6.4 inch, camera 50MP.', 9990000, 0, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(5, 2, 'Xiaomi Redmi Note 12 Pro', 'xiaomi-redmi-note-12-pro', 'Điện thoại Xiaomi Redmi Note 12 Pro với MediaTek Dimensity 1080, màn hình AMOLED 120Hz, giá cả phải chăng.', 7990000, 0, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(6, 2, 'OPPO A78', 'oppo-a78', 'Điện thoại OPPO A78 với MediaTek Dimensity 700, màn hình 6.5 inch, pin 5000mAh, giá rẻ.', 5990000, 0, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(7, 3, 'iPhone 15 Pro Max', 'iphone-15-pro-max', 'iPhone 15 Pro Max với chip A17 Pro, màn hình Dynamic Island 6.7 inch, camera 48MP, khung titan cao cấp.', 34990000, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(8, 3, 'Samsung Galaxy S24 Ultra', 'samsung-galaxy-s24-ultra', 'Điện thoại Samsung Galaxy S24 Ultra với Snapdragon 8 Gen 3, màn hình Dynamic AMOLED 2X 6.8 inch, S Pen tích hợp.', 32990000, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(9, 3, 'Xiaomi 14 Pro', 'xiaomi-14-pro', 'Điện thoại Xiaomi 14 Pro với Snapdragon 8 Gen 3, camera Leica 50MP, màn hình AMOLED 6.73 inch 120Hz.', 24990000, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(10, 4, 'Samsung Galaxy Z Fold 5', 'samsung-galaxy-z-fold-5', 'Điện thoại gập Samsung Galaxy Z Fold 5 với màn hình chính 7.6 inch, Snapdragon 8 Gen 2, thiết kế cao cấp.', 44990000, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(11, 4, 'Samsung Galaxy Z Flip 5', 'samsung-galaxy-z-flip-5', 'Điện thoại gập Samsung Galaxy Z Flip 5 với màn hình phụ 3.4 inch, thiết kế thời trang, nhỏ gọn.', 26990000, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(12, 2, 'Realme 11 Pro', 'realme-11-pro', 'Điện thoại Realme 11 Pro với MediaTek Dimensity 7050, màn hình AMOLED 6.7 inch, sạc nhanh 67W.', 8990000, 0, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00');

-- ============================================
-- PRODUCT IMAGES
-- ============================================
INSERT INTO `product_images` (`id`, `product_id`, `image_path`, `is_primary`, `created_at`, `updated_at`) VALUES
-- ASUS ROG Phone 7
(1, 1, 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(2, 1, 'https://images.unsplash.com/photo-1598327105666-5b89351aff97?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 0, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Xiaomi Black Shark 5 Pro
(3, 2, 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(4, 2, 'https://images.unsplash.com/photo-1598327105666-5b89351aff97?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 0, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Red Magic 8 Pro
(5, 3, 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Samsung Galaxy A54
(6, 4, 'https://images.unsplash.com/photo-1598327105666-5b89351aff97?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Xiaomi Redmi Note 12 Pro
(7, 5, 'https://images.unsplash.com/photo-1598327105666-5b89351aff97?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- OPPO A78
(8, 6, 'https://images.unsplash.com/photo-1598327105666-5b89351aff97?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- iPhone 15 Pro Max
(9, 7, 'https://images.unsplash.com/photo-1592286927505-b0501ae2b0a3?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(10, 7, 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 0, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Samsung Galaxy S24 Ultra
(11, 8, 'https://images.unsplash.com/photo-1592286927505-b0501ae2b0a3?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Xiaomi 14 Pro
(12, 9, 'https://images.unsplash.com/photo-1592286927505-b0501ae2b0a3?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Samsung Galaxy Z Fold 5
(13, 10, 'https://images.unsplash.com/photo-1610945415295-d9bbf067e59c?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Samsung Galaxy Z Flip 5
(14, 11, 'https://images.unsplash.com/photo-1610945415295-d9bbf067e59c?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
-- Realme 11 Pro
(15, 12, 'https://images.unsplash.com/photo-1598327105666-5b89351aff97?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00');

-- ============================================
-- PRODUCT VARIATIONS
-- ============================================
INSERT INTO `product_variations` (`id`, `product_id`, `sku`, `price`, `discount_price`, `stock_quantity`, `is_default`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'ASUS-ROG-PHONE7-001', 21990000, 19990000, 15, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(2, 1, 'ASUS-ROG-PHONE7-002', 24990000, 22990000, 10, 0, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(3, 2, 'XIAOMI-SHARK5-001', 16990000, 15990000, 20, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(4, 3, 'REDMAGIC-8PRO-001', 18990000, 17990000, 12, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(5, 4, 'SAMSUNG-A54-001', 9990000, 8990000, 30, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(6, 5, 'XIAOMI-NOTE12PRO-001', 7990000, 6990000, 35, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(7, 6, 'OPPO-A78-001', 5990000, 5490000, 40, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(8, 7, 'IPHONE-15PROMAX-001', 34990000, 33990000, 8, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(9, 7, 'IPHONE-15PROMAX-002', 38990000, 37990000, 6, 0, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(10, 8, 'SAMSUNG-S24ULTRA-001', 32990000, 31990000, 10, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(11, 9, 'XIAOMI-14PRO-001', 24990000, 23990000, 12, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(12, 10, 'SAMSUNG-ZFOLD5-001', 44990000, 42990000, 5, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(13, 11, 'SAMSUNG-ZFLIP5-001', 26990000, 25990000, 8, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(14, 12, 'REALME-11PRO-001', 8990000, 7990000, 25, 1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00');

-- ============================================
-- VARIATION ATTRIBUTES
-- ============================================
-- ASUS ROG Phone 7 - Variation 1
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(1, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- Snapdragon 8 Gen 2
(1, 9, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 12GB RAM
(1, 12, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 256GB
(1, 17, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 6.7 inch
(1, 21, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 5500mAh
(1, 22, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Đen

-- ASUS ROG Phone 7 - Variation 2
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(2, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- Snapdragon 8 Gen 2
(2, 10, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 16GB RAM
(2, 13, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 512GB
(2, 17, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 6.7 inch
(2, 21, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 5500mAh
(2, 23, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Trắng

-- Xiaomi Black Shark 5 Pro - Variation 3
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(3, 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- Snapdragon 8 Gen 2
(3, 9, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 12GB RAM
(3, 12, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 256GB
(3, 17, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 6.7 inch
(3, 20, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 5000mAh
(3, 22, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Đen

-- iPhone 15 Pro Max - Variation 8
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(8, 3, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- Apple A17 Pro
(8, 8, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 8GB RAM
(8, 12, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 256GB
(8, 17, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 6.7 inch
(8, 19, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 4500mAh
(8, 26, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Vàng

-- iPhone 15 Pro Max - Variation 9
INSERT INTO `variation_attributes` (`product_variation_id`, `attribute_value_id`, `created_at`, `updated_at`) VALUES
(9, 3, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- Apple A17 Pro
(9, 8, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 8GB RAM
(9, 13, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 512GB
(9, 17, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 6.7 inch
(9, 19, '2025-01-01 00:00:00', '2025-01-01 00:00:00'), -- 4500mAh
(9, 24, '2025-01-01 00:00:00', '2025-01-01 00:00:00'); -- Xanh Dương

-- ============================================
-- VARIATION IMAGES
-- ============================================
INSERT INTO `variation_images` (`id`, `product_variation_id`, `image_path`, `is_primary`, `created_at`, `updated_at`) VALUES
(1, 1, 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(2, 2, 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(3, 3, 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(4, 4, 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(5, 5, 'https://images.unsplash.com/photo-1598327105666-5b89351aff97?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(6, 6, 'https://images.unsplash.com/photo-1598327105666-5b89351aff97?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(7, 7, 'https://images.unsplash.com/photo-1598327105666-5b89351aff97?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(8, 8, 'https://images.unsplash.com/photo-1592286927505-b0501ae2b0a3?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(9, 9, 'https://images.unsplash.com/photo-1592286927505-b0501ae2b0a3?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(10, 10, 'https://images.unsplash.com/photo-1592286927505-b0501ae2b0a3?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(11, 11, 'https://images.unsplash.com/photo-1592286927505-b0501ae2b0a3?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(12, 12, 'https://images.unsplash.com/photo-1610945415295-d9bbf067e59c?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(13, 13, 'https://images.unsplash.com/photo-1610945415295-d9bbf067e59c?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(14, 14, 'https://images.unsplash.com/photo-1598327105666-5b89351aff97?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00');

-- ============================================
-- USERS
-- ============================================
-- Password for all users: "password" (hashed with bcrypt)
INSERT INTO `users` (`id`, `name`, `email`, `password`, `phone`, `address`, `role`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Admin User', 'admin@phonestore.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0901234567', '123 Admin Street, Ho Chi Minh City', 'admin', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(2, 'Nguyễn Văn A', 'nguyenvana@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0912345678', '456 Customer Street, Hanoi', 'customer', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(3, 'Trần Thị B', 'tranthib@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0923456789', '789 User Avenue, Da Nang', 'customer', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(4, 'Lê Văn C', 'levanc@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0934567890', '321 Buyer Road, Can Tho', 'customer', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00'),
(5, 'Phạm Thị D', 'phamthid@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0945678901', '654 Shopper Lane, Hai Phong', 'customer', 1, '2025-01-01 00:00:00', '2025-01-01 00:00:00');

-- ============================================
-- REVIEWS
-- ============================================
INSERT INTO `reviews` (`id`, `user_id`, `product_id`, `rating`, `comment`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 1, 5, 'Điện thoại gaming rất mạnh, chơi game mượt mà, màn hình 165Hz siêu đẹp. Rất hài lòng!', 'approved', '2025-01-15 10:30:00', '2025-01-15 10:30:00'),
(2, 3, 1, 4, 'Hiệu năng tốt, nhưng máy hơi nóng khi chơi game lâu. Nhìn chung là ổn.', 'approved', '2025-01-16 14:20:00', '2025-01-16 14:20:00'),
(3, 2, 4, 5, 'Điện thoại giá rẻ mà chất lượng tốt, pin lâu, camera ổn. Đáng tiền!', 'approved', '2025-01-17 09:15:00', '2025-01-17 09:15:00'),
(4, 4, 7, 5, 'iPhone 15 Pro Max tuyệt vời! Màn hình đẹp, camera xuất sắc, hiệu năng mạnh mẽ. Xứng đáng với giá tiền.', 'approved', '2025-01-18 16:45:00', '2025-01-18 16:45:00'),
(5, 5, 10, 4, 'Điện thoại gập rất thú vị, màn hình lớn khi mở ra. Tuy nhiên giá hơi cao.', 'approved', '2025-01-19 11:30:00', '2025-01-19 11:30:00'),
(6, 3, 8, 5, 'Samsung S24 Ultra với S Pen rất tiện lợi cho công việc. Camera zoom 100x ấn tượng!', 'approved', '2025-01-20 13:20:00', '2025-01-20 13:20:00'),
(7, 2, 5, 5, 'Xiaomi Redmi Note 12 Pro giá rẻ mà cấu hình ngon, màn hình AMOLED đẹp. Recommend!', 'approved', '2025-01-21 15:10:00', '2025-01-21 15:10:00'),
(8, 4, 9, 4, 'Xiaomi 14 Pro với camera Leica chụp ảnh rất đẹp. Hiệu năng mạnh mẽ, giá hợp lý.', 'approved', '2025-01-22 10:45:00', '2025-01-22 10:45:00');

-- ============================================
-- REVIEW REPLIES
-- ============================================
INSERT INTO `review_replies` (`id`, `review_id`, `admin_id`, `content`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'Cảm ơn bạn đã đánh giá! Chúc bạn có những trải nghiệm gaming tuyệt vời!', '2025-01-15 11:00:00', '2025-01-15 11:00:00'),
(2, 4, 1, 'Cảm ơn bạn đã chọn iPhone 15 Pro Max! Chúng tôi rất vui khi sản phẩm đáp ứng nhu cầu của bạn.', '2025-01-18 17:00:00', '2025-01-18 17:00:00'),
(3, 6, 1, 'Cảm ơn bạn đã tin tùng Samsung S24 Ultra! S Pen thật sự là một tính năng đặc biệt của dòng Ultra.', '2025-01-20 14:00:00', '2025-01-20 14:00:00');

-- Re-enable foreign key checks
SET FOREIGN_KEY_CHECKS = 1;