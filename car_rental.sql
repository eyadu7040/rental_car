-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 25, 2025 at 01:34 AM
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
-- Database: `car_rental`
--

-- --------------------------------------------------------

--
-- Table structure for table `car`
--

CREATE TABLE `car` (
  `car_id` int(11) NOT NULL,
  `brand` varchar(50) DEFAULT NULL,
  `model` varchar(50) DEFAULT NULL,
  `year` int(11) DEFAULT NULL,
  `color` varchar(30) DEFAULT NULL,
  `daily_rate` decimal(10,2) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `car`
--

INSERT INTO `car` (`car_id`, `brand`, `model`, `year`, `color`, `daily_rate`, `status`) VALUES
(1, 'Mercedes', 'C200 AMG', 2022, 'Black', 1500.00, 'available'),
(2, 'BMW', '2 Series', 2018, 'blue', 3.50, 'avalable'),
(3, 'BMW', '2 Series', 2018, 'Blue', 3500.00, 'available');

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `customer_id` int(11) NOT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`customer_id`, `first_name`, `last_name`, `email`) VALUES
(1, 'Ahmed', 'Ali', 'ahmed@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `employee`
--

CREATE TABLE `employee` (
  `employee_id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `role` varchar(50) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employee`
--

INSERT INTO `employee` (`employee_id`, `name`, `role`, `phone`) VALUES
(1, 'Admin', 'Cashier', '01000000000');

-- --------------------------------------------------------

--
-- Table structure for table `payment`
--

CREATE TABLE `payment` (
  `payment_id` int(11) NOT NULL,
  `payment_date` date DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `payment_method` varchar(20) DEFAULT NULL,
  `rental_id` int(11) DEFAULT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `card_holder_name` varchar(100) DEFAULT NULL,
  `card_number` varchar(20) DEFAULT NULL,
  `expiry_date` varchar(10) DEFAULT NULL,
  `cvv` varchar(4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payment`
--

INSERT INTO `payment` (`payment_id`, `payment_date`, `amount`, `payment_method`, `rental_id`, `employee_id`, `card_holder_name`, `card_number`, `expiry_date`, `cvv`) VALUES
(2, '2025-12-24', 5000.00, 'visa', 1, 1, NULL, NULL, NULL, NULL),
(3, '2025-12-24', 5000.00, 'visa', 1, 1, NULL, NULL, NULL, NULL),
(4, '2025-12-24', 5000.00, 'mastercard', 1, 1, NULL, NULL, NULL, NULL),
(5, '2025-12-25', 5000.00, 'visa', 1, 1, NULL, NULL, NULL, NULL),
(6, '2025-12-25', 5000.00, 'visa', 2, 1, NULL, NULL, NULL, NULL),
(7, '2025-12-25', 5000.00, 'visa', 3, 1, NULL, NULL, NULL, NULL),
(8, '2025-12-25', 5000.00, 'mastercard', 4, 1, NULL, NULL, NULL, NULL),
(9, '2025-12-25', NULL, NULL, NULL, 1, '0', '343243', '33/33', '1232'),
(10, '2025-12-25', NULL, NULL, NULL, 1, '0', '45345435', '33/12', '343'),
(11, '2025-12-25', NULL, NULL, NULL, 1, '0', '34234234', '33/33', '423'),
(12, '2025-12-25', NULL, NULL, NULL, 1, '0', '222222222222', '11/11', '122'),
(13, '2025-12-25', NULL, NULL, NULL, 1, '0', '222222222', '22/11', '255'),
(14, '2025-12-25', 5000.00, 'cash', 8, 1, NULL, NULL, NULL, NULL),
(15, '2025-12-25', 5000.00, 'visa', 9, 1, '0', '1112222222233', '22/11', '123'),
(16, '2025-12-25', 5000.00, 'mastercard', 10, 1, '0', '12222333366', '22/12', '123'),
(17, '2025-12-25', 5000.00, 'cash', 11, 1, NULL, NULL, NULL, NULL),
(18, '2025-12-25', 5000.00, 'visa', 12, 1, '0', '444444444444444', '22/11', '214');

-- --------------------------------------------------------

--
-- Table structure for table `rental`
--

CREATE TABLE `rental` (
  `rental_id` int(11) NOT NULL,
  `rental_date` date DEFAULT NULL,
  `return_date` date DEFAULT NULL,
  `total_cost` decimal(10,2) DEFAULT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `car_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rental`
--

INSERT INTO `rental` (`rental_id`, `rental_date`, `return_date`, `total_cost`, `customer_id`, `car_id`) VALUES
(1, '2025-12-25', '2025-12-28', 4500.00, 1, 1),
(2, '2025-12-25', '2025-12-28', 5000.00, 1, 1),
(3, '2025-12-25', '2025-12-28', 5000.00, 1, 1),
(4, '2025-12-25', '2025-12-28', 5000.00, 1, 1),
(5, '2025-12-25', '2025-12-28', 5000.00, 1, 1),
(6, '2025-12-25', '2025-12-28', 5000.00, 1, 1),
(8, '2025-12-25', '2025-12-28', 5000.00, 1, 1),
(9, '2025-12-25', '2025-12-28', 5000.00, 1, 1),
(10, '2025-12-25', '2025-12-28', 5000.00, 1, 1),
(11, '2025-12-25', '2025-12-28', 5000.00, 1, 1),
(12, '2025-12-25', '2025-12-28', 5000.00, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `address` varchar(150) DEFAULT NULL,
  `gender` enum('male','female') DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `full_name`, `email`, `address`, `gender`, `password`, `created_at`) VALUES
(1, 'ahmed', 'ahmed@gmail.com', 'aaaaaa', 'male', '$2y$10$fZADksLhecO8x6p8i5GjceKZfzu9CVekvENjZHDNOvJNgWMcaS3Ri', '2025-12-25 00:11:22');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `car`
--
ALTER TABLE `car`
  ADD PRIMARY KEY (`car_id`);

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`customer_id`);

--
-- Indexes for table `employee`
--
ALTER TABLE `employee`
  ADD PRIMARY KEY (`employee_id`);

--
-- Indexes for table `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`payment_id`),
  ADD KEY `fk_payment_rental` (`rental_id`),
  ADD KEY `fk_payment_employee` (`employee_id`);

--
-- Indexes for table `rental`
--
ALTER TABLE `rental`
  ADD PRIMARY KEY (`rental_id`),
  ADD KEY `fk_rental_customer` (`customer_id`),
  ADD KEY `fk_rental_car` (`car_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `car`
--
ALTER TABLE `car`
  MODIFY `car_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `customer`
--
ALTER TABLE `customer`
  MODIFY `customer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `employee`
--
ALTER TABLE `employee`
  MODIFY `employee_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `payment`
--
ALTER TABLE `payment`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `rental`
--
ALTER TABLE `rental`
  MODIFY `rental_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `payment`
--
ALTER TABLE `payment`
  ADD CONSTRAINT `fk_payment_employee` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`),
  ADD CONSTRAINT `fk_payment_rental` FOREIGN KEY (`rental_id`) REFERENCES `rental` (`rental_id`);

--
-- Constraints for table `rental`
--
ALTER TABLE `rental`
  ADD CONSTRAINT `fk_rental_car` FOREIGN KEY (`car_id`) REFERENCES `car` (`car_id`),
  ADD CONSTRAINT `fk_rental_customer` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
