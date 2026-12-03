-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 03, 2026 at 03:44 AM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `brewdew`
--

-- --------------------------------------------------------

--
-- Table structure for table `branches`
--

CREATE TABLE `branches` (
  `branch_id` int(11) NOT NULL,
  `branch_name` varchar(100) NOT NULL,
  `address` varchar(255) NOT NULL,
  `contact_number` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `branches`
--

INSERT INTO `branches` (`branch_id`, `branch_name`, `address`, `contact_number`) VALUES
(1, 'BrewHaven Quezon City', 'Quezon City', '0280000001'),
(2, 'BrewHaven Manila', 'Manila City', '0280000002'),
(3, 'BrewHaven Makati', 'Makati City', '0280000003'),
(4, 'BrewHaven Pasig', 'Pasig City', '0280000004'),
(5, 'BrewHaven Taguig', 'Taguig City', '0280000005'),
(6, 'BrewHaven Caloocan', 'Caloocan City', '0280000006'),
(7, 'BrewHaven Mandaluyong', 'Mandaluyong City', '0280000007'),
(8, 'BrewHaven Marikina', 'Marikina City', '0280000008');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `customer_id` int(11) NOT NULL,
  `customer_name` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`customer_id`, `customer_name`, `email`, `phone`, `created_at`) VALUES
(1, 'Maria Santos', 'maria@example.com', '09170000001', '2026-12-03 07:48:31'),
(2, 'John Reyes', 'john@example.com', '09170000002', '2026-12-03 07:48:31'),
(3, 'Angela Cruz', 'angela@example.com', '09170000003', '2026-12-03 07:48:31'),
(4, 'Daniel Garcia', 'daniel@example.com', '09170000004', '2026-12-03 07:48:31'),
(5, 'Sofia Mendoza', 'sofia@example.com', '09170000005', '2026-12-03 07:48:31');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `employee_id` int(11) NOT NULL,
  `branch_id` int(11) NOT NULL,
  `employee_name` varchar(100) NOT NULL,
  `position` varchar(50) NOT NULL,
  `hire_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`employee_id`, `branch_id`, `employee_name`, `position`, `hire_date`) VALUES
(1, 1, 'James Villanueva', 'Branch Manager', '2024-01-15'),
(2, 1, 'Patricia Lim', 'Barista', '2024-03-10'),
(3, 1, 'Mark Flores', 'Cashier', '2024-05-20'),
(4, 2, 'Isabella Ramos', 'Branch Manager', '2024-02-12'),
(5, 2, 'Gabriel Torres', 'Barista', '2024-06-01'),
(6, 3, 'Nicole Aquino', 'Branch Manager', '2024-04-18'),
(7, 3, 'Joshua Bautista', 'Cashier', '2025-01-08'),
(8, 4, 'Andrea Castillo', 'Inventory Manager', '2025-02-14');

-- --------------------------------------------------------

--
-- Table structure for table `inventory`
--

CREATE TABLE `inventory` (
  `inventory_id` int(11) NOT NULL,
  `branch_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `stock_quantity` int(11) NOT NULL DEFAULT 0,
  `last_updated` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Dumping data for table `inventory`
--

INSERT INTO `inventory` (`inventory_id`, `branch_id`, `product_id`, `stock_quantity`, `last_updated`) VALUES
(1, 1, 101, 100, '2026-12-03 07:49:34'),
(2, 1, 102, 80, '2026-12-03 07:49:34'),
(3, 1, 103, 120, '2026-12-03 07:49:34'),
(4, 1, 104, 40, '2026-12-03 07:49:34'),
(5, 1, 105, 60, '2026-12-03 07:49:34'),
(6, 1, 107, 35, '2026-12-03 07:49:34'),
(7, 1, 108, 50, '2026-12-03 07:49:34'),
(8, 2, 101, 90, '2026-12-03 07:49:34'),
(9, 2, 104, 35, '2026-12-03 07:49:34'),
(10, 2, 105, 70, '2026-12-03 07:49:34'),
(11, 2, 102, 65, '2026-12-03 07:49:34'),
(12, 2, 107, 30, '2026-12-03 07:49:34'),
(13, 3, 101, 110, '2026-12-03 07:49:34'),
(14, 3, 106, 65, '2026-12-03 07:49:34'),
(15, 4, 104, 45, '2026-12-03 07:49:34');

