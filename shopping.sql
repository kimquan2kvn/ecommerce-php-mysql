-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 02, 2025 at 10:36 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `shopping`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `creationDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `updationDate` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`, `creationDate`, `updationDate`) VALUES
(1, 'admin', 'f925916e2754e5e03f75dd58a5733251', '2024-12-31 19:21:18', '');

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `categoryName` varchar(255) DEFAULT NULL,
  `categoryDescription` longtext DEFAULT NULL,
  `creationDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `updationDate` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `categoryName`, `categoryDescription`, `creationDate`, `updationDate`) VALUES
(3, 'Sách', 'Sản phẩm sách', '2025-01-01 07:17:37', NULL),
(4, 'Điện tử', 'Sản phẩm điện tử', '2025-01-01 07:17:37', ''),
(5, 'Nội thất', 'Sản phẩm nội thất', '2025-01-01 07:17:37', ''),
(6, 'Thời trang', 'Thời trang', '2025-01-01 07:17:37', ''),
(7, 'Giày', 'Các loại giày dép', '2025-01-01 07:17:37', '');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `userId` int(11) DEFAULT NULL,
  `productId` varchar(255) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `orderDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `paymentMethod` varchar(50) DEFAULT NULL,
  `orderStatus` varchar(55) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `userId`, `productId`, `quantity`, `orderDate`, `paymentMethod`, `orderStatus`) VALUES
(1, 5, '20', 1, '2025-01-02 09:11:34', 'Tiền mặt khi nhận hàng', 'Đã giao hàng'),
(2, 4, '3', 1, '2025-01-02 09:18:17', 'Thẻ tín dụng / Thẻ ghi nợ', 'Đã giao hàng');

-- --------------------------------------------------------

--
-- Table structure for table `ordertrackhistory`
--

