-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 24, 2026 at 08:19 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dinedirect`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `categories_id` int(11) NOT NULL,
  `categories_name` varchar(255) NOT NULL,
  `categories_active` int(11) NOT NULL DEFAULT 0,
  `categories_status` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`categories_id`, `categories_name`, `categories_active`, `categories_status`) VALUES
(1, 'Breakfast', 1, 1),
(2, 'Lunch', 1, 1),
(3, 'Dinner', 1, 1),
(4, 'Specials', 1, 1),
(5, 'Chinese', 1, 1),
(6, 'Drinks', 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `manage_website`
--

CREATE TABLE `manage_website` (
  `id` int(11) NOT NULL,
  `title` varchar(600) NOT NULL,
  `short_title` varchar(600) NOT NULL,
  `logo` text NOT NULL,
  `footer` text NOT NULL,
  `currency_code` varchar(600) NOT NULL,
  `currency_symbol` varchar(600) NOT NULL,
  `login_logo` text NOT NULL,
  `invoice_logo` text NOT NULL,
  `background_login_image` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `manage_website`
--

INSERT INTO `manage_website` (`id`, `title`, `short_title`, `logo`, `footer`, `currency_code`, `currency_symbol`, `login_logo`, `invoice_logo`, `background_login_image`) VALUES
(1, 'Admin Panel by ', '9090908080', 'logo.jpg', 'Admin PanelÂ ', 'India', 'â‚¹', 'logo.png', 'logo.jpg', 'logo.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `order_date` date NOT NULL,
  `client_name` varchar(255) NOT NULL,
  `client_contact` varchar(255) NOT NULL,
  `sub_total` varchar(255) NOT NULL,
  `vat` varchar(255) NOT NULL,
  `total_amount` varchar(255) NOT NULL,
  `discount` varchar(255) NOT NULL,
  `grand_total` varchar(255) NOT NULL,
  `paid` varchar(255) NOT NULL,
  `due` varchar(255) NOT NULL,
  `payment_type` int(11) NOT NULL,
  `payment_status` int(11) NOT NULL,
  `payment_place` int(11) NOT NULL,
  `gstn` varchar(255) NOT NULL,
  `order_status` int(11) NOT NULL DEFAULT 0,
  `user_id` int(11) NOT NULL,
  `file` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `order_date`, `client_name`, `client_contact`, `sub_total`, `vat`, `total_amount`, `discount`, `grand_total`, `paid`, `due`, `payment_type`, `payment_status`, `payment_place`, `gstn`, `order_status`, `user_id`, `file`) VALUES
(1, '2023-03-26', '1', '8090123451', '350.00', '152.28', '502.28', '5', '497.28', '497', '0.28', 2, 1, 1, '152.28', 1, 1, ''),
(2, '2022-04-01', '2', '8001245670', '400.00', '77.40', '477.40', '', '477.40', '477', '0.40', 4, 1, 1, '77.40', 1, 1, '');

-- --------------------------------------------------------

--
-- Table structure for table `order_item`
--

CREATE TABLE `order_item` (
  `order_item_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL DEFAULT 0,
  `product_id` int(11) NOT NULL DEFAULT 0,
  `quantity` varchar(255) NOT NULL,
  `rate` varchar(255) NOT NULL,
  `total` varchar(255) NOT NULL,
  `order_item_status` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `order_item`
--

