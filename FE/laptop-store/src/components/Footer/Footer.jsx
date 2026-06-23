import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';
import { faPhoneVolume, faEnvelope } from '@fortawesome/free-solid-svg-icons';

const supportLinks = [
    { label: "Chính sách bảo hành & đổi trả", href: "/support/warranty" },
    { label: "Hướng dẫn mua hàng online", href: "/support/online-guide" },
    { label: "Chính sách giao hàng", href: "/support/delivery" },
    { label: "Liên hệ hợp tác", href: "/support/b2b" }
];

const socialIcons = [
    {
        name: "Facebook",
        src: "https://cdn.jsdelivr.net/npm/simple-icons@v11/icons/facebook.svg",
        href: "https://facebook.com"
    },
    {
        name: "Instagram",
        src: "https://cdn.jsdelivr.net/npm/simple-icons@v11/icons/instagram.svg",
        href: "https://instagram.com"
    },
    {
        name: "TikTok",
        src: "https://cdn.jsdelivr.net/npm/simple-icons@v11/icons/tiktok.svg",
        href: "https://tiktok.com"
    },
    {
        name: "YouTube",
        src: "https://cdn.jsdelivr.net/npm/simple-icons@v11/icons/youtube.svg",
        href: "https://youtube.com"
    }
];

function Footer() {
    return (
        <footer className="bg-gradient-to-b from-[#7f1d1d] via-[#991b1b] to-[#7a0b0b] text-white mt-4">
            <div className="container mx-auto px-4 py-8">
                <div className="grid grid-cols-1 md:grid-cols-3 gap-8">
                    <div>
                        <div className="text-lg font-semibold uppercase tracking-wide">
                            Laptop Store
                        </div>
                        <p className="mt-3 text-sm text-white/90">
                            Trung tâm laptop chính hãng, gaming gear & phụ kiện. Bảo hành 24/7, giao nhanh nội thành 2 giờ.
                        </p>
                        <div className="mt-4 space-y-2 text-sm">
                            <div className="flex items-center gap-2">
                                <FontAwesomeIcon icon={faPhoneVolume} />
                                <span>
                                    Hotline:&nbsp;
                                    <a className="text-red-100 hover:text-white transition font-medium" href="tel:19001234">
                                        1900 1234
                                    </a>
                                </span>
                            </div>
                            <div className="flex items-center gap-2">
                                <FontAwesomeIcon icon={faEnvelope} />
                                <a className="text-red-100 hover:text-white transition" href="mailto:support@laptopstore.vn">
                                    support@laptopstore.vn
                                </a>
                            </div>
                        </div>
                    </div>

                    <div>
                        <div className="text-lg font-semibold uppercase tracking-wide">
                            Hỗ trợ khách hàng
                        </div>
                        <ul className="mt-3 space-y-2 text-sm text-white/90">
                            {supportLinks.map((link) => (
                                <li key={link.label}>
                                    <a
                                        href={link.href}
                                        className="hover:text-white transition"
                                    >
                                        {link.label}
                                    </a>
                                </li>
                            ))}
                        </ul>
                    </div>

                    <div>
                        <div className="text-lg font-semibold uppercase tracking-wide">
                            Kết nối với chúng tôi
                        </div>
                        <div className="mt-4 flex gap-5">
                            {socialIcons.map((icon) => (
                                <a
                                    key={icon.name}
                                    href={icon.href}
                                    target="_blank"
                                    rel="noreferrer"
                                    className="group"
                                    aria-label={icon.name}
                                >
                                    <img
                                        className="w-7 h-7 object-contain transition-transform duration-200 group-hover:scale-110 filter invert"
                                        src={icon.src}
                                        alt={icon.name}
                                        loading="lazy"
                                    />
                                </a>
                            ))}
                        </div>
                    </div>
                </div>
            </div>
            <div className="border-t border-white/20">
                <div className="text-center py-4 text-xs text-white/80">
                    © 2025 LaptopStore.vn
                </div>
            </div>
        </footer>
    );
}

export default Footer;