-- --------------------------------------------------------

--
-- Table structure for table `orderdetails`
--

CREATE TABLE `orderdetails` (
  `detail_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL
) ;

--
-- Dumping data for table `orderdetails`
--

INSERT INTO `orderdetails` (`detail_id`, `order_id`, `product_id`, `quantity`, `unit_price`) VALUES
(1, 1001, 101, 2, 150.00),
(2, 1001, 104, 1, 95.00),
(3, 1002, 103, 1, 120.00),
(4, 1002, 107, 2, 110.00),
(5, 1003, 105, 1, 165.00),
(6, 1003, 104, 2, 95.00),
(7, 1004, 106, 2, 175.00),
(8, 1005, 102, 1, 140.00),
(9, 1005, 107, 1, 110.00),
(10, 1006, 108, 1, 135.00);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `branch_id` int(11) NOT NULL,
  `order_date` datetime DEFAULT current_timestamp(),
  `order_status` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `customer_id`, `branch_id`, `order_date`, `order_status`) VALUES
(1001, 1, 1, '2026-12-01 09:30:00', 'Completed'),
(1002, 2, 1, '2026-12-01 10:15:00', 'Completed'),
(1003, 3, 2, '2026-12-01 11:45:00', 'Completed'),
(1004, 4, 3, '2026-12-01 13:20:00', 'Completed'),
(1005, 1, 2, '2026-12-02 08:45:00', 'Completed'),
(1006, NULL, 1, '2026-12-02 09:00:00', 'Completed');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `category` varchar(50) NOT NULL,
  `price` decimal(10,2) NOT NULL
) ;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_id`, `product_name`, `category`, `price`) VALUES
(101, 'Cafe Latte', 'Coffee', 150.00),
(102, 'Cappuccino', 'Coffee', 140.00),
(103, 'Iced Americano', 'Coffee', 120.00),
(104, 'Chocolate Muffin', 'Pastry', 95.00),
(105, 'Matcha Latte', 'Tea', 165.00),
(106, 'Caramel Macchiato', 'Coffee', 175.00),
(107, 'Butter Croissant', 'Pastry', 110.00),
(108, 'Hot Chocolate', 'Chocolate', 135.00);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `branches`
--
ALTER TABLE `branches`
  ADD PRIMARY KEY (`branch_id`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`customer_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`employee_id`),
  ADD KEY `branch_id` (`branch_id`);

--
-- Indexes for table `inventory`
--
ALTER TABLE `inventory`
  ADD PRIMARY KEY (`inventory_id`),
  ADD UNIQUE KEY `branch_id` (`branch_id`,`product_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `orderdetails`
--
ALTER TABLE `orderdetails`
  ADD PRIMARY KEY (`detail_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `branch_id` (`branch_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `branches`
--
ALTER TABLE `branches`
  MODIFY `branch_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `customer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `employee_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `inventory`
--
ALTER TABLE `inventory`
  MODIFY `inventory_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orderdetails`
--
ALTER TABLE `orderdetails`
  MODIFY `detail_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1007;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`branch_id`);

--
-- Constraints for table `inventory`
--
ALTER TABLE `inventory`
  ADD CONSTRAINT `inventory_ibfk_1` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`branch_id`),
  ADD CONSTRAINT `inventory_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Constraints for table `orderdetails`
--
ALTER TABLE `orderdetails`
  ADD CONSTRAINT `orderdetails_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  ADD CONSTRAINT `orderdetails_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`),
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`branch_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