INSERT INTO `order_item` (`order_item_id`, `order_id`, `product_id`, `quantity`, `rate`, `total`, `order_item_status`) VALUES
(1, 1, 21, '1', '120', '120.00', 1),
(2, 1, 50, '1', '60', '60.00', 1),
(3, 1, 23, '1', '150', '150.00', 1),
(4, 1, 58, '1', '20', '20.00', 1),
(5, 2, 17, '2', '80', '160.00', 1),
(6, 2, 42, '2', '50', '100.00', 1),
(7, 2, 48, '2', '50', '100.00', 1),
(8, 2, 56, '2', '20', '40.00', 1);

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `product_id` int(11) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_image` text NOT NULL,
  `brand_id` int(11) NOT NULL,
  `categories_id` int(11) NOT NULL,
  `quantity` varchar(255) NOT NULL,
  `rate` varchar(255) NOT NULL,
  `active` int(11) NOT NULL DEFAULT 0,
  `status` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`product_id`, `product_name`, `product_image`, `brand_id`, `categories_id`, `quantity`, `rate`, `active`, `status`) VALUES
(1, 'Bread Butter', '', 0, 1, '558', '25', 1, 1),
(2, 'Tea/Coffee/Milk', '', 0, 1, '125', '10/15/10', 1, 1),
(3, 'Poha', '', 0, 1, '234', '20', 1, 1),
(4, 'Paratha', '', 0, 1, '349', '40', 2, 1),
(5, 'Bolied Egg', '', 0, 1, '556', '15', 2, 1),
(6, 'Idli Sambar', '', 0, 1, '545', '40', 1, 1),
(7, 'vada Sambar', '', 0, 1, '341', '40', 1, 1),
(8, 'Samosa', '', 0, 1, '440', '15', 1, 1),
(9, 'Masala Papad', '', 0, 1, '432', '40', 2, 1),
(10, 'Sabudana Vada', '', 0, 1, '558', '60', 2, 1),
(11, 'Vada Pav', '', 0, 1, '558', '15', 1, 1),
(12, 'Dosa', '', 0, 1, '558', '50', 1, 1),
(13, 'Chole Bhature', '', 0, 2, '558', '90', 1, 1),
(14, 'Misal Pav', '', 0, 2, '558', '80', 1, 1),
(15, 'Pav Bhaji', '', 0, 2, '558', '80', 1, 1),
(16, 'Rajma Chaval', '', 0, 2, '558', '90', 2, 1),
(17, 'Dal Khichadi', '', 0, 2, '558', '80', 1, 1),
(18, 'Mushroom Masala', '', 0, 2, '558', '90', 2, 1),
(19, 'Paneer Pulao', '', 0, 2, '558', '90', 1, 1),
(20, 'Chicken Biryani', '', 0, 2, '558', '125', 2, 1),
(21, 'Butter Chicken', '', 0, 2, '558', '120', 1, 1),
(22, 'Veg-Thali', '', 0, 2, '558', '120', 1, 1),
(23, 'Chicken-Thali', '', 0, 2, '558', '150', 1, 1),
(24, 'Aloo Kulcha', '', 0, 2, '558', '50', 2, 1),
(25, 'Steamed Rice', '', 0, 3, '558', '50', 1, 1),
(26, 'Jeera Rice', '', 0, 3, '558', '60', 1, 1),
(27, 'Aloo Matar', '', 0, 3, '558', '40', 1, 1),
(28, 'Bhindi Masala', '', 0, 3, '558', '45', 1, 1),
(29, 'Palak Paneer', '', 0, 3, '558', '50', 2, 1),
(30, 'Dal Makhni', '', 0, 3, '558', '60', 1, 1),
(31, 'Fried Rice', '', 0, 3, '558', '65', 2, 1),
(32, 'Salad', '', 0, 3, '558', '40', 1, 1),
(33, 'Shahi Paneer', '', 0, 3, '558', '50', 2, 1),
(34, 'Chicken Curry', '', 0, 3, '558', '80', 1, 1),
(35, 'Egg Curry', '', 0, 3, '558', '75', 1, 1),
(36, 'Fish Fry', '', 0, 3, '558', '80', 1, 1),
(37, 'Veg Burger', '', 0, 4, '558', '50', 1, 1),
(38, 'Chicken Burger', '', 0, 4, '558', '60', 1, 1),
(39, 'Pizza', '', 0, 4, '558', '90', 2, 1),
(40, 'Fries', '', 0, 4, '558', '40', 1, 1),
(41, 'Chicken Rolls', '', 0, 4, '558', '60', 2, 1),
(42, 'Veg Rolls', '', 0, 4, '558', '50', 1, 1),
(43, 'Ice Cream', '', 0, 4, '558', '30', 1, 1),
(44, 'Jaleebi', '', 0, 4, '558', '25', 2, 1),
(45, 'Gulabjamun', '', 0, 5, '558', '20', 2, 1),
(46, 'Hakka Noodles', '', 0, 5, '558', '60', 1, 1),
(47, 'Chicken Soup', '', 0, 5, '558', '60', 2, 1),
(48, 'Corn Soup', '', 0, 5, '558', '50', 1, 1),
(49, 'Tomato Soup', '', 0, 5, '558', '40', 1, 1),
(50, 'Momos', '', 0, 5, '558', '60', 1, 1),
(51, 'Manchurian', '', 0, 5, '558', '50', 1, 1),
(52, 'Shezwan Rice', '', 0, 5, '558', '60', 2, 1),
(53, 'Cold Coffee', '', 0, 6, '558', '40', 1, 1),
(54, 'Lassi', '', 0, 6, '558', '35', 2, 1),
(55, 'Taak', '', 0, 6, '558', '20', 1, 1),
(56, 'Jeera Soda', '', 0, 6, '558', '20', 1, 1),
(57, 'Nimboos', '', 0, 6, '558', '20', 1, 1),
(58, 'Sprite', '', 0, 6, '558', '20', 1, 1),
(59, 'Pepsi', '', 0, 6, '558', '20', 1, 1),
(60, 'Sting', '', 0, 6, '558', '20', 2, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_client`
--

