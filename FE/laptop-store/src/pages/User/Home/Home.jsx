

// Home.jsx
import React, { useState, useEffect } from "react";
import Header from "../../../components/Header/Header";
import Navbar from "../../../components/Navbar/Navbar";
import Banner from "./Banner/Banner";
import BannerProducts from "./BannerProducts/BannerProducts";
import ListProduct from "./ListProduct.jsx/ListProduct";
import ServiceShop from "./ServiceShop/ServiceShop";
import ComboTeddy from "./ComboTeddy/ComboTeddy";
import Footer from "../../../components/Footer/Footer";
import BackToTopButton from "../../../components/BackToTopButton/BackToTopButton";
import categoryApi from "../../../api/AdminApi/CategoryApi/categoryApi";
import productApi from "../../../api/AdminApi/ProductApi/productApi";

function Home() {
    const [categories, setCategories] = useState([]);
    const [productsByCategory, setProductsByCategory] = useState({});
    const [isLoading, setIsLoading] = useState(true);
    const [errorMessage, setErrorMessage] = useState("");
    const techStories = [
        {
            id: "creator-laptops",
            title: "Laptop cho nhà sáng tạo nội dung 2025",
            summary: "Màn hình OLED 4K chuẩn màu Pantone, card đồ họa RTX 4070 và CPU đa nhân mạnh mẽ, xử lý render video 4K và thiết kế đồ họa chuyên nghiệp.",
            imageUrl: "https://images.unsplash.com/photo-1496181133206-80ce9b88a853?auto=format&fit=crop&w=640&q=80",
            alt: "Laptop for content creators",
        },
        {
            id: "ai-laptops",
            title: "Laptop tích hợp AI cho trải nghiệm thông minh",
            summary: "CPU Intel Core Ultra với NPU AI tích hợp, tối ưu hiệu năng thông minh, tiết kiệm pin và hỗ trợ các tác vụ AI trực tiếp trên máy.",
            imageUrl: "https://images.unsplash.com/photo-1531297484001-80022131f5a1?auto=format&fit=crop&w=640&q=80",
            alt: "Laptop with AI features",
        },
        {
            id: "gaming-2025",
            title: "Laptop gaming hiệu năng cao màn hình 165Hz",
            summary: "Card đồ họa RTX 4060/4070 với màn hình 2.5K 165Hz, hệ thống tản nhiệt tiên tiến và bàn phím RGB cơ học cho trải nghiệm gaming đỉnh cao.",
            imageUrl: "https://images.unsplash.com/photo-1593642702821-c8da6771f0c6?auto=format&fit=crop&w=640&q=80",
            alt: "Gaming laptop",
        },
        {
            id: "business-laptops",
            title: "Laptop doanh nhân mỏng nhẹ với bảo mật cao",
            summary: "Thiết kế siêu mỏng dưới 1.3kg, vân tay tích hợp, TPM 2.0, pin cả ngày dài và bàn phím thoải mái cho người dùng doanh nghiệp.",
            imageUrl: "https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=640&q=80",
            alt: "Business laptop with security features",
        },
    ];

    useEffect(() => {
        fetchCategories();
    }, []);

    useEffect(() => {
        if (categories.length > 0) {
            fetchAllProductsByCategory();
        }
    }, [categories]);

    const fetchCategories = async () => {
        try {
            const response = await categoryApi.getListCategories();
            console.log("📢 Fetched Categories:", response);

            if (response.status === 200 && Array.isArray(response.data)) {
                setCategories(response.data);
            }
        } catch (error) {
            console.error("❌ Lỗi tải danh mục:", error);
            setErrorMessage("Không thể tải danh mục sản phẩm");
        }
    };

    const fetchAllProductsByCategory = async () => {
        setIsLoading(true);
        const productMap = {};

        try {
            // Fetch products for each category
            for (const category of categories) {
                const response = await productApi.searchProducts({ category_id: category.id });

                if (response.status === 200 && Array.isArray(response.data)) {
                    productMap[category.id] = response.data;
                }
            }

            setProductsByCategory(productMap);
        } catch (error) {
            console.error("❌ Lỗi tải sản phẩm:", error);
            setErrorMessage("Không thể tải sản phẩm");
        } finally {
            setIsLoading(false);
        }
    };

    return (
        <>
            <Header />
            <Navbar />
            <Banner />
            <ListProduct
                categories={categories}
                productsByCategory={productsByCategory}
                isLoading={isLoading}
                errorMessage={errorMessage}
            />
            <ServiceShop />
            <BannerProducts />
            <section id="tech-stories">
                <div className="container mx-auto mt-10">
                    <div className="text-center text-2xl font-black text-[#d70018]">Câu chuyện laptop nổi bật</div>
                    <div className="border-b-2 border-[#d70018] my-5"></div>
                    <div className="mt-3 grid grid-cols-2 gap-6">
                        {techStories.map((story) => (
                            <article key={story.id} className="grid grid-cols-6 gap-4">
                                <img
                                    className="col-span-2 w-full h-auto rounded-lg object-cover"
                                    src={story.imageUrl}
                                    alt={story.alt}
                                    loading="lazy"
                                    decoding="async"
                                />
                                <div className="col-span-4 text-sm">
                                    <h3 className="uppercase font-semibold tracking-wide hover:text-[#d70018]">
                                        {story.title}
                                    </h3>
                                    <p className="mt-2 text-[#555] line-clamp-3">{story.summary}</p>
                                </div>
                            </article>
                        ))}
                    </div>
                    <div className="mt-8 flex justify-center">
                        <button className="uppercase flex items-center text-sm font-bold px-8 py-2 bg-[#d70018] rounded-lg text-white transition-colors duration-300 hover:bg-[#b50013] focus:outline-none focus-visible:ring-2 focus-visible:ring-offset-2 focus-visible:ring-[#d70018]">
                            <span>Xem thêm</span>
                        </button>
                    </div>
                </div>
            </section>
            <section id="combo-laptop">
                <ComboTeddy />
            </section>

            <ServiceShop />

            <Footer />
            <BackToTopButton />
        </>
    );
}

export default Home;