-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Apr 28, 2025 at 02:55 AM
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
-- Database: `bank`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `Email` varchar(100) NOT NULL,
  `Password` varchar(255) DEFAULT NULL,
  `service_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`Email`, `Password`, `service_id`) VALUES
('bank@gmail.com', '$2y$10$25C5fIlK1NSrhxWQ0rUlY.q0sUVHcO6nMxrK4aWsTFlh6dxRUPEti', 1);

-- --------------------------------------------------------

--
-- Table structure for table `cs_queue`
--

CREATE TABLE `cs_queue` (
  `queue_number` varchar(100) NOT NULL,
  `priority` enum('VIP','Non-VIP') DEFAULT 'Non-VIP',
  `Status` enum('Waiting','Serving','Completed') DEFAULT 'Waiting',
  `time_created` datetime DEFAULT current_timestamp(),
  `service_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cs_queue`
--

INSERT INTO `cs_queue` (`queue_number`, `priority`, `Status`, `time_created`, `service_id`) VALUES
('B001', 'Non-VIP', 'Waiting', '2025-04-27 12:45:48', 2),
('B002', '', 'Waiting', '2025-04-27 12:45:49', 2),
('B003', '', 'Waiting', '2025-04-27 12:45:49', 2),
('B004', '', 'Waiting', '2025-04-27 12:45:50', 2),
('B005', '', 'Waiting', '2025-04-27 12:45:50', 2),
('B006', '', 'Waiting', '2025-04-27 12:45:50', 2),
('B007', '', 'Waiting', '2025-04-27 12:45:50', 2),
('B008', '', 'Waiting', '2025-04-27 12:45:50', 2),
('B009', '', 'Waiting', '2025-04-27 12:45:50', 2),
('B010', '', 'Waiting', '2025-04-27 12:45:51', 2),
('B011', '', 'Waiting', '2025-04-27 15:11:14', 2);

-- --------------------------------------------------------

--
-- Table structure for table `service`
--

CREATE TABLE `service` (
  `service_id` int(11) NOT NULL,
  `Name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `service`
--

INSERT INTO `service` (`service_id`, `Name`) VALUES
(1, 'Teller'),
(2, 'Customer Service');

-- --------------------------------------------------------

--
-- Table structure for table `teller_queue`
--

CREATE TABLE `teller_queue` (
  `queue_number` varchar(100) NOT NULL,
  `priority` enum('VIP','Non-VIP') DEFAULT 'Non-VIP',
  `status` enum('Waiting','Serving','Completed') DEFAULT 'Waiting',
  `time_created` datetime DEFAULT current_timestamp(),
  `service_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `teller_queue`
--

INSERT INTO `teller_queue` (`queue_number`, `priority`, `status`, `time_created`, `service_id`) VALUES
('A001', 'Non-VIP', 'Serving', '2025-04-27 12:45:39', 1),
('A002', '', 'Waiting', '2025-04-27 12:45:41', 1),
('A003', '', 'Waiting', '2025-04-27 12:45:41', 1),
('A004', '', 'Waiting', '2025-04-27 12:45:42', 1),
('A005', '', 'Waiting', '2025-04-27 12:45:42', 1),
('A006', '', 'Waiting', '2025-04-27 12:45:42', 1),
('A007', '', 'Waiting', '2025-04-27 12:45:42', 1),
('A008', '', 'Waiting', '2025-04-27 12:45:42', 1),
('A009', '', 'Waiting', '2025-04-27 12:45:43', 1),
('A010', '', 'Waiting', '2025-04-27 12:45:44', 1),
('A011', '', 'Waiting', '2025-04-27 13:20:40', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`Email`),
  ADD UNIQUE KEY `Email` (`Email`),
  ADD KEY `fk_admin` (`service_id`);

--
-- Indexes for table `cs_queue`
--
ALTER TABLE `cs_queue`
  ADD PRIMARY KEY (`queue_number`),
  ADD KEY `service_id` (`service_id`);

--
-- Indexes for table `service`
--
ALTER TABLE `service`
  ADD PRIMARY KEY (`service_id`);

--
-- Indexes for table `teller_queue`
--
ALTER TABLE `teller_queue`
  ADD PRIMARY KEY (`queue_number`),
  ADD KEY `service_id` (`service_id`),
  ADD KEY `service_id_2` (`service_id`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `admin`
--
ALTER TABLE `admin`
  ADD CONSTRAINT `fk_admin` FOREIGN KEY (`service_id`) REFERENCES `service` (`service_id`);

--
-- Constraints for table `cs_queue`
--
ALTER TABLE `cs_queue`
  ADD CONSTRAINT `fk_cs_service` FOREIGN KEY (`service_id`) REFERENCES `service` (`service_id`);

--
-- Constraints for table `teller_queue`
--
ALTER TABLE `teller_queue`
  ADD CONSTRAINT `fk_teller_service` FOREIGN KEY (`service_id`) REFERENCES `service` (`service_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