CREATE TABLE `tbl_client` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `gender` varchar(150) NOT NULL,
  `mob_no` varchar(150) NOT NULL,
  `reffering` varchar(150) NOT NULL,
  `address` varchar(250) NOT NULL,
  `created_date_time` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `delete_status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_client`
--

INSERT INTO `tbl_client` (`id`, `name`, `gender`, `mob_no`, `reffering`, `address`, `created_date_time`, `delete_status`) VALUES
(1, 'Vedant', 'Male', '8090123451', 'Lunch', 'FC road Pune', '2023-03-25 02:32:57', 0),
(2, 'Neet', 'Male', '8001245670', 'Dinner', 'Plot No.8, Pimpri,Pune', '2023-03-29 08:23:34', 0);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_email_config`
--

CREATE TABLE `tbl_email_config` (
  `e_id` int(21) NOT NULL,
  `name` varchar(500) NOT NULL,
  `mail_driver_host` varchar(5000) NOT NULL,
  `mail_port` int(50) NOT NULL,
  `mail_username` varchar(50) NOT NULL,
  `mail_password` varchar(30) NOT NULL,
  `mail_encrypt` varchar(300) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `username`, `password`, `email`) VALUES
(1, 'DineDirect', 'e3edb334235025e2346092a53fb900b2', 'dinedirect123@gmail.com');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`categories_id`);

--
-- Indexes for table `manage_website`
--
ALTER TABLE `manage_website`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`);

--
-- Indexes for table `order_item`
--
ALTER TABLE `order_item`
  ADD PRIMARY KEY (`order_item_id`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`product_id`);

--
-- Indexes for table `tbl_client`
--
ALTER TABLE `tbl_client`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_email_config`
--
ALTER TABLE `tbl_email_config`
  ADD PRIMARY KEY (`e_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `categories_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `manage_website`
--
ALTER TABLE `manage_website`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `order_item`
--
ALTER TABLE `order_item`
  MODIFY `order_item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `tbl_client`
--
ALTER TABLE `tbl_client`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbl_email_config`
--
ALTER TABLE `tbl_email_config`
  MODIFY `e_id` int(21) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
