-- phpMyAdmin SQL Dump
-- version 4.8.5
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th9 09, 2025 lúc 04:36 PM
-- Phiên bản máy phục vụ: 10.1.38-MariaDB
-- Phiên bản PHP: 5.6.40

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `shopping`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `creationDate` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updationDate` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`, `creationDate`, `updationDate`) VALUES
(1, 'admin', 'f925916e2754e5e03f75dd58a5733251', '2024-12-31 19:21:18', '');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `categoryName` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `categoryDescription` longtext COLLATE utf8mb4_unicode_ci,
  `creationDate` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updationDate` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `category`
--

INSERT INTO `category` (`id`, `categoryName`, `categoryDescription`, `creationDate`, `updationDate`) VALUES
(8, 'Quần áo thể thao', 'Các loại quần áo thể thao cho nam, nữ', NOW(), '');


-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `userId` int(11) DEFAULT NULL,
  `productId` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `orderDate` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `paymentMethod` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `orderStatus` varchar(55) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ordertrackhistory`
--

CREATE TABLE `ordertrackhistory` (
  `id` int(11) NOT NULL,
  `orderId` int(11) DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remark` mediumtext COLLATE utf8mb4_unicode_ci,
  `postingDate` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `productreviews`
--

CREATE TABLE `productreviews` (
  `id` int(11) NOT NULL,
  `productId` int(11) DEFAULT NULL,
  `quality` int(11) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `value` int(11) DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `summary` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `review` longtext COLLATE utf8mb4_unicode_ci,
  `reviewDate` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category` int(11) NOT NULL,
  `subCategory` int(11) DEFAULT NULL,
  `productName` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `productCompany` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `productPrice` int(11) DEFAULT NULL,
  `productPriceBeforeDiscount` int(11) DEFAULT NULL,
  `productDescription` longtext COLLATE utf8mb4_unicode_ci,
  `productImage1` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `productImage2` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `productImage3` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shippingCharge` int(11) DEFAULT NULL,
  `productAvailability` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `postingDate` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updationDate` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `products`
--

INSERT INTO `products` (`id`, `category`, `subCategory`, `productName`, `productCompany`, `productPrice`, `productPriceBeforeDiscount`, `productDescription`, `productImage1`, `productImage2`, `productImage3`, `shippingCharge`, `productAvailability`, `postingDate`, `updationDate`) VALUES
(1, 8, 19, 'Áo thể thao nam Nike Dri-FIT', 'Nike', 450000, 550000, 'Áo thể thao nam Nike Dri-FIT, chất liệu thấm hút mồ hôi, phù hợp tập gym và chạy bộ.', '', '', '', 30000, 'In Stock', NOW(), ''),
(2, 8, 19, 'Áo thun nam Adidas Training', 'Adidas', 420000, 520000, 'Áo thun thể thao nam Adidas Training, co giãn tốt, thoáng mát.', '', '', '', 30000, 'In Stock', NOW(), ''),
(3, 8, 19, 'Quần short thể thao nam Puma', 'Puma', 380000, 450000, 'Quần short Puma nam, nhẹ, thoáng, phù hợp chạy bộ và tập gym.', '', '', '', 25000, 'In Stock', NOW(), ''),
(4, 8, 19, 'Áo tank top nam Under Armour', 'Under Armour', 400000, 480000, 'Áo tank top nam, thấm hút mồ hôi, lý tưởng cho gym.', '', '', '', 30000, 'In Stock', NOW(), ''),
(5, 8, 19, 'Áo polo thể thao nam Li-Ning', 'Li-Ning', 460000, 550000, 'Áo polo thể thao Li-Ning, vải thoáng khí, thích hợp chơi golf.', '', '', '', 30000, 'In Stock', NOW(), ''),

-- Quần áo thể thao nữ (5 sp)
(6, 8, 20, 'Áo thun thể thao nữ Adidas Aeroready', 'Adidas', 420000, 500000, 'Áo thun thể thao nữ Adidas Aeroready, thoáng mát, co giãn tốt.', '', '', '', 30000, 'In Stock', NOW(), ''),
(7, 8, 20, 'Áo bra thể thao nữ Nike Pro', 'Nike', 480000, 550000, 'Áo bra thể thao nữ Nike Pro, hỗ trợ tốt khi tập luyện.', '', '', '', 30000, 'In Stock', NOW(), ''),
(8, 8, 20, 'Legging nữ Puma Active', 'Puma', 520000, 600000, 'Legging thể thao nữ Puma Active, co giãn thoải mái.', '', '', '', 30000, 'In Stock', NOW(), ''),
(9, 8, 20, 'Áo tank top nữ Under Armour HeatGear', 'Under Armour', 450000, 530000, 'Áo tank top nữ Under Armour, thấm hút nhanh.', '', '', '', 30000, 'In Stock', NOW(), ''),
(10, 8, 20, 'Áo khoác thể thao nữ Li-Ning', 'Li-Ning', 680000, 780000, 'Áo khoác thể thao nữ Li-Ning, chống gió, phù hợp ngoài trời.', '', '', '', 40000, 'In Stock', NOW(), ''),

-- Quần áo đá bóng (5 sp)
(11, 8, 21, 'Bộ quần áo đá bóng CLB Barcelona', 'Nike', 650000, 750000, 'Bộ quần áo đá bóng CLB Barcelona (áo + quần).', '', '', '', 50000, 'In Stock', NOW(), ''),
(12, 8, 21, 'Bộ quần áo đá bóng CLB Real Madrid', 'Adidas', 640000, 730000, 'Bộ quần áo đá bóng CLB Real Madrid (áo + quần).', '', '', '', 50000, 'In Stock', NOW(), ''),
(13, 8, 21, 'Bộ quần áo đá bóng ĐTQG Việt Nam', 'Grand Sport', 450000, 520000, 'Bộ quần áo đá bóng đội tuyển Việt Nam.', '', '', '', 40000, 'In Stock', NOW(), ''),
(14, 8, 21, 'Áo thủ môn Manchester United', 'Adidas', 600000, 700000, 'Áo thủ môn CLB Manchester United, tay dài.', '', '', '', 45000, 'In Stock', NOW(), ''),
(15, 8, 21, 'Áo đấu sân khách PSG', 'Nike', 620000, 700000, 'Áo đấu sân khách CLB PSG.', '', '', '', 45000, 'In Stock', NOW(), ''),

-- Quần áo cầu lông (5 sp)
(16, 8, 22, 'Áo cầu lông Yonex chính hãng', 'Yonex', 550000, 650000, 'Áo cầu lông Yonex, thiết kế nhẹ và thoáng mát.', '', '', '', 40000, 'In Stock', NOW(), ''),
(17, 8, 22, 'Áo cầu lông Lining Pro', 'Li-Ning', 500000, 580000, 'Áo cầu lông Li-Ning Pro, chất liệu cao cấp.', '', '', '', 40000, 'In Stock', NOW(), ''),
(18, 8, 22, 'Áo đôi cầu lông Victor Couple', 'Victor', 750000, 850000, 'Áo đôi cầu lông Victor, thiết kế đồng phục.', '', '', '', 45000, 'In Stock', NOW(), ''),
(19, 8, 22, 'Quần short cầu lông Yonex Men', 'Yonex', 380000, 450000, 'Quần short Yonex nam, thoáng khí.', '', '', '', 30000, 'In Stock', NOW(), ''),
(20, 8, 22, 'Áo cầu lông Victor Tournament', 'Victor', 580000, 670000, 'Áo cầu lông Victor Tournament chính hãng.', '', '', '', 40000, 'In Stock', NOW(), ''),

-- Quần áo bơi (2 sp)
(21, 8, 23, 'Đồ bơi nam Speedo', 'Speedo', 380000, 450000, 'Quần bơi nam Speedo, co giãn, chống thấm.', '', '', '', 20000, 'In Stock', NOW(), ''),
(22, 8, 23, 'Bikini nữ Arena Swim', 'Arena', 480000, 550000, 'Bikini nữ Arena Swim, chất liệu co giãn, chống phai màu.', '', '', '', 20000, 'In Stock', NOW(), '');
-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `subcategory`
--

CREATE TABLE `subcategory` (
  `id` int(11) NOT NULL,
  `categoryid` int(11) DEFAULT NULL,
  `subcategory` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `creationDate` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updationDate` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `subcategory`
--

INSERT INTO `subcategory` (`id`, `categoryid`, `subcategory`, `creationDate`, `updationDate`) VALUES
(19, 8, 'Quần áo thể thao nam', NOW(), ''),
(20, 8, 'Quần áo thể thao nữ', NOW(), ''),
(21, 8, 'Quần áo đá bóng', NOW(), ''),
(22, 8, 'Quần áo cầu lông', NOW(), ''),
(23, 8, 'Quần áo bơi', NOW(), '');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `userlog`
--

CREATE TABLE `userlog` (
  `id` int(11) NOT NULL,
  `userEmail` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `userip` binary(16) DEFAULT NULL,
  `loginTime` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `logout` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `userlog`
--

INSERT INTO `userlog` (`id`, `userEmail`, `userip`, `loginTime`, `logout`, `status`) VALUES
(1, 'amit12@gmail.com', 0x3132372e302e302e3100000000000000, '2025-01-02 09:11:28', '02-01-2025 02:43:43 PM', 1),
(2, 'johndeo@gmail.com', 0x3132372e302e302e3100000000000000, '2025-01-02 09:15:08', NULL, 1),
(3, 'test@gmail.com', 0x3a3a3100000000000000000000000000, '2025-09-07 07:10:05', NULL, 1),
(4, 'test@gmail.com', 0x3a3a3100000000000000000000000000, '2025-09-07 23:14:00', NULL, 1),
(5, 'sangnq@gmail.com', 0x3a3a3100000000000000000000000000, '2025-09-08 14:52:40', NULL, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contactno` bigint(11) DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shippingAddress` longtext COLLATE utf8mb4_unicode_ci,
  `shippingState` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shippingCity` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shippingPincode` int(11) DEFAULT NULL,
  `billingAddress` longtext COLLATE utf8mb4_unicode_ci,
  `billingState` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `billingCity` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `billingPincode` int(11) DEFAULT NULL,
  `regDate` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updationDate` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `contactno`, `password`, `shippingAddress`, `shippingState`, `shippingCity`, `shippingPincode`, `billingAddress`, `billingState`, `billingCity`, `billingPincode`, `regDate`, `updationDate`) VALUES
(1, 'Nguyễn Văn An', 'nguyenvanan@gmail.com', 9009857868, 'f925916e2754e5e03f75dd58a5733251', 'Hà Nội, Việt Nam', 'Hà Nội', 'Hà Nội', 100000, 'Hà Nội, Việt Nam', 'Hà Nội', 'Hà Nội', 100000, '2025-01-01 07:30:50', ''),
(2, 'Trần Minh Quang', 'tranminhquang@gmail.com', 8285703355, '5c428d8875d2948607f3e3fe134d71b4', 'Hà Nội, Việt Nam', 'Hà Nội', 'Hà Nội', 100000, 'Hà Nội, Việt Nam', 'Hà Nội', 'Hà Nội', 100000, '2025-01-01 07:30:50', ''),
(3, 'Lê Thị Hoa', 'lethihoa@gmail.com', 1121312312, '827ccb0eea8a706c4c34a16891f84e7b', 'Hà Nội, Việt Nam', 'Hà Nội', 'Hà Nội', 100000, 'Hà Nội, Việt Nam', 'Hà Nội', 'Hà Nội', 100000, '2025-01-01 07:30:50', ''),
(4, 'Test', 'test@gmail.com', 4564566554, 'f925916e2754e5e03f75dd58a5733251', 'Hà Nội, Việt Nam', 'Hà Nội', 'Hà Nội', 100000, 'Hà Nội, Việt Nam', 'Hà Nội', 'Hà Nội', 100000, '2025-01-01 07:30:50', NULL),
(5, 'Đỗ Thị Mai', 'dothimai@gmail.com', 1414253625, 'f925916e2754e5e03f75dd58a5733251', 'Hà Nội, Việt Nam', 'Hà Nội', 'Hà Nội', 100000, 'Hà Nội, Việt Nam', 'Hà Nội', 'Hà Nội', 100000, '2025-01-01 07:30:50', NULL),
(6, 'Sáng NQ', 'sangnq@gmail.com', 12345678, 'f925916e2754e5e03f75dd58a5733251', 'Số 75 xóm thi đua', 'Hà Nội', 'Huyện Thạch Thất', 100000, 'Số 75 xóm thi đua', 'Hà Nội', 'Huyện Thạch Thất', 10000, '2025-09-08 14:52:23', NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `wishlist`
--

CREATE TABLE `wishlist` (
  `id` int(11) NOT NULL,
  `userId` int(11) DEFAULT NULL,
  `productId` int(11) DEFAULT NULL,
  `postingDate` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `ordertrackhistory`
--
ALTER TABLE `ordertrackhistory`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `productreviews`
--
ALTER TABLE `productreviews`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `subcategory`
--
ALTER TABLE `subcategory`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `userlog`
--
ALTER TABLE `userlog`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `wishlist`
--
ALTER TABLE `wishlist`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `ordertrackhistory`
--
ALTER TABLE `ordertrackhistory`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `productreviews`
--
ALTER TABLE `productreviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT cho bảng `subcategory`
--
ALTER TABLE `subcategory`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT cho bảng `userlog`
--
ALTER TABLE `userlog`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT cho bảng `wishlist`
--
ALTER TABLE `wishlist`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