CREATE TABLE `ordertrackhistory` (
  `id` int(11) NOT NULL,
  `orderId` int(11) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `remark` mediumtext DEFAULT NULL,
  `postingDate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ordertrackhistory`
--

INSERT INTO `ordertrackhistory` (`id`, `orderId`, `status`, `remark`, `postingDate`) VALUES
(1, 1, 'Đang xử lý', 'Sản phẩm đã được đóng gói và sẵn sàng giao hàng', '2025-01-02 09:12:41'),
(2, 1, 'Đang xử lý', 'Sản phẩm đang được vận chuyển', '2025-01-02 09:12:56'),
(3, 1, 'Đã giao hàng', 'Đã giao thành công cho khách hàng', '2025-01-02 09:13:07'),
(4, 2, 'Đang xử lý', 'Sản phẩm đã được đóng gói và gửi đi', '2025-01-02 09:18:50'),
(5, 2, 'Đã giao hàng', 'Đã giao thành công cho khách hàng', '2025-01-02 09:19:07');

-- --------------------------------------------------------

--
-- Table structure for table `productreviews`
--

CREATE TABLE `productreviews` (
  `id` int(11) NOT NULL,
  `productId` int(11) DEFAULT NULL,
  `quality` int(11) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `value` int(11) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `summary` varchar(255) DEFAULT NULL,
  `review` longtext DEFAULT NULL,
  `reviewDate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category` int(11) NOT NULL,
  `subCategory` int(11) DEFAULT NULL,
  `productName` varchar(255) DEFAULT NULL,
  `productCompany` varchar(255) DEFAULT NULL,
  `productPrice` int(11) DEFAULT NULL,
  `productPriceBeforeDiscount` int(11) DEFAULT NULL,
  `productDescription` longtext DEFAULT NULL,
  `productImage1` varchar(255) DEFAULT NULL,
  `productImage2` varchar(255) DEFAULT NULL,
  `productImage3` varchar(255) DEFAULT NULL,
  `shippingCharge` int(11) DEFAULT NULL,
  `productAvailability` varchar(255) DEFAULT NULL,
  `postingDate` timestamp NULL DEFAULT current_timestamp(),
  `updationDate` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category`, `subCategory`, `productName`, `productCompany`, `productPrice`, `productPriceBeforeDiscount`, `productDescription`, `productImage1`, `productImage2`, `productImage3`, `shippingCharge`, `productAvailability`, `postingDate`, `updationDate`) VALUES
(1, 4, 3, 'Tivi LED Micromax 81cm (32) HD Ready (32T6175MHD, 2 x HDMI, 2 x USB)', 'Micromax', 3497500, 0, '<div class=\"HoUsOy\" style=\"box-sizing: border-box; margin: 0px; padding: 0px 0px 16px; font-size: 18px; white-space: nowrap; line-height: 1.4; color: rgb(33, 33, 33); font-family: Roboto, Arial, sans-serif;\">General</div><ul style=\"box-sizing: border-box; margin-bottom: 0px; margin-left: 0px; color: rgb(33, 33, 33); font-family: Roboto, Arial, sans-serif; font-size: 14px;\"><li class=\"_1KuY3T row\" style=\"box-sizing: border-box; margin: 0px; padding: 0px 0px 16px; list-style: none; display: flex; flex-flow: row wrap; width: 731px;\"><div class=\"vmXPri col col-3-12\" style=\"box-sizing: border-box; margin: 0px; padding: 0px 8px 0px 0px; width: 182.75px; display: inline-block; vertical-align: top; color: rgb(135, 135, 135);\">Sales Package</div><ul class=\"_3dG3ix col col-9-12\" style=\"box-sizing: border-box; margin-left: 0px; width: 548.25px; display: inline-block; vertical-align: top; line-height: 1.4;\"><li class=\"sNqDog\" style=\"box-sizing: border-box; margin: 0px; padding: 0px; list-style: none;\">1 TV Unit, Remote Controller, Battery (For Remote Controller), Quick Installation Guide and User Manual: All in One, Wall Mount Support</li></ul></li><li class=\"_1KuY3T row\" style=\"box-sizing: border-box; margin: 0px; padding: 0px 0px 16px; list-style: none; display: flex; flex-flow: row wrap; width: 731px;\"><div class=\"vmXPri col col-3-12\" style=\"box-sizing: border-box; margin: 0px; padding: 0px 8px 0px 0px; width: 182.75px; display: inline-block; vertical-align: top; color: rgb(135, 135, 135);\">Model Name</div><ul class=\"_3dG3ix col col-9-12\" style=\"box-sizing: border-box; margin-left: 0px; width: 548.25px; display: inline-block; vertical-align: top; line-height: 1.4;\"><li class=\"sNqDog\" style=\"box-sizing: border-box; margin: 0px; padding: 0px; list-style: none;\">32T6175MHD</li></ul></li><li class=\"_1KuY3T row\" style=\"box-sizing: border-box; margin: 0px; padding: 0px 0px 16px; list-style: none; display: flex; flex-flow: row wrap; width: 731px;\"><div class=\"vmXPri col col-3-12\" style=\"box-sizing: border-box; margin: 0px; padding: 0px 8px 0px 0px; width: 182.75px; display: inline-block; vertical-align: top; color: rgb(135, 135, 135);\">Display Size</div><ul class=\"_3dG3ix col col-9-12\" style=\"box-sizing: border-box; margin-left: 0px; width: 548.25px; display: inline-block; vertical-align: top; line-height: 1.4;\"><li class=\"sNqDog\" style=\"box-sizing: border-box; margin: 0px; padding: 0px; list-style: none;\">81 cm (32)</li></ul></li><li class=\"_1KuY3T row\" style=\"box-sizing: border-box; margin: 0px; padding: 0px 0px 16px; list-style: none; display: flex; flex-flow: row wrap; width: 731px;\"><div class=\"vmXPri col col-3-12\" style=\"box-sizing: border-box; margin: 0px; padding: 0px 8px 0px 0px; width: 182.75px; display: inline-block; vertical-align: top; color: rgb(135, 135, 135);\">Screen Type</div><ul class=\"_3dG3ix col col-9-12\" style=\"box-sizing: border-box; margin-left: 0px; width: 548.25px; display: inline-block; vertical-align: top; line-height: 1.4;\"><li class=\"sNqDog\" style=\"box-sizing: border-box; margin: 0px; padding: 0px; list-style: none;\">LED</li></ul></li><li class=\"_1KuY3T row\" style=\"box-sizing: border-box; margin: 0px; padding: 0px 0px 16px; list-style: none; display: flex; flex-flow: row wrap; width: 731px;\"><div class=\"vmXPri col col-3-12\" style=\"box-sizing: border-box; margin: 0px; padding: 0px 8px 0px 0px; width: 182.75px; display: inline-block; vertical-align: top; color: rgb(135, 135, 135);\">HD Technology &amp; Resolutiontest</div><ul class=\"_3dG3ix col col-9-12\" style=\"box-sizing: border-box; margin-left: 0px; width: 548.25px; display: inline-block; vertical-align: top; line-height: 1.4;\"><li class=\"sNqDog\" style=\"box-sizing: border-box; margin: 0px; padding: 0px; list-style: none;\">HD Ready, 1366 x 768</li></ul></li></ul>', 'micromax1.jpeg', 'micromax main image.jpg', 'micromax main image.jpg', 1200, 'In Stock', '2025-01-01 01:54:35', ''),
(2, 4, 4, 'iPhone 6 Apple (Bạc, 16 GB)', 'Apple', 9247500, 0, '<div class=\"_2PF8IO\" style=\"box-sizing: border-box; margin: 0px 0px 0px 110px; padding: 0px; flex: 1 1 0%; color: rgb(33, 33, 33); font-family: Roboto, Arial, sans-serif; font-size: 14px;\"><ul style=\"box-sizing: border-box; margin-bottom: 0px; margin-left: 0px;\"><li class=\"_1tMfkh\" style=\"box-sizing: border-box; margin: 0px; padding: 0px 0px 8px 16px; list-style: none; position: relative;\">1 GB RAM | 16 GB ROM |</li><li class=\"_1tMfkh\" style=\"box-sizing: border-box; margin: 0px; padding: 0px 0px 8px 16px; list-style: none; position: relative;\">4.7 inch Retina HD Display</li><li class=\"_1tMfkh\" style=\"box-sizing: border-box; margin: 0px; padding: 0px 0px 8px 16px; list-style: none; position: relative;\">8MP Primary Camera | 1.2MP Front</li><li class=\"_1tMfkh\" style=\"box-sizing: border-box; margin: 0px; padding: 0px 0px 8px 16px; list-style: none; position: relative;\">Li-Ion Battery</li><li class=\"_1tMfkh\" style=\"box-sizing: border-box; margin: 0px; padding: 0px 0px 8px 16px; list-style: none; position: relative;\">A8 Chip with 64-bit Architecture and M8 Motion Co-processor Processor</li></ul></div>', 'apple-iphone-6-1.jpeg', 'apple-iphone-6-2.jpeg', 'apple-iphone-6-3.jpeg', 0, 'In Stock', '2025-01-01 01:54:35', ''),
(3, 4, 4, 'Xiaomi Redmi Note 4 (Vàng, 32 GB) (RAM 3 GB)', 'Xiaomi', 2749750, 0, '<br><div><ol><li>3 GB RAM | 32 GB ROM | Expandable Upto 128 GB<br></li><li>5.5 inch Full HD Display<br></li><li>13MP Primary Camera | 5MP Front<br></li><li>4100 mAh Li-Polymer Battery<br></li><li>Qualcomm Snapdragon 625 64-bit Processor<br></li></ol></div>', 'mi-redmi-note-4-1.jpeg', 'mi-redmi-note-4-2.jpeg', 'mi-redmi-note-4-3.jpeg', 0, 'In Stock', '2025-01-01 01:54:35', ''),
(4, 4, 4, 'Lenovo K6 Power (Bạc, 32 GB)', 'Lenovo', 2499750, 0, '<ul><li>3 GB RAM | 32 GB ROM | Expandable Upto 128 GB<br></li><li>5 inch Full HD Display<br></li><li>13MP Primary Camera | 8MP Front<br></li><li>4000 mAh Li-Polymer Battery<br></li><li>Qualcomm Snapdragon 430 Processor<br></li></ul>', 'lenovo-k6-power-k33a42-1.jpeg', 'lenovo-k6-power-k33a42-2.jpeg', 'lenovo-k6-power-k33a42-3.jpeg', 45, 'In Stock', '2025-01-01 01:54:35', ''),
(5, 4, 4, 'Lenovo Vibe K5 Note (Vàng, 32 GB)', 'Lenovo', 2999750, 0, '<ul><li>3 GB RAM | 32 GB ROM | Expandable Upto 128 GB<br></li><li>5.5 inch Full HD Display<br></li><li>13MP Primary Camera | 8MP Front<br></li><li>3500 mAh Li-Ion Polymer Battery<br></li><li>Helio P10 64-bit Processor<br></li></ul>', 'lenovo-k5-note-pa330010in-1.jpeg', 'lenovo-k5-note-pa330116in-2.jpeg', 'lenovo-k5-note-pa330116in-3.jpeg', 0, 'In Stock', '2025-01-01 01:54:35', ''),
(6, 4, 4, 'Điện thoại Micromax Canvas Mega 4G', 'Micromax', 1749750, 0, '<ul><li>3 GB RAM | 16 GB ROM |<br></li><li>5.5 inch HD Display<br></li><li>13MP Primary Camera | 5MP Front<br></li><li>2500 mAh Battery<br></li><li>MT6735 Processor<br></li></ul>', 'micromax-canvas-mega-4g-1.jpeg', 'micromax-canvas-mega-4g-2.jpeg', 'micromax-canvas-mega-4g-3.jpeg', 35, 'In Stock', '2025-01-01 01:54:35', ''),
(7, 4, 4, 'Samsung Galaxy On5', 'Samsung', 1872500, 0, '<ul><li>1.5 GB RAM | 8 GB ROM | Expandable Upto 128 GB<br></li><li>5 inch HD Display<br></li><li>8MP Primary Camera | 5MP Front<br></li><li>2600 mAh Li-Ion Battery<br></li><li>Exynos 3475 Processor<br></li></ul>', 'samsung-galaxy-on7-sm-1.jpeg', 'samsung-galaxy-on5-sm-2.jpeg', 'samsung-galaxy-on5-sm-3.jpeg', 20, 'In Stock', '2025-01-01 01:54:35', ''),
(8, 4, 4, 'OPPO A57', 'OPPO', 3747500, 0, '<ul><li>3 GB RAM | 32 GB ROM | Expandable Upto 256 GB<br></li><li>5.2 inch HD Display<br></li><li>13MP Primary Camera | 16MP Front<br></li><li>2900 mAh Battery<br></li><li>Qualcomm MSM8940 64-bit Processor<br></li></ul>', 'oppo-a57-na-original-1.jpeg', 'oppo-a57-na-original-2.jpeg', 'oppo-a57-na-original-3.jpeg', 0, 'In Stock', '2025-01-01 01:54:35', ''),
(9, 4, 5, 'Ốp lưng bảo vệ cho Xiaomi Redmi Note 4', 'Techguru', 64750, 0, '<ul><li>Suitable For: Mobile<br></li><li>Material: Polyurethane<br></li><li>Theme: No Theme<br></li><li>Type: Back Cover<br></li><li>Waterproof<br></li></ul>', 'amzer-amz98947-original-1.jpeg', 'amzer-amz98947-original-2.jpeg', 'amzer-amz98947-original-3.jpeg', 10, 'In Stock', '2025-01-01 01:54:35', ''),
(11, 4, 6, 'Laptop Acer ES 15 Pentium Quad Core', 'Acer', 4997500, 0, '<ul><li>Intel Pentium Quad Core Processor ( )<br></li><li>4 GB DDR3 RAM<br></li><li>Linux/Ubuntu Operating System<br></li><li>1 TB HDD<br></li><li>15.6 inch Display<br></li></ul>', 'acer-aspire-notebook-original-1.jpeg', 'acer-aspire-notebook-original-2.jpeg', 'acer-aspire-notebook-original-3.jpeg', 0, 'In Stock', '2025-01-01 01:54:35', ''),
(12, 4, 6, 'Máy tính bảng Micromax Canvas Laptab II (WIFI) Atom thế hệ 4', 'Micromax', 2749750, 0, '<ul><li>Intel Atom Processor ( 4th Gen )<br></li><li>2 GB DDR3 RAM<br></li><li>32 bit Windows 10 Operating System<br></li><li>11.6 inch Touchscreen Display<br></li></ul>', 'micromax-lt777w-2-in-1-laptop-original-1.jpeg', 'micromax-lt777w-2-in-1-laptop-original-2.jpeg', 'micromax-lt777w-2-in-1-laptop-original-3.jpeg', 0, 'In Stock', '2025-01-01 01:54:35', ''),
(13, 4, 6, 'Laptop HP Core i5 thế hệ 5', 'HP', 10497500, 0, '<span style=\"color: rgb(33, 33, 33); font-family: Roboto, Arial, sans-serif; font-size: 18px;\">HP Core i5 5th Gen - (4 GB/1 TB HDD/Windows 10 Home/2 GB Graphics) N8M28PA 15-ac123tx Notebook</span><span style=\"color: rgb(33, 33, 33); font-family: Roboto, Arial, sans-serif; font-size: 18px;\">&nbsp;&nbsp;(15.6 inch, Turbo SIlver, 2.19 kg)</span><br><div><ul><li>Intel Core i5 Processor ( 5th Gen )<br></li><li>4 GB DDR3 RAM<br></li><li>64 bit Windows 10 Operating System<br></li><li>1 TB HDD<br></li><li>15.6 inch Display<br></li></ul></div>', 'hp-notebook-original-1.jpeg', 'hp-notebook-original-2.jpeg', 'hp-notebook-original-3.jpeg', 0, 'In Stock', '2025-01-01 01:54:35', ''),
(14, 4, 6, 'Laptop Lenovo Ideapad 110 APU Quad Core A6 thế hệ 6', 'Lenovo', 5747500, 0, '<span style=\"color: rgb(33, 33, 33); font-family: Roboto, Arial, sans-serif; font-size: 18px;\">Lenovo Ideapad 110 APU Quad Core A6 6th Gen - (4 GB/500 GB HDD/Windows 10 Home) 80TJ00D2IH IP110 15ACL Notebook</span><span style=\"color: rgb(33, 33, 33); font-family: Roboto, Arial, sans-serif; font-size: 18px;\">&nbsp;&nbsp;(15.6 inch, Black, 2.2 kg)</span><br><div><ul><li>AMD APU Quad Core A6 Processor ( 6th Gen )<br></li><li>4 GB DDR3 RAM<br></li><li>64 bit Windows 10 Operating System<br></li><li>500 GB HDD<br></li><li>15.6 inch Display<br></li></ul></div>', 'lenovo-ideapad-notebook-original-1.jpeg', 'lenovo-ideapad-notebook-original-2.jpeg', 'lenovo-ideapad-notebook-3.jpeg', 0, 'In Stock', '2025-01-01 01:54:35', ''),
(15, 3, 8, 'Sách Nhật ký thằng nhóc', 'NXB Kim Đồng', 51250, 62500, '<span style=\"color: rgb(33, 33, 33); font-family: Roboto, Arial, sans-serif; font-size: 18px;\">The Wimpy Kid Do -It- Yourself Book</span><span style=\"color: rgb(33, 33, 33); font-family: Roboto, Arial, sans-serif; font-size: 18px;\">&nbsp;&nbsp;(English, Paperback, Jeff Kinney)</span><br><div><ul><li>Language: English<br></li><li>Binding: Paperback<br></li><li>Publisher: Penguin Books Ltd<br></li><li>ISBN: 9780141339665, 0141339667<br></li><li>Edition: 1<br></li></ul></div>', 'diary-of-a-wimpy-kid-do-it-yourself-book-original-1.jpeg', 'diary-of-a-wimpy-kid-do-it-yourself-book-original-1.jpeg', 'diary-of-a-wimpy-kid-do-it-yourself-book-original-1.jpeg', 50, 'In Stock', '2025-01-01 01:54:35', ''),
(16, 3, 8, 'Thea Stilton và Kho báu nhiệt đới', 'NXB Trẻ', 60000, 0, '<ul><li>Language: English<br></li><li>Binding: Paperback<br></li><li>Publisher: Scholastic<br></li><li>ISBN: 9789351032083, 9351032086<br></li><li>Edition: 2015<br></li><li>Pages: 176<br></li></ul>', '22-thea-stilton-and-the-tropical-treasure-original-1.jpeg', '22-thea-stilton-and-the-tropical-treasure-original-1.jpeg', '22-thea-stilton-and-the-tropical-treasure-original-1.jpeg', 30, 'In Stock', '2025-01-01 01:54:35', ''),
(17, 5, 9, 'Giường gỗ tự nhiên King Size có ngăn chứa đồ Induscraft', 'Induscraft', 8141500, 0, '<span style=\"color: rgb(33, 33, 33); font-family: Roboto, Arial, sans-serif; font-size: 18px;\">Induscraft Solid Wood King Bed With Storage</span><span style=\"color: rgb(33, 33, 33); font-family: Roboto, Arial, sans-serif; font-size: 18px;\">&nbsp;&nbsp;(Finish Color - Honey Brown)</span><br><div><ul><li>Material Subtype: Rosewood (Sheesham)<br></li><li>W x H x D: 1850 mm x 875 mm x 2057.5 mm<br></li><li>Floor Clearance: 8 mm<br></li><li>Delivery Condition: Knock Down<br></li></ul></div>', 'inaf245-queen-rosewood-sheesham-induscraft-na-honey-brown-original-1.jpeg', 'inaf245-queen-rosewood-sheesham-induscraft-na-honey-brown-original-2.jpeg', 'inaf245-queen-rosewood-sheesham-induscraft-na-honey-brown-original-3.jpeg', 0, 'In Stock', '2025-01-01 01:54:35', ''),
(18, 5, 10, 'Giường kim loại Queen Size Nilkamal Ursa', 'Nilkamal', 1630750, 0, '<span style=\"color: rgb(33, 33, 33); font-family: Roboto, Arial, sans-serif; font-size: 18px;\">@home by Nilkamal Ursa Metal Queen Bed</span><span style=\"color: rgb(33, 33, 33); font-family: Roboto, Arial, sans-serif; font-size: 18px;\">&nbsp;&nbsp;(Finish Color - NA)</span><br><div><ul><li>Material Subtype: Carbon Steel<br></li><li>W x H x D: 1590 mm x 910 mm x 2070 mm<br></li><li>Floor Clearance: 341 mm<br></li><li>Delivery Condition: Knock Down<br></li></ul></div>', 'flbdorsabrqbblk-queen-carbon-steel-home-by-nilkamal-na-na-original-1.jpeg', 'flbdorsabrqbblk-queen-carbon-steel-home-by-nilkamal-na-na-original-2.jpeg', 'flbdorsabrqbblk-queen-carbon-steel-home-by-nilkamal-na-na-original-3.jpeg', 0, 'In Stock', '2025-01-01 01:54:35', ''),
(19, 6, 12, 'Giày thể thao Asian Casuals (Trắng)', 'Asian', 947500, 0, '<ul style=\"box-sizing: border-box; margin-bottom: 0px; margin-left: 0px; color: rgb(33, 33, 33); font-family: Roboto, Arial, sans-serif; font-size: 14px;\"><li class=\"_2-riNZ\" style=\"box-sizing: border-box; margin: 0px; padding: 0px 0px 8px 16px; list-style: none; position: relative;\">Colour: White, White</li><li class=\"_2-riNZ\" style=\"box-sizing: border-box; margin: 0px; padding: 0px 0px 0px 16px; list-style: none; position: relative;\">Outer Material: Denim</li><li class=\"_1KuY3T row\" style=\"box-sizing: border-box; margin: 0px; padding: 0px 0px 16px; list-style: none; display: flex; flex-flow: row wrap; width: 731px;\"><div class=\"vmXPri col col-3-12\" style=\"box-sizing: border-box; margin: 0px; padding: 0px 8px 0px 0px; width: 182.75px; display: inline-block; vertical-align: top; color: rgb(135, 135, 135);\"><br></div></li></ul>', '1.jpeg', '2.jpeg', '3.jpeg', 45, 'In Stock', '2025-01-01 01:54:35', ''),
(20, 6, 12, 'Giày bóng đá Adidas MESSI 16.3 TF (Xanh dương)', 'Adidas', 1032250, 1250000, '<ul style=\"box-sizing: border-box; margin-bottom: 0px; margin-left: 0px; color: rgb(33, 33, 33); font-family: Roboto, Arial, sans-serif; font-size: 14px;\"><li class=\"_2-riNZ\" style=\"box-sizing: border-box; margin: 0px; padding: 0px 0px 8px 16px; list-style: none; position: relative;\">Colour: Blue</li><li class=\"_2-riNZ\" style=\"box-sizing: border-box; margin: 0px; padding: 0px 0px 0px 16px; list-style: none; position: relative;\">Closure: Laced</li><li class=\"_1KuY3T row\" style=\"box-sizing: border-box; margin: 0px; padding: 0px 0px 16px; list-style: none; display: flex; flex-flow: row wrap; width: 731px;\"><div class=\"vmXPri col col-3-12\" style=\"text-align: left; box-sizing: border-box; margin: 0px; padding: 0px 8px 0px 0px; width: 182.75px; display: inline-block; vertical-align: top; color: rgb(135, 135, 135);\"><b>Weight</b></div><ul class=\"_3dG3ix col col-9-12\" style=\"box-sizing: border-box; margin-left: 0px; width: 548.25px; display: inline-block; vertical-align: top; line-height: 1.4;\"><li class=\"sNqDog\" style=\"text-align: left; box-sizing: border-box; margin: 0px; padding: 0px; list-style: none;\"><b>200 g (per single Shoe) - Weight of the product may vary depending on size.</b></li></ul></li><li class=\"_1KuY3T row\" style=\"box-sizing: border-box; margin: 0px; padding: 0px 0px 16px; list-style: none; display: flex; flex-flow: row wrap; width: 731px;\"><div class=\"vmXPri col col-3-12\" style=\"text-align: left; box-sizing: border-box; margin: 0px; padding: 0px 8px 0px 0px; width: 182.75px; display: inline-block; vertical-align: top; color: rgb(135, 135, 135);\"><b>Style</b></div><ul class=\"_3dG3ix col col-9-12\" style=\"box-sizing: border-box; margin-left: 0px; width: 548.25px; display: inline-block; vertical-align: top; line-height: 1.4;\"><li class=\"sNqDog\" style=\"text-align: left; box-sizing: border-box; margin: 0px; padding: 0px; list-style: none;\"><b>Panel and Stitch Detail, Textured Detail</b></li></ul></li><li class=\"_1KuY3T row\" style=\"box-sizing: border-box; margin: 0px; padding: 0px 0px 16px; list-style: none; display: flex; flex-flow: row wrap; width: 731px;\"><div class=\"vmXPri col col-3-12\" style=\"text-align: left; box-sizing: border-box; margin: 0px; padding: 0px 8px 0px 0px; width: 182.75px; display: inline-block; vertical-align: top; color: rgb(135, 135, 135);\"><b>Tip Shape</b></div><ul class=\"_3dG3ix col col-9-12\" style=\"box-sizing: border-box; margin-left: 0px; width: 548.25px; display: inline-block; vertical-align: top; line-height: 1.4;\"><li class=\"sNqDog\" style=\"text-align: left; box-sizing: border-box; margin: 0px; padding: 0px; list-style: none;\"><b>Round</b></li></ul></li><li class=\"_1KuY3T row\" style=\"box-sizing: border-box; margin: 0px; padding: 0px 0px 16px; list-style: none; display: flex; flex-flow: row wrap; width: 731px;\"><div class=\"vmXPri col col-3-12\" style=\"text-align: left; box-sizing: border-box; margin: 0px; padding: 0px 8px 0px 0px; width: 182.75px; display: inline-block; vertical-align: top; color: rgb(135, 135, 135);\"><b>Season</b></div><ul class=\"_3dG3ix col col-9-12\" style=\"box-sizing: border-box; margin-left: 0px; width: 548.25px; display: inline-block; vertical-align: top; line-height: 1.4;\"><li class=\"sNqDog\" style=\"text-align: left; box-sizing: border-box; margin: 0px; padding: 0px; list-style: none;\"><b>AW16</b></li></ul></li><li class=\"_1KuY3T row\" style=\"box-sizing: border-box; margin: 0px; padding: 0px; list-style: none; display: flex; flex-flow: row wrap; width: 731px;\"><div class=\"vmXPri col col-3-12\" style=\"text-align: left; box-sizing: border-box; margin: 0px; padding: 0px 8px 0px 0px; width: 182.75px; display: inline-block; vertical-align: top; color: rgb(135, 135, 135);\"><b>Closure</b></div><ul class=\"_3dG3ix col col-9-12\" style=\"box-sizing: border-box; margin-left: 0px; width: 548.25px; display: inline-block; vertical-align: top; line-height: 1.4;\"><li class=\"sNqDog\" style=\"text-align: left; box-sizing: border-box; margin: 0px; padding: 0px; list-style: none;\"><b>Laced</b></li></ul></li></ul>', '1.jpeg', '2.jpeg', '3.jpeg', 0, 'In Stock', '2025-01-01 01:54:35', ''),
(21, 4, 14, 'Tủ lạnh LG 185L 5 sao Inverter một cửa (Model 2023, GL-D201APZU, Thép bóng, Có ngăn kéo)', 'LG', 330000, 3630000, 'LG 185 L 5 Star Inverter Direct-Cool Single Door Refrigerator (2023 Model, GL-D201APZU, Shiny Steel, Base stand with drawer)<br>', '61HXVQ+KUQL._SL1500_.jpg', '71QuCUBXcNL._SL1500_.jpg', '51qTiWJdL2L._SL1500_.jpg', 499, 'In Stock', '2025-01-01 01:54:35', NULL),
(22, 7, 15, 'Giày thể thao Nike Air Max 270', 'Nike', 2890000, 3200000, 'Giày thể thao Nike Air Max 270 với công nghệ đệm khí tiên tiến, thiết kế hiện đại và thoải mái cho nam giới. Chất liệu cao cấp, bền bỉ.', 'nike-air-max-270-1.jpg', 'nike-air-max-270-2.jpg', 'nike-air-max-270-3.jpg', 50000, 'In Stock', '2025-01-01 01:54:35', NULL),
(23, 7, 15, 'Giày da công sở Ecco', 'Ecco', 4500000, 5200000, 'Giày da công sở Ecco cao cấp dành cho nam, thiết kế lịch lãm, chất liệu da thật 100%, phù hợp cho môi trường công sở và các sự kiện trang trọng.', 'ecco-dress-shoes-1.jpg', 'ecco-dress-shoes-2.jpg', 'ecco-dress-shoes-3.jpg', 0, 'In Stock', '2025-01-01 01:54:35', NULL),
(24, 7, 15, 'Giày sneaker Adidas Ultraboost 22', 'Adidas', 3200000, 3800000, 'Giày chạy bộ Adidas Ultraboost 22 với công nghệ Boost mới nhất, đế giữa êm ái, thích hợp cho tập luyện và chạy bộ hàng ngày.', 'adidas-ultraboost-1.jpg', 'adidas-ultraboost-2.jpg', 'adidas-ultraboost-3.jpg', 50000, 'In Stock', '2025-01-01 01:54:35', NULL),
(25, 7, 15, 'Giày boots Dr. Martens 1460', 'Dr. Martens', 3800000, 4200000, 'Giày boots cổ điển Dr. Martens 1460 với chất liệu da bò cao cấp, đế AirWair bền bỉ, phong cách cá tính và mạnh mẽ.', 'dr-martens-1460-1.jpg', 'dr-martens-1460-2.jpg', 'dr-martens-1460-3.jpg', 0, 'In Stock', '2025-01-01 01:54:35', NULL),
(26, 7, 16, 'Giày cao gót Christian Louboutin', 'Christian Louboutin', 15000000, 18000000, 'Giày cao gót Christian Louboutin với đế đỏ đặc trưng, thiết kế sang trọng và quyến rũ, chất liệu da cao cấp, dành cho phụ nữ thành đạt.', 'louboutin-heels-1.jpg', 'louboutin-heels-2.jpg', 'louboutin-heels-3.jpg', 0, 'In Stock', '2025-01-01 01:54:35', NULL),
(27, 7, 16, 'Giày búp bê Tory Burch', 'Tory Burch', 6800000, 7500000, 'Giày búp bê Tory Burch với logo đặc trưng, thiết kế thanh lịch và thoải mái, phù hợp cho công sở và dạo phố hàng ngày.', 'tory-burch-flats-1.jpg', 'tory-burch-flats-2.jpg', 'tory-burch-flats-3.jpg', 50000, 'In Stock', '2025-01-01 01:54:35', NULL),
(28, 7, 16, 'Giày thể thao nữ New Balance 327', 'New Balance', 2200000, 2800000, 'Giày thể thao New Balance 327 dành cho nữ với thiết kế retro hiện đại, đế êm ái, phù hợp cho hoạt động thể thao và thời trang đường phố.', 'new-balance-327-women-1.jpg', 'new-balance-327-women-2.jpg', 'new-balance-327-women-3.jpg', 50000, 'In Stock', '2025-01-01 01:54:35', NULL),
(29, 7, 16, 'Giày sandal Hermès Oran', 'Hermès', 12000000, 14000000, 'Sandal Hermès Oran với chữ H đặc trưng, chất liệu da cao cấp, thiết kế tối giản nhưng sang trọng, biểu tượng của thời trang luxury.', 'hermes-oran-sandals-1.jpg', 'hermes-oran-sandals-2.jpg', 'hermes-oran-sandals-3.jpg', 0, 'In Stock', '2025-01-01 01:54:35', NULL),
(30, 7, 17, 'Giày thể thao trẻ em Converse Chuck Taylor', 'Converse', 1200000, 1500000, 'Giày thể thao Converse Chuck Taylor All Star dành cho trẻ em, thiết kế cổ điển, màu sắc tươi sáng, chất liệu canvas bền bỉ và thoải mái.', 'converse-kids-1.jpg', 'converse-kids-2.jpg', 'converse-kids-3.jpg', 30000, 'In Stock', '2025-01-01 01:54:35', NULL),
(31, 7, 17, 'Giày học sinh Bata', 'Bata', 450000, 600000, 'Giày học sinh Bata với thiết kế đơn giản, chất liệu da tổng hợp bền bỉ, đế cao su chống trượt, phù hợp cho học sinh tiểu học và trung học.', 'bata-school-shoes-1.jpg', 'bata-school-shoes-2.jpg', 'bata-school-shoes-3.jpg', 30000, 'In Stock', '2025-01-01 01:54:35', NULL),
(32, 7, 17, 'Giày sandal trẻ em Crocs', 'Crocs', 800000, 1000000, 'Sandal Crocs dành cho trẻ em với chất liệu Croslite nhẹ nhàng, thoáng khí, chống nước, thiết kế đáng yêu với nhiều màu sắc tươi sáng.', 'crocs-kids-sandals-1.jpg', 'crocs-kids-sandals-2.jpg', 'crocs-kids-sandals-3.jpg', 30000, 'In Stock', '2025-01-01 01:54:35', NULL),
(33, 7, 18, 'Giày thể thao Jordan Air Jordan 1', 'Jordan', 4200000, 5000000, 'Giày thể thao Jordan Air Jordan 1 phiên bản mới nhất với thiết kế iconic, chất liệu cao cấp, màu sắc trendy, biểu tượng của văn hóa streetwear.', 'jordan-aj1-1.jpg', 'jordan-aj1-2.jpg', 'jordan-aj1-3.jpg', 0, 'In Stock', '2025-01-01 01:54:35', NULL),
(34, 7, 18, 'Giày chạy bộ Hoka Clifton 9', 'Hoka', 3600000, 4200000, 'Giày chạy bộ Hoka Clifton 9 với công nghệ đệm tối ưu, trọng lượng siêu nhẹ, thiết kế hiện đại, mang lại trải nghiệm chạy bộ tuyệt vời.', 'hoka-clifton-9-1.jpg', 'hoka-clifton-9-2.jpg', 'hoka-clifton-9-3.jpg', 50000, 'In Stock', '2025-01-01 01:54:35', NULL),
(35, 7, 18, 'Giày lifestyle Vans Old Skool', 'Vans', 1800000, 2200000, 'Giày Vans Old Skool với thiết kế skate classic, sọc side stripe đặc trưng, chất liệu canvas và suede, phong cách street fashion không bao giờ lỗi thời.', 'vans-old-skool-1.jpg', 'vans-old-skool-2.jpg', 'vans-old-skool-3.jpg', 50000, 'In Stock', '2025-01-01 01:54:35', NULL),
(36, 7, 18, 'Giày cao cổ Balenciaga Triple S', 'Balenciaga', 18000000, 22000000, 'Giày sneaker Balenciaga Triple S với thiết kế chunky độc đáo, đế dày đặc trưng, chất liệu mesh và leather cao cấp, biểu tượng của luxury streetwear.', 'balenciaga-triple-s-1.jpg', 'balenciaga-triple-s-2.jpg', 'balenciaga-triple-s-3.jpg', 0, 'In Stock', '2025-01-01 01:54:35', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `subcategory`
--

CREATE TABLE `subcategory` (
  `id` int(11) NOT NULL,
  `categoryid` int(11) DEFAULT NULL,
  `subcategory` varchar(255) DEFAULT NULL,
  `creationDate` timestamp NULL DEFAULT current_timestamp(),
  `updationDate` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subcategory`
--

INSERT INTO `subcategory` (`id`, `categoryid`, `subcategory`, `creationDate`, `updationDate`) VALUES
(2, 4, 'Tivi Led', '2025-01-01 07:24:52', NULL),
(3, 4, 'Tivi', '2025-01-01 07:24:52', ''),
(4, 4, 'Điện thoại', '2025-01-01 07:24:52', ''),
(5, 4, 'Phụ kiện điện thoại', '2025-01-01 07:24:52', ''),
(6, 4, 'Laptop', '2025-01-01 07:24:52', ''),
(7, 4, 'Máy tính', '2025-01-01 07:24:52', ''),
(8, 3, 'Truyện tranh', '2025-01-01 07:24:52', ''),
(9, 5, 'Giường', '2025-01-01 07:24:52', ''),
(10, 5, 'Sofa', '2025-01-01 07:24:52', ''),
(11, 5, 'Bàn ăn', '2025-01-01 07:24:52', ''),
(12, 6, 'Giày nam', '2025-01-01 07:24:52', ''),
(14, 4, 'Tủ lạnh', '2025-01-01 07:24:52', NULL),
(15, 7, 'Giày nam', '2025-01-01 07:24:52', ''),
(16, 7, 'Giày nữ', '2025-01-01 07:24:52', ''),
(17, 7, 'Giày trẻ em', '2025-01-01 07:24:52', ''),
(18, 7, 'Giày mới', '2025-01-01 07:24:52', '');

-- --------------------------------------------------------

--
-- Table structure for table `userlog`
--

CREATE TABLE `userlog` (
  `id` int(11) NOT NULL,
  `userEmail` varchar(255) DEFAULT NULL,
  `userip` binary(16) DEFAULT NULL,
  `loginTime` timestamp NULL DEFAULT current_timestamp(),
  `logout` varchar(255) DEFAULT NULL,
  `status` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `userlog`
--

INSERT INTO `userlog` (`id`, `userEmail`, `userip`, `loginTime`, `logout`, `status`) VALUES
(1, 'amit12@gmail.com', 0x3132372e302e302e3100000000000000, '2025-01-02 09:11:28', '02-01-2025 02:43:43 PM', 1),
(2, 'johndeo@gmail.com', 0x3132372e302e302e3100000000000000, '2025-01-02 09:15:08', NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `contactno` bigint(11) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `shippingAddress` longtext DEFAULT NULL,
  `shippingState` varchar(255) DEFAULT NULL,
  `shippingCity` varchar(255) DEFAULT NULL,
  `shippingPincode` int(11) DEFAULT NULL,
  `billingAddress` longtext DEFAULT NULL,
  `billingState` varchar(255) DEFAULT NULL,
  `billingCity` varchar(255) DEFAULT NULL,
  `billingPincode` int(11) DEFAULT NULL,
  `regDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `updationDate` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `contactno`, `password`, `shippingAddress`, `shippingState`, `shippingCity`, `shippingPincode`, `billingAddress`, `billingState`, `billingCity`, `billingPincode`, `regDate`, `updationDate`) VALUES
(1, 'Nguyễn Văn An', 'nguyenvanan@gmail.com', 9009857868, 'f925916e2754e5e03f75dd58a5733251', 'Hà Nội, Việt Nam', 'Hà Nội', 'Hà Nội', 100000, 'Hà Nội, Việt Nam', 'Hà Nội', 'Hà Nội', 100000, '2025-01-01 07:30:50', ''),
(2, 'Trần Minh Quang', 'tranminhquang@gmail.com', 8285703355, '5c428d8875d2948607f3e3fe134d71b4', 'Hà Nội, Việt Nam', 'Hà Nội', 'Hà Nội', 100000, 'Hà Nội, Việt Nam', 'Hà Nội', 'Hà Nội', 100000, '2025-01-01 07:30:50', ''),
(3, 'Lê Thị Hoa', 'lethihoa@gmail.com', 1121312312, '827ccb0eea8a706c4c34a16891f84e7b', 'Hà Nội, Việt Nam', 'Hà Nội', 'Hà Nội', 100000, 'Hà Nội, Việt Nam', 'Hà Nội', 'Hà Nội', 100000, '2025-01-01 07:30:50', ''),
(4, 'Test', 'test@gmail.com', 4564566554, 'f925916e2754e5e03f75dd58a5733251', 'Hà Nội, Việt Nam', 'Hà Nội', 'Hà Nội', 100000, 'Hà Nội, Việt Nam', 'Hà Nội', 'Hà Nội', 100000, '2025-01-01 07:30:50', NULL),
(5, 'Đỗ Thị Mai', 'dothimai@gmail.com', 1414253625, 'f925916e2754e5e03f75dd58a5733251', 'Hà Nội, Việt Nam', 'Hà Nội', 'Hà Nội', 100000, 'Hà Nội, Việt Nam', 'Hà Nội', 'Hà Nội', 100000, '2025-01-01 07:30:50', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `wishlist`
--

CREATE TABLE `wishlist` (
  `id` int(11) NOT NULL,
  `userId` int(11) DEFAULT NULL,
  `productId` int(11) DEFAULT NULL,
  `postingDate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ordertrackhistory`
--
ALTER TABLE `ordertrackhistory`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `productreviews`
--
ALTER TABLE `productreviews`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subcategory`
--
ALTER TABLE `subcategory`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `userlog`
--
ALTER TABLE `userlog`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wishlist`
--
ALTER TABLE `wishlist`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `ordertrackhistory`
--
ALTER TABLE `ordertrackhistory`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `productreviews`
--
ALTER TABLE `productreviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `subcategory`
--
ALTER TABLE `subcategory`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `userlog`
--
ALTER TABLE `userlog`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `wishlist`
--
ALTER TABLE `wishlist`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
