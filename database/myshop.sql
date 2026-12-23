-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 23, 2026 at 07:49 AM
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
-- Database: `myshop`
--

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(150) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `slug`, `description`, `image`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Logitech', 'logitech', NULL, NULL, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13'),
(2, 'Razer', 'razer', NULL, NULL, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13'),
(3, 'Dell', 'dell', NULL, NULL, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13'),
(4, 'Sony', 'sony', NULL, NULL, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13'),
(5, 'Ugreen', 'ugreen', NULL, NULL, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(150) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `image`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Chuột máy tính', 'chuot-may-tinh', 'Chuột văn phòng và gaming', NULL, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13'),
(2, 'Bàn phím', 'ban-phim', 'Bàn phím cơ và văn phòng', NULL, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13'),
(3, 'Màn hình', 'man-hinh', 'Màn hình học tập và làm việc', NULL, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13'),
(4, 'Tai nghe', 'tai-nghe', 'Tai nghe có dây và không dây', NULL, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13'),
(5, 'Phụ kiện laptop', 'phu-kien-laptop', 'Thiết bị kết nối và phụ kiện', NULL, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `brand_id` int(11) DEFAULT NULL,
  `sku` varchar(50) DEFAULT NULL,
  `name` varchar(200) NOT NULL,
  `slug` varchar(250) DEFAULT NULL,
  `price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `sale_price` decimal(12,2) DEFAULT NULL,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `is_featured` tinyint(4) NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `brand_id`, `sku`, `name`, `slug`, `price`, `sale_price`, `quantity`, `image`, `description`, `is_featured`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'SP01', 'Chuột Logitech B100', 'chuot-logitech-b100', 90000.00, NULL, 50, NULL, NULL, 0, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13'),
(2, 1, 1, 'SP02', 'Chuột Logitech M331', 'chuot-logitech-m331', 350000.00, NULL, 30, NULL, NULL, 0, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13'),
(3, 1, 2, 'SP03', 'Chuột Razer DeathAdder', 'chuot-razer-deathadder', 690000.00, NULL, 20, NULL, NULL, 0, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13'),
(4, 1, 2, 'SP04', 'Chuột Razer Viper', 'chuot-razer-viper', 890000.00, NULL, 15, NULL, NULL, 0, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13'),
(5, 2, 1, 'SP05', 'Bàn phím Logitech K120', 'ban-phim-logitech-k120', 150000.00, NULL, 40, NULL, NULL, 0, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13'),
(6, 2, 1, 'SP06', 'Bàn phím Logitech K380', 'ban-phim-logitech-k380', 690000.00, NULL, 25, NULL, NULL, 0, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13'),
(7, 2, 2, 'SP07', 'Bàn phím Razer BlackWidow', 'ban-phim-razer-blackwidow', 2490000.00, NULL, 10, NULL, NULL, 0, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13'),
(8, 2, 3, 'SP08', 'Bàn phím Dell KB216', 'ban-phim-dell-kb216', 220000.00, NULL, 35, NULL, NULL, 0, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13'),
(9, 3, 3, 'SP09', 'Màn hình Dell E2222H', 'man-hinh-dell-e2222h', 2390000.00, NULL, 12, NULL, NULL, 0, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13'),
(10, 3, 3, 'SP10', 'Màn hình Dell P2422H', 'man-hinh-dell-p2422h', 4290000.00, NULL, 8, NULL, NULL, 0, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13'),
(11, 3, 3, 'SP11', 'Màn hình Dell S2721HN', 'man-hinh-dell-s2721hn', 3790000.00, NULL, 10, NULL, NULL, 0, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13'),
(12, 3, 4, 'SP12', 'Màn hình Sony INZONE M3', 'man-hinh-sony-inzone-m3', 12990000.00, NULL, 5, NULL, NULL, 0, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13'),
(13, 4, 4, 'SP13', 'Tai nghe Sony WH-CH520', 'tai-nghe-sony-wh-ch520', 1190000.00, NULL, 20, NULL, NULL, 0, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13'),
(14, 4, 4, 'SP14', 'Tai nghe Sony WH-1000XM5', 'tai-nghe-sony-wh-1000xm5', 7490000.00, NULL, 7, NULL, NULL, 0, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13'),
(15, 4, 1, 'SP15', 'Tai nghe Logitech H390', 'tai-nghe-logitech-h390', 590000.00, NULL, 18, NULL, NULL, 0, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13'),
(16, 4, 2, 'SP16', 'Tai nghe Razer Kraken', 'tai-nghe-razer-kraken', 1590000.00, NULL, 14, NULL, NULL, 0, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13'),
(17, 5, 5, 'SP17', 'Hub USB-C Ugreen', 'hub-usb-c-ugreen', 450000.00, NULL, 30, NULL, NULL, 0, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13'),
(18, 5, 5, 'SP18', 'Giá đỡ laptop Ugreen', 'gia-do-laptop-ugreen', 320000.00, NULL, 25, NULL, NULL, 0, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13'),
(19, 5, 5, 'SP19', 'Cáp HDMI Ugreen 2m', 'cap-hdmi-ugreen-2m', 120000.00, NULL, 60, NULL, NULL, 0, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13'),
(20, 5, 1, 'SP20', 'Webcam Logitech C270', 'webcam-logitech-c270', 550000.00, NULL, 16, NULL, NULL, 0, 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `fullname` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `role` varchar(20) NOT NULL DEFAULT 'customer',
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `fullname`, `username`, `email`, `password_hash`, `phone`, `address`, `avatar`, `role`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Quản trị viên', 'admin', 'admin@myshop.test', '$2y$10$3kKhO93YOEWOdTtBs/I4ouEWMaNMoe.zjsC4DeusIoqJpwE/cP18O', NULL, NULL, NULL, 'admin', 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13'),
(2, 'Nhân viên', 'staff', 'staff@myshop.test', '$2y$10$ELt9vhH.TucJcTrGJ.l/iOmFYX4S/hjJ75pA/U0mRZ8Fw2I8rAGLK', NULL, NULL, NULL, 'staff', 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13'),
(3, 'Khách hàng', 'customer', 'customer@myshop.test', '$2y$10$bAQW5LVFlQubbBa0P1TYQu0l26dPZcBjJzlu0ouNWLdmDT/hFWtiO', NULL, NULL, NULL, 'customer', 1, '2026-12-23 13:48:13', '2026-12-23 13:48:13');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sku` (`sku`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `brand_id` (`brand_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `products_ibfk_2` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
