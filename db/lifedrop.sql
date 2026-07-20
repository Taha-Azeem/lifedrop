-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 20, 2026 at 12:41 PM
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
-- Database: `lifedrop`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `admin_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `role` varchar(50) NOT NULL,
  `registration_date` date DEFAULT NULL,
  `last_login` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`admin_id`, `name`, `email`, `password`, `phone`, `role`, `registration_date`, `last_login`) VALUES
(1, 'Michael Nelson', 'admin1@bloodbank.com', 'password1234', '001-345-951-0276x203', 'Admin', '2024-10-23', '2026-04-24 18:51:33'),
(2, 'Christopher Oneill', 'admin2@bloodbank.com', 'password1234', '001-775-227-9753x216', 'Admin', '2025-05-16', '2026-01-31 22:05:59'),
(3, 'Sean Lozano PhD', 'admin3@bloodbank.com', 'password1234', '619-651-9415', 'Admin', '2025-03-02', '2026-03-17 11:05:38'),
(4, 'Eric Cardenas', 'admin4@bloodbank.com', 'password1234', '543-970-0463x29200', 'Admin', '2025-02-06', '2026-03-13 19:18:01'),
(5, 'William Galloway', 'admin5@bloodbank.com', 'password1234', '428.906.4940x359', 'Admin', '2024-07-25', '2026-02-13 11:57:51'),
(6, 'Taha Azeem', 'tahaazeem@gmail.com', '12345678', '0300000000', 'admin', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `blood_bank`
--

CREATE TABLE `blood_bank` (
  `blood_bank_id` int(11) NOT NULL,
  `admin_id` int(11) NOT NULL,
  `city_id` int(11) NOT NULL,
  `blood_bank_name` varchar(150) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `manager_name` varchar(100) DEFAULT NULL,
  `opening_hours` varchar(100) DEFAULT NULL,
  `blood_storage_capacity` int(11) DEFAULT NULL,
  `registration_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `blood_bank`
--

INSERT INTO `blood_bank` (`blood_bank_id`, `admin_id`, `city_id`, `blood_bank_name`, `address`, `contact_number`, `email`, `manager_name`, `opening_hours`, `blood_storage_capacity`, `registration_date`) VALUES
(1, 5, 16, 'Blood Bank 1', '8988 Howell Valley Courtneyland, SD 04706', '613.980.1729x48458', 'bank1@bloodbank.com', 'Andrew Brown', '9 AM - 5 PM', 2113, '2024-09-12'),
(2, 4, 6, 'Blood Bank 2', '907 Charles Terrace Apt. 753 East Jasonberg, ME 45860', '962.288.7673x26148', 'bank2@bloodbank.com', 'Joshua Morris', '9 AM - 5 PM', 811, '2026-02-26'),
(3, 4, 2, 'Blood Bank 3', '85767 Klein Via New Michaelmouth, KY 32568', '+1-762-292-1840', 'bank3@bloodbank.com', 'Gerald Juarez', '9 AM - 5 PM', 990, '2024-07-13'),
(4, 2, 15, 'Blood Bank 4', '187 Danielle Ranch Apt. 117 Lake Karaberg, NV 31158', '001-886-646-4846x842', 'bank4@bloodbank.com', 'Christopher Harrison', '9 AM - 5 PM', 2752, '2024-08-03'),
(5, 5, 17, 'Blood Bank 5', 'Unit 2375 Box 9672 DPO AE 74934', '001-515-417-7902x940', 'bank5@bloodbank.com', 'Peter Franklin', '9 AM - 5 PM', 1846, '2024-10-08'),
(6, 1, 20, 'Blood Bank 6', '8391 Graves Dale Suite 148 Karafort, MN 47800', '(467)889-9555x723', 'bank6@bloodbank.com', 'Christine Jones', '9 AM - 5 PM', 1150, '2025-02-07'),
(7, 4, 12, 'Blood Bank 7', '5972 Burton Lights Mooreburgh, PW 14125', '559-340-0915', 'bank7@bloodbank.com', 'Kimberly Webster', '9 AM - 5 PM', 2270, '2025-11-05'),
(8, 4, 4, 'Blood Bank 8', '438 Michael Brooks Port Dariusstad, MH 13515', '6732366247', 'bank8@bloodbank.com', 'Donna Olson', '9 AM - 5 PM', 713, '2025-03-21');

-- --------------------------------------------------------

--
-- Table structure for table `blood_group`
--

CREATE TABLE `blood_group` (
  `blood_group_id` int(11) NOT NULL,
  `blood_group_name` varchar(5) NOT NULL CHECK (`blood_group_name` in ('A+','A-','B+','B-','O+','O-','AB+','AB-')),
  `rh_factor` varchar(1) NOT NULL CHECK (`rh_factor` in ('+','-'))
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `blood_group`
--

INSERT INTO `blood_group` (`blood_group_id`, `blood_group_name`, `rh_factor`) VALUES
(1, 'A+', '+'),
(2, 'A-', '-'),
(3, 'B+', '+'),
(4, 'B-', '-'),
(5, 'O+', '+'),
(6, 'O-', '-'),
(7, 'AB+', '+'),
(8, 'AB-', '-');

-- --------------------------------------------------------

--
-- Table structure for table `blood_request`
--

CREATE TABLE `blood_request` (
  `request_id` int(11) NOT NULL,
  `finder_id` int(11) NOT NULL,
  `blood_group_id` int(11) NOT NULL,
  `city_id` int(11) NOT NULL,
  `admin_id` int(11) NOT NULL,
  `request_date` date DEFAULT NULL,
  `urgency_level` varchar(10) NOT NULL CHECK (`urgency_level` in ('high','medium','low')),
  `status` varchar(15) NOT NULL CHECK (`status` in ('pending','fulfilled','canceled')),
  `message` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `blood_request`
--

INSERT INTO `blood_request` (`request_id`, `finder_id`, `blood_group_id`, `city_id`, `admin_id`, `request_date`, `urgency_level`, `status`, `message`) VALUES
(1, 26, 5, 14, 1, '2025-08-08', 'low', 'pending', 'Particularly bill happy president last.'),
(2, 23, 6, 6, 5, '2025-08-05', 'medium', 'canceled', 'Paper determine main hope anything.'),
(3, 13, 5, 18, 5, '2026-04-23', 'low', 'fulfilled', 'Conference require receive kid value drop beautiful.'),
(4, 14, 3, 3, 2, '2026-03-04', 'high', 'fulfilled', 'Area bring notice.'),
(5, 2, 5, 19, 4, '2025-10-02', 'high', 'canceled', 'Require long rather son.'),
(6, 37, 3, 4, 1, '2026-04-19', 'high', 'fulfilled', 'Like hospital support Republican away management.'),
(7, 40, 8, 9, 1, '2026-01-13', 'low', 'fulfilled', 'Many once girl team and.'),
(8, 38, 8, 8, 4, '2025-06-29', 'high', 'canceled', 'Hour catch next church yes.'),
(9, 8, 1, 10, 5, '2026-01-09', 'high', 'fulfilled', 'Course yet or seat system couple his listen.'),
(10, 11, 2, 8, 2, '2025-11-19', 'medium', 'canceled', 'American culture worker.'),
(11, 28, 6, 17, 2, '2026-02-21', 'high', 'canceled', 'Do fish voice beautiful contain maintain.'),
(12, 15, 7, 9, 2, '2025-08-15', 'high', 'pending', 'Item keep summer Mr set draw.'),
(13, 16, 5, 7, 4, '2025-09-10', 'low', 'fulfilled', 'Total financial good painting.'),
(14, 3, 6, 5, 1, '2026-05-31', 'high', 'fulfilled', 'Crime customer spend sometimes plant during these.'),
(15, 35, 1, 3, 5, '2026-04-25', 'high', 'canceled', 'Such security wonder choice hundred.'),
(16, 15, 2, 16, 1, '2025-06-09', 'high', 'fulfilled', 'Opportunity box economic reality hair father scientist station.'),
(17, 40, 7, 1, 1, '2026-01-20', 'medium', 'fulfilled', 'Available spend cold daughter anyone reflect.'),
(18, 1, 3, 11, 3, '2026-02-01', 'low', 'canceled', 'Modern walk trouble data determine.'),
(19, 13, 6, 10, 1, '2025-08-23', 'high', 'canceled', 'Pay your well air town debate billion.'),
(20, 39, 3, 3, 1, '2026-03-15', 'high', 'canceled', 'Floor to much the opportunity set above.'),
(21, 10, 3, 7, 1, '2026-05-23', 'low', 'fulfilled', 'Growth center religious support score turn.'),
(22, 26, 7, 4, 3, '2025-11-29', 'low', 'canceled', 'On past cost either artist morning field.'),
(23, 4, 1, 9, 2, '2025-11-09', 'medium', 'canceled', 'Increase design president away thing middle lawyer machine.'),
(24, 40, 7, 15, 2, '2025-08-31', 'low', 'canceled', 'Decade church tend somebody little.'),
(25, 37, 6, 5, 1, '2026-04-02', 'low', 'fulfilled', 'Majority tend apply maybe industry spend policy likely.'),
(26, 11, 4, 15, 4, '2025-10-11', 'high', 'canceled', 'How feeling wrong at.'),
(27, 11, 3, 8, 6, '2026-05-11', 'high', 'fulfilled', 'Real few rate ten style many either others.'),
(28, 35, 8, 1, 4, '2025-07-07', 'low', 'fulfilled', 'If court road.'),
(29, 13, 2, 12, 4, '2025-10-05', 'low', 'canceled', 'Particularly kitchen movie professor interview class clearly.'),
(30, 38, 8, 5, 3, '2025-09-27', 'low', 'canceled', 'Summer officer tell Mrs under.'),
(31, 11, 5, 4, 1, '2025-09-17', 'low', 'fulfilled', 'Hotel begin treat.'),
(32, 30, 5, 1, 3, '2026-02-15', 'high', 'fulfilled', 'Size property job fast.'),
(33, 5, 1, 3, 6, '2026-01-16', 'medium', 'fulfilled', 'Seem experience up girl interview change.'),
(34, 31, 2, 8, 1, '2025-12-30', 'low', 'fulfilled', 'Able right condition upon relate very nor.'),
(35, 17, 2, 4, 1, '2025-10-23', 'low', 'pending', 'Central yard eye billion nothing can small.'),
(36, 2, 3, 4, 1, '2026-03-12', 'medium', 'fulfilled', 'Million protect order economic no strong especially.'),
(37, 27, 2, 15, 4, '2025-12-04', 'medium', 'pending', 'Make door cover doctor.'),
(38, 31, 8, 11, 1, '2026-05-18', 'low', 'fulfilled', 'Often shake build picture green green myself.'),
(39, 31, 6, 8, 5, '2025-07-19', 'medium', 'canceled', 'Mother which result try authority foreign generation.'),
(40, 3, 5, 15, 1, '2025-09-06', 'medium', 'fulfilled', 'Consider present single per describe tax.'),
(41, 14, 4, 10, 3, '2025-09-25', 'medium', 'pending', 'Wonder Democrat carry film consider answer.'),
(42, 40, 1, 12, 1, '2025-06-21', 'high', 'canceled', 'Husband face apply southern.'),
(43, 6, 4, 11, 1, '2026-04-26', 'high', 'fulfilled', 'Guess soon indeed decide.'),
(44, 28, 1, 8, 1, '2025-12-30', 'medium', 'fulfilled', 'Thousand son again later seat center space.'),
(45, 20, 5, 16, 2, '2026-03-22', 'low', 'canceled', 'Outside quite behavior paper.'),
(46, 13, 2, 11, 3, '2025-07-18', 'high', 'pending', 'Analysis research popular.'),
(47, 37, 5, 1, 1, '2026-01-12', 'medium', 'canceled', 'Such stock bad within she father man.'),
(49, 36, 5, 1, 2, '2026-03-13', 'high', 'pending', 'Page rich teacher education.'),
(50, 23, 2, 10, 3, '2025-09-22', 'high', 'canceled', 'Their by speech safe reflect least on.');

-- --------------------------------------------------------

--
-- Table structure for table `blood_stock`
--

CREATE TABLE `blood_stock` (
  `stock_id` int(11) NOT NULL,
  `blood_bank_id` int(11) NOT NULL,
  `blood_group_id` int(11) NOT NULL,
  `admin_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `last_updated_date` date DEFAULT NULL,
  `expiration_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `blood_stock`
--

INSERT INTO `blood_stock` (`stock_id`, `blood_bank_id`, `blood_group_id`, `admin_id`, `quantity`, `last_updated_date`, `expiration_date`) VALUES
(1, 1, 1, 1, 261, '2026-06-14', '2026-07-10'),
(2, 1, 2, 1, 470, '2026-05-15', '2026-07-13'),
(3, 1, 3, 4, 343, '2026-04-09', '2026-08-30'),
(4, 1, 4, 5, 232, '2026-05-05', '2026-07-01'),
(5, 1, 5, 4, 183, '2026-04-19', '2026-07-16'),
(6, 1, 6, 5, 438, '2026-04-18', '2026-06-28'),
(7, 1, 7, 4, 464, '2026-05-27', '2026-07-29'),
(8, 1, 8, 1, 425, '2026-05-31', '2026-07-16'),
(9, 2, 1, 2, 379, '2026-04-09', '2026-06-09'),
(10, 2, 2, 2, 415, '2026-04-18', '2026-06-27'),
(11, 2, 3, 3, 357, '2026-04-11', '2026-07-04'),
(12, 2, 4, 1, 475, '2026-05-19', '2026-08-19'),
(13, 2, 5, 1, 294, '2026-05-11', '2026-08-08'),
(14, 2, 6, 5, 312, '2026-05-25', '2026-07-13'),
(15, 2, 7, 4, 479, '2026-06-07', '2026-06-08'),
(16, 2, 8, 3, 500, '2026-06-01', '2026-07-05'),
(17, 3, 1, 4, 361, '2026-04-12', '2026-06-22'),
(18, 3, 2, 1, 251, '2026-06-06', '2026-08-09'),
(19, 3, 3, 5, 440, '2026-04-09', '2026-06-27'),
(20, 3, 4, 5, 38, '2026-04-14', '2026-06-19'),
(21, 3, 5, 5, 322, '2026-05-31', '2026-07-22'),
(22, 3, 6, 5, 358, '2026-06-07', '2026-07-29'),
(23, 3, 7, 1, 115, '2026-04-14', '2026-07-17'),
(24, 3, 8, 2, 204, '2026-05-25', '2026-09-04'),
(25, 4, 1, 2, 290, '2026-05-23', '2026-07-26'),
(26, 4, 2, 3, 127, '2026-04-25', '2026-06-26'),
(27, 4, 3, 2, 252, '2026-04-22', '2026-07-22'),
(28, 4, 4, 4, 152, '2026-05-17', '2026-08-12'),
(29, 4, 5, 2, 291, '2026-05-17', '2026-07-18'),
(30, 4, 6, 3, 419, '2026-05-17', '2026-08-13'),
(31, 4, 7, 3, 125, '2026-04-19', '2026-06-22'),
(32, 4, 8, 3, 75, '2026-04-14', '2026-07-28'),
(33, 5, 1, 4, 104, '2026-06-07', '2026-07-30'),
(34, 5, 2, 5, 172, '2026-05-17', '2026-08-18'),
(35, 5, 3, 1, 157, '2026-04-27', '2026-09-04'),
(36, 5, 4, 2, 404, '2026-05-06', '2026-06-09'),
(37, 5, 5, 4, 22, '2026-04-09', '2026-08-12'),
(38, 5, 6, 5, 440, '2026-05-08', '2026-07-10'),
(39, 5, 7, 3, 103, '2026-05-18', '2026-06-30'),
(40, 5, 8, 4, 71, '2026-05-22', '2026-08-04'),
(41, 6, 1, 5, 442, '2026-05-30', '2026-07-01'),
(42, 6, 2, 2, 155, '2026-05-11', '2026-07-23'),
(43, 6, 3, 5, 95, '2026-04-29', '2026-06-11'),
(44, 6, 4, 3, 222, '2026-05-22', '2026-07-04'),
(45, 6, 5, 4, 237, '2026-04-22', '2026-08-26'),
(46, 6, 6, 4, 254, '2026-05-28', '2026-07-20'),
(47, 6, 7, 1, 338, '2026-05-21', '2026-07-20'),
(48, 6, 8, 1, 192, '2026-04-16', '2026-06-11'),
(49, 7, 1, 5, 138, '2026-05-04', '2026-08-09'),
(50, 7, 2, 2, 251, '2026-04-29', '2026-08-31'),
(51, 7, 3, 4, 154, '2026-04-20', '2026-07-09'),
(52, 7, 4, 3, 217, '2026-05-06', '2026-08-20'),
(53, 7, 5, 4, 412, '2026-05-31', '2026-09-02'),
(54, 7, 6, 2, 256, '2026-05-07', '2026-08-30'),
(55, 7, 7, 2, 441, '2026-04-19', '2026-08-06'),
(56, 7, 8, 5, 20, '2026-05-04', '2026-06-28'),
(57, 8, 1, 1, 203, '2026-05-29', '2026-06-24'),
(58, 8, 2, 5, 106, '2026-06-06', '2026-06-23'),
(59, 8, 3, 3, 131, '2026-05-07', '2026-07-29'),
(60, 8, 4, 4, 158, '2026-05-22', '2026-08-27'),
(61, 8, 5, 2, 434, '2026-04-25', '2026-06-21'),
(62, 8, 6, 4, 190, '2026-05-14', '2026-06-21'),
(63, 8, 7, 2, 398, '2026-05-30', '2026-06-09'),
(64, 8, 8, 1, 193, '2026-05-11', '2026-07-31');

-- --------------------------------------------------------

--
-- Table structure for table `city`
--

CREATE TABLE `city` (
  `city_id` int(11) NOT NULL,
  `city_name` varchar(100) NOT NULL,
  `state` varchar(100) DEFAULT NULL,
  `country` varchar(100) DEFAULT NULL,
  `postal_code` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `city`
--

INSERT INTO `city` (`city_id`, `city_name`, `state`, `country`, `postal_code`) VALUES
(1, 'East Adamshire', 'Georgia', 'Pakistan', '67836'),
(2, 'Jimmyshire', 'New Jersey', 'Pakistan', '69821'),
(3, 'Hartmanshire', 'Arkansas', 'Pakistan', '62034'),
(4, 'West Mirandashire', 'Nevada', 'Pakistan', '18178'),
(5, 'North Shawnborough', 'Rhode Island', 'Pakistan', '29625'),
(6, 'Lake Kimberlyside', 'Colorado', 'Pakistan', '07822'),
(7, 'North Benjaminview', 'Idaho', 'Pakistan', '81609'),
(8, 'Wandamouth', 'Michigan', 'Pakistan', '61027'),
(9, 'North Markborough', 'Alabama', 'Pakistan', '67825'),
(10, 'Hannahchester', 'Louisiana', 'Pakistan', '29380'),
(11, 'South Shawnshire', 'Kentucky', 'Pakistan', '56211'),
(12, 'Lake Kelly', 'Mississippi', 'Pakistan', '04221'),
(13, 'Lake Brucechester', 'Indiana', 'Pakistan', '74950'),
(14, 'Dianebury', 'Arkansas', 'Pakistan', '85996'),
(15, 'North Raymond', 'Arizona', 'Pakistan', '29909'),
(16, 'Haynesport', 'California', 'Pakistan', '25143'),
(17, 'New Meghanville', 'Montana', 'Pakistan', '19898'),
(18, 'East Jonathan', 'Rhode Island', 'Pakistan', '94923'),
(19, 'Murillomouth', 'Louisiana', 'Pakistan', '86529'),
(20, 'Nathanberg', 'South Carolina', 'Pakistan', '59269'),
(21, 'Malka Hans', NULL, NULL, NULL),
(22, 'Burewalaa', NULL, NULL, NULL),
(23, 'Sahiwal', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `donation_history`
--

CREATE TABLE `donation_history` (
  `donation_id` int(11) NOT NULL,
  `donor_id` int(11) NOT NULL,
  `blood_bank_id` int(11) NOT NULL,
  `blood_group_id` int(11) NOT NULL,
  `donation_date` date DEFAULT NULL,
  `donation_quantity` int(11) DEFAULT NULL,
  `donation_type` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `donation_history`
--

INSERT INTO `donation_history` (`donation_id`, `donor_id`, `blood_bank_id`, `blood_group_id`, `donation_date`, `donation_quantity`, `donation_type`) VALUES
(1, 44, 6, 7, '2025-04-27', 335, 'Whole Blood'),
(2, 33, 6, 3, '2025-11-04', 350, 'Plasma'),
(3, 49, 3, 1, '2026-02-13', 464, 'Platelets'),
(4, 50, 7, 5, '2025-06-21', 471, 'Plasma'),
(5, 14, 2, 6, '2025-04-29', 275, 'Platelets'),
(6, 41, 6, 8, '2026-04-06', 414, 'Whole Blood'),
(7, 20, 3, 2, '2025-01-26', 459, 'Plasma'),
(8, 41, 7, 7, '2024-09-30', 312, 'Platelets'),
(9, 51, 5, 3, '2024-11-24', 457, 'Platelets'),
(10, 44, 8, 7, '2026-05-25', 298, 'Plasma'),
(11, 51, 5, 4, '2024-07-15', 285, 'Platelets'),
(12, 2, 7, 7, '2025-01-07', 375, 'Plasma'),
(13, 35, 1, 8, '2024-08-11', 257, 'Platelets'),
(14, 31, 8, 7, '2024-11-06', 443, 'Plasma'),
(15, 42, 2, 1, '2026-05-22', 263, 'Whole Blood'),
(16, 21, 5, 2, '2025-09-03', 356, 'Plasma'),
(17, 48, 3, 8, '2026-02-25', 285, 'Platelets'),
(18, 9, 1, 3, '2025-01-19', 455, 'Whole Blood'),
(19, 31, 5, 5, '2025-07-31', 307, 'Plasma'),
(20, 3, 2, 1, '2025-04-08', 370, 'Plasma'),
(21, 54, 2, 5, '2024-09-20', 323, 'Plasma'),
(22, 15, 4, 3, '2024-06-27', 468, 'Plasma'),
(23, 43, 3, 4, '2025-06-14', 496, 'Whole Blood'),
(24, 29, 7, 8, '2025-01-30', 462, 'Platelets'),
(25, 47, 2, 5, '2024-09-11', 384, 'Whole Blood'),
(26, 29, 2, 7, '2024-12-15', 357, 'Whole Blood'),
(27, 3, 8, 1, '2024-07-14', 408, 'Platelets'),
(28, 22, 2, 7, '2025-08-08', 331, 'Whole Blood'),
(29, 48, 1, 6, '2026-02-14', 293, 'Plasma'),
(30, 51, 1, 4, '2025-09-17', 343, 'Platelets'),
(31, 52, 1, 1, '2026-02-27', 294, 'Platelets'),
(32, 14, 5, 4, '2025-07-28', 368, 'Platelets'),
(33, 40, 7, 1, '2024-06-27', 283, 'Whole Blood'),
(34, 50, 4, 8, '2026-05-17', 286, 'Plasma'),
(35, 50, 1, 5, '2026-02-24', 403, 'Platelets'),
(36, 20, 1, 2, '2024-09-19', 364, 'Platelets'),
(37, 39, 6, 2, '2025-08-16', 256, 'Whole Blood'),
(38, 25, 8, 7, '2026-02-10', 439, 'Whole Blood'),
(39, 29, 8, 4, '2025-08-15', 277, 'Plasma'),
(40, 21, 7, 2, '2025-03-11', 385, 'Plasma'),
(42, 27, 7, 5, '2026-04-15', 370, 'Plasma'),
(43, 14, 5, 5, '2024-10-03', 355, 'Whole Blood'),
(44, 24, 8, 3, '2025-04-23', 393, 'Whole Blood'),
(45, 43, 5, 2, '2024-08-07', 252, 'Plasma'),
(46, 55, 7, 6, '2025-07-03', 363, 'Plasma'),
(47, 1, 1, 5, '2025-04-13', 394, 'Platelets'),
(48, 33, 1, 8, '2024-10-11', 483, 'Platelets'),
(49, 26, 7, 7, '2024-08-18', 302, 'Whole Blood'),
(50, 27, 4, 6, '2025-11-06', 280, 'Plasma'),
(51, 4, 6, 2, '2025-10-22', 275, 'Whole Blood'),
(52, 58, 1, 1, '2025-12-21', 391, 'Plasma'),
(53, 53, 3, 8, '2025-07-02', 368, 'Platelets'),
(54, 32, 5, 2, '2026-05-23', 355, 'Platelets'),
(55, 37, 5, 8, '2026-02-22', 391, 'Plasma'),
(56, 38, 2, 4, '2025-07-29', 416, 'Plasma'),
(57, 18, 2, 2, '2024-12-29', 356, 'Whole Blood'),
(58, 60, 3, 8, '2025-07-16', 348, 'Whole Blood'),
(59, 5, 8, 7, '2025-07-18', 428, 'Plasma'),
(60, 8, 4, 4, '2025-12-25', 439, 'Platelets'),
(61, 30, 4, 5, '2024-08-06', 404, 'Whole Blood'),
(62, 31, 1, 2, '2025-05-18', 307, 'Plasma'),
(63, 1, 6, 1, '2024-12-03', 356, 'Platelets'),
(64, 21, 8, 4, '2024-07-28', 389, 'Whole Blood'),
(65, 32, 3, 2, '2024-09-19', 369, 'Plasma'),
(66, 44, 1, 4, '2026-05-04', 462, 'Whole Blood'),
(67, 7, 2, 4, '2024-08-23', 492, 'Platelets'),
(68, 9, 3, 8, '2025-04-16', 347, 'Whole Blood'),
(69, 28, 8, 6, '2024-06-15', 272, 'Whole Blood'),
(70, 25, 8, 2, '2025-08-14', 472, 'Whole Blood'),
(71, 33, 3, 5, '2024-11-27', 396, 'Platelets'),
(72, 17, 7, 8, '2025-10-12', 399, 'Whole Blood'),
(73, 59, 6, 2, '2025-05-25', 262, 'Whole Blood'),
(74, 46, 8, 6, '2025-08-04', 279, 'Whole Blood'),
(75, 15, 2, 1, '2025-08-22', 385, 'Plasma'),
(76, 47, 6, 2, '2026-03-26', 355, 'Platelets'),
(77, 44, 6, 6, '2025-06-04', 331, 'Plasma'),
(78, 32, 6, 7, '2026-02-03', 341, 'Whole Blood'),
(79, 51, 3, 2, '2025-03-13', 304, 'Whole Blood'),
(80, 39, 2, 4, '2025-09-30', 368, 'Plasma'),
(81, 64, 2, 7, '2026-06-17', 100, 'Whole Blood');

-- --------------------------------------------------------

--
-- Table structure for table `donor`
--

CREATE TABLE `donor` (
  `donor_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `blood_group_id` int(11) NOT NULL,
  `city_id` int(11) NOT NULL,
  `availability` varchar(3) NOT NULL CHECK (`availability` in ('yes','no')),
  `last_donation_date` date DEFAULT NULL,
  `weight` decimal(5,2) DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `health_status` varchar(100) DEFAULT NULL,
  `donation_count` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `donor`
--

INSERT INTO `donor` (`donor_id`, `user_id`, `blood_group_id`, `city_id`, `availability`, `last_donation_date`, `weight`, `age`, `health_status`, `donation_count`) VALUES
(1, 1, 5, 19, 'no', '2025-07-06', 75.65, 28, 'Healthy', 16),
(2, 2, 8, 5, 'yes', '2025-12-03', 80.62, 31, 'Excellent', 3),
(3, 3, 7, 3, 'no', '2025-06-14', 85.21, 32, 'Fit', 4),
(4, 4, 8, 4, 'yes', '2025-09-01', 96.98, 47, 'Healthy', 1),
(5, 5, 4, 13, 'yes', '2026-01-24', 73.17, 20, 'Fit', 0),
(6, 6, 3, 4, 'yes', '2025-11-29', 61.29, 24, 'Healthy', 17),
(7, 7, 6, 12, 'yes', '2025-10-05', 67.63, 53, 'Healthy', 5),
(8, 8, 3, 18, 'yes', '2025-08-31', 57.74, 44, 'Excellent', 11),
(9, 9, 5, 19, 'yes', '2025-11-16', 86.13, 34, 'Excellent', 7),
(10, 10, 4, 3, 'no', '2025-07-04', 79.89, 25, 'Fit', 16),
(11, 11, 8, 2, 'yes', '2025-08-31', 62.34, 59, 'Excellent', 20),
(13, 13, 4, 18, 'no', '2025-11-07', 62.22, 47, 'Healthy', 14),
(14, 14, 2, 2, 'no', '2025-11-11', 68.18, 30, 'Fit', 18),
(15, 15, 4, 8, 'no', '2026-05-03', 83.90, 19, 'Fit', 0),
(16, 16, 6, 13, 'yes', '2025-09-06', 99.22, 51, 'Excellent', 8),
(17, 17, 5, 11, 'no', '2025-12-21', 69.93, 22, 'Fit', 0),
(18, 18, 2, 16, 'yes', '2026-04-13', 63.01, 53, 'Excellent', 18),
(19, 19, 8, 20, 'no', '2025-06-17', 78.64, 27, 'Fit', 1),
(20, 20, 3, 11, 'no', '2025-06-20', 67.91, 33, 'Healthy', 4),
(21, 21, 8, 19, 'yes', '2026-04-29', 77.42, 37, 'Healthy', 13),
(22, 22, 1, 3, 'no', '2026-06-07', 94.58, 54, 'Excellent', 13),
(23, 23, 3, 6, 'no', '2026-01-26', 85.52, 30, 'Excellent', 19),
(24, 24, 8, 9, 'no', '2026-01-20', 89.98, 53, 'Healthy', 4),
(25, 25, 2, 5, 'yes', '2025-06-19', 71.71, 22, 'Healthy', 17),
(26, 26, 8, 15, 'yes', '2025-09-12', 62.15, 26, 'Excellent', 14),
(27, 27, 8, 8, 'yes', '2026-03-31', 91.08, 26, 'Fit', 18),
(28, 28, 3, 20, 'no', '2026-01-08', 91.78, 23, 'Healthy', 7),
(29, 29, 6, 14, 'yes', '2025-11-06', 68.72, 39, 'Excellent', 19),
(30, 30, 1, 3, 'yes', '2025-10-28', 74.29, 54, 'Fit', 5),
(31, 31, 1, 9, 'no', '2025-08-21', 99.68, 32, 'Healthy', 4),
(32, 32, 3, 7, 'yes', '2026-02-27', 69.77, 56, 'Healthy', 3),
(33, 33, 8, 4, 'no', '2026-04-28', 99.05, 56, 'Excellent', 9),
(34, 34, 3, 19, 'no', '2025-12-30', 73.29, 51, 'Healthy', 19),
(35, 35, 8, 17, 'yes', '2026-05-11', 65.98, 44, 'Excellent', 5),
(36, 36, 2, 5, 'yes', '2025-10-02', 84.46, 56, 'Healthy', 10),
(37, 37, 4, 4, 'yes', '2026-02-26', 58.62, 31, 'Fit', 5),
(38, 38, 5, 9, 'no', '2025-06-24', 76.57, 23, 'Fit', 11),
(39, 39, 2, 12, 'no', '2025-07-31', 59.60, 37, 'Excellent', 15),
(40, 40, 7, 8, 'no', '2025-09-08', 67.70, 26, 'Healthy', 17),
(41, 41, 5, 3, 'no', '2025-11-30', 87.01, 59, 'Healthy', 18),
(42, 42, 8, 15, 'no', '2025-08-28', 83.15, 44, 'Excellent', 10),
(43, 43, 3, 13, 'no', '2026-04-01', 55.73, 39, 'Fit', 4),
(44, 44, 5, 11, 'no', '2026-01-28', 71.46, 55, 'Healthy', 11),
(45, 45, 5, 14, 'no', '2025-11-14', 93.45, 55, 'Fit', 11),
(46, 46, 7, 17, 'no', '2026-02-28', 57.10, 50, 'Excellent', 17),
(47, 47, 6, 12, 'yes', '2025-07-12', 61.63, 26, 'Healthy', 1),
(48, 48, 7, 2, 'no', '2025-08-22', 56.63, 48, 'Healthy', 2),
(49, 49, 3, 8, 'yes', '2025-12-18', 92.79, 29, 'Excellent', 4),
(50, 50, 1, 18, 'no', '2025-08-07', 60.24, 43, 'Healthy', 6),
(51, 51, 3, 3, 'yes', '2025-07-30', 90.23, 42, 'Excellent', 0),
(52, 52, 1, 18, 'yes', '2025-09-21', 73.65, 26, 'Healthy', 8),
(53, 53, 5, 19, 'yes', '2025-08-02', 51.08, 27, 'Excellent', 6),
(54, 54, 1, 14, 'no', '2025-12-14', 64.47, 36, 'Excellent', 9),
(55, 55, 5, 3, 'yes', '2025-07-25', 63.69, 59, 'Excellent', 0),
(56, 56, 5, 7, 'yes', '2025-12-23', 92.30, 52, 'Excellent', 3),
(57, 57, 8, 6, 'yes', '2025-09-25', 56.95, 27, 'Fit', 8),
(58, 58, 7, 9, 'yes', '2026-05-24', 86.65, 55, 'Excellent', 9),
(59, 59, 3, 5, 'no', '2025-11-02', 92.33, 58, 'Healthy', 12),
(60, 60, 5, 15, 'no', '2025-09-19', 74.23, 35, 'Healthy', 12),
(61, 101, 7, 21, 'yes', NULL, 74.00, NULL, 'healthy', 0),
(62, 102, 4, 22, 'yes', NULL, 60.00, 0, 'healthy', 0),
(63, 103, 3, 23, 'yes', NULL, 64.00, 20, 'all ok', 0),
(64, 104, 7, 23, 'yes', '2026-06-17', 70.00, 0, 'test 1', 1),
(65, 105, 4, 23, 'yes', NULL, 50.00, -1, 'all good', 0);

-- --------------------------------------------------------

--
-- Table structure for table `donor_allergies`
--

CREATE TABLE `donor_allergies` (
  `donor_allergy_id` int(11) NOT NULL,
  `donor_id` int(11) NOT NULL,
  `allergy_name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `donor_allergies`
--

INSERT INTO `donor_allergies` (`donor_allergy_id`, `donor_id`, `allergy_name`) VALUES
(1, 1, 'Seafood'),
(2, 1, 'Dust'),
(3, 2, 'Pollen'),
(4, 7, 'Pollen'),
(5, 7, 'Pollen'),
(6, 8, 'Seafood'),
(7, 9, 'Dust'),
(8, 10, 'Pollen'),
(10, 13, 'Seafood'),
(11, 13, 'Peanuts'),
(12, 14, 'Pollen'),
(13, 14, 'Milk'),
(14, 15, 'Dust'),
(15, 16, 'Milk'),
(16, 18, 'Pollen'),
(17, 19, 'Milk'),
(18, 20, 'Milk'),
(19, 21, 'Seafood'),
(20, 21, 'Milk'),
(21, 22, 'Milk'),
(22, 22, 'Pollen'),
(23, 23, 'Milk'),
(24, 23, 'Milk'),
(25, 24, 'Pollen'),
(26, 26, 'Milk'),
(27, 27, 'Seafood'),
(28, 32, 'Pollen'),
(29, 32, 'Peanuts'),
(30, 33, 'Pollen'),
(31, 34, 'Peanuts'),
(32, 34, 'Dust'),
(33, 35, 'Seafood'),
(34, 36, 'Dust'),
(35, 40, 'Pollen'),
(36, 41, 'Milk'),
(37, 41, 'Seafood'),
(38, 42, 'Dust'),
(39, 44, 'Peanuts'),
(40, 45, 'Seafood'),
(41, 45, 'Peanuts'),
(42, 48, 'Peanuts'),
(43, 50, 'Peanuts'),
(44, 50, 'Pollen'),
(45, 52, 'Pollen'),
(46, 55, 'Dust'),
(47, 55, 'Peanuts'),
(48, 56, 'Seafood'),
(49, 57, 'Seafood'),
(50, 58, 'Pollen'),
(51, 60, 'Seafood'),
(52, 60, 'Milk'),
(53, 62, 'NO'),
(54, 63, 'no'),
(58, 64, 'no'),
(59, 65, 'no');

-- --------------------------------------------------------

--
-- Table structure for table `donor_chronic_conditions`
--

CREATE TABLE `donor_chronic_conditions` (
  `donor_chronic_id` int(11) NOT NULL,
  `donor_id` int(11) NOT NULL,
  `condition_name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `donor_chronic_conditions`
--

INSERT INTO `donor_chronic_conditions` (`donor_chronic_id`, `donor_id`, `condition_name`) VALUES
(1, 1, 'None'),
(2, 2, 'Heart Disease'),
(3, 3, 'Kidney Disease'),
(4, 3, 'High Blood Pressure'),
(5, 4, 'Heart Disease'),
(6, 4, 'Heart Disease'),
(7, 5, 'Kidney Disease'),
(8, 9, 'Kidney Disease'),
(9, 10, 'None'),
(10, 10, 'None'),
(11, 11, 'High Blood Pressure'),
(12, 14, 'Heart Disease'),
(13, 14, 'None'),
(14, 15, 'None'),
(15, 15, 'High Blood Pressure'),
(16, 16, 'High Blood Pressure'),
(17, 17, 'Heart Disease'),
(18, 20, 'Kidney Disease'),
(19, 20, 'Kidney Disease'),
(20, 22, 'High Blood Pressure'),
(21, 22, 'Kidney Disease'),
(22, 23, 'Kidney Disease'),
(23, 23, 'None'),
(24, 24, 'Heart Disease'),
(25, 24, 'None'),
(26, 26, 'Kidney Disease'),
(27, 27, 'Heart Disease'),
(28, 28, 'Kidney Disease'),
(29, 30, 'Kidney Disease'),
(30, 32, 'Heart Disease'),
(31, 35, 'Kidney Disease'),
(32, 36, 'Kidney Disease'),
(33, 36, 'Heart Disease'),
(34, 37, 'Kidney Disease'),
(35, 37, 'High Blood Pressure'),
(36, 38, 'None'),
(37, 40, 'Kidney Disease'),
(38, 40, 'Heart Disease'),
(39, 41, 'None'),
(40, 42, 'Heart Disease'),
(41, 43, 'Kidney Disease'),
(42, 44, 'Kidney Disease'),
(43, 45, 'Heart Disease'),
(44, 46, 'Heart Disease'),
(45, 47, 'High Blood Pressure'),
(46, 48, 'Heart Disease'),
(47, 48, 'Kidney Disease'),
(48, 49, 'None'),
(49, 49, 'High Blood Pressure'),
(50, 50, 'Heart Disease'),
(51, 50, 'Kidney Disease'),
(52, 52, 'None'),
(53, 54, 'None'),
(54, 55, 'Kidney Disease'),
(55, 58, 'None'),
(56, 58, 'None'),
(57, 59, 'High Blood Pressure'),
(58, 59, 'Kidney Disease'),
(59, 60, 'High Blood Pressure'),
(60, 62, 'No'),
(61, 63, 'no'),
(65, 64, 'no'),
(66, 65, 'no');

-- --------------------------------------------------------

--
-- Table structure for table `donor_diseases`
--

CREATE TABLE `donor_diseases` (
  `donor_disease_id` int(11) NOT NULL,
  `donor_id` int(11) NOT NULL,
  `disease_name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `donor_diseases`
--

INSERT INTO `donor_diseases` (`donor_disease_id`, `donor_id`, `disease_name`) VALUES
(1, 1, 'Diabetes'),
(2, 1, 'None'),
(3, 2, 'Asthma'),
(4, 3, 'None'),
(5, 3, 'None'),
(6, 4, 'Diabetes'),
(7, 4, 'None'),
(8, 5, 'Asthma'),
(9, 5, 'Flu'),
(10, 7, 'Flu'),
(11, 7, 'Asthma'),
(12, 8, 'Diabetes'),
(13, 9, 'Asthma'),
(14, 10, 'Hypertension'),
(15, 10, 'Flu'),
(16, 11, 'Diabetes'),
(17, 14, 'Hypertension'),
(18, 15, 'Flu'),
(19, 16, 'Hypertension'),
(20, 20, 'Flu'),
(21, 21, 'None'),
(22, 21, 'Flu'),
(23, 22, 'Diabetes'),
(24, 22, 'Diabetes'),
(25, 24, 'Asthma'),
(26, 24, 'None'),
(27, 25, 'Flu'),
(28, 25, 'Hypertension'),
(29, 26, 'Hypertension'),
(30, 26, 'Flu'),
(31, 29, 'Hypertension'),
(32, 31, 'Asthma'),
(33, 31, 'None'),
(34, 34, 'Hypertension'),
(35, 35, 'Asthma'),
(36, 39, 'Hypertension'),
(37, 40, 'Diabetes'),
(38, 43, 'Diabetes'),
(39, 45, 'Asthma'),
(40, 46, 'Hypertension'),
(41, 46, 'Flu'),
(42, 48, 'Flu'),
(43, 48, 'Diabetes'),
(44, 49, 'Hypertension'),
(45, 50, 'None'),
(46, 50, 'Flu'),
(47, 51, 'Diabetes'),
(48, 51, 'Hypertension'),
(49, 52, 'Diabetes'),
(50, 55, 'None'),
(51, 55, 'Flu'),
(52, 56, 'Asthma'),
(53, 58, 'Diabetes'),
(54, 60, 'Diabetes'),
(55, 60, 'Asthma'),
(56, 62, 'No'),
(57, 63, 'no'),
(61, 64, 'no'),
(62, 65, 'no');

-- --------------------------------------------------------

--
-- Table structure for table `finder`
--

CREATE TABLE `finder` (
  `finder_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `emergency_contact_name` varchar(100) DEFAULT NULL,
  `emergency_contact_phone` varchar(20) DEFAULT NULL,
  `purpose_of_request` varchar(255) DEFAULT NULL,
  `registration_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `finder`
--

INSERT INTO `finder` (`finder_id`, `user_id`, `emergency_contact_name`, `emergency_contact_phone`, `purpose_of_request`, `registration_date`) VALUES
(1, 61, 'Jose Lam', '412.741.4979x0600', 'Emergency', '2026-03-10'),
(2, 62, 'John Guerra', '+1-216-820-7756x3865', 'Surgery', '2026-03-11'),
(3, 63, 'Matthew Nunez', '389.646.6012x09797', 'Treatment', '2025-06-26'),
(4, 64, 'David Wells', '001-341-818-1768x252', 'Emergency', '2024-08-21'),
(5, 65, 'Zachary French', '(933)401-2577x288', 'Treatment', '2024-06-22'),
(6, 66, 'William Higgins', '001-653-432-6115', 'Emergency', '2024-10-13'),
(7, 67, 'Sarah Thompson', '436-833-1297', 'Emergency', '2025-08-18'),
(8, 68, 'Rose Edwards', '001-369-907-8883x104', 'Accident', '2025-01-12'),
(9, 69, 'Kristi Ellis', '2045212836', 'Emergency', '2025-04-25'),
(10, 70, 'April Horn', '+1-684-594-0219x9083', 'Treatment', '2025-04-08'),
(11, 71, 'Richard Medina', '648-707-3132x24757', 'Treatment', '2026-04-14'),
(12, 72, 'Cynthia Moore', '509.231.6087x411', 'Treatment', '2025-04-27'),
(13, 73, 'Jessica Fowler', '375-439-2581x81703', 'Accident', '2024-09-20'),
(14, 74, 'Dawn Lee', '001-439-901-0942', 'Surgery', '2025-06-23'),
(15, 75, 'Kayla Chapman', '466-940-6859', 'Emergency', '2024-07-22'),
(16, 76, 'Collin Garner', '(987)884-7568x85102', 'Treatment', '2025-09-08'),
(17, 77, 'Jason Edwards', '001-728-331-8249x272', 'Surgery', '2026-04-26'),
(18, 78, 'Jordan Mcdonald', '001-568-917-1742', 'Emergency', '2025-10-11'),
(19, 79, 'Courtney Guerra', '001-944-984-7182', 'Accident', '2024-12-23'),
(20, 80, 'Christina Hall', '001-586-462-6804', 'Surgery', '2026-05-29'),
(21, 81, 'Vanessa Wolfe', '(847)983-0938x9871', 'Treatment', '2025-10-16'),
(22, 82, 'Stacy Martin', '(699)382-4061', 'Surgery', '2025-05-21'),
(23, 83, 'Christopher West', '+1-427-533-8463x0921', 'Accident', '2025-10-16'),
(24, 84, 'Dustin Jensen', '668-523-6260', 'Treatment', '2025-10-27'),
(25, 85, 'Dawn Mueller', '690.603.7576x87344', 'Accident', '2024-12-22'),
(26, 86, 'Glenn Hughes', '+1-795-340-6409x2689', 'Treatment', '2025-11-15'),
(27, 87, 'Sara King', '317.439.0974x42708', 'Surgery', '2024-09-01'),
(28, 88, 'Andrew Williams', '528.905.7632', 'Treatment', '2025-05-22'),
(29, 89, 'Evan Williams', '001-912-619-3828', 'Surgery', '2025-11-05'),
(30, 90, 'James Barton', '+1-662-754-3566x1846', 'Treatment', '2025-10-05'),
(31, 91, 'Janet Wilson', '243.724.6049x9156', 'Treatment', '2024-09-19'),
(32, 92, 'Mr. John Matthews', '+1-787-987-2560', 'Accident', '2024-08-17'),
(33, 93, 'Stanley Medina', '514-426-6384', 'Treatment', '2025-07-23'),
(34, 94, 'Emily Strong', '5914032244', 'Emergency', '2025-08-09'),
(35, 95, 'Edward Duncan', '+1-683-292-3149x7768', 'Surgery', '2026-02-08'),
(36, 96, 'Terry Irwin', '236.204.2504x96930', 'Treatment', '2025-06-11'),
(37, 97, 'Debbie Johnson', '(399)602-8164', 'Treatment', '2024-10-16'),
(38, 98, 'Chelsey Anderson', '+1-308-345-0406x366', 'Treatment', '2025-02-19'),
(39, 99, 'Sarah Booth', '893.226.2158', 'Treatment', '2026-05-31'),
(40, 100, 'Nathan Garcia', '753-393-7872x97855', 'Emergency', '2024-10-20'),
(41, 106, 'Taha', '000000000000', 'no', '2026-07-08');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `user_id` int(11) NOT NULL,
  `admin_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `role` varchar(10) NOT NULL CHECK (`role` in ('donor','finder')),
  `profile_picture` blob DEFAULT NULL,
  `registration_date` date DEFAULT NULL,
  `last_login` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`user_id`, `admin_id`, `name`, `email`, `password`, `phone`, `gender`, `date_of_birth`, `address`, `role`, `profile_picture`, `registration_date`, `last_login`) VALUES
(1, 3, 'Lisa Nelson', 'user1@gmail.com', 'password1234', '203-273-2841', 'Female', '1990-11-15', '904 Moses Crescent Higginsborough, TX 42353', 'donor', 0x70726f66696c65312e6a7067, '2025-01-06', '2026-06-08 18:17:51'),
(2, 2, 'Thomas Rogers', 'user2@gmail.com', 'password1234', '+1-845-627-4526x7706', 'Male', '2007-03-12', '4732 James Summit West Patricia, MT 96312', 'donor', 0x70726f66696c65322e6a7067, '2025-04-03', NULL),
(3, 1, 'Zachary Johnson', 'user3@gmail.com', 'password1234', '001-476-711-4537x482', 'Female', '1983-05-01', '429 John Underpass Suite 540 Port Joshua, KS 37937', 'donor', 0x70726f66696c65332e6a7067, '2026-06-07', NULL),
(4, 5, 'Anne Shannon', 'user4@gmail.com', 'password1234', '+1-353-914-5294x2322', 'Male', '1998-01-16', '924 Mercer Ville Apt. 633 Benjaminborough, NJ 29313', 'donor', 0x70726f66696c65342e6a7067, '2026-02-13', NULL),
(5, 4, 'Joshua Dickson', 'user5@gmail.com', 'password1234', '323-872-5391', 'Female', '1989-08-15', '5657 Mccullough Villages Smithbury, KY 25683', 'donor', 0x70726f66696c65352e6a7067, '2024-11-02', NULL),
(6, 4, 'Julia Frazier', 'user6@gmail.com', 'password1234', '+1-261-961-2636x6863', 'Male', '1981-09-18', 'PSC 2820, Box 8178 APO AP 85848', 'donor', 0x70726f66696c65362e6a7067, '2026-04-01', NULL),
(7, 1, 'David Park', 'user7@gmail.com', 'password1234', '287.927.8508x6253', 'Male', '1991-03-29', '4719 Knight Keys Apt. 204 Jenniferstad, NV 82950', 'donor', 0x70726f66696c65372e6a7067, '2024-11-27', NULL),
(8, 1, 'Jose Bennett', 'user8@gmail.com', 'password1234', '301-541-4774x7840', 'Male', '1986-12-09', '123 Carlos Creek Suite 900 Janebury, GU 30433', 'donor', 0x70726f66696c65382e6a7067, '2025-04-24', NULL),
(9, 5, 'Kyle Gonzalez', 'user9@gmail.com', 'password1234', '+1-973-732-3662x721', 'Male', '1979-06-03', '1468 Davenport Expressway Suite 219 West James, IL 09017', 'donor', 0x70726f66696c65392e6a7067, '2024-09-16', NULL),
(10, 2, 'Andrew Williamson', 'user10@gmail.com', 'password1234', '(341)296-7860x841', 'Female', '1965-07-28', '004 Jason Mills Suite 812 Lopezburgh, NC 09777', 'donor', 0x70726f66696c6531302e6a7067, '2025-05-19', NULL),
(11, 3, 'Jeffrey Smith', 'user11@gmail.com', 'password1234', '(394)456-6978', 'Female', '1980-11-20', '236 Quinn Summit East Jameschester, IA 22694', 'donor', 0x70726f66696c6531312e6a7067, '2025-04-14', NULL),
(13, 2, 'Mary Hammond', 'user13@gmail.com', 'password1234', '6589312055', 'Male', '1988-09-02', '8941 Rachael Bridge Lake Kimberly, ID 46195', 'donor', 0x70726f66696c6531332e6a7067, '2026-04-20', NULL),
(14, 4, 'Christopher Castro', 'user14@gmail.com', 'password1234', '315.606.5607x02943', 'Male', '1977-02-24', '3330 Yoder Rest Julieview, AS 72153', 'donor', 0x70726f66696c6531342e6a7067, '2026-01-20', NULL),
(15, 5, 'John Wong', 'user15@gmail.com', 'password1234', '421-232-4914x502', 'Male', '1991-07-30', '16210 Anderson Orchard Apt. 563 New Larry, PA 50470', 'donor', 0x70726f66696c6531352e6a7067, '2025-01-24', NULL),
(16, 3, 'Brandi Anderson', 'user16@gmail.com', 'password1234', '982-531-6323x6578', 'Male', '1979-07-14', '82552 Wright Avenue Apt. 717 South Brianfurt, LA 26608', 'donor', 0x70726f66696c6531362e6a7067, '2025-09-01', NULL),
(17, 4, 'Jenny Potts', 'user17@gmail.com', 'password1234', '001-795-423-0345', 'Male', '1986-07-18', '3353 Patel Light Nataliefort, MP 31828', 'donor', 0x70726f66696c6531372e6a7067, '2025-10-27', NULL),
(18, 1, 'Stephanie Johns', 'user18@gmail.com', 'password1234', '217.391.8296x3949', 'Female', '1972-02-03', 'USS Graham FPO AE 12159', 'donor', 0x70726f66696c6531382e6a7067, '2025-05-08', NULL),
(19, 3, 'Tonya Williams', 'user19@gmail.com', 'password1234', '5347065496', 'Male', '1967-09-16', '12397 Myers Road Suite 385 Port Gina, MA 46200', 'donor', 0x70726f66696c6531392e6a7067, '2026-04-09', NULL),
(20, 5, 'Jane Richardson PhD', 'user20@gmail.com', 'password1234', '001-666-955-9347', 'Male', '1984-05-10', '7239 Michael Springs Rodrigueztown, PW 41739', 'donor', 0x70726f66696c6532302e6a7067, '2026-05-10', NULL),
(21, 4, 'Christopher Thornton', 'user21@gmail.com', 'password1234', '+1-839-532-4608x726', 'Female', '1988-02-29', '34821 Johnson Hollow Adrienneburgh, SD 19815', 'donor', 0x70726f66696c6532312e6a7067, '2025-03-18', NULL),
(22, 1, 'Tina Peterson', 'user22@gmail.com', 'password1234', '2664061918', 'Male', '1996-08-07', '9464 Douglas Pine Suite 178 East Janet, AZ 50388', 'donor', 0x70726f66696c6532322e6a7067, '2024-12-07', NULL),
(23, 4, 'Amy Walsh', 'user23@gmail.com', 'password1234', '442-228-2722', 'Male', '1977-01-26', 'USNS Johnson FPO AP 42033', 'donor', 0x70726f66696c6532332e6a7067, '2026-05-30', NULL),
(24, 5, 'Dr. Ryan Smith MD', 'user24@gmail.com', 'password1234', '668.747.6386x8525', 'Female', '1970-08-27', '42612 Ray Port Suite 225 East Alexborough, VT 97333', 'donor', 0x70726f66696c6532342e6a7067, '2024-08-27', NULL),
(25, 5, 'Candice Perkins', 'user25@gmail.com', 'password1234', '269.226.5358x306', 'Male', '1976-11-06', '58504 Rodriguez Track Courtneyview, MH 75668', 'donor', 0x70726f66696c6532352e6a7067, '2025-03-05', NULL),
(26, 5, 'Devin Martin', 'user26@gmail.com', 'password1234', '001-482-526-2389x396', 'Female', '1977-05-03', '64287 Kari Meadows Apt. 356 Port Branditon, AZ 47713', 'donor', 0x70726f66696c6532362e6a7067, '2025-11-08', NULL),
(27, 1, 'Craig Green', 'user27@gmail.com', 'password1234', '001-551-518-3910x895', 'Male', '1996-11-24', '8790 Michael Island Hodgestad, VT 35026', 'donor', 0x70726f66696c6532372e6a7067, '2025-09-02', NULL),
(28, 5, 'Rachel Rhodes', 'user28@gmail.com', 'password1234', '(255)496-7681', 'Female', '1975-06-12', '935 Sanchez Underpass Lake Jeffrey, TX 92465', 'donor', 0x70726f66696c6532382e6a7067, '2026-02-24', NULL),
(29, 2, 'Janet Smith', 'user29@gmail.com', 'password1234', '+1-532-282-4002', 'Male', '1985-01-07', '83594 Gabriel Island South Susan, GU 23580', 'donor', 0x70726f66696c6532392e6a7067, '2025-08-22', NULL),
(30, 5, 'Steven Montoya', 'user30@gmail.com', 'password1234', '976-427-1654', 'Male', '1982-10-09', '942 Alyssa Valley Suite 864 East Brittany, WA 91785', 'donor', 0x70726f66696c6533302e6a7067, '2025-10-09', NULL),
(31, 2, 'Edward Smith', 'user31@gmail.com', 'password1234', '940.464.4543x410', 'Male', '2007-05-09', '2355 Amanda Plains Apt. 986 Howardtown, PW 15893', 'donor', 0x70726f66696c6533312e6a7067, '2026-04-02', NULL),
(32, 5, 'Dawn Morris', 'user32@gmail.com', 'password1234', '222.783.5491', 'Female', '1994-03-14', '61191 Charles Prairie Smithburgh, WA 68389', 'donor', 0x70726f66696c6533322e6a7067, '2024-10-29', NULL),
(33, 5, 'Daniel Sexton', 'user33@gmail.com', 'password1234', '001-781-767-4328x784', 'Male', '2003-11-04', '683 Michael Dam Port Ronaldhaven, SC 30463', 'donor', 0x70726f66696c6533332e6a7067, '2024-07-31', NULL),
(34, 5, 'Richard Frost', 'user34@gmail.com', 'password1234', '928.800.2668x177', 'Male', '1988-11-23', '489 Jared Greens South Jeffrey, MP 10151', 'donor', 0x70726f66696c6533342e6a7067, '2025-11-14', NULL),
(35, 3, 'Kenneth Taylor', 'user35@gmail.com', 'password1234', '631.880.6701', 'Male', '2002-12-11', '595 Daniel Dam North Louisview, KY 47330', 'donor', 0x70726f66696c6533352e6a7067, '2026-06-03', NULL),
(36, 4, 'Michael Jones', 'user36@gmail.com', 'password1234', '+1-603-602-7261', 'Male', '1979-12-11', '0965 Scott Summit East Danaton, PW 40107', 'donor', 0x70726f66696c6533362e6a7067, '2026-01-12', NULL),
(37, 5, 'Matthew Ball', 'user37@gmail.com', 'password1234', '+1-709-522-5184x4942', 'Male', '1969-12-09', '97887 Wiley Square Morganmouth, DE 18305', 'donor', 0x70726f66696c6533372e6a7067, '2025-02-22', NULL),
(38, 2, 'Thomas Salazar', 'user38@gmail.com', 'password1234', '569.448.4682', 'Female', '1993-03-10', '602 Kimberly Mountains Apt. 102 Port Bridgetberg, VA 40312', 'donor', 0x70726f66696c6533382e6a7067, '2026-01-26', NULL),
(39, 4, 'Laura Wilson', 'user39@gmail.com', 'password1234', '365.760.6925x9529', 'Male', '1993-08-21', '8527 Sarah Brooks West Gilbert, IA 54421', 'donor', 0x70726f66696c6533392e6a7067, '2024-06-19', NULL),
(40, 3, 'Raven Ross', 'user40@gmail.com', 'password1234', '001-808-519-0714x692', 'Female', '1977-07-20', '8176 Cook Road Suite 977 New Ginafurt, TX 97153', 'donor', 0x70726f66696c6534302e6a7067, '2025-02-25', NULL),
(41, 4, 'Rodney Oliver', 'user41@gmail.com', 'password1234', '+1-513-625-3216x8942', 'Female', '2004-11-30', '8681 Melanie Greens Reidmouth, AK 91296', 'donor', 0x70726f66696c6534312e6a7067, '2026-01-09', NULL),
(42, 3, 'Peggy White', 'user42@gmail.com', 'password1234', '767.609.7903x1357', 'Female', '1997-04-29', '5800 Terrell Mission Myersfort, KS 07303', 'donor', 0x70726f66696c6534322e6a7067, '2025-03-13', NULL),
(43, 2, 'Lori Owens', 'user43@gmail.com', 'password1234', '+1-519-472-9970x2914', 'Male', '1987-02-08', '557 Aguilar Cove Suite 947 Robinborough, NM 77613', 'donor', 0x70726f66696c6534332e6a7067, '2024-10-11', NULL),
(44, 4, 'James Grimes', 'user44@gmail.com', 'password1234', '957.247.0958x92620', 'Female', '1997-06-15', 'Unit 8929 Box 9100 DPO AE 31410', 'donor', 0x70726f66696c6534342e6a7067, '2025-04-15', NULL),
(45, 1, 'April Bass', 'user45@gmail.com', 'password1234', '(346)615-1424x2936', 'Male', '1993-12-03', '71648 Rich Meadows Suite 535 West Ryanfurt, OR 57479', 'donor', 0x70726f66696c6534352e6a7067, '2024-08-17', NULL),
(46, 4, 'Nathan Preston', 'user46@gmail.com', 'password1234', '001-518-577-2381x841', 'Female', '1977-06-09', '56001 Amber Field Suite 396 Jacobsonmouth, OR 30834', 'donor', 0x70726f66696c6534362e6a7067, '2025-04-13', NULL),
(47, 5, 'Juan White', 'user47@gmail.com', 'password1234', '495-875-7535', 'Male', '1988-11-08', '2072 Robin Ports East Sarahstad, IA 34854', 'donor', 0x70726f66696c6534372e6a7067, '2025-07-23', NULL),
(48, 3, 'Rebecca Arnold', 'user48@gmail.com', 'password1234', '(773)412-8837x269', 'Male', '1988-08-25', '5153 Davis Fort Suite 521 Lake Jennifer, NV 71498', 'donor', 0x70726f66696c6534382e6a7067, '2025-03-15', NULL),
(49, 2, 'Eugene Mcgee', 'user49@gmail.com', 'password1234', '001-409-568-5917x198', 'Female', '1994-06-25', '975 Little Coves Suite 585 New Tiffany, IA 42951', 'donor', 0x70726f66696c6534392e6a7067, '2025-03-10', NULL),
(50, 1, 'Jamie Poole', 'user50@gmail.com', 'password1234', '329-911-0732', 'Male', '2001-04-20', 'Unit 1475 Box 6049 DPO AP 91116', 'donor', 0x70726f66696c6535302e6a7067, '2025-02-09', NULL),
(51, 2, 'Kevin Browning', 'user51@gmail.com', 'password1234', '(958)540-2827x4308', 'Female', '1994-05-18', '57965 Holly Union Apt. 789 Johnsonmouth, CA 56694', 'donor', 0x70726f66696c6535312e6a7067, '2024-06-22', NULL),
(52, 5, 'Debra Gomez', 'user52@gmail.com', 'password1234', '628-913-7293x713', 'Male', '1993-09-20', '071 Eddie Club Garyburgh, MP 28199', 'donor', 0x70726f66696c6535322e6a7067, '2024-07-09', NULL),
(53, 2, 'Nicole Wilson', 'user53@gmail.com', 'password1234', '735.526.9729x5369', 'Male', '1972-06-26', '09634 Tammy Wells Port Hannahport, MA 44278', 'donor', 0x70726f66696c6535332e6a7067, '2026-04-08', NULL),
(54, 5, 'John Rodriguez', 'user54@gmail.com', 'password1234', '001-368-207-8831x643', 'Female', '1991-02-27', '044 Jimmy Center Apt. 427 New Laura, OK 19804', 'donor', 0x70726f66696c6535342e6a7067, '2025-12-02', NULL),
(55, 1, 'Barbara Smith', 'user55@gmail.com', 'password1234', '001-467-466-9796x872', 'Female', '1985-01-19', 'Unit 3586 Box 8957 DPO AE 65151', 'donor', 0x70726f66696c6535352e6a7067, '2025-10-04', NULL),
(56, 4, 'Jessica Reese', 'user56@gmail.com', 'password1234', '208.418.9965', 'Male', '1989-12-22', '2691 Amy Neck Suite 097 East Barbara, IL 68552', 'donor', 0x70726f66696c6535362e6a7067, '2024-11-20', NULL),
(57, 2, 'Kevin Williams', 'user57@gmail.com', 'password1234', '001-526-361-5666x640', 'Female', '2007-12-12', '9947 Perry Ville Suite 385 Romanland, WY 39460', 'donor', 0x70726f66696c6535372e6a7067, '2026-04-30', NULL),
(58, 4, 'Cindy Anderson', 'user58@gmail.com', 'password1234', '923-640-1421x0998', 'Male', '1989-11-21', '3765 Joseph Via Port Misty, DE 34316', 'donor', 0x70726f66696c6535382e6a7067, '2025-11-11', NULL),
(59, 4, 'Eileen Johnson', 'user59@gmail.com', 'password1234', '+1-489-775-1059', 'Male', '1982-05-15', '217 Williams Grove Apt. 380 Gordonchester, TN 93125', 'donor', 0x70726f66696c6535392e6a7067, '2024-10-02', NULL),
(60, 4, 'Randall Anderson', 'user60@gmail.com', 'password1234', '864-420-9675', 'Male', '1979-03-19', '73164 Stephanie Shoals Suite 123 Jenniferside, MA 35202', 'donor', 0x70726f66696c6536302e6a7067, '2024-07-22', NULL),
(61, 4, 'Tracey Warren', 'user61@gmail.com', 'password1234', '+1-847-506-7549', 'Female', '1968-04-13', '022 Christina Shores Suite 659 Port Jessicaburgh, MS 43266', 'finder', 0x70726f66696c6536312e6a7067, '2025-04-02', NULL),
(62, 1, 'Brian Wilson', 'user62@gmail.com', 'password1234', '001-977-765-8116x356', 'Male', '1970-06-15', '838 Mark Crossroad Joneston, IL 30934', 'finder', 0x70726f66696c6536322e6a7067, '2025-05-04', NULL),
(63, 3, 'Debbie Patton', 'user63@gmail.com', 'password1234', '644-733-7889', 'Female', '1990-01-26', '420 Smith Stream Apt. 354 New Gregoryshire, PA 36222', 'finder', 0x70726f66696c6536332e6a7067, '2025-09-06', NULL),
(64, 5, 'Michelle Tucker', 'user64@gmail.com', 'password1234', '645.362.2748x2094', 'Female', '1976-04-27', '7856 Thomas Mountains East Lori, MS 87217', 'finder', 0x70726f66696c6536342e6a7067, '2026-03-04', NULL),
(65, 4, 'Michelle Jimenez', 'user65@gmail.com', 'password1234', '+1-632-238-3161x252', 'Male', '1979-06-19', '419 Maurice Locks Apt. 189 Lake Taylorville, NY 07858', 'finder', 0x70726f66696c6536352e6a7067, '2024-09-02', NULL),
(66, 2, 'Robert Leonard', 'user66@gmail.com', 'password1234', '932.899.5156', 'Female', '1982-01-21', 'PSC 0371, Box 4085 APO AP 98730', 'finder', 0x70726f66696c6536362e6a7067, '2024-06-22', NULL),
(67, 2, 'Sean Wilson', 'user67@gmail.com', 'password1234', '001-931-524-0130x655', 'Male', '1989-05-16', '87367 Jennifer Junction Suite 727 West Tami, NV 99468', 'finder', 0x70726f66696c6536372e6a7067, '2025-07-29', NULL),
(68, 2, 'Danielle Velasquez', 'user68@gmail.com', 'password1234', '+1-711-511-4832x6424', 'Male', '1985-06-06', '448 Wilson Bypass Maldonadoside, KS 40300', 'finder', 0x70726f66696c6536382e6a7067, '2025-07-13', NULL),
(69, 1, 'Emma King', 'user69@gmail.com', 'password1234', '+1-346-224-4610', 'Female', '1997-02-06', '89516 Ramirez Summit North Charlesfort, OH 91014', 'finder', 0x70726f66696c6536392e6a7067, '2025-08-16', NULL),
(70, 4, 'Elizabeth Barnes', 'user70@gmail.com', 'password1234', '(968)268-1399x5266', 'Male', '1965-10-20', '2699 Henry Well Port Michaelhaven, OH 96539', 'finder', 0x70726f66696c6537302e6a7067, '2025-04-17', NULL),
(71, 5, 'John Johnson', 'user71@gmail.com', 'password1234', '955-697-1542x63096', 'Female', '1970-03-07', '8116 Henry Circle Apt. 818 East Thomasmouth, MI 61003', 'finder', 0x70726f66696c6537312e6a7067, '2025-08-16', NULL),
(72, 3, 'Thomas Kaiser', 'user72@gmail.com', 'password1234', '+1-440-762-4739x6844', 'Male', '1990-02-09', '6560 Claire Throughway Bonillaland, HI 67868', 'finder', 0x70726f66696c6537322e6a7067, '2026-04-22', NULL),
(73, 2, 'Kayla Cohen', 'user73@gmail.com', 'password1234', '2518523289', 'Female', '1984-12-25', '630 Jennifer Keys South Henry, SC 25323', 'finder', 0x70726f66696c6537332e6a7067, '2026-04-04', NULL),
(74, 3, 'Samuel Kent', 'user74@gmail.com', 'password1234', '(843)478-7012x907', 'Female', '1993-01-05', '64174 Ian Groves Apt. 988 Lake Lindsey, NJ 84531', 'finder', 0x70726f66696c6537342e6a7067, '2024-06-13', NULL),
(75, 4, 'Lori Johnson', 'user75@gmail.com', 'password1234', '591.762.4982x1193', 'Male', '1974-10-20', '7489 Jessica Underpass Apt. 232 Lamton, MS 01055', 'finder', 0x70726f66696c6537352e6a7067, '2025-02-04', NULL),
(76, 1, 'Adam Munoz Jr.', 'user76@gmail.com', 'password1234', '+1-624-562-6954x4902', 'Female', '2000-02-07', '62297 Thomas Village Suite 996 New Susan, ME 80730', 'finder', 0x70726f66696c6537362e6a7067, '2024-06-21', NULL),
(77, 5, 'Eddie Garner', 'user77@gmail.com', 'password1234', '593-507-3581x794', 'Male', '1994-11-22', 'Unit 7164 Box 4626 DPO AE 97147', 'finder', 0x70726f66696c6537372e6a7067, '2025-01-20', NULL),
(78, 3, 'Todd Hart', 'user78@gmail.com', 'password1234', '+1-846-247-4499x2162', 'Female', '1997-04-17', '6347 Young Path Suite 583 South Adam, VT 56809', 'finder', 0x70726f66696c6537382e6a7067, '2025-02-22', NULL),
(79, 3, 'Nicole Hoover', 'user79@gmail.com', 'password1234', '+1-282-768-1062x823', 'Female', '2004-06-07', '63118 Karen Lodge Suite 228 Nelsonberg, MO 74312', 'finder', 0x70726f66696c6537392e6a7067, '2024-07-16', NULL),
(80, 4, 'Lisa Harrison', 'user80@gmail.com', 'password1234', '386-257-8402x76803', 'Female', '1975-07-22', '468 Hebert Mountains Morganstad, CO 67845', 'finder', 0x70726f66696c6538302e6a7067, '2024-09-13', NULL),
(81, 3, 'Rachel Avila', 'user81@gmail.com', 'password1234', '802.638.5887x88337', 'Male', '2005-08-21', '899 Melanie Ferry Suite 862 Kimberlyborough, ID 89282', 'finder', 0x70726f66696c6538312e6a7067, '2024-07-04', NULL),
(82, 3, 'William Brown', 'user82@gmail.com', 'password1234', '+1-753-429-5641x577', 'Female', '1983-12-15', '672 Blanchard Shoals Summersstad, ND 84816', 'finder', 0x70726f66696c6538322e6a7067, '2026-03-08', NULL),
(83, 2, 'Amanda Schmitt', 'user83@gmail.com', 'password1234', '219.618.9852x2694', 'Male', '1984-04-29', '99191 Brennan Trail East Debra, OK 14675', 'finder', 0x70726f66696c6538332e6a7067, '2024-06-11', NULL),
(84, 5, 'Dr. Cynthia Johnson', 'user84@gmail.com', 'password1234', '2749230798', 'Female', '2001-04-29', '4830 Amber Parkway Brianville, HI 50678', 'finder', 0x70726f66696c6538342e6a7067, '2025-04-07', NULL),
(85, 1, 'Matthew Atkins', 'user85@gmail.com', 'password1234', '001-745-848-4806x602', 'Male', '2006-09-11', '555 Erickson Flat Suite 461 Port Danielburgh, IA 78543', 'finder', 0x70726f66696c6538352e6a7067, '2026-02-14', NULL),
(86, 4, 'Rodney Barajas', 'user86@gmail.com', 'password1234', '283.969.6553x4017', 'Female', '1993-12-15', '389 Jeffrey Shoals Apt. 363 South Courtney, MN 00964', 'finder', 0x70726f66696c6538362e6a7067, '2025-10-20', NULL),
(87, 2, 'Wesley Jarvis', 'user87@gmail.com', 'password1234', '+1-807-691-2770x519', 'Female', '1985-12-06', '940 Allen Courts East Melinda, HI 72739', 'finder', 0x70726f66696c6538372e6a7067, '2024-07-01', NULL),
(88, 2, 'Robert Johnson', 'user88@gmail.com', 'password1234', '001-712-377-1205x054', 'Male', '1970-08-07', '48195 Simon Glens Apt. 047 Tammiefurt, OR 55084', 'finder', 0x70726f66696c6538382e6a7067, '2026-05-10', NULL),
(89, 1, 'Mark Hunt', 'user89@gmail.com', 'password1234', '+1-865-636-3815x949', 'Male', '1981-10-16', '4600 Gary Mountains Suite 861 Danielleshire, WI 61560', 'finder', 0x70726f66696c6538392e6a7067, '2025-11-05', NULL),
(90, 3, 'Justin Nash', 'user90@gmail.com', 'password1234', '311.647.2179', 'Female', '1967-04-29', 'Unit 9142 Box 3378 DPO AP 28026', 'finder', 0x70726f66696c6539302e6a7067, '2026-05-31', NULL),
(91, 1, 'William Simpson', 'user91@gmail.com', 'password1234', '953.379.9622', 'Female', '1984-02-24', '33827 Justin Cliff Suite 499 Lake Jacob, DC 76609', 'finder', 0x70726f66696c6539312e6a7067, '2024-11-16', NULL),
(92, 4, 'Beth Campos', 'user92@gmail.com', 'password1234', '001-819-463-6478x281', 'Female', '2000-11-06', '939 Ashley Isle North Erikaview, MN 73312', 'finder', 0x70726f66696c6539322e6a7067, '2025-06-28', NULL),
(93, 1, 'Luke Jordan', 'user93@gmail.com', 'password1234', '+1-866-381-0569', 'Male', '1986-06-22', '9690 Erickson Highway Suite 047 North Nicole, VT 17957', 'finder', 0x70726f66696c6539332e6a7067, '2025-02-02', NULL),
(94, 3, 'Hannah Lewis', 'user94@gmail.com', 'password1234', '(993)281-6583x349', 'Female', '1981-06-25', '612 Lori Loop Suite 339 New Sharon, UT 22736', 'finder', 0x70726f66696c6539342e6a7067, '2024-07-20', NULL),
(95, 1, 'Cassandra Elliott', 'user95@gmail.com', 'password1234', '(619)856-5308', 'Male', '1997-08-03', '02273 Karen Port South Rodney, CO 69312', 'finder', 0x70726f66696c6539352e6a7067, '2024-07-02', NULL),
(96, 4, 'Heather Baird', 'user96@gmail.com', 'password1234', '+1-754-949-8887', 'Male', '1980-04-10', '03554 James Gardens Luisburgh, NH 74974', 'finder', 0x70726f66696c6539362e6a7067, '2025-05-26', NULL),
(97, 2, 'Julie Fernandez', 'user97@gmail.com', 'password1234', '410-380-8670x049', 'Male', '2001-03-13', 'PSC 1553, Box 3351 APO AP 16515', 'finder', 0x70726f66696c6539372e6a7067, '2025-03-20', NULL),
(98, 3, 'Bryce Hill', 'user98@gmail.com', 'password1234', '(863)852-4845', 'Female', '1998-04-30', '5050 Brendan Mission Lisaside, WA 90548', 'finder', 0x70726f66696c6539382e6a7067, '2025-05-09', NULL),
(99, 2, 'Stanley Keller', 'user99@gmail.com', 'password1234', '378-327-8159x5798', 'Male', '1985-02-15', '7046 Jeanne Mount Sanchezport, NH 98614', 'finder', 0x70726f66696c6539392e6a7067, '2024-08-23', NULL),
(100, 3, 'Keith Velasquez', 'user100@gmail.com', 'password1234', '382-205-7126x1649', 'Male', '1975-04-11', '95987 Callahan Walk Suite 203 East Jason, GU 57971', 'finder', 0x70726f66696c653130302e6a7067, '2025-04-15', NULL),
(101, 1, 'Taha Azeem', 'tahaazeem@gmail.com', '12345678', '03070972393', NULL, NULL, NULL, 'finder', NULL, '2026-06-08', '2026-06-14 10:20:49'),
(102, 1, 'ABDULLAH', 'hambalabdullah371@gmail.com', '12345678', '0300778823', 'M', '2026-06-03', 'bureewalaa ', 'donor', NULL, '2026-06-16', '2026-06-16 17:23:04'),
(103, 1, 'Umair Nazir', 'umairnazir149@gmail.com', '$2y$10$0.8GxnLbZB4kAkQ2DeWbLeIzNvU/6k/OEacnMFo9weR4dkTI3mcZ6', '03457764597', 'M', '2005-12-12', 'house no 162 street 3 farid town', 'donor', NULL, '2026-06-17', NULL);
INSERT INTO `user` (`user_id`, `admin_id`, `name`, `email`, `password`, `phone`, `gender`, `date_of_birth`, `address`, `role`, `profile_picture`, `registration_date`, `last_login`) VALUES
(104, 1, 'Test 1', 'test1@gmail.com', '$2y$10$jRqIfmewGPlAGddMy7P93eKcHl9RXE22u44QmCswkuyzt2gJBJJum', '0000-0000-0000', 'M', '2026-06-19', 'Sahiwal', 'donor', 0x89504e470d0a1a0a0000000d494844520000010b0000011d08060000001bda42d4000000017352474200aece1ce90000000467414d410000b18f0bfc6105000000097048597300000ec300000ec301c76fa8640000ffa549444154785ebcfd69b06d4b721e867d59b5d63ec31ddf7d43bfd773a3bb414c12491102010eb045c8b668c943d8215bb614e1a014e11f0adb21c921864485458a4189a282a62586a620454da62859020753a4400204451133d0240082007aee7edd6f1eef7d7738e7ecbdaad23fbeccaa5cb5f7bef735d074de58f7ec55abc6acccacacacac2af9f4b77e87a2c240a1aa1011d4cac0679e7906b7ef3c859c3300e0e2e2026fbcf1061e3c78886559905202aa22e78c8a0a118128506b454a09158a0481aa4285a588f08797a5aa563ec3c5de3d7e8c5b0548163dfe160590989708db01a4fecdca1debd1cb5ebfb7b8431dbdeebf16886963b9c760ac9fd7a5bf33ce217c1d068fb06ea3a8e3cdcac809b55688230e690f4ffcce7459f89de5578812ef5e9f94b2d193771cffa8b03dad1ed6362fb6a287a92aaa57bf28e9cebec7b4ab7a5a053a5efcdb1a515ede71fc8d7d251d57cae68808603cf3241ad1f67dc8b75a7b64c82384afc0c21d46fa88a046cbd7af5fc7d3cf3e836bd7ae01a898a60deedfbb8f37de781d97db2ba8164c6966a224a87541ad404a09f2c94f7d9b8ab2c34a595ae667676778eeb9e7707a7a8a3c4f5896056fbdf516de7aeb2d2ccb629dbc6646a48ec0d83851abac21e158e73e4e58c084034001e1f938888ef12b80c47a5af99e26c64b898c818139fd6f44fe58e63190c04c312cd621861d8263f1d6691c5f00b06e57fc4ea21c3f06465301aaba6c3d904f87437d97600c8fc2920661011b2c1c1dcec43eb8785efedbfb32e2acd68a6a6152bd5f3aee463c8a48104a1ebac69b4314163ec8ad61cd841582ece557058c865268476ccf08878445e3210045873a1c111631cd086a749e526af40f58fba68c679e790677eedc46ce33b2249452f0eaebafe1debd7b7bc2b3b5e7d39ffa766d19996671fdfc1a5e78e1056c4e29612e2eaef0faebafe3febdf7ac2a9d212865bdc36db4099d2e22618450d45aa12664d291ce53f591639f0860f9c651c7c109d21bd761bfd31887d494fcbb757aef6cab8b7d2fce1cc9475abe8b8dac3ddffd3a137a1cffab6a4353e89c113a1e5d05f4f4402c6aece4118e7d6fc2ddf00108524a281ab481907ec47dcb37e020f6fb717c1c07cfbf409107cda6c7f13eeffde1e9182e704115e377a163e1035eaad3836b3e16ef49e04c29863531061ff3ef78b47a58fd54439b920292f93ba4675b7aff3f0e1c075dc3f282c9e7e7d7afe1d9679fc5ed9bb7504a8188e0cd37dfc45b6fbdc5b4b92b032a407efaceb37f002671aa2a9e7aea29bcf0fc0b98e71910e0debd7b78f1c5afe1e2e12326148100a8ad33fadfd6a1228026884f6b20ab960984e95bda75abbdc3c7df2d2ced87a1c5a58a387c190380884c9f2659782fd3bfb70f7b758b9d1761acb7e36884861f1ccc06b0601181d7b0697431bee11b037e56f5ddfb61dff7aac508961bff0f71d89ff1ddfe0ef839d69e08239e3c2c6a12306136c6e942c0eaf818ba59c5df6bcffa07d99def3ecd7d3f205eae4fad7a36ab1f62fdeef152a87f6f13951609f4a74e8f42617ea0e356e03848429e4892ec379fabed160f1e3c0014b87efd3ad4a6292925dcbf7f1f0a9b3d585df39da79ffd03d518e5ce9d3b78eeb9e730cd132409de7efb1d7cfdeb2fa1ec16e49c0f760a121be38c079098c4d46271cd43d50a65b29c0ca136720bd883de900812f8518582c611dce28850521ba2d77910f36af1c4ab2102388b597c326feeace24c2a123ac7f30e92db7028d6cb0232adb7a70b95f8585eed75ccbfbf0632eff56fed80a9072cd309cec435d046b1fdac01a6651b1360c44b62263e72134e4c9c52668542130e3efe79e8abf703624cd2999a1a01698aef685a1e35a26a78ea697ab9ac43efd308edcd7eb4ea079a7e1c881ac5b7b6af07c746abaed990508c7e602a87d52f312f91d40787563141812259f2c8730ea4b73e8551e73bfbcd9f6190ac150f2f1e61bbdbe1c6cd9b584ac1f9b5eb98371b3cbc7f1fb514d64904a99402358de2031ff800e6798688e08d37dec0cb2fbf0c519bf704a9e7958ceaac3305bf771b804f6d5a3cfbc98af7708763e10eb10e87c28f41acdfb1f011f911e94f82988ffff6b6ecd54d89cf5f2bc4b4b10fbcac557bace827b524d67dd55fa1ac6a0380db789e04234e9e04b1de7b383bd2c7b12e5e77e6b3eeef559b74ad591c836482f9d70b233e235e7a9cbaea4b9f0e8ff1567d3bf495877bd8b1b2623a5fa078fbedb7f1d24b2f619a26945270e7ce1d7cf0831f5cd94e92aae2c6b5eb78feb9e79152462915afbdf21a5e7be5b56658f1550d240a88639d891581a8d9306cae259dd842ecf7c590314d029005e8a370076908445f2970e4b63434e40933d9432e6395f60d10da2c381cd8e3c0776f9fe7d3da3accf91b480df88bdfc7fc3bc40e773c6a53d3132a12b5ae157172e492a0c6473677a611f5796dac73af57c38f9ab6220a15d30843f54722f5307f46a23d049e564450d4ed077c26c94856579104918412ca970ab36f00d084b228b42da1004e6f15d4503d5fd260af6fef57b7bfadfb655fd8acf125aac10eb1dfffc9e3347cc4df141a239f78f99c16adeb33d2aff7bb8745fe43721a5815802965dcbd7b172fbef8224480dd6e8ba79ebe83e79eff006065a4ebe7d7f0c10f7e900555c59b6fbe89d75f7f1d70a9835e71afcca14e675840e801a976e877fc3b22f650394027da11621e9148c73887ca7218c399c7d8798721d6f749ccc16fa60e3e31de2182e8ed5553139f045e56c34198ae795eb13e316e8ce3107fc77823eec7bfc7609d6ebf4d63d9637dfb4733a0a7444361fc74a00e311fd7a21df6f23e02c7d28c383c06fcbed6921c0ed5d961c4bbc31ae7d2f0d9e2985d4bc3628288e0dd77df6d1ac6b22c78fae9a771fbf66daea23cfffcf3668f00de7aeb4dbcf1da6b100192691195b340009c2f71ded8adbc1ccbacf3a46b0ebde3d79258449085cb392d3c71ba92f3b422926348aed0b5455e532390987694c000b58e5a59af43b02acff2ec38588fccc7a08f5c84d849fed75792342c6bb5f886972c669f50f4e548b3f1b8ef0a0050afa8c822abe946d33482362844409b2ac6fee2aa42afbfa769d30f28543a06fa081885c83e86fac83d3e044febf15cdb4cfe34555881413b4d80f525035515900a49b6a230f669c0af7febdfd91fa8b6fc3ffc8ee99836d637b68779b9c6e6f89361908bf562df24a0c63eb73449aced962e682e7c5fd7cba1d31cb545afcf4a68182d92c681699a70f7ee5dbcf4d24b103334bff081e771edec1ce9f4e40422827bf7eee1d5575f05ac73546d0d39149a9d612ad5687f0e81334384467c96de2bed79f8fc33bec7efa3f03854768cfb7ee049f168ec248c6c702c6d0219ddc1db8a90666cc7215c7afb231c8a7b28ccc311f0ea2026843ccea835c5bcf6f35c47ee7db20e8fa3556cebf85bc268def0a40949a616c7e7ef637a87314fb4369049c6364488b87b5cbcc7c1a1b40d7fa6bd1dc2a7a773bbdea17c3cde08639f3d0e1c2729a5a65138ce450492c36feb8f77de79076fbcf1467bffd0873e84a45271b5bdc0cbaf7c1dc58c2cac9b758e529239d293493af1b95018cbfadc576831af262dfdbb24ce4193cfafbbc4153d4c0840373475a4f5d187af954f8043086ec818e6dae37b03a95070fd1961a473f0320e49767edb672231461d479858af3e8a472332db37e2c85bcd70ce555df3f0faba26875aad2f39828a60a561449c7939ebfa5abfda6f7126b0d197c051b69a8d875a9ce12994e103121fece1c9e31dfb1beb378639f87b1d04bde337be3b138d7944d0c19630daa43a1dd840687155b569e023b03cb78fac993886afca15d380602b40e2b69591eec82715820a41d1d2fabbd820e178f07ea69d3221e7096fbdf516eedebd8b5a2bcecfcf916aad78e9a597707575d5964763c51c46668017f018e48af451b987adb5093c81104688e9de2f783e6a5a4d8443f91d2af71b8143c203a1ed3852ae831eb17738be237ed2817ee8ce5504ffd66c5066781ecb3886f743f58e611e3ea6c391bc7040db19f37f1c7e1c8ed5c1cb785c1e63bdf4c0c83ec679bfc07c5c2bdcafc3582fafb318ef1dd328238870eb83ff8ee1f1ef3a1dc38a92401d5f1af922d8bf5469c35c9605a514a477dfb987070f1e609aa8f67903ddfec0275a851d7a67fb77b792f774152a6bd7559f6bad1a98d320b17b23807d894e2dc7a5fa7e678c3012806b340ee3fbd831d12612814dd86fcf58df3e32c77c234ef8783ad70c1c1a3e576d0e237ab5df2ba6ae6df50a563f1500369717a1413b4b6ad326515fc35f0b9fae018e56fe3ec2a9d2d8d1bc058d8ed6fcb6cfdced4b8c689ae23e13f0899ad9d857ba6278c6770d6bd40cbd5f5da38bf8436cb733b369cebd7f997feb9f806b19ed47a671b5bc82e175b441b896c36fc4297bc971c07626155b1dea9a9f9711db9194a901402421813384d8cf226b1e2c4ac3f976bbc56bafbd865a2b92af7c78a2c8d8df2c5877e87ee71e8263e1bf1e5811e43711c6ce3906ba1af9d6cc30c2989fc7d560f3717006f1b04369476d0343bc31cdf88ec00487600cf7b8c7eae4711cc6ef637e6398b7778c37be23c4dd03134a319f983ee23ca61f0d9a111ac359fc2ef47b5e00a0358ce07b83e193a7458edf389d8bf58de0ef87da485a6aaf0c0bbf5515f7eeddc3ddf7ee413ef2918f6992891d2beb828e15ee40eb791fd1528b7bac81a00d00f479f7f2b2f9c08f1b68a4d5673f3f2ff3fd804f09da281136b68de0df61230b86f44f02af9788fb66eca78b71c8c48fcfd85726726bf3badd6ee1eebb7ebddfe23e97debfab3a02d0e2dffddb2a7bc651e50a99f507d3fbd75eff986ffb3ad095c73fd48787d23770ed6eb04fb5295ff05e25f8ef23f901a0f6638cdbf680acf3f1fe63e9d44c23241fcd7db7f3b097c4ed6bebbe3b34dd77db8ff58b352cd9de98b6b7e3b1ed61bfc3f04be8f866197c1fdb11eb469c00b52e104d38393bed9a9206e9d9d4e26312d9c0bf8d718e76b6832f6d0da38f1b771cc67c233ceedbe3a0b5f1481dbdcddf48fe639d0f31418435de0ed7234254fdc77a47757cfc762c7c7442f2fa3eaedeccc39f7dfcf9fb188ebdf6ee87473894fe7130e2fed8b743e09fbdbf63fa43ed897104b4eff9f75aeb9ec647883875da8bc2633d92c73c1df6f3ec30d67b25fc06a8b53b1b1ecbb3a75bc7b97c748184c1081991e442a3adcfb6778fdd4797d42ceceeabdfadadad02493877d33478d63992d01a1bc39f04873a3682ab79ad63cd4fc3a10bc775bdc7f4ececb163cc821c8247a28b781385ada5734dfdd03a7e9b43873c5daaabdac8501de7166918556be5ca96e4e8b1e8f5b135ac0a64c940f0683d8443cea947c1a370e1e1fde650ede9e11eefb8fafebec06d190137ea1aeac1feb172075c3a105da68955fed6304836fa75fa30ed0c00bd7ccd56748cf1e24a46057d19346859ae45c7893f69b39a16e1380bdf8776ba6070fee9bf1dd71ddfe4cd353fc4c7dbef8282f5347d8a539efdd15ccd227b0c54d73e186347f4c2d7c43732d108feddd7d50fc539044ec46b62de87439d1ae31fabf7e3e0509e118ed5c9f17b68c5a877d4612287d56f2cfb505b3c8ee7a94f58111af3c4809743df11c20fb5d5e1509d3d3c96f17ee0503e23b438c1d03bc2d8dfe3dff70bccff589ac3b879bf6d9020a40e41ec5bbeefe73d964d50ac05c361f0b41c60aadabab8035731bac40e6056ea58b8ffaea8285a0eac6bc7f9561fd9c5fcfbbb879a80d294443536625cd78ed01175f83b0e20ccdf9ba46d238c11b67940861403415082f7f46bedc0611c51441439dbfee71447468213c81e98f5bec58f5bf57d454483200a755979cd7ade09285a5623bef72d473dda29f698a0f6792f40bcc555906484c5e6c6b4d4c4c67e1dbf4701796cc85ad15fc37bafc761207338885a5b021d1cd4381ddf8316e8fd5a5765763fa25ede1a87bdeefc3eae8678fe0eb14e87f686f4fc5c333802ab153d35a1b2cf17317ff201692d794043981d0ea27b6746ecd722a651f3318f9acaaa43c3e811e344a120e6ad3782c7f5744799e90878fc91408f13ede3bf456871fc2095d02e7f3f5467ff1effc634119ae039e07c16bdef5a5828d39faec9acf3f6f7b16e5edf9887c3da7128e0207c73e8f9afcb1a57dd62bf8fed791c44a63a0645c3c99106b1ce63fb3cccdbef30d6498c5e35693b180943de87e049dfbf1138846b87b18d3810277edb0f63fbdd1693c64c44044913a4464fc7909972144a2937c9d447466905303fb5c7e782314eac24c37c64e9d0f3c3aac10879ef377484b1d3233c8e187c841c611ca1b3740629e68c2342eb78c5fa9d1a169f3e021bbe12b5306982956d55b5116dd0743a4ed778f311d24704ffebfe2ceeffc23c6c1a19464d6d02825a67af17cbf2fce33b9d79d0b4bff64de935eaf61511a3a9a0c98ed3ce385027d32ed69a6ad7e446580df2068e67f764541bd83add7a5f5adfc47d5189f54d903dbf15d8510369b513bae3d1e977d41c46e8f5604b5bfb067a6cf921b76d08917e3bdf191f8f6e10abddcec705f23aad204b365f0ffb1823f8fb31060380526859f578ada38f54dedfd52455ccbfff8521e430787afffdb8c68eefc7da1291eb79c6f4e37b0cf7f8de1ef77edbeb248331dff83b3e635dfb37ac38e4503c2ffb107e7c2360fcee71625e910e92ade31f8a37fe1efbc7a1b7892ccfa94d07cf3bae268c6d7b3f70485044f0fd3ade261ce887f86dfc3eb6d7bf8f781ec33ddf63718fc1311c443c8f10fbe1583b3cde316869c3e64500908f7eec93eaa3c95e863eaab546f78349f97d2d283a51d8f7b0fd75ac1ce31af1b475e45594d5ba7a8cbf0f9ed0cb5813c05ed9f6da4689e17d04ffee73c7114fc7e060d922f053a05dbab7ce68760de61f47178fa3364a03a6358451cbe3ab6921ddcf82d139e2afebeeefb556d3165d2b589f9e8e4a553ef6b7f7af873ba252382d5c841a6af5d599402ba514d287a1c3dbef74b6b2c998a869e35d40eb93fa31419a0f0ff165f12cb734b83e8fe91d4429687cca34c673bcf53e1f85710f5fc39a46f6c1e31f4befb0febe4f7f6339c7f3219daec3920e12687c8f612ef91bb2060113e79d9ec7a1fc1c6490bec7dcaa11f28b23dd5efa037fc7b63d0e62fd11f278529843ccdf3b6aac47fc5b87b5f9119f319ee3317ef76f1162df38447c6120a2319eff8df5abc33461fc9b876f3268a95e7e0c83f52585d4fe683ee221c2a1e9c7e3404dc08eb8f26f8770710c627f61685fcccbe150d8af051c27112f87f28dfde0ed3d86cb31bf085e6f7eb7df1ffdd827557d84188c4c0edea10e3d1387fedb9136c2e3c25db3a9e689d83fee772e1e935783239e7efbf5eef0b86fc7462c389e068fbd43f122481bf9c774fede3b7c8c13c3c4ea5c4378ac4f1b715bbbd6445e05ab13ae5d938cda20cbeaab232cc7f065a3b0e7dfebcaf8ee04e4e5398c6daa4b45ceb97940765a3c8cc863c262d430e23d3640d7c48ee5ebf0b8fc356876fbfdbcee3f07a7c2a6150dfddae9eb70fa0e4ffa4e88b430e2fa1b81317d12932e9eb93f11fc8221872838c68a7fa395738214e1e61a45691e9e11bc4e6303de2f7819df08bc9f72569d1ef23f84c74330c689ef9e7773d21a89ec002ee2bb0efb4864b469d4a0b5846a789f44f081248e5622b23afca8876325284618db9cb3b9ffbbf03ba001fc5a604da7c7fbf350f8a1301ca8fbf87e08c6bcbc9ddf0c18fbfbd8b708efb7ec31bdad86c81ed3e32023f0f1f0755ebada15b9aecffa9b83fb57302ee3c4df317e2f73acd301c63cb4c478004131ec71df3558cd23b43ad9f7b60231d4730fec64305f2df1fa27f8fc7d8da77d3f0d165281d57abee3cf71284138f874c2ef877086e4776a0b2202d85d110ecc8302c0895c4b351b8642873b3d54bbbf476f17694695d7108db851214edcdf63af3f07707cfb732c3e8bd9f7971133af241bed473a84e3b8f5532fa7e561785fd37caf3f817e2a5980b46a774f27a11d3ddf6320f6ac693fd285bf3f2e9f918e1e1717a0bdcaf17514bc607f7a23fb778217ae4de91a09621ff6e7dbbdd36bbb3a6f6cc81e61dadf2797b70fbf963411c163dd4638562fc765ecdcf63c3e4be048bd3510c8a1ef2e34567f07a6ae070412063c57b35f8cf93944fcfc7ae0fda4ff46fa7fcc2fe2ca7137e611711ae1581b637d086bbb417f3acec6320fe5ede910e27b3f8c71bdbc98ef584f87fdfaeed707217de20f12ef088e2c97c49e91bf37891a92f62d1ffb9dd32b62f9046659db4b3295ef80604f77a4dd8f855edfc3ef6b6fcb2783d7b97596e5373e3e727560fd19ee42623d4a12e80f10fb85b85bf753154515355c07624a0948c9b4811a464ec6a94b8516fa10f88a83aa9d8266d9b38d250c009d38556b5869d92fbfb5c7093b947df8d21e1f61bb067088684768f559e16eff7d04ff5e01e2a9bdb01d637af653172add0339d2744fb0a6af8097d5c0eb38a3df84e7ed2e0971ef544f330893030b029d573a1cc7e59a9e30a41ff34a5ec94330868b68b82c773fe331fe08ab86f2179175c07aee700851c7e0fdd4e1fdc098477c8ff57952bd0e75d23ec1ec43109b2dceb132c6911d43b939e736f588617ed8511cf9627b225d44bc6a30803a8c75f30d4bfd7dfd3d9613f3151da4f83711c6be88ef63fd4618eb49601fa6c42d0b8fcf83dac4b13811d7cda664d7514418d3c738b18e1164f0fb19f1700ce480a695700471b1e03d493b8c1c713d3c99b75b02c21c50ecf1462500126c14127c0334101bc31dc6ca8ff0b8763cae3d2bdffb03e534e20ec13584c779edfae17cb903f1b01f6e5f2dcc4fe91e3595110409b570541eb3139b5614289c56983f47ce629a41c48bbf6b1b455dc3cb50156852c8d43d411b6e6d3f48efd77dfcc5b06864d5e837622738f9f4c8e158fb0fc18a06423a59dd43a2ede95a1242f81abc9d5d88778fd428f0196f6de3883805681f19fb6b140cb15f3c1ef3a09d036dcf4e4fcbfcf7ebafaaa8b5043b56fc6af4d070d6d3d75ae9a11ab6e2af86884838df28c44e8ac4e17992f8585c9c6fc5b8fe9b71d7442783843c56d798d7a1bf87e0585e87a077e2a1d1e6fd43cc27fe8de0cc7a0cd4dd96076644d01808fb46483778c6f043611e0e8002c31caef8bed64ac77487c2bcec08b572dbb97f1f57c2de2f787d8ee1747c8f10078c11bc0dfb7d6e82b53a4e7a1e62ccedd335a6e9fe32117732ac52c56f633c82f7d1fa9b06ad2f86fb37cf2f426c53fc1ecbf727b974e168ee15e5081113f12f4799be67645d008f89e78e3b8e9cd40ca21fbbd73522218223cebfaf2b8d9571a8c181b99bc388a488ac9837404de090cda28d50e1a8b3c7f9fa3718ea35768c8f6c6875e8042722a828c3ee5fef2b97f40a2d4bdba7d3fb8a4f862029ed48058a45abd938fa082381a8db06c294a1811e60da80db3422b3c73871e45b8f7015aa7d7b00cb0cfd31ecb9a876cee53118358da67d79fbed7dd42013d76eda1e11070d5a7295680b229e68b101c4f0e4695a3bc33e9b7de89a4b1fecc44e49ef78f2b49126f9fb10a34717fcf8cd4f555f1b3a99acd36e84759d2907faab1d3b28a4fde41dd70b27c4f7f83736ca9f08b1b1b1919e36e611bfc527963de633e689030888e0df0e59ef633d0ebd8fe0a3ee186f9cc3478875d33d43eee1fa7b1911bff177fc9ecc81c94f661fdb2b22c84848c2ef7ba3ba5035d79c5153824e1be87c8292672c48a88947c92f76447c4a79cfefc661acebd8ae08c7da7e2cec101c8b1769e450f8088ecbe13ca636f1886d79521bfd7dec3f0fd3c10132c68fb4d5b5959e36e625031f79d8a1dfc7e0109ec63c1d54cd83d30b1e1bd62b44261123b8fdfc7ac0a146c4799d6ae5c86571fcd62d55fa1d88bdd7daf706881a53783dda30142e00aadd914b04501e36dde7fec1cea261148ac074648ad886d8261d54ffc3f9ac71e0ecd9448a263bf1c9f26c04e89de5795a7bbcbd69dd994d75b751abd5c9daa7261cfad9996be2444ee08d16140a570aec6ac5e516383b9931abe2744a90ba8368c1641a650585d3b22cccaf798cba56388eb47b185841b59139991626b6f252aad7b7d739a5042da686b7ec9c4efc9d10cf5001481387683dc418030cd64cd8db35c61ff3ec342361207418df1d5ceb697a48e86787553feec11836d6ebf1d0caf31a78ff20ec207562f30ac4bf8fab5c0c1bbfaf3b65bf93ea813424f0356179bdc6f487c0b393e00a1d61cc1b214e1ace63c050bff8cd096084117f07c1b6faaf82f6e2779c1feb177fa2ad2112a118333b01b826816942c909cbb4c1c394f1fa52f14ecaf8c06ffe3e7cfb3ff48fe1e2fa47f00e6ee29d728a4738c792af61d1190b6828749af132fc196d1e23be30d0d321a885f889f13dcfa619ed9db7f264f0fc627dbf51887579128cf19ef48ea1ef4688f51deb71ac2d87f01f7f473c1c2bd7413ef6f14fa977defe5f5f721b0c64a1a362781a269a12464a57bd4404d54f4136e64c7615762bb735cac3d9284fef7b227cd76b031bb11dfc57b628e33cb8e5e379349f03fb7e60a45fe3c7421bf17b5d8ee3414400357c0ec7d0279fea38e3b5d1a5b7b18adf14ae802ddff93c33d24bc48b28dba64901c9a8c82839e3128a87aad89e9ce353dffd3df89ffeeffe0ff8f4777e0f7ef6a73e8f775e7917af7ff98bf8eccffd182edf7c116778846bbac54676c85a90a440d40c93aa542e9a2668e507991cdbf924705c8d691c8f4e0fb03e1e457f1f89d7fdb1ee3be26feccf153db4eff6daf2303a6e1bec18a15fede80cd813aaf21e0e55451e568c0ee1c5074cc705c1b5daa17f439d45a41dc433e2e5c9b0c6d7086d1a72080e090b3930b7f36f39548f1de07fbba07024565f5ab2034fdbe61ca55311e33b225ab64c6301078505d004068d54146262062f0757d51d413eedf1fa129c085ccdf779e6b1698ae368fdbd6b5496bfdf9f1a848588d87e8a8e07179a76962ef1aedce21eebee4539be3b9151b04b05306594042c9270a109f74b859e6cf0a9eff95efcee7fe29fc4277ee36fc2727a1d973bc18fffe8d7f1ee1b1778f6fc1c78f0165efad5cfe00b3fff63b878f36bb896ae70821d4ed20eb96c31a78aba14eb371bb10f088b086bdc103a0eea0a076c67ef2ba665dc634c1185c5483f6bfcac8591ee4d533ce140f07b6afe1a627f44700fd9b8d813cb3f06bd5eee08d7bf8df60fd57e2ad8889727c3b1f6129ea05930b137d23bd4076f6fa8339183334b94fa644e675897cade404f3930d5200c22f100e85e9087db761469712aeb760cb17564bef32836df7aed820ede6697966954059d110e57c8a744b13ccfdf21a5d4f76f0090d477866a384f84f9305d2418fea62da14090a719bba25852c25612ee95025cbf858f7ff777e307fef1ff3d3ef51bff0194cd065755512461ce33fee60fbf8d57bf761f373637b09182eb73012edec2d73fffb7f0b55ffa493c7aed4b38c7239ca52d66d962aa1552b90150b5df8ed6a6bc8e2213c64efc2371b6f60ce79b743a783c311f87d84791a67a9f46da8ab4e7781ed31d8f1bff327664eefd3861d7f5de34dde385a080cf881f0c75792c1cd995ede0a1ae79bbcdab69163210ed5868d426ba1aec3056ae4b7e276c543a92a8118bdaf21ef3e9c88dc889759078588a973220ed104481e530a66b1da78a699ab02b85a37ad086627bfdb2673f9aae8507e288f576689d10f28b757361d2a747ebfcb922119d63d678d7a0ea160134256c25e30a828b6d056edcc4b7fdceefc70ffc6fff717cf0dbbf13dbd3333c2c8ad2342ac1a6cef89b7fe54dbcfed21667f34dcc79c2940a4ee402d7a72be4abb7f0c6177f1e5ff8f91fc3bdd7bf8433744d43ea825900948557f108ebd8b4389ba6d47648aee3c85b64ed31c3e6c83c1d1f8fe9f083b0c693e7e9fde47dccb0fdb85c5aee75f1fa1e8e7b882f3a7e47607f5bdf85818bd0d34788f4bb5fe63eecc5799fc2220e4a2202f9c847bfa5090b38c10509e52a5b2cb0c765a611078cd3032282c476209642b5b57d32a3223dcd282c524a8d595ddd1c11ae95dbdaa96170ae0f43e6e30488c35e9bdca6622334f6f0e186d7ae19f1db3ef1447cf6b0feae896a969a40ed71629d18a6b63ab48f67c677cd4793a0aa62116007c1c3aad82101cf3c876ffffeff317ec7fff27f83e7bff53760376d700145d5d4ce101111cc29632ac08fffd5bb78edab17d8cc3790d306492aa6b4609376d8c816d7a605d372176f7ced97f185bff31378f76bbf8a93f21eced316a728c0b2454e15300da7f9a424dbac5659ff7ecc9db5b90911c79d0b6bd73402f30cf629c2c83423937a3faee9b2f76fa733c47ad9e0774858795ae6d7eb17f3ecfdee1dda99d5e3389f8df56df955e16d7e61f08a755ec1200c221df17d9f36d7edf06f01df18a6213151cc681c89d10a5c23a3e7d1e345f0ef62c49f739faef07b8b69eab6e5f704097a485860a86f84d856128421c78c4a451539e7ce84addcee2117b5b051f223948180d391987d5ae14ce371e1b8b0e94719d27b7ec588bfaa395da584ad020f763b40664c1ffa20beef7ffe8fe17b7ff73f8ad3e73f8c07798347008a4cc48d0a92082649c8ca4b923705f8f1bf72172f7fe511ce37b791f389d5a9624a053955cca96093ae707dde6253efe1bd573e872ffc9d9fc06b5ffa15e0f21d9cc98293bc20eb16590bb50da958dc310b1c08fc1c8b947a7ff3dd9df87cfa677d90026dbd4f61e1b0a6d3b5aeb9a687780814e33abe490b7545dffe2db623e6efe122d2afdb78c2c88e50dfd1feb5ae5f07e6dfa7cbeb6f4e57fddbe3f8a9837f37befae8c73ef998141d89b042c7caf46febf576b1115a95ea3d899bcc98b48fcc04fea86690f25595987744c4f8fe24e8428753a06340a416a618caf2df4027582789b1eb8ed7abb747b51f9e1b5791d8e675bcd8a96a6742c065494e28105c0278b054e0ec1cb73efdedf8be7ff47f81bffffbbf1fe9f65378888c4b08346fb02df4af80264cb6c721019854b099047301fee67ff70e5efbea254ef32d24390100e429d9fc604116c13415645c6193b738cd059bfa10db775fc2577ef9e7f0d2e7fe16caa35771aa17d8e01274ef5a20cd2611a626a15dd218d2f0be378727385e623a86f73887fb791d18f3b1903dda12e1a80e80873385d1dff9619c56f9bbe74fbaea82478f68ec11bcfcfd6fdaf8651fd66d4168636cc7e3849483daa28393a68a50b3182379433b123cbcc71b1bd9320f567c5fad684c253632db45bc084b7fcc8b73eed6963d756a24128b7714794ce39ac66a5bb13b46b55121edcd4d0ffd66f9fceb1a411d3ae538acd54cd70c7c15c9dbc4322ad42f3cae95538c5a0149a8022c0a5c01b85460b72bc0f56bf8c46ffd3e7cff3ffabfc2b7fc96df8acbb333bc07c123cdd8c2964c2b90d2d4f04177f06a9a45c59c042748f8f1bf720f2f7ff121cea7db106c00f07e92946870ad75e12549ba20a78a2c05936c716d5e705adf835cbc8957bff277f0d55ffe39dc7bfd4b48cb039ce6821329c8b26042018ff905a7767b231eff16d316a3e6e57018d76cd8381af7be59bf8ffdebc2c2dfc519de98cca7019eb7e7b7275c0247799c98ff9a963cde3a7cfcce383d9fc340baf161ccf1d83f3f59a38910a7f315360dc111e4f73047a017d2e76844ba57ca1bc9581edb6fff56f3409cc4bcf0acb88484a546e3a58fa6bdf33c7c0dfecdc38f21710d635b35487a9f1a8d1d19d3f5bf3dfd21f07c7d14555133d2bae7e93a3fd7187c69cdf3ad26e1b9bf03b8ac824700aa24e0f917f01dbfe37f84effbddbf1bcf7ef2d3b89409bbbcc14505ae12b020039a9ab12a21437ce433353f274156c526094e2af037fff2bb78edab57384db7009d18d7bd6b934fc51482a5852b16cc698739ed708a1d36e90a1bbdc0bdd7bf84af7feee7f0da577f19bb7bafe23c5de24476985241c282040add5a0b071baee1400e6a1663ff1abeda20e5e19d2e8ef5f31a0ef72ff31f350d32a1fff674113c6e0cf793d3d774e5651eaad32178129dafbf7bfe63fcde4ef7e5b054d6f6ceb7ebf447a721eb0677e47be318a77f2741b994e5f7a29c82f8253ceeae9dc351efaa7a60a96c2c9765ef43af577c1f11ef48807b050e92d591e710dda3fd7b848e9b9ef7a1bf0e896b037bf58cc42c22585c18ab1de9562b9013aeaa60278287bb058b0ab039c39d6ffd567cef3ff28fe0dbbef7fb303ff7413c4819179238dd00a726550539cf341c5645b6cd60a2c69c294144cd6e014c5a71aa193ffe43efe2b52f5de164ba89a4274decab2a2403490440b739a92af22450dd4152c52cc0240b36b2c369bec4993c803e7c1daf7ef917f0f52ffc02de79e52b98f521a6b4c549564c5a904df8b84f899747c1c4d1f2184d44db96c7717af4be8b7db8df47fb74c338dd6642f0bc46bf1b7eaf66f372e1e27e4a6a74e76596526c7f4d1f14df2f783e8781f9c76911e38ff1088e9f5190f9cca01f0568341aa721c72ad1eeb16c92d0d563129c27db6772ef4c17069636dc2ba1262cfc4cca554736de19ead5f60c10dc00ea36931ededf99a7cd13db48cf6f82cc2989221048cfb7d63e4df17ab13d2df7557dc6f64762a800a6703a958326df659a01cd58c0a9c755153ca874a6c2d3cfe213dffd5bf1ddbfeb07f0b1eff82ec8b5eb78a88a4b997101a048b2fd14dc194ca0e35b9604a9140c5ab85f444c53c8e0c1bbb3009b25e3277fe85dbcf2e50b9c4c3791b141d2849429fc614a6ed328dc71cf0e467201c41d273b6cf282190b4ea71d367285bcbc87f7def80abef2ab3f87d75ffcbba88fdec4895ce12c1788ec30a14014c8a2807b2c16373c77a1452162446c68f4d3c1c50627ef2f6d4bd9de4fbd7f5674111831a6776874d9de3bf3f695b20efbc2c2858b0bbec3fce6fce2e0e5baa6351af063fb2d84ff1f132ccd383cc6dfe75fc70f70c083d3338f8889c222820c9ac428c9fa92987db6698823c38b4d222876094d07228548eab605556e24f3ba791ae6bbaee02864bc735bb0d7cfed172b42899acebabe8e0fefbcee3fb2467e244e6a52867423c2024e0a2b68742c595072c6b6243c2a8a5d5980f3733cf76ddf85effe5dff30befd7b7f3bf2537770399de2a1025be50ac84e6df3b58ff292019beeb900cde0ca07bf53c3a8c2b323a41277592b4eea849ff9e1bb78f94b8fb0c93790b1c1a4b6813019b137b4769764550e1cce308a8a84057902720592ec90d282b3bcc3f9b4c5a6dec7eefe6b78e5cbbf8017bff08b78f7f5af60d60b9cccc0060b36b94294fe1a5275b50cd8cab07af4fee49fce1fbd3fd80f3a8cb2fdbbd3bb9a20a2517b2d1cfc77d71cdaa7d560e2fda06d55cde98a71bb90e91aeeaa9c70664804bf80d92f4572bf953e0d1be96f1f44cc06d30d832d7ef483f26f4ebfaa0af9f0473ea1dee1b1c2889dd1c219d0251fdfc7bd1cb1b28ebcf87d3468c13ac047f2114f141a644e0bb14eed9ddc56620eb563783f0edea9a3bbf97e9eb07ac1f2f738b1bd9e44ecc66d77717729243961a7804ac24e122e92e26155209f00cf3f8f4f7df7f7e0bb7fd70fe083dffa1d58e6136c53c2c39da2ca840582a55a562ac4aa2804b67bb3928133a4ed1696708f06ebcafa65a18fc34680b964fccc0fdfc5d7bff000a7f32d4c7286e4066933088bf09c8c48d0ae6944a6160526b7a9a12225454a3bcca29813358d592eb1d187b8f7c68b78f18b3f8fd7bef62bd8de7b0db35ce024ed30095751a6a448a234b236661c9976a4bf35bde0002d23d0f9081234e9e14bfb1eed19f17bc44d6a838595df9cced69a462faf6bc0fcbece77dc0ddae178fb89a751b3b1af8d6619460b576f5fb538476d1684110986702776fbbcdea3a107d2196165aac4445897e0feb76b16ebf4c7246795ee673f28110d7c193722c7217634ff1ab292fb58309e134c241cffed9a55fc2656a6a727c20569ca3c804633344f5872429d67bc77b5c322006edcc4477ee36fc26ffe87fe617ce237fe66c8534fe191d20e715939b254cdd67e9bcbfb7298edb1e10a2799795d972e2cbab066241ee3e7c222e1a7ff2a350bb75964a349b7cb664bef38f52536cfdf0fbaa1f1324195a396086d1ba8b4aa4c99ab286753c5265de12c5f402fdfc25b2f7d0e2f7ee117f1facb5fc2d5a3b771920a4ee78a59b8810db540b0b032660773dd960c672f7bcc13c3424808f23e64b8e5bd379892167236ba1d048a0f360edda66205d9a7919e2db4bd779aeef12a1449787eea781cdfd8de286460ed597fef7cc136f0ab0b0bcfaff92f1d5b0df14c625887219ea6b606bd82272dd584ade86abef13e17ed8cdc91c7df5c5244a89bb6e905cb774918dbe07b3d8ec18a285c380cce60b639d6be7bf995c7df553bf1c9a6439eb69ad2a3790252c616822d040f15f4aebc7d1bb73efd6df8aedff13bf1c9dffc9b70feecf328f3068faaa24e1b6c4b454562d9ceb49a9a00657d4c74f8213876a295f85c592a7746b6b9bee38b7fe704d4a2d80098abb4690885c58c49292572b053a8d2fe21a66550b3751ab27e75422cd697460e5912b228a6acc84227af9c16cc527092179c4d15491fe1eae15b78eda5cfe1c5cfff3cde79edcb2897ef6093ae70922bb22c9054917d00e3a91cabf2c669a883fa74d6eabff854cdc8836de8fe12a3edc28128e574d5f3f27cebe0541869d1e339f84f4feb0300fb6d5daea7ad365cacc1e9c1d2347a24b48987e5713cbdd1ee6023d9f3b340ac7478c701e66cf1c296ebf70b44ca5a8d7403e7e8e41285c5e8348580ec260fbd6e66b88421ca8545ec28875a2ba669a29072226f064e37b0312d97822b7cf3a81fdae27e1350d32220343ae60997001e15454102ceafe1fac73e81effcdeefc3a7bfe7b7e2a98f7f128fa6198f92e0510516886d25e7a82492b982b45b806a42af2d7ff6a5e9f6eef80a1bde808a24d2bc261146bc64d3df59152755f0533ff20e5ef9d2054ef32d4c420f4eb773a494b02cdb260ca6e0eadefbc48ec535c1998c5e7878b040978acd3c51d310a593160aa6549113977045ae7032156cd2054ee5128fee7e1d2f7ff557f0b52fff5dbcfbe64b58aedec3245b9c6cd0b6cca3ee90139a00e97e34fd8c0d5d59ff4db87874b1badba14acde3d2996660f2268b0e1cd940faee74b4c60fc1f3d330a5cb39a32c9647dc9e1ac0b9ec71cc8e3060f9b40d3618bebff49dfebd1dedaed343c8380e6cf4b1f81e3e7e8fe5acc02ad3efa634a6dedb62ec3f9c197a67c03b287662f816d54f35e2a5f0e906d736a70c9dae2b4f4bfe15735629a6068a64484aa8c2654b20a1e48c1d800b997059015cbf81fce18fe253dffd0fe2db7feb6fc3d31ffb18eae9192e15b85441cd13b64e0869a2039556e494801d9915e0e8ed864a321bd7925c78a82ab2f92938f4e901e34c83d53e0b8d9b198a9392f1533ff20e5efd323d3827990170b48ee730e49c012d0d273925ea7d9582c2472700986442ad9c3624081415b3cd691284cbae758b4904f344ad03bac39481841d4ed282a41738db28b43cc2a37bafe1eb2ffe2a5efad22fe1ee5b5f43d9be874dda62930aa6894e62a87e721a350e1fe9356802d12009eb6b4e898db1c399123e6044e8db0b0c097bda35e37bdab80a0800d59cbc7cf0dbf9de289a37d67d7884d7f6a1c7897c6421eddbfb01093614e0317e1608cc3d426736c2f1868cccde21a6e992ccdf0f37d22b1f858598bae4c04e5ebf8f4ba808061f31e1a4262cc676783bdd612adb14a90a2029515ce4093b9b56f82e4f95049c9de3fcc31fc3b7fe03df834ffe96df82673ef9add85dbb8e4769e234448042e960d315b79e1bb3a96202973cdd4782233aa70139fbfc1f90e6604361c1ba9bba6dedf027923c459b8938ad38d3093ff523efe2b52f5f6293af63c209b5ae44672e969b517541327c665f9db23e754d428df9dc182a0acce65f401b0b076555c52400a4224131d90549828a24057312e4a448d861ce85cbb17281491fe0c1dd97f1fa4b5fc4d75ffc2cde7ce5abb8baba8b090b3673c19415492a4477c849b91bd6070314f860d1046d23696975f4f8de9e96de46e888cff52ee4ee5be120469b2d9fe437bc756d4f93a02ca4cb43d3e631cf7d08e5353ef2f0fdfcbc2e9ea7d310407e631ca39f282c2232d6e0616ba6ebebd98fabfc7aa44760c0c8e43acca1440435a85c30a2b6af16672d3c9af46f1ac73a7e07d32882e1cadbc3fc2c9ddde79912991976eab4aa4225a3266097122eaae012194833f0d41d5cfbd4b7e293bff9bbf191effcfbf0d4073f82747e8e6d9a70a1825d126cabc036714384cb8d6acc046b7b062d7562d38a041a21b35058783ca9645e2efd125b6ed3f0ba13931cc5452418b2fabc3a2b300b30d7849ffe6b77f1f2171ee274be8909333527f37df07a7a3eb5564c8e5f5fcab34e731cc346f5a899c51e713f0ffe36a235a36bca4cc7df150905732ec84a6fd169aa389d1452aff0e8e13b78e5a5cfe2eb5ff915bcf5fa5770f9e04d6cf21653de21e10a590a055cd9d18663be062e546175563bf3955ac60291fd4d85ec336f017fc4fe03c9e5b150eb621a07ef61e9b4d8050b867c621df6a713ad42010e55c2eb6bf5f4727db0dee369e38fc769168498e1e16f08058c0589b813505ff9f0787ed18d0309b72348838b06c0d193f13d8d4b69a2cbcb7562f6a5a9b19e6d4409e0f91455a0d94e6c6d32096acad829ed099755b1138156053627c0b32fe023dff9f7e153ffc077e3039ffa369c7ff0c3b898377894665c2a5031a1ba87a664bb1cd846f99480e20e615ccd105bb15063ccd96d837626484e897e0d8d697da583f57661d1dadb1cceec7be2a825429b82a842d49cb234e3277ff82e6d16d30d0a0bb349b981b30b7f9f74f981ca26846d699069ba7d2511b51482d6ef1404fced4bb8deee3cb9a090e6a425e041fe6edf4858a88998367132154ce902db876fe1ad37bf8a97bff639bcf6f21771ef9d9751b60f314dbe9f65816041caa671245ec6e3e0788def8ebf0e9d0ed1e8b787fb341a8d3647f6e67b3f8ecfcbb1dff6b74f9bf659b5821a28f92a724b84d1c4e07c12db1207d70ec483b912c4d3bdc748fb751b030e57622d60bad57d5c17f7baf230991a56430c06c3693f268f9f475b420435c3113beb40844000a89cc716286d0f954e52b556145013b8846257133065e0ec26f0c10fe3f9eff82e7cfc37fd16bcf0addf8ef9d62d2cd386064a99b113e1d1fa48ed3e1580f3dc6465c779f4645a1acfe7302d43aa3118e7f1d40c885d76a2dd4fea42c2a65119d40420dd96d18c9e00527646308d4314a928a62c66b3b88b57bff208a7f916b24e40e5d4a09a7d436cb5a5a0da52adf5b3b97f7b7ff8f4a30903d0d22f80edb425eed1f23562f7a995316caaf4ea145b65a18319002c983305aba098e6b1c34906a6b4434e0b72da41970bbcf3ce4b78f96b9fc3ab2f7f0eefbcf935ec2edf85ea236cf20ec016d324d0b2434a4e57a455eb35969d670e20564d89bee906ce0b5e776f7f0c6f71ede748a74d581ce04b1825f9604a58c7894240568326c1f9725febf07c3c7cfdfe04cd822b1d6b6fafe17b7c7315bd35dec2f71ac56fad4d9588ed061f439485c38f6b33c7a6281c0ae8aeece0da8bab8d23c2ddf6e040614485bc88629712b68b62076029a073c1e91970e7593cfdf16fc147bffdbbf0f1eff82e9c3eff21941bb7705f32aea60d2eb9adaa8db51410d57679f63ae4ccb97f4a02ad957718b793acdd38c870118ea8099942c30dc04da85298348f3e3ba25faaa9d1a22bc3643b3f22bbd7a9090b9021734ad82c093ff7dfdfc32b5f7e84937c0bb972254694bb89bba640fc65e9d3273833a8364106eb6dad3c37436ba5f0330f5d550a225e966453483feb82061d64d3482649a84b41cafc4d7cd9b428299256482a982541a422a70a41c1665648b9c4346d015c60f7e84dbcfaea97f0cad73f8f375f7b11efbdf706eaee01200be6492169a1e0c58efe21bac394bb6dac0d7e0214afb7b73d80d35e14164836bd58ada0f4b89e07f968d464ac8c3d5bdd9aa69fa431785dbae775fb627f9d6f88ffe647f42461a1ca2548fa511c56eb9d31476110c1eb2b6a080356368b0823e2c4561f5ae52d8f2804189f06a32c5343364c28a9b9371b9a9a376581a262c245555c400064e0ec1cb8f5344e3ef4517cf0dbbf031ffcb6efc4ed173e82935b777025194b9ab143c295084a9e512461f1b25491cd69a6d685736f996c79b39f74044303ed1134e8296c83512d7d644bdc3eee4c9a52e25153a0f7f8241cb7a95598cb75c37562f9cad580299bf612f0ebf3f52c8a5905734df8d9bf7e0faf7cf9014ee7dbc8d820578eb04bc8df3703a6c4d518d764244c53b2f547dbe96a4251b4afea303c0e28149e08bb9305c187a3da54cd716078a5365631db654ba8c5342ec594b8da92a522a705491624d941b04097877870ef0dbcfefa57f0c6ab5fc45b6fbf88870fde40a98f3865990ae65c21a9da8e61b06ff6ce5f25fdab4da1ac72fc1306470e762e10aae191c2a3d1ab4f175d68043e705055d3e40cf7217d37d85b3ab32d49af58cf8831ecaf7fdf7fd7f7232c001cdc78e20d5ac3585807af674c27a6eaa3213b4abdfe4ef57b5f9df2ef183406f58d66c223ea2b125daab56211c5520525256c4b655d4fce80ebb770faa18fe0439ffa0df8f8777c176e7fe413909b4fe172738aede61c0f0ab06842910c958ca2d55632004d24d0642b1202aad2acbba9ceed162f0ab35a17236c76aea3b24d439c09526aaa3e75166a16cee8cebc34101af32a008a20e2c1dcbeb36d1e73e87d5131fb991635e1677ef42e5e7ff10273ba81494e38b2573b6bc4a73ec9b404b745d8ee55322adbed84ccf33aa8df27042f5e9bb224637cda881235836a4247a939fae89c14d0ba20893903bab7a8d56bb225590a201bc4ac3e9cc6303d40013961414e0b36d316aa0fa0e51eeedd7b15afbcfc05bcfeda8b78eb9d97b0bd7c0f452f316f0049348ea6cc5db248a047690eb46b82be2877e6ba26e0c2823f2a4428745de670caaa4d937796aece0f6d799c7da65c8022adad58ceb4b66634f570e79f6e370482e6302c18383f378fe68f7eec93a396d2a057609df8b8b020f8b795fa650de63bc3bc31ee5eea7e16feeee5f74674a812840251671dc12980da4de13badd829b778ef54803c01f31970eb29a40f3c87e7bee537e085dff01d78faa3df82933bcf609936d842b0987f44950945e860e507c8f82a90b783cc2e50ad986c9ae11de30c246653006c94b47321c484456264a40caae40a4cd3c48d5e4da3a28d23db99a5ac03a719be1a4261c133340032b513afaf2691405947b1a945aac004a5b0f8efdfedc22275776f771292aaabade4525927581dc556b6bc6f523b6b94538b384d926aee9fa675d55a31836da03aa8988407f648a5ed406df49e125097c25db66ebb51703dda976303f5f2b804d6a39442e12e8a9c00d12d040be65430e58a2c3b885ce1d1e53bb8fbce2b78edb5afe08db7be827bf75fc3a38b7b505c02b8449a195f32e92d252027f68bfb79742053af19b5f3920e369e38edc18a1f47e8f9399f789e6338613f23a75f6a9a0d63eb382e2c62035ae55b5cffe105ee1716a121c0a27bbebdf11c752919a370e8ccc777a6efe5da9b1f762bdc96bd20a30805c202c1ae023bf7b5c81370720df2d46d3cf5a10fe1d98f7c021ff8f8a771ebf90f21df790adb936bb84c1b5c20e332652c928194b12b8ae6dedf8e01e43d9f53b80725db3cdbd53cfa09d036e09de52371319f01c74b958294d8fe2925aa8d52814a4da033ba0916f70bb1e9483206e55c9df84e292107212ad219d119dc85b8e73b817126554c65c2cffd0f77f1da571fe164ba858499d30e339e8a68101efc3b99219a530ec1646d4cbef2657e235abcbfcd4ed2fc2f2c1ee81826eacbad991750555b226e1bb19a6508306d4414a01662d31d2d5dbb0bda0faa42aab9c4a704ad4b5bbacd422d2189729955166c2645ce3b205d007884cbab7771ffbd37f0e6db5fc39b6fbd84b7df7d05178fee61572eb1d32d52aa9866459e14101a5d5517c854cd31cda70f9da67d3ad7f86ab0491c13164e5fdd13f5b09dc3cbea3461fc16c2990ecd439a704458ac2ad7127ba3d6ccda612db9a4cd8dbcb035b03236475d09a3358cd6dc511ad75a79694e9e71a1c08392b0cd1b609e81f31bc0f55b387be143b8f5c207f1ecc73e81db2f7c1867779e463a39c70e093bdbb57955cd1d5b665c958a94272c85ea36c10c718e64ab77ec8cbe3fa2dfb51ae7a8ae866670a543a45bfd65b2fc94b81109ab21a68934a6b02e14d30244e80949e105545d9a909ad4ca72791956ad288000409ba6939576810c0a8bbffd6377f1ea972f82b0a0abb843f6cd53a90b27674a316186aa809d12d68c996e74b62df109e014d797b56c3938156ea717d7260ae7f60dcce53d550a842413d4247b52d0566376142db6a26434ca15196a1709a60955c59433b580e8e496a59de625289832ed1d592a525e00dda2d44b5c5cbc8bb7efbe82b7de7e19efde7f1577efbd8ecbed3decf401d2b485a64bc8bc0079814a6de7c0b8d2516b85e40441c6aef2c841ef2f04ba8b363e0a7c31edd002858293f1648f6ff70d9fabd710df3facdf57d390fdc463a2117a0236ce87e24e9cfd1b854e1314a659f877070dd3921636c453115ca9e0619eb0bb7e1b271ffc38ce5ef8289ef9d827f0ec473f81ebcf7f18e9fa0dece6133c82600b4e2916242c152895a748b14e644784150b32ad495e5f7a34c19912ed373eaa03dd32efe1119f2282c9854c10162202641380a6054d5306778f986dc08c87bef1ca056d6ecbac862fa5d070b53ed9322b8c79bc4d804f4b681015a19627260c72adc875c2cffff83dbcf6d50b64b98e4d3a61d966a0115b86d5eac63e602333d57a2ba3d918bc6dc59cbf02b3222cc3aadd18e74266720f540b9b405f1da00b0afe3581d876d99a9da62ab82223a8cb0ea99840876d32535093abfdcc0f31da9b04c832195e407db85496850aeef9ad102c34b4265f41d9623e59b0e80394f2100fafdec63befbe8cd7df7911afbffb45bc73ff255ce02ed2bcb01f6dfae9363b36d84e350fbb490ff1a6f310aaa0c28fa38c06fd7dbe65fcf60aecf17be4711f583c02ffcac73efa3803670755ceb3db4ed22028bca291e909c6807644dc6a7400561574c6028cefb4db3090782746b351a48cf720b8bbb986efffa7fe69bcf0db7e0077e77394f9949a439d70552a6a126c2b573b4ad5e65a9de0ab1594c4b0f6a92d2f8a08aa2e107175d9b489e6cfd0973a61c49352828aad7684c379524a101f514d58905d6b1716ce84e2b60722614e14004981291809da3422315eb6836ddcfb31a32f5bd2be61f5b0b23240a39aad5e24d09d5c9605739df0b77fec1e5e7df10273be8e2c731bd939ada8e68e4d012222ed2e59af5b36c100e574ad0985a2dc13a2ee3f02d248a9cd459dc2a24f3550b51b3b8d5138f277e1224da3b09514508b71c1a1c5849409ff5c4d5059bd4a2998323524d48a39cf5ca2550060fed9709e13db48c32a5798b22e48b900589026da30e68d224f0b343fc032bd8dfff647ff34bef8fa6720271748368fe33d397ef60869c2fb68e4a743c2c28503d07985e1166648f3d5972678dcdfe98050214d775a81d38a0dab47c10bf7dffc510741b1df300f4348f7a4efb0797f978e2e182c7d257348a673d05515e0da4d7ce0bb7e33de3dbb8dd7a71b78a56ef07a39c13b7583bb3ae3fe2ee3aa6cb05d329692019d019d5116412d0928333da7ab20217344ab825a8aa9b2bcb6004e9456d778eb3c4c20f8190e11678cb3268008236e5c7851aa73f9d7bb682966e719e6a59324db374202e4ae4b0ab42967e49c78795002c4961225851d8d360ac3189f530b7b32db364d939d47c17717922e80fa5fa6f33a42285838e5109c4c1357726c1ac2fad2c60154da4d82c6065bbda01664cc2d26484c38e49430899741fa74419194ed9b7db5caec3cd905b6d56333cd761f2edde9eb52486f0a64159e4d50a909e822d00548ba81d413e876029653e0ea04757b0e5c5e835cddc272ef1aca7b37a00f6fe3549fc3edb31790ea06c90e5076fca14d39d70c1a69635fe35fd3127985e9471a733894f73e7481032b23e6674247ba00089b612aa24ab3cfe02afddc4cbefb23ec612891e19250947e9a363ca860652769d6ec56864949df5855155a0bd40c9bb8791bbb936bb8c08ccb9a70b94bb8bc122c3b01960cd409750174076011d445a03b53df16058a394455812e26106c794e6c445b75cad247392d5db051c8b1ae7c3c4d4f4b5b84abdd05f033308df8dd251e11bf76c35849f63baa9a564fa8426a695bc827e536f49ce87845e4b1aeb5f2b7337b36bf8b582600ab1b573cb8dc6a845de9b1198583afdd673b47a356da6ef24ca1c2ef2c93da1a05168476121752f439216e9209b335e1539848f8eeab0daa6515dfebe74255d5a619a5205b5b54698886896351bf29cdfade34180a946c46d304143a982d3baeea880a9645a175c62433b44ed05d46d2530a93dd04dd6e703adf44ae9902a7d6364a771a5a02ff982691b07217687d944cdb36fe736056bd1f73db8fa37c92f3ace561e155485fdc9a6f9a591890c4b5b696f30118250b1a63d415231c829108c924d178d8e391f0ac2aa61a57d845b19ecee6904ef4dbdd0e27b79f41befe14763ae16a07942501c8284b869609650b6eed5c12a464c862c45985cb712254ff8c38228175e62161ad082ffc05d04e2ef2dbd147a66eb60a5713cd600bc3270c0fa53b6ef0ef4a202d2dae82cba4be7a9025212760931352164c99ccee2385d73fe5d82f4ac670c1647865717d8449c9e6e849314d1c99d7f821f865ccde8f1d4fdd2bb76909c6d84dd3510a939c33e62973e86a2a75c77d7c1cbc4c1161fdc06955b26540d8542c99b615d3a444cfd4bab81f4af04d319a8d7fddb186cc437c2d4b050ab02c0557573bd445514b465980dd25507709bacc78eac67300ece881c0d0adac4342fb08384ebe99e079c6bc63192a5c9a0e92660d54d73ab4cef2b56e1100a6261d70f8699a811d7a92cc61e8508538ea09f766b45da11cd5bc5c6d042d80ccb87ee7796c75c6e5b64017014a826e81ba55e8955a1835099f6ef0378d560e4e3c3ea2aa725ae2dffc89ef0097f65095a74e0be7c4ed421a430547ffd4add4c1d3ae4d677c2469c2d8b41b807916fa2e88020245aa052719d824c5c994b19933ed1b998ca285b78689d852ac41526e5a63df9149d95ec77767269fa678b8884293a25a7ede06495c5571fca9f05020110bf7dfe6b4e4f9a5048b9b90a66c9bc17ce7ac22d994000072f6fa740140a056c10186e129a1b53989d8967882db4e50dd4d9c65b93d43ec7020a78746cf4900c950a3e13a6c8884a6a67d0009cb52b9a2ab825a137401ce4f6f604e27361024440d805355d764ccd6d26c0ffb7cd981fcb70f0a0c9b2523cff9bb43d26e088fdf56ed779d831975a2ea61fbd226320ddc97e140655a417cdbfbb6fe4e5057959b07e3d0b878cc9802b79e7d0e8b4c504c909aa1856bf9a909084e3550144969784bb694e76579399e6fce3c46bf8de2a15d1ee6028be1bebcecbe02bded9eae94d22e836e37c137a6eb825755bb8f89a54d5a912ab756e724389d275c3b3dc166ced84c33894c01988f87133aac7393da3cdd988675eb1a0bd0d5f6f66e1bcd9a9adf98d154fe200828fcdd3d9d4281e513b7d9b6cf7b39906e87c8730292a2945d2bbb56de90c6f2d9576e6173ba496c2e12c25e15d30e618296065f5b6551a597a5f5bd3b90a909246fbbf834ca8da856ffcc65a766273999792010855ef07711eecba1a64a1d27210325e3c6e90d64db8856ed08498788fb16d63f37887df6cd8431df917e9d3e53db05691a8622359b830a2da6de49d064b7391339003b821dd23367e7d01dd59fca7ec42149d8d2f9a3a034808fb8d61811c0d79be78ce9fc06762aa8854ce8862f329d77ee5a4ba8610a1091a436829b9db201dbceb99c8f265a49282e3c3022dc8d633682f80d64a6d8308f70bc992aed2509d28476addccfa175c13c659c9f64dc38dbe02473cae1849d94f37d7f57d5a6c9f87486fd531b030bc84c6276008786176b9f083d4a73a6f628c253ad5276432a0fe0c9131f6a191446296803394c8ba689865bc9a05f852f119bfd236550b8986dc50597132ce9a39aef49b2dbcbf874faa3d19344cf65cf394f1c2c8cfe2848a41906a78997457b1e1422468ba522dbb91d09f4b015a5f31cda613614144ee35a79540016452a0927d339e6bc69dec512ca720dbc9a8767ec8b6f2638fd8d704858e1007f34cde271a051103c26e3f8ed589e63f8f81ee190840328788084936bd7b1533fccb62f9325af4f5be6e5f7623b302925ed68382b474db8a8317254772930d6ef6d193740cfc7eee508da092090e2f12974c5c29d80b5796216685d304171edfc0cd74f37389b26ae7828474800cdcaefe0239cd82292d8de835ab9b61fe3f97b6e67725ad9e29a056ceac8764d53e2c9dcceac59a1995e9cc423d38a02d9044b9c46a6b60243cdc2eb2142bf10e258da78ebc24a84f9ce399b07aa4f8b04b36b404198cc29f3043113256dbf8a1df4232e288475cb1647cd17842b475ddb5033108b504b71db07dbc4cb97bc5d0080d2b5191a32335033369b332499ba8639d8b5228cef7fafc071e76d3df4cd690a00920c4c7e0898d04ef3698f19ea2ca97758f5b0606da5f6d19f08292548e67c1792bb66e3be046223945bcf6dd445ce98361b3a5799b85cf9b75831b5fafe81bed69fc0f310614ba2ee0bef1ba5721648265388520d6f424469c97614aafa2acad8c9611e5b39ad5105b070e413c9804e61f4e76ecaa4155917dc3c3fc1edeba7b83e27cca0853e29e7dd3082a7324b0d04e0c824ceb18652373c8a0834d1eec0dab1adbefad054e9640c61b606323b970a5c80f046754b9329e4382520f3e44cd7721133eea62e8060b4e2c644ef63d77a9a00092b2d22ecff94b81fc4f3034cd0d4424d27018b2ec48ab0dfe05327a3a126a87c0a23a4c94904930ab07065497c2a93e9e22f893e3829f57e4dd277cd36fa48d432d0a6bd09b50013269c4c1b5398781976f269d28aff6a5f3134d8e7cf40678316f93848076c134f124c7d5ab6b65f3e067ab46305b89a3a82878d7f2374090bf834c5892896c57770b2ac8a793af1e92c54a9c6274d5c16459f26a4c4b573cfc3c3c5cf940c53a35ab91599e51a53d84844a361409909193f0d1a4ab5b816ebc4d036aacaac7fa9b51b42ddd85a17685d703609eedc3ec7f593845960eb79e6c464d5e4ef3e2a30dfeefb514ab1d5131e922b26d83d2da12fd5ba76d135130a4501fd242076749f815a1c3faadeb5069b6d0501c041c5ebc8fcd7fddaec133628884d151da246c7d1bbdb5b980fa736ccdff6a5f872bed563cab6d1ac69547d939798f7abdaa95ef3ccbb615bf9be8c1a985aed0c8e0cc1942840264976d830c3a9d1904ea50273de609a7823bde73182e3c5cb793c0ce98321fb1b85b1ccd83ff15b3a54315522a8bf77cf444a1857a1ed7b63227a3b4650e53ccce763f17344fe1a791cd11c9c98141cfda102e41979dea0b80395f25c00bebb5b2fd7c6ab9d8ee7f58028971f9d79d4fc27aa9880a0364023a69f68651d5c05e2277879fdcc270385bfb36ddf669b39c255a9dc469f13db60a39ea0226bc1ac8a5be71bdcbe76821300596df94f69b8f411509446544e72f9cdb7b24379304cce3642e744db80d8f66c6bab1b428b724f024ca09299fa0a47ce144239bb5bb109121ba26837a86dc8d260bc84313e47e6cec022369a0ba891f8b78965f8e82f62e7560c34d0f20000544e8d44a176668708e9339b7692cd03d6a763627611092b1eb5f2583d80f99094cde6151858cd82cee3ff68af40ade6f9e91eade417f8a88c4c4d4432e679a6cdcf170d569aba336617caae998fe0ed272efb9e24c27e7cd7a01dc46c8c11223daf68dbdaafaa486b26b50816142be5083bb6492c1afb46385486c3a16fde9843dfe0675748464e3354b269173c05dbd3b9b6d0f330a1a16ec9b536f957e17426dba954809d1321191936aff7c35bc48ca6b5bb2dbbf6e1e5f9bc190076e16c4720f84f94050905e72719cfde39c7cd938984a7aefa7553726412fe36a60cfdc4d1dffb81c2082608c4557f4f93cc26e1d305516400f304b34f24b3479099a78917494d73824cd42660da842445327b0619dd7094d12efea130722142e122d9ce3c35fef029880371c96de414ac0032e3881fe4e35e99364598dce6a0649288b3d5b7e0ece4b49d1235038f0f52d54afbf1f829a5b630000d6779c08cf4e6fc55ab19a291f60e657288ef9e478431be2f057878ffcebf631e5ef7fd7cbe3148512b7026a545bbcfc51db4dd760ec0b621b734d6e36a5a893f2ed55ae7c5fc8e54de256d4b3f7e5705cc3e424fdcfd385c29e0480f5bd6a4dd4068dba83452d642e1a12e386c847067a7a4d4662ab8ec27d90563dff3e0e0a3672408550a20f1cd4e85a393d41db216dc3a9f71e7e609666b2f4bf22dd56b03933335f71474e2746140f039bf3313d3f8883f4d99eede263c44145978fc1cfd1c48e892813409f22673d4974a8190b892a109902921cf1932255287714f9ee818962d2c4169b4056d07b13e5c6a050d896ee31235a3a2db09d6b8208efd8672c733359e36c514e29d739ae88f61824ca989455b04cc9899126c4359170c59125233fad25ed47c87421fa9f59bf747ce829c7da975327b87d199d55d844fe713d812ba3f2d772b23d27bffbd2f3c2cdcf9e980203a048d7f8d1ed870b3598c998f70a812ba9ae7f44e8cf5f138b153df2f78de2958eec18189024004d3b45911919aa0726bf72a7d55db4d48c1c6e54ca6ab364f5163f29c39d7acb67c59fcde42db18957c472a80aa5c69d0268cd8db6ef788b8d362ab19658b4d029ebe7d1db7ae6db8e51c6aa33c0545cc3376724a09d3d435086f9fef549c260a09854d494400cb1bba40ea1653aad824c52c34a64ebae024294e92e22c036793e264529c6d1453de619e169c9d02f3c46dda39154c3390728508a729d39c78aed09c916c554578fe5d63407fdc8bd70507db483c795b1bddb4f3573924a8baadc4e203860bbb6ddd858e9df9e1f17a5fb83071ed40da76f6c8e4de97de044f9fccf0e9fb51184edf1331df8e94a8e53ad04394865217669166fdaf8745e1b30f3dfe38e5887472089ef4fd1074bc39b7a46e008b1fdb1cdfbec7adb3aaf45cf47494de44844b3298af864ba6580e0e569e44064786cd839d49f9c910649e766a8220eead5055d452e0538f648e4fae599452b02cdd88e9ed95c425846a0648115af827599fdc44ef4fdf6bc1514984462d4435b39ddb20b60d1cc07285eb671b3c73eb1ce71b400ab73ea3526348e0ca43324da359cc8d98013b2416307f166e957601a936c2a62450bbceef6c93b0490567b3e07402ce33709a0b4eb1c3b50c5ccbc08d39e14c2ace3370635371735e706ddae23c6f71eda4e0246f71b259dab3990b4e66609a2aa65c90a78a942af244fb436a7e17f4d0745b8dd8b487c6508ef8d41c2838c4564fbc9fc5a633925c209aa0305f0cb70f781f380e52e67c3eb9e394d97154ad9cbd01ac4251a07e8fab0be1e628c8eef77042172eb081cc41ecfcd0648671d752abf91fb595abc6f8d17ec13d54fcec42210a89088ce7d5789ca019cb7170fa1a416d492d812b8709b6decb8cd68dc7c0d0e3effedee77febdf4f86b1bc880caf970cda83fd20d26df5c2c189c02ddc1e7fb2e5b075bd098d0094760997a1ad2c336aa666ac325536a8ff1e9784d53b4c40c7aaa40b502e70e7c6353c73eb04a7533fb55accda9e836d087bf80e6db111d34747d64791b0407441928aa40baecd19d772c5392a6e48c12dd9e1b959f0fc54f1a139e1c3a7091fcc154f2d1738bbff0e36f7de427df34de0adaf607ef0559c5fbe849bf575dcaa6fe2f9b307f8c0d923bc70e30acf9d5de299d34bdc3eb9c4b5e912e7f30e27f382b33381a40553e2854054c18547e63b5a3397e08bf51f252821327c323b44c441637cb33b24b3a950c69b1dc58489c219888223db16fb9c33856c1024b94d87ba2bb7d8991722f424a5fd8674e2534458bfb73a8a5243d4305098801173fc9261eaeae07d1b691e81069cfefd6f24e148e72ed8de0f44dc8e30d60708570168408037c67794b6c80d41fc2ecd826b44ee46c9400016d3fe5a837cee68a377cbdf91e8aed0cefcee960d609732ee2f8207373f88efff57fe181e3dfb693cd219f71f55a402ae801873b77ab17739ef4e24d6944cf2271aee289e8998662834a9cabc68b1f17d0f3e3288f0005df8a8668791f8e956a28b9d81b0c3cdeb1b3c75e384edac1424734a7081edb684484c2282a5ee304d7d44e30d605d9dadb6d3d32fdb39c909590b265d703e67dccc097329d8ddbf87b75f79192f7dfe0b78e52b5fc12b2f7f1d77df7917f7eebd8b65bbc5eed125ca8e9b9f6a4998d38c697386e9e414e7376ee2e4f41cb7eedcc1d3cf7e08cf7fe8e3b8f6f4f338bbf90c169c60a7132e7709b54e404d804e28db825a0582cc0d57e60aeddbfeb9d22390c585a642d40c814b45f6517d31a1e81bfecc012f99e6459b9039d515dbd15985277815e2cb9511ae94d8d4c2b6fd4fe03d92beca95ec383faf9fdb17a644673a0a7969f4acc504841d4790d4ae6b80e2645321f9114e9e7d803ff7d37f1c3ff3851fc2746d87bc89be14ce77a4a97807aaf3170203ef837f5f4f5961065eb5e96d4c7f88efa2b611417c905d9fee6d52accd04bb946a8cd78edadbafdcb1425d10a91d285b6d1eda56190c4661e10ce8f60388602b09f717c1c3a73e8cdff9fbfe182e9efb341eec121e5d0964a13feba4fd0ccc5158c0ea97120f1d49898e44aababa3446dce26e233fe7fe76737adb706602c3bc0a151ca160c7d5a3162414a4b4e0e95be7b8757d02ecf018ba9dfa653984624ba00d8f4aed81cbf556869d190900c9ea30e5842955cc5a31a3e05a4ab8759a511e3ec4d73eff59fcd2cffc0cbef0cbbf8057bef4656cdf7e0b7874012c3ba05a1d6c6521819e8c73a2a7210d73bc53655145a98582404e7822faf96d3cfda18fe3c39ff80df8d827bf03cf3eff095cbbf92c4a9d707155a13ae3aa086a9950aa0025a3145e6854ab36cd0a66fc7546979239ad527069d21dd79620082441978209c2d3d297d2af0e70215428a0b8b42974d756f60f60e3819240b309053ad15524e5ca495d68f805d00f42de8591df849008fb92ed50e44403afe42dd27481d3e71ee02ffcecbf879ff9dc5f869c6f319dc4e31dd6ccee53a1b88c7a88d969eb617afeed34a9367803a4d7188e2078240c4ea389c0ed364d9b89c2a29fd16719b6c403f737e8953f0cebfcd018c0350ab768f7c644e05c969a852a55cb6da666f1f0d687f03b7fdf1fc3a367bf05f7b7332eb6402af4ab48cdad9a087466d344d5d797c7fc22dbc90d4f89760b2ed51901243b75c94615da4559d764864e677871ebbd02d01d5719748b3bb74ef0f4ad53c0964351491834b20e1d1cfefa1c9eef5e278e785912048a3909365221cb259e9a326e68c1db2f7e097feb7ff8eff1d37ffd47f1c6673f0b5c3c243213b099324fcf16f30b11da53446c8eef7d566a23d6e2277f258e9745ed607d99b0ad82a209c08ce9e633f8f6bfffbbf11bffc1df89e73ff26d58d2355cec265c6c3376cb84523377f42e3c5d5b4a5f39a310a0abbc14fe85fa3babe4a37d4ba380347f1a13e841e368df16fe750dc20f594e7e50b0e55517da18285068ac44ed2771b9b75832976e76485de5e37e36a8c5bc4db798363b9c3ef7007ffe67fe5dfcc4affeb798aeed9ab0182fc97abf30f28a33bf83d3d137130e0a0b0ee67d534b14165e4912f07e253d0ec3d7f9ed836b2ec6bc7b02c38c96262800e02a996671fba3f8fedff74771ffce27f0609971b9a53a3b2997cb5807505808457eb18d4f8d1993a254124f3266aadaf72ac099d305874c6df94d859b9944a4ff4d463c10642d487a8567ef5cc3ed1bd428c4a6693cb393204736b7890f59b6c2e1024394bb326780d38ca4b89e8193ed257ee1277e0c7fedcfff37f8fa673e03dcbf8b34659ca6848d005a2898a769a23a0f8e06ea2347d394a233128dc1cdfe635231a709a550f3aae09d2c57db822bcdb8aa199033dcfad027f19bbee777e1db7fe3f7e1daad17f0de25b0ddcdd8e90c5d32b466ee0806c940d4b408d302922db9e74a07b90c6a98c904859ac6418100b876d0a635ee125f2a72a508ccd5ee546902c284861998b570f31f97cead3cf30a2e8567a34ec2eb1c4513aa52cbe338e32790fb3179857b57d21679dee2ec030ff1e77efadfc18fffca5fc27c7dd913162925de856b82c97968fc1b2186359a0e61c77ebf5ff03cab9056f2addb77fe40fb2af6789e41456a5102334b5bbb1d9fb591c61936a6e5f7b4ca3f7ee7bbfd6d4cc44b7eb635617776131ffb9dff336ccf6e635b339622904521feaf2a34d4c3999eae34ee9921242f9f96b4b9ddba6da2162f9cc624005d8b8170b43acf49985021658ba76f9ee0e95b1bee3d30b57a4ed2a67262b7b3739c667d53a2f0e1148cbe0e10b609504c49719280697b813b93e2e6ee027ff7affe10fed4bffe07f1137ffa3fc37b5ff83cd2b2c5d99c706d9ab0b1038353a16315556caaf1024e610476cea424ee58b08b6f7a9f595d6caac20378796a59d2022d0be6042ebd4e8a842d2ede7d0d5ff93b3f8d5ffcdb7f13bb07efe083cfddc68d9bd779c08f2d55438024896d3326a65680be945c4d483aa5545aff73329c886914cafa5110105b09460ffeae4ac9e4a795575f79627ac7b230dbf6249b6a4efe41494f93ed46f65db0d98e4214989f99f032a2947648e75bfcea4b3f8397dffa02d2a622cfec71092b2c8e5f67ec430c1ef9e8d0df18bfd1be1a4f1b4dc73c1e07d4660d2708c2a23395a3ccb0b6022fb557506db48c1596c668fd3d36e250450f85d1398c85a82a52cad8a9625b05bbb3dbf8d06ffb9f60b976074b9db1bd5a204ae75a9f43a2523be268c463c820420215760ed14181c12a3649d98e4073bc54bf7fc336216905ddc66d790c28d428ea0ecf3d75034f3f3523f9853c4163116314152e91fa19178dd845e8063e273ac64091b5e27c169c43715317bc7092f1ab3ff637f01ffc817f153ff567fedf78f8d2d7708a8af339e314c04612e7cc4b41329f806c37b067c9648ec4f63a335140f595a7d45624127c00002ac4fc0b722689885daf9894369a090b3669c1e989a05cbc87173ff777f10bbff03310147ce2c32fe0dad93996dd25203c36106a65daf421c14675664edb02a7de4876659fdad57f4978da554ef6bb50e04ec6e45c8af6550a2e6f3b9e89154017bbf9cd0c8a9b6ce79f9a00e220e0c66e4172c3234c6373edcc34a44958c72c829c94be28d7b6f8dc2b3f8bafbff979a40d77ed8afb9b04da1f7faff8b2f1dc5a901ce21d8470ff2af18ac32369d66012c672c8b76fddf90354ad41061117ab31b3ce40265a1b739189bb5adde3f6f7b162a2567c081ee3582800eb2c1bf135675c6ac27276131f35cd6257333766158556123f7142c197ac3d099c6a70b44a50b35a2bb85f0bce34563faab5f6afadfe79a7990ad97c07b8c723d51deedc3cc1b34f6d8c91a89272b414683581ab5ce2138087a60014108965919016e4249845718a8293dd259ecd15faea4bf8cfffc81fc20ffdfb7f1c975fff0a66515cdb646c6c597532715fedd25ee1328b690b09d5b41a7f9794218902d3893012a4a8921153e25576f64e8967ce52e667a3d58513f74f642998a78a7a790f5ffd95bf85cffeddcfe0e9dbd7f1d10f7f08ee3991c09bde72ca8050b04f896795ab025932192f8b1d29681bb52a3009d958ed8a00054fef4e7e7583f8c8e802c5a982e5b8200538ebcb996efc22aead9851531372caec3fdb51da0ce422b6ac6ef9146a345904921592282c3efbf2cfe1c5373fc75bcc6641f5b34ba4295a2b210013d8300131c2619e390044407f3512f430e7c7f1e932807f2397ef153ebe3b1c976a0c1bbf8d0d1ddf3d6c8cbf429a7d730bad85daf65ce536734d48b54b782a124c27cc10ba63dae4020bced0a6bdd8591469b8d321d685bf6d05c1e6a8520ba4ec70f3da06cfdd39430620956b774e44309c88f463eb009890b0b5fe0c4c73c2245c563d4bc0795df04c167c6416fcd49ffdaff1fb7ecf3f895ffc0b7f0e27cb0e37a68c1b29e154952ee3b6c1298b9fca6d7e0961748a9a43fc06c32f6c9f89c7f5f80d974263a788708f8e6fddf63d1aa2b437a160163a7fdd9876b879728587afff2afeec9ff8c3f88b7fe6dfc6bcbc81e7ae179c4d17389d1708b6e680d5f7d3243b5d5c9360317f1a7167393fb51b7d57acd75beda01dc046fb64d3cf76aa97f95e04864c893de5edceb6c92ea784d94e507360db8d3e6c7545d5ae63349a024097f3708463042f17812e46de187929868d10e3fcbd00db249aeca4217ab089a983647e35568b95c5ea1d36d7466834e375152a829863ce2aec80001a11e475f3705757fd983277b1ce8902a4566effd6a2dc036242873b51d7cbc253ea674524f7f40b2d17f72109cbc9c9c2b20850169ccec007ee9cf35692ba9e83021c3d54d08ca479459ce0489c949e975a70260527578ff081a922bff112fef8bff8cfe3cffe1b7f1078e3359c9f649ca062b669119090d20499667a4c2686c513a43ad3d30ed081fdcc7a5078c4f82ab0fc58d7799ed95f625733285749da7924ce78414089564c28b83e155c9b1fe2577efa2fe23ff97ffd5e7cedeffe286e9f5d60931fe1645331893b739159531668b2fd1ad38439659e7a9573f70275cfcec4eb0bf39ccc90cd69de64fb1ac46c532925407a3a7a91f676b3bed6873e15465f4624ee2aa64c3c88d16e057715b30c0e026abb7627730a73bc2dd53d886954f5fb60619a46dd9bca7b3db8b025c149cfcb8f42e4984041a4c327848f7cde441b33a76aaec1c5758443158cf1c74a1e6ac4a1bcc77487c03b594440b5baefc7a8b6bc897010aed7d121d6d5ff3acfa8df8aa5c0b2f0c098067ec8ad329ee72500a4144077d8e48ae79fbd850deda4e42ddbf0e57588239343235e803b3d75875351dcd824dcd005df72eb1a3efb37fe1afee5ffd33f85cffdc87f873329b89d05e70066b1bb3d8306e0bf61a3ac878fde9030fc8cef1ee679789806cdafafef7307706c43643aff2db6457c4a8a39159ce71dee9c555cbcf539fcd77ff20fe3c77ff8cfe0cef915cea64798a72dbd40e77ed82faf2cf0036f18c67b504c039826f306d9a7ddc6a05e7fd1e6abe2f811a18d887b553a4e2429448b4db9d7f49952b22991a7e938715a14117a8501b615a26bc5b11ca7cb43e0753f44c7f1ddf1efef9e7f2ce71b85316dda0fe4b99b7a4025725b055a85d06c1db011743f4d871141231c0a0340c1d07eba15bbab7a1e3e0a2155e1c81ae2785e5e17552e83892614ad766ec37440f87194064ced54dec28d5a90962b3cfbd40d5c3f0304b6cbd6d4d1524a3beba2dac9cd5e17f13317c06bf3260166002709385fb6f8c8e9841ff9cfff14fee4bff22fa3befe0aaecd13ce124f744a61c39c3f1ab6e65338e88a889d88529aaceb49c05e1f3a3475027570627421e15a56b2036060cb9cad0cc327f1d54f42737f88248aac3bdc3c01aecd8ff0937ff94fe1cfff677f18737d1dd74e1ee274b3459e2a72e60a4e4ed536ad5170e48906c4d4cedce85eb762be2974fca3e61047696fab6b146abb5159f7ae69c096ed3d5d147cc96e3163b9866fa16f45d2da9cfc5abac465675573100ca0aa5c1d0a0298d3e0fe3dd61d40eb3fef778fe710e31fe5a923e0f693439a473bfc4624d9b38e15df7d04f14ac60781a80e41447a7c0ec1986fccbf35de5a23ca3925cc77406da768d41efcef524a7b87face404e3948e4b18c846aeec0008da2b51a36ad43a11552af70fbc6064fdd346f4f53c4637bd9e1eb33365c183943432b3600ce92e0ce24780a3bfc877ff0f7e3bffeb7ff9fb856173c73927106ee27c9e658364da68e0f38f5f97bc4e388f388db18c7fbd0bf7b1bc40eb2714dcc47f1318ff8b0ddeb7ea74d03485231c90ee79b1d6e9f15fcea67fe1afecc9ffa23288f5ec2edeb1527d315a689d7024ae2d404f0cd6364bea205d50efce1d46ad0b09a03643fe447147636a8aca6629350884dc2ab22fd742d17829c8e74c13ae58c0cdbc068f9b472d5ebe35ccf3e8e8262c45d0c1be334216d4fd4ecbe597048388c90e810d403c4b40571df030bc36ac3993f84d8c84820b181633c980acb9d883dbec3eab73f49dbdcd92b1d192fbeabaa2d3bf20e0718d2196ebfab40972e405415b07b45b84b90a733bbd07089cf732ce84b713a299ebd730d9374c2f2799e8819c1b21f4c03f3a9f0f313b88a200998b362c6821b58206fbd8a7ff39fffbfe0677ef0bfc475549cea0e939aa0b0253c4f1f8580e3ac8a6f034f802d10aaddfce5c07eb191df555d1f55b8dad8407dd5c4c2bc8f7d80f1b25b5fdb99172ec87cb39749097e4fb4f5a45a703229eedc14bcf1d5bf8d3ffd27fe0ddc7bfd97f1d4cd8279bac23457cc33a75079120811cdb292da79ad9c3f8ae50b5bc972ed8aed369b86ed46f5cd61c94e16839fcf290bba76413c35219aed042ea1413b8eeebef3d711278d979434e0d36783f83bda84806e9c7768b4d2048cb6faf5bee8e99f0463fe515044c5c7f3f472939f52dd982554a08f7ec7193ea6f1b8fe37a63996ce6185bcc0f0fedee2ad9371490b7dc4131f01439b983e614ab48ec33ad3d37b59aeda67508810d8512e301cd15915193b3cffdc5338df005a0bb58a9400dfbeee45a8d23bcfd45dc78d08a72bb3549ca0e0d9d3099bf7dec51ffdbdff777ced277f0c373619e7523183aecbbe02d0762f061cc7770f7326d6a0f16920aed83ffede078835f1450d6d2cb3fa118207fa38e6e742cdfb4744ece4aa1d36b2c3ed9305775ff955fc99ffe48fe2deabbf82a76e0253ba02648b890792da54844220259e38deebaa34646a375e92494d9008176b19df476bee49219db07f5c6bf2327c5bc25a2b115ec920e60068cbb46d5ad69160f9743c3398bf3b7d8624d285478cef7fe3ef6379381c0b7f3fe069bd0ec90b7304d0f6c0f32c0181fa1efc4028cca3ffede061cef01ae2f446b74a981fff081ec7347eea3142975cba2adb3e0e4bdb0fd805870b3b93d34f3dceb6e65e4a01ec983311a1f6af00ccb7bf9aef456fefd2cece5c755a2da8e50ab76f9ce1c6b90066c04b5a81b2b4392f4a8594ce84b472f31e0b1e1d5979b398286e42a1afbf827feb5ff8e7f0eacf7f06774e3738d10a5958c9c8641576ef868d583e9b6b9d6a42af696e6e3330e267dc8494780850ef7b237e763a333550a556e771896f3e7ec45d4a7e66c55a63c97936fb91697b9a30a599be2ec2958a848a3915dc3eafb878f34bf82fff933f8a57bff2b771ede412f3bc20e505f3c60ee44d61ea51791e460ef78b201c302cd20f02f636128f6d8e8269e605d2318ee309d65fdc4c46c1e39a8c9a50f2722954785218bd47c314c29638fca0661cd0ac3b908f7abe9d49f89b18f3f7fdf41d447c835c0f3b669318a182470938245886648ea08eafa01389c358c9c77d3b06c7e27859329cf4ecf5f2bfb5dad1762200ec0224abffaabec2e9482c6dd9f9cebef5c954aa9c8ac0ae08709c2c5aa18527706bd962cec03377ce31d988a176174423b2d00e554555aab70ca7817416e05480a7b2e0c6ee127fec5ffabd78f5173e83a73633e6caef50eea674e247d0187ca476c2f16ffed76d24514b8bd0da6b7162d8d837eddd0e071ac345a49f8015fa4f06c3b3e303435db939ae629205d7e64bbcfbeae7f183ffc5bf8b4777bf8aebe71553de21d9a95c6e3f70db903f39679b4699105bb5c199dd0e60763b8cd9e97c73218c997cdae20256cce6a44aeda5f581f5a7d781dfd93e7e775a0a83a47585bb69785c0767d2437db66e13e150bc0887d2bc1fe818b177ee384458d98822c847a1ae31d88783cb49dd96b18e2fe146b0089e5e6d8eec08f7b86e2310805b871309524468a01ca64ab51aa39bb651ed9c07a915703559e981070069caa8b6de9d35034b671aaf1f6f990af596055ab7b873e71ae68d2dd30ab510d8e1bc9a324fb4b4f5f2d45c80497cd576a4cea9625e2e70fdea01fe5fbfeff7e2a5cffc2c9e3a39c5a40b55db606750357b4db2d58862fda3e678241cd59dd15d40248d84cdbb594501d46a6a37fb8b7dd6891c00ddc0559ab5ded1d76c0fa10fd95f3cbb34e60150ada70354469209799a0011543bc7d2e38b39724db9e2c659c57baf7f117ff1fff327b17bf03a26b9c2342b14bbe687916ca58146cfee6bc10b9c396598a6bcb2c18998fdc4b40485ad6a09af04a0b3eb5a08392e5d437121e702a094c2a98fdd4fc365f880979430656e3ef46318198f2ee8ec8fce3009b6452068e487c0f378220c27d48de0536b31ff2a09bcd80763131eb1406f888819e73cc3d0f9fedbffee115940348095aa16f38969fd778c13eb12f36b5e9bb6bbd4e3666ba82f43e578e644edab115e83b2ec5a77d4522040d04e9857ad76b6a3cd6b77bb2d3627825b37671ef8eb2775258e6a75b0573894420d21d96ac99c14e750bc70ed0cffe91ffd23f8c2dff811dcd8cc98ea826c2b3b6e2074dc455c31dc8ca676778504424e07563e46dc1e8263e138d0cf87be2110b1c71bfb4f6d5ae575deab370ae65470e3ace2cb9ffd39fcd5bff45fe0e679c19c76c85345d52d85841de91fcb88da85aa1d5264735deee3713cf240e7a8b1714a47ff892e806082875326497d60f0fafba54bf326374f63ff6ebf56f851b5e575abb3d733c2b17e18f1187f3f09c67e19217e8fd3168751d3b0062a5c7b10411b816221fcedf1bcc2808f50acbc3fbd61dea875e3bcacdef0a81613b88ad08d3f5db58be535c270c15379a5a167d34e59128e9aedb14b89b4724eedc07c64d5e1cfdcb9d90c56aa0a85a02cd5044cda9b108a9f456947d5cf923097052f9c6df0637ffe07f1b37fe1cfe1dac9061b1440174069d34866bcc5482486831ea6f43bf0365abc5ae963d0701ed6d0ddcee0e07989f49be6f8396834ae810ed674078a5bee39e1ee55cf4f80d4fd2dd67dcfb22a146a7dc0917c878c2bdc3c57fcfc4fff107ee9e7ff3aae9f551e161c4e0d131334223c93a4d68a241344788b180d53a12e9169c1cb9854cd0bb8524050809026abee682c358f4f35ed903749d1a72267a1a7a9eff711aed2accbea3634ee562548a367824fbb9d0f235fc0fab4f567c83fb66d0fbf217cc401025d54d85195dce9d3f89eed6a9a05e076894320071d9ef6a9c5d3fb5faf9c437cf7ce1bbf1f0255232441eb78b7ea6915de40566adf0da8a6d635db03cf25d0d2476bf7d7770283a553279a029eea64a779695d50962dce4f275cbfc653c279eb178544c5bed528b6276753b36bc1462a9ede6cf0ea677f197ffadffe63985171a695bb36156df48b84e1b84ac18f622cc3e335789c405809d9c370ecdbb1746efb7118e3a9f57facbfb7c9c3d5ee57a53da260937738cd8ff097fedc7f8abb6f7f15a7f3829c0b522263fa74c4ed1139679ea06ed26cac434a5ce6f40b993d0eebc2bf5d805083503376332f5b25b329453501023b2fa568e161bb36d571419b92df9a463a661fd85431fa865855bd4e63fdc7fe44d060fc7d4503df04707a31e76442ac187f23d81312ba2d42001c1720353891c4fc1cfcbc041ff5fa9c2de61708db477df593a30a529e68680a0c504a69d30887a4a9edf9101194ddd28ef6e76accfaa4a22cdce20e080453d316e8ddb8c35337ae71bae20436ec0fe066686b4718310040b5629304d744715e2ff11ffd9bff3a70f74d5ccb4036b5985a888d8c07046ac46995daee2e75f03ed4e017b2aa5fe863d70e6aad470d6a87a0d5cbfacdf38975add0d56a8b0ea35a6c9bb45506f74ae5e6b42c8060c1d95471f5deabf88b3ff81f634ef7917065e744788d6c55c85648fcdded12c9568e3268df708dd76f2893e69fd1f70c8998e39e3138f1466da2a0f05e15b36ff8a021be448a62885f2036952f28264c78f6263537c35575df0e3bdf42689412d7e0cc4336d24184c887ad5ffcdbe1248f8556ae81f37c8215d091d43b3642ec68ffdee7646be8c85d6b1208c4ec710ec33a2e00324fedd31397fa5c9ea4c18f8832ebb55f798f84b2709b75cc0f514dd6ca5da2de66f3f653a531b4941d140b4e36825bb72633f6695b2d714156ec0a3df739a895c7be7b07260566adb83309feec9ffa1378f9e73f83eb53c2e45308a5abb46b3d3ee260c05fec8b4330e27addee35783f765cace33d2ebdd7054e6083501b89d8f369696279163ed663ce829c0bce4e2a7ef5977e023ffb533f84db3713e6891a8624eedd0014a90d2486736b5bc423f3edf855d52628797401fb4acd6fc2d3388ea8f9981099ac4db62c0dbb783a4d0291c2e57ef7f3b0bc5a3e83d0541f34416dd917171c5f2b5c3d060ec58978fd4621e697da7c77e541461f04ef849828229d41eb0a30bc37d0818d85c567991c4562fab5f069080d86295fe212f0a66afe0ede7355a14b675698b6e0ebdb29d113514bbf7dbc9565ab0fb5162c75b1991bdd794577b873fb06263f32beb98e0b4a782a9487e258b31c17b5566c72c2b504bcfc4bbf88bff65ffc699c24e04c78a06c5daaed3e6c55eadad420c0fd77520a45def5d51fef035f8de920abfeeab3a6eea21efb4d85dad1d8970d92b5d76d21810108ece72e508194328a9a7aee7135b13fedf87c07f621572be6a9e0c6d982bffec33f88bb6f7f19a7f31627b3f2609949e9e569778e88ad78f858e6f84f69a2ddab9d77d2bff36f1724c4396d1a80dacde646df42ed42959a444ae05d2973824cf67b12e43923cf8902c4ee5dcde609ebeda4b6429b8b0abd39da5d3b2b5cbe7f88b3e141f17c5fe0fd49edbe0f564db3f08ef61d9b2e24fcbb833398c71f616c9cc78bc43e422446af4bcc5f848795703e4ac7a9fedd91ce91c19193857344a6e75904ee69e723886d106fc424d23d37db888e05b5eeb099136edf3a61fee1fac0585731bf10151ea6e34baeb5564c506cea829ba9e2cffc07ff3e70f72ece53c664ab2e7e4785d727e2cbeb16e1108efcaf3f4f82310f7f8f611e7e0cc6720ea597a0bdb05deb51d3477e172a0823b08840b140b0c3c9bcc3a37bafe2477ee8bfc1adeb8a695a304f826c971ba5046c360969e26d6892cd455c284caa5f529d789789261a7a934d29aaf0a265c9687f534acd5d7fda4c4813ef36146ed0c17c3223cd409a2b6452c85491e60a9e44b4405385241a08eb015cba76136988707cb973c4f993e058bfbe5ff07e4b3d138e62dd12bc569508ba12220e872ac23034663e049ec647a748f0080cdb215ac1c3254255a909d9b403e00e529e65515197d29642a5daaec8caa909aaf2546724a81fcfaf9c272628ade3d8e2ceedeb9827a0d49d956f7e20a0055db598562158aaddc16a755555cca8787a93f093ffdd5fc28b3ffb93b8bec998aa9d2cd5981c5c7d2adc9dda9868cfa52cfee61426f92ed4da350a0fefc0fef339a933639c17b775f690ee71c4e965b906e371d94f02c4fc82df0e4095be062b3c6f7def82c41d9a38125724a9b87626f885cffc757ce9739fc1d999623e016f43cb05f386572ae689971c61aa48b380f743162015a40d903740cd0a9d009d149a809a817432015342ded8edf39977beaa54545950b0c37422983619322974aa28798b74a2c81b05d20ef914c05c21f3823c0b901724132210de95ebc2120096600fecfce54f1fe5a3e0887c19f96e9f5f08637fbeff70d6c3cb488d60cca0e61f62857c6493300af837fffb38827a1cf848e22af75eb9d6188e3a66a73048c20d52406ad70544a27710e189dfcd58a914185ae970b46aa3f2de076a293c3d7a4a8aa76f9f9268854aa91bd16267c13a37e7194874a7d642a3e6f994a0f7dec19ffd8fff24122a4e442185ce578e531f4d73f6c36bd80f2b5f800011ffb11ebf96be38d4f78f83d12f0043ba580755222ee65fc3c5d53eba8ef5f6301a7d05590a367381e87dfce88ffc20b23c40d2f770b2d9e1e46487697385f96487f96487e9f40a27670b303d42da3c826c2e91cfae80e9023a5f00278f80e901747a009c3c829c5ea04ef7b14bf7b0e47bc0c905f2d915d2b52de6eb0bd2b52df2f916757a883adf879c5f613abf443adf02679790f32bccb71686dfd8215fdb42ae6f31dfa848d7b690931d24d39e02138e512b8e1099783450c6b823ce9c97fe5e4172175d70e64466115b6b0f8ccbbfb68ad1f6881c268e16b627b9d49e0ecea091b9a9d998edc490e08c841c90556d07661855c9ecd42844798c7cdb3b52fb48052b3bdb9d2192c053b8138f5acb6af74ed48a1be767389d81c98e6d6f233838fa64c385d7738597449f89eb49f1e37ff92fe0eaab5fc0290a26701723ebc543541a33192a54cd7866a747f711dc98485d9b1a0446a167e008de1fe348d5befb0966e39db4411381d5cf7fbbf692c27787569fc43e70273fd6dd341c112c4bb13b542cba1fdaeb9ea2edb42f459205d7ce0a3effd99fc3173ff79378ee39e0fab50b5cbb7e85f3f34b9c9e3fc4c9f9439c5d7b84d3b38738bf7981f39b1738bdf11067371fe1da531738bdf510d76e5fe0ecce05ae3f7385b33b0f717afb014e9f7e846bcf5de2ecb94b6cee3cc0e9b31798ef3cc0f4d47d9c3df308f3edf770f2ec239c3e7389d3672eb179f61227cf5c62f3f4054e9ebeb2e702f3d317fcf6dc15e6672e70f2ec82cd5315e96cc1a23b20ec55c9a0b31777cffad361b4398c387e3fa0a6bd8d30d281d72986b77e4e09f2914f7ccaefda4172020d15e2cfb560f0df23633838e13a53f60aedc785112356f10c2a6878f5c349ecde90f7b6132e9ffd347efb3ffb8770ffe6c770b19b70b515e08a9bcddc9109b65967d56091e6784324bab467bd136cb38f547346b9c0c73ffe149ebe9d797e4572435769cb96d93a9bb8a3bd844e7d0567a9e20616dcba7c0f7ff0f7fc13d87eed8bb839094e136fdd627a531f833131a5d48c95ee2aeea34c326bfd51bc35825be3fb58fc63e10e4ffabe0f87235207244dc541a49a3daa149e50266a531313a08e13cfa168c2c536e3e9e73e898f7ffc3bb02b19d0dcfbdd10554ac194fa46426aa18d9c9ab0f2692097efc3c055a8bd8a4d39010e44629761a32db50b0f434a76a460e6b44e4490cd13543717f8c2abbf88afbffe45a49947fff9a0ebfa40731157a06b1f7f6fc079f4fd012b221ffbf8a73855b78e041cd9dd620d1310a370e844e461ac40b2bfcea46b61e124d3c193d73062c2d289b02300da007632e3fe32e3f2d94fe377fcb37f08efddf8301e2e132eaf781441aab447785d596f12515d2d6145e94955bfd41d44802c99567c5d707a52f0c94f3d85938d42cb62f3cec4ceb4253369d6769ba2d585273ca1e25a2a786156fcc40ffe97f8cbffe6bf866b53c58900b3807b25124773af17ebd30d8230dcc7efbd0bdcb6d43e59308f1f1c8545ebf441831985c1f8ee10191c07be3b44036684b11d5eff944cbbf3d506af9f6f0d174ee7b4b9450b969ab0db092eb7bc6453aba09a062975df0768052e144c2bf36b206d64842fe37a3c8481317ad4f61db30c4b299924e79e95645a2884c6cfe99c8650958a9c83b070bc5725ee5ab903fe8ef4c7183ec2a178a49b75fe71301ae3a82a6f2473e3d95a589871270a8771ead12ae1614e8c4341ad92fa586131126b13567ed007802d263c281b5c3cf329fcb67ff60fe1de8d0fe172997179c53b28b366de66659d57cdd02a42eb37423bbc7d24603b1cc5083d4151f512cf3e7b0d1ffef029144b232a128ad52818e4e8949378400a78dee46dd9e2ced503fc6bffe7df83abcfff126e6d12efb4d08a396fc80cab3cbafdc77f8f9dbaaf391ca396c3e9be59c2c285fb3ef4faaf88ad096a777e22be781c42e755c0e6dfd978aff4f46ada9b5abf2eb5d3939725ae59b4f69b66ea8387d1831bc97d6cd750378677880365db1869fd462fdf7e731b523677706a2600afc5d4b4ac36ce39f81dbc2ebc9aaaf14d1416acd7e3238ec26284e4ff45f655e18db12391b677b70d84f5580c5674b55160bf2183a010ce4b633cb5252e311f071f6545fc74249e95c97ada5abf9a979b5d2a0bdf86eef7690e840b845507f88e4ce165592ae6debbe0fa8d13d6d35463f8463197fe76d55d94c60020e0d1fcd7a78ccffdcc4fe2ea2b9fc7c9dc2748dc0446bc3522361c4603ad6a5fbde8a0f4d56f7861983f7d37e908f6dd46c516baf7fe6402c440f011ba90ebf558314718f57d7485b73508146a088c27d27d3a604be0b51670635e65bf63b167cba75c417407d4c50ef42d105d2069016487aa5780d086a0c22966d51d358144272f910ac98a8aa51967342db6bab1633e720549050abe0bb690544cd55d20b900b26beedddee6d6563f7fc5406c556ce48b7d3a380c63bc27f5a7d723d2f11a48a76bce35781c11388c820407be472218218645c41d7a1fd347a677664ac1c14bb51f98eb206684f334aee2aee298f9d2e36c66c1f9a9197d3d9d31a9e729d28faca31f0747944d4ed84071a6053ffe437f09b8bac089d05f24597d7d048bedc163f0ef203ec28607111f4f48ffcd80c79511ebe4e07daa369df5781e06b35bc4b4231dc430e29eda9c96422371b503786db52adbed65cc82717ddac847a91f995073b7eb265451fa6634c098dde3b22c3e151515b516ee17a90c5329a861131a9bcdadf08f83d88763fb1d46fc3e09c67ce27bec87311e42dc41581049488928133a41c118c3cdf16e356f1d6bcb95bda3e991e69040d5d7474d55d8ca8aa5293e52b393e974657b42940647470e3d31134f38aec29bb54303cb622eda6ad7f309fd299a6a59e9bce369aa2e6db5c4119614a875c1b5b313cc99b612ffeef60fd69d5576351aadad15592b4e73c55bafbc882ffded9fc5c93c212b3792f9812bc2a6d89cbd7b42f6fcadcd161e0968f5db4612d74cda3914067da4118c1ae0e3608ca7c2d1ce473cff3ec673f07a2670feef9ec24bad9cefa764421bc680eca3045e1405d330bcdc26a43d5f3be53a67db4b92674c32614a33a6342367c13c67dedb3125e43c639e4f30e70de34c1b3e297337f07c8269da609e12e62921e519d37cc27ca71973f667e2dd25c227252b7f9e9072bfb725e799a78481d310ba2798fdc5689e7dc6c7fbdb4faa737e7188f42136157e9cc6e070ac7f1c22ff781d22f47e3c046dc4a354f4c8ecd8ce38bdd3a20a75a8f67d24f4efc72ae5aaf518c7e7890daa923185b7716b50ef464889273189fdae8bed2aacdcbeecf351171a0c575cbb7e6a4baa9c7b6ae1d915eee51aeba7cd005cc84f58702367fce28fff04f0e8214e72c2ec38b37ac41126b6dba1e3dd84c61123734cc7df6a0fe1fd11d57e7f4418eba67a688ab906ef7384b6c00540a3a16e306ced150a074f1f71d0f2953e85f17c25d062ac2fc38247a8d361b06d39fe73381fb4e7b5f62df27a799dfc5cce55bf84fcfd5a049f7ec53ac4368eefdf4c88751bdf635b0e4117e24023ae287d729024ea56e80327ee88cd25572b276e73b07b22d8f9ddddd7ed048e102766da0ac2682502373cf200d60eadc34aa5b6e35a8f134d9883d5eaa317af0ac832b5b322fc4e8fa4e65f61e72da6049c9ccc7648946d55ae02a9c44aec6c076fcf24c009049bcb0bfcdcdff851a0d27ed1883208571a54e974843692761b4235c734f60d97e1dabb11a3baa61634904e6cfdc4aea65e0b1f3893bad6c712cd5fd496882dbf48c01e5724f84224eb5385e5a7e020e1f9129ce8e89bc27aef6942abfa9bb046bfd704c69cc90ea5619a3060b5334733529a90b03ed059ecb2e79c73d3f2fc9baa42d2c4c7afc7b03a5328f47e4c53a6bb38b86227b0fad9192aa874f0e3dfbee190c2a7df14a7c2aded8da60476878d09643674d5a77c4630cd7c181c5cf87ea3e07cea74d331ec99ae80918ebfef4bac08fcd68b5835e089e9d0e6ff248c60e43c44b44138648b1f0d69aa614f887674f3b25c014cf8f038be829c134e4e6caa24dd425e4a59692370c96bc42096f7460bdef9fa57f1ee97be80b3931939ec56f43a7bfa46a4616469751e18e7989dc3e3026887b4443894d75807cee13b787c1fc157655954b7a0c734f1b733b39a26006b834367a09e7fb19da0312f84fa787cb7717878d410fc9d7970fa18bfa984b34d5cbb3017fb31fda86d78ba585e4aa95df1c09beaed9b0d7ac9ee6c6579daf828d69f75f5b6f2aff775ecf31162fa98c7af05621963990981e98e436f1c4c7e39f82827073c03ddaf7e95bf6b27074e4c729046a01940422db68eee6a9cc2d4ca4c2bb2ef0b71622e055a4adb3d8b0a9edca4bc795bd4d6b4ab72e358a1eb715b1d51e0ec6446927e72f85294eee2ced06647a976cb58fc2d65c159127ce1effc3c70ff1e3278e2b72a0ff1699a57bba96b9cb37624ae3b2b7399ce340fc7b76b0a2daeb9b4db0b056818895c036873e6565ee209e708d46ada0fe3a53d4d215acf5bffdb480817484ddb4940605ab5733229ab3b55f9d183bd5e6478d754b2f922b87314f323c38bf8ea56671e6a6d21bf5a3105ff96cefcd96e6c776667dd9068a74b93d55d05c9fe35ed03d934169691b2d01e35f1063531bcf32c0533987aded617ce9cbe6709032d8c1a85b8c6d53a25351afdb5c28af61a3fb3efdab0cfe6acc191edbf5bb813f5305fc65ee37ad83812b113578a4d033d3037774456df995875752769df2d0b6a0976cf474ca7d6099e1e208139f16508add9bac5f9f9291db75429acd8b3ddf86a02437c494f29b0449586ccb2c5dff9e99f025069af30b59304dd6d156c239f88eff83db63b0ae3c741ccab098723dfe1846bdad95807980620da19728ce37d75e8af98f06f5eaea13ffcbbc78f10b50e1ca0ad310f587ffa80e4f594a025b87059cc0f02a6f175a1b38eebc653a7d5d8f6755cc673fb468c17d389c86ac52d7e87d77fe4b703f8f6f788e711f7bf1e18cb53e5e54afd2558ca13faa8ec23b48fce1eef5005fd6f2c2c563ed99c56ed3c08b8d039d4beb08f0300603796539af366eae6c26b4b62aa3c4f0230216ef76e725476ab3ce046d748902234a3e6049c9d4edd99cbbe170d2b3585f68fbd834a54b10170f9de3d7ce5b3bf8a130864f17ac4793d4769b191b78f3040d4e48847122399cd91b18683f8b3f47e8664c733f36c7d665de5df7d4fcd08aa955adb5089d87fdeeffccb76f8f2a5edea068c2992b22f55b19ac3130f663b5a092f352d64f0bdd9a3b5ba3a70a68f9006c9a730680f71e2f5f577c351a56758026d622d1bd358fc2fb51da3a3a065c4750441eebb9bddcbd85cbe9dcf5c6bf4bcb4f1993f2628dda6748c7fde27387d1f03b741ad6d1681084682785cd8a1c27a03d7610e6327c389c4a0865bd11dfa7b1869bd1cd318c63c6065f53314431da2bf831d37cb721527a724629f86685d0b48550a89eaa77bc308bc546c12f0fa4b5fc772f71dccc263f0ab111255ba3e9a39441c8e782101b3de22666537b5f51078f8d837feee788b71233442b46fcd0dff409f398ce1317e7cbc3e63f975b08b781eac739cf8f6b2469cc5faf906c951a8ace2591fb820519fca84a9758b6f1339f1beb313bdc7f2bdfec5576a72e20240b883465cd3b281aee142886bbe4721b10f5eee37035c68c5b68cef00d69b135d52f5c7ade6eb67358a98651a8823536744196c19871ad93acb983e86afea67032f11685309b513ae6abf2c08a6c14c023aea2c3b5b15a1c122092050d30cfc5a32233e54cc53a217b739c20b00adcbaa6eb59d80dc3b3e654050719a12befef9cf01971754ddea62375e8123a3088a7920c2f096b8fe407c9b36e7782410f7ee14c4bcd6da81ffe6ca40d762da4954cd5ec4be75f09f6e7d7737e64624a6dac371bfe771bbee27af67f79fe9206653609bf9c0fc2f1ac309477ffa66baffc9da0fa5ba7d487b7bdb1413f4fe5485dd254372891a31eb419c02acccea5ba2cd626a37b62548ca9094a1c1ab384190c46c1889f61101ed18ae9d24aea5b7014205ed0a4aaec610672bdb8a69d5ed0982903c789c4f8ec12abff078595140c0fa5ac26ae76ae8f6049de8d6d27a04dd5ba63b2c0c221c9394635e2eed1a24e1ad6082e6eba1ca4d435e22572afa1d1fae7db43c2d3b5dfa3295831fdaacaa383ddd609ef9ce387d648b4b605e46767572e12d6279b7c5573eff5920e766a81bf194cc3adecb388e1b5a657b1d2448fe9876d4c4e2b7d8a7fe77ac97dacd6b8bf20a81a5f298be5da9d8553bdc47c07e483cbc263ec87e45a38dec41a8d4ca7c0b148be555b4726a67df639ce26ef5f6cdfd5b4a292dfdae2cedd92e3b541316cbb2b4dfab74cb82c52e955a163ae379b9a5146c971d968579f9efdd8ef9c63cc6f7b2f4729c263cef2ec00c0f368d18fb03205ed104e09a260ec5ffff07c4f29bcdc2218511a9ad26f8fc4da8baf92803cba44bff8e0c8491ca6fb43aa4698c2081b89df8d5b6f9f6252cae9f8baf9a988621ad12b429f87e0fb72f2411243b0343aa0995a5741b87953b4d93ed49e090249565aa0a6047f4251bc950b5b5382520e902dd5ee0b5af7e997b03ec809cbe598ab73c25630296cb96b73c9d288cd9b836d0d5e391803c7e7f57a09d24cdbcc5773386116bec8764063d850092a0794211c14e81521557a5e0aa1494aad82d0597cb0e8fb657d8ee166c770baeb63b6c770b764be1bbc5bfdceeb0b5b0dd5270b5db61570a8550a9586ac54e153b5548ca60d79890b2a7284f1f53e1c96145cdac92bb5f0ae92d41256157584e2905452b7665c1522b6a552c4b41b17cb74b31e6b7695018b4aa1dbe5c7dc049823c4ff4d49c26e479c67c72d2c272e6a5d569cad86c36cd389af304c9b439f10c3faa542e2ca97de4be755ec43450d3b0ac8f9c3e558daf0c9a86f0eb80289c225d21e42f1ffbe8270f14d36b1289d011e9047d94e12d47ff1e55a6183e424b1747fd24cddfa24051d2060f76332e6e7d12dff74fffab7878e313b85c265c6d81b22bc81574033756f78e4fe677415fffb0da92d82b9a4df5902b7cf08337f1cc732728758b84e2ca32aacd69bbff47c7434e152793e2a9b4c5b5b75fc51ff9bffe33387df8164e761738958c39acd5b78e69f8f18ef2793bebcdcdd7411b187aea71785c1313cbf48d4c4ef80dc7e66a8e9cb0ad15972561f1feb69be773ce6d535f3befc38c887e5f0be944219256532cbf8aa1f5c7384afab2a198ed22a8dd22fdecd41256bc72ced4b6948727c3e806a0d84d765172321b51356d30255ef520426b6badd5e6e2da96b7fde800f1436a9001bb2ec1f3f1badb6cd53c7d4d03348f4dc72bdb46a3ab265e4de8f8225d9abacf8bed6c40e02649b6c93bf300ab1ee0b76330d28f0369632d8010f8d0d399b0385699756a1716de29f00e0fc2637c07bab0182b7310e2c86aa31da52fef5e5864c683dd8ccbdb9fc2f7fe9effc74a586851a442cd2205550ee08955560060a74ef9fc51842764a74950f5021ffbf85378ead6062a5b6a4552cdeb326169b74e09b50e63bc248a13d9e1b94dc5e5e77e1effc1bff47fc379bdc0e9f60267f30609a625b89f00d0f0edf5ecf8f2698645b38e6bf81da04a9f62ed0b8afe1bce5036dfe6dcd7fa548022820b49c8b79f433939c1828c05c27d2baad065b1835dac8044e699d26c5a129fa4a93b86597f26b3c9c0ea242604ac521091704f2a3d2eab2e4d0b1cdbedc64138c3da6a1e0539dba766836a7e276247f9f9ea55c337fd6efca6336a917d0f11354b69471010d76638b52b10593e577d5c3857134ab52e28758ba55ce0d1e57dbbf754dba050ccee95436779ffb4fab9ed20f4e9fbe2a76f005c388cd07019854573016e751e3a68c8c733612799e14bbb01d4e33b6bc429ca63211c5ee3c24244b0e88245663c5c367874f35bf0dbff99df8f87d73e8e8b32e1f212a80b1dad664c1c31dc96e0234e3bcecc91c2036c60752d284879874f7dea599c5f4fd07a4986f5e3e0d26408657ed5f6cd00c0664ad8c80ecf6f167ced7ff82bf8affec8efc753278274f9009b44471f4edf04739e6c945c13472786ae09c4ce1bf1ef103b390a8b5150c0f2a8267472507b5504570abca7c0fff15ff897f05dbffdfbf1eec5160a1e9f0fd80950a89062cc602b483057790a4f6da241a46f79f6f96eb2d5068ee88ca9b6249e009e4c455d858e51965eac3d29f1042b2e0527def4568565b73a70aaa8dacfae40b5038e8a1d90ac76500d00f1d39fc07c53b8ee50d4144ed352aa4f679dc68dde45a86d894df560d3c6dd6ec7edf19b82ffe84ffd7bf8e11ffd4b383b9fd9b7c32edb5685d6e74e0f085ac6df3b61f124908f7ff493adaabdf04e78114622aca6ce7fa39a456bac0918d814c31d8222f17b3c11ee71b8aa090f97098fae7f02bffd9ff9fdb8bcf9493caa131e3daa9085a31e671aca1aaadaeec4de09aa85da40ea4b765500c90ac95b7cfa373c8fd35345952b008aecf79a1a4b24b81aeed306c5e92498f3820f9d009ff9b3ff297ef84ffc3bb8733a236f1fda85c8d13d394c815678f61f47a86088bf4f2cebf423decd22d414835cbb21b9886049096f6ac2eff9fd7f18dff6fd3f80b71fedb02ddcada9aa986ca4cdd54f79e2289c2af193a73eb2e7e0c79113bad6e0fb614ac5945976ae141293b0df26bb5b234b82d85e18ea75bcbd2c2ba74452d987eac2431827693f0a004e67d5b686ab428a0d5fd67fc98445bb49cebc7c5d4838be277798520e683908210abf5620506dfb0104657789e9ace08fff87ff16febf7ff9bfc2e9d9849cd7cbc53e4d06601211a13f3b508bf40e359c1ea5875f1f8cf936e5fc10ac18f64045bca1fe3bbe7fa3d019d93a2e485cff4d46b372e097fc746bb3da4882a84d589d625cb5e1d5af3154b565d7e2aecd26a08c28ca625e9cb6914955e98855cdcb4f00985b7512c5e58387a0d12a21856b081f8f9bfecde38fcf31f00d7bdf08a4302776bcaaf2868e0b645ce613dcc78c7b98f1ce4ef0ee92f0ee32e1ee6ec2dd9271af4eb85b66bc7325b8b764dcaf33debd4a78f76ac2dd6dc63b5709777713ee2db3bd4f786f37e1de55c6ddcb84fb4bc6bdab8407db8c0765c67b5bc17bbb8c075719f72e050f7619f72f81fbdb848757131eed265cd8f3709bf0e82ae1729770719970b1153cba4cd8ed265c5c092eb782ab2bc1d536e1d2fe2ecb8cabab84abab84ed9271b54b58ca8ceda5e06a9798669bb0bb4a58b619bbab84ddd584e56ac2f62a637b9571f948ece1fbf632e3ea22e1f29160b9c8d85e4eb87a046c2f99cfee6ac2c5a30a5d66e86ec276bb98b8ec741efb36d2897f8f34d34ffed215bdfcbd00b1a9699c0db80863047569c2caa85964a3a0a8263862d89869ffbecea7811d06129114a5962fbff5ef749092aa3c2b4294fe1365c7dd7e85125e7c9e6b9b82eaa2e68dd8a74a8dd1ad236ae50968aa62fe1a7e83b93de008ed6af2c8f06acbb44037ce5d3e7c0498aaed8ce85a81a5b2b92d751509f613c6736238f474e8fdd50da12c8f6538ded7fdea230447f51a96302b88c745816d49b85c040b262c75c66ec9d8ee04db92b0d38c6d4dd89584a508ae96848b2d70b903169d70b503b63b60b7e55396093b67c45dc6b213ecb6fc5d968cdd56b0ec12765bc1ae306c7b25284b6acf6e0b2c3bc1b26338ff0a9605a83b81d48cdd25a0cb84b2642cbb84659750960cdd65d44550760074e2992705285b8596845a12a73645a045501701ca845a58572c19752ba8bb84b21594ad60b9e05fe88cba156caf14652728db84bacb4cbf086ae975dd6dfb00a76ad376238bea2b2f241c7a39370d9b91b851d26d431df6f8eb1b84430391971dbf1d3a31bec11e631cc8d421663aa61bc19155b1d6001c9c511db1f13b9956a0959707f968ee796649a8e156b1a851881bf3ccf8e679fbdf52b83ceb61aeb1f812b298c040f0df505fe2555e89acaab8bcbc041230276e6176105b951971e5170fc6b0e3d0bf7967c64e4dae2ac7324c987b9b63db633b54a93ed3549750aa60b755d42a2855b0dd55ec761597db8265a7d85e159405d82d8ab200b50ab6db825a727bcab6627ba9a8c5199d4c567782e5aa62b932a66d028042a16e15579705759b504a170c65615abeb35c5441d9295413ca4e51b75e9e72e543992faa60d916e8c275575d783c812e8ab2add0254197042909b528a737054c538052045a12d321b30e5715cb026849285b00d6e6b255ecb6155293790e2896ed76d557b11fc4a63bfe2dc61b81e16b81f16b05effb43a0ca29abd72535e3e40110191ebbbf2205cfc0384a47efc271148ce0c7d7c1883b220d81590e218c718b0f59b4769bd405f998f196ee24e373cf524a586de9ede89715998002351435a71a07afab8037b38b6d3e73db00a7248a65d902d9eede3464bbe6e0c2d9db2622bc1703418824eeda6c9a41c081987ac87cb4e1d971a6e658e576094bd5f6d3003405c61bce344cd3e03850b59bdc2844cb422d6cd955e84eb05cf1bd144ee74a516caf2acaae023b05768abae359235814baad7cdf55aef62c80565e5aad8ba06c81b2abbca7d6353dcd28a562d91594a2a80befb12dc5354232224ff6a6819b8ce99b3b05cb5279ea77add0a5d2565d01dd550a0a3b6f22d99e0da96c3f2a0509e99b53cebae3c553a514945d4135c7aeb2aba856afb228ea2ea3ee00946475a2a3d8b22c368db5c1219c94d5e8df96e5d50da78a152ff9de2437a00a89b5fd66fc7d18f908e86947e879d0fea37463e2401947bb637ffd770c97a46da520c639065120785e8704553275184704070d4b3b2cbb2b4c899b93244e136c6ae01a8a6a3fcb82f9f7d1d5b5875ae9f62d22ab437ebd0e1e5784eb9feeca2c40b319b8c0f2f2aaf903783b0fe1d4dfc7b0d8ee318e98f019e3c63411af9c3aeef74b14102d3ff767a8b50987b2d0351e35032591392a50b73cc6b0166059c8605232eaaea2d8c85cb76462b511bc2e8aba25732ddb02545e0a4d27551bb9777d54af9e6657fa686f71ab4f278a3190269b92867d18ca230e386064f695dd4e87ca3d3fa4355bcaad621b0faddf6b050a855116415d0a5761c02327ab69299cc600c5b499ba334d6647015a9782ed764bba345f15efa73880c4bf4e77b12f473a391436bec369f240fec7e090d069779d46827389a36dc4417b6ae58dd215f5c0069f045be4b2670d871a71082838f7e3568159db2ba0402d5bba532b891c5581ca796114387066d3c253a08d78a36476e9aca5727bbb8f569685aaa21645597830ab97e942239b3f422dac28db4a871b55aac28e677a1af67679f91d14f076597ae6e1716d4eebd38b70f215c0b9659c5f1247413098c07501b4a281ca25c95ad8f7b4d9d8cd6e8be1c59815f610971c81d5ce4c4de02964fe5eab6b9036dad7ca4ba12997b02c15baab28973b005d5ba9155cca54da154aa1865217d2652d3cc51d55b0dbf5e965b2f34dbc4ca08ff22e4854fda8c5a9c731d5448b9d16e6f981fd5a2b200b8f40a88b22c904ad304166779698ad4c170abfa4b4573c7a78092068bfcd2618ec1762575786270e0c0e22c1c3777cc2a0114183c000c8632b3a1c8051235d0d922b8287c7384e5c2156fff598bc0ec1d818070f778d870f00848b7cb462fbe802c9543cd58a5a97b6c4d6b40063c46a2384238cc6d2de3eb76f788dfcc21affebbf0564fc5ab93dbd5600a5a2ecfaae56917d8b532b77d0220ee120e2d0bf47dc6a3bd1cb6c2a7b7db286986e0cdb4b2b764993199d45681fd29d4de7ec00219e176272bb58d84226ae0b557e6ee2e2c5d330ad409762c7dc710a514ae1a86cab4e294d283b9b2e98919ac2854c560b7bb8160a0a0a6341592a99b6d210eeb8d152013b7a5195ccecd30ad860b82cbc73560b78d4a23971a9fa517ec47d29a53992b1bf8907c7174c68d2be4161c74a245c5c5ce0e2d1a3d0fffbfd7e0c46da7912fd1c83316ecc2bd2977f8b7f01f48b9181b5744292be0a3154b0d92c1ae8f03c1e460938c248dcaec188693b49009405db8b474d3bf04ef4468bb2b3da1ccf8483543f6589edc9ce14aa3cb9db46c8d454d6c4f9f562d6f2857364ada635547a7faad8be17556c369bd616c79d6f690658df048e0c15e66f11765d363b4ed01c56eb567e7293efb5d91302f6048d09e6e8c67687efa18ecacee67bf5952431d59ed38552a83dd5da6d0c285c91208ea87594dd826a7b307cc4e6e962b657c7a72695d307802ed2d59cb5ea52a0bb429f09156011ec78a859b39fa0a09da6069e09de060651c653e5b44277daa628544ea9f170b732193cdacfa819f869f2cc977e40ee63c27c5d282cbbee295a2b4c53a12604000f1f3ec48307efb53ef2c377187fada14788bc107f8f6138c0e0315ee45f8fd3db6a3ced719c2e07d8d76f0cbca0b190f70bef275d6ce808871a0c633447eed5a38710dd3537598f534aa111d51092d4460c11a05664f03876d892abfb4f88ed2684ed2cf527d6932351df55c87a7634a63461dacca8d0e6e929c1c839aa94c7f014ed481146bc8ce1f17b4c7fe8772396c1a652166ec797aa7458b251566c6eeecce64c469b821b0c7dcb7f5fb2e67e1d452aa0f7a7d906a8057084e7685c9a20f2f2244c67a88158f636e5a1d1938283b603cf9bda84dbac54bd1d66c7a8dc20d8046ae5ae61b751b84d219bf19b834ea7150ac03e456ad39e0240056a53ab46ab978f70b5db0289a25a6cb03c847f87b18f8f858de071fc6f1482639c4310eb12e3a595363180d808ed8f8f48637c195523b5b975809198c7df23c4c6c578aa2440d482edc57b48ea17c390a0caa2edd83a3770720ede0fb1d102a492391e99b14aab40c0393b8d585459fd04f0f87061d18ca77686a7a8dd71a282cde684d4c01ab736342d686cf79ecda2872770df09b795f5bb3ee17b4d060d4d55c9cd5a569ae2385288acaf4df43012bc6dfd2f668f30a640cd9e35b0701a60d7bf727a02b47d15a8d4386401b0ec204be5b592b6fa2095425c0b3536b191db19da7d5fb89a6123bc19406bada876db5c358322aa0921559b1ed16ec3298dd9570223c4b2c48c9aacbf69774effc23ea580ebccede7b6ba26e3b4a735f08d092141c5a3470f717575010c27d5b32c7307181878e4ab0887e28e4cee03d3183ea61df91947e225d7b29e046366110e658c4140f8f718ef509a4330e64f2367c1e5837b98b5404ae50ddc368aa478c25558161421e395c29bd3fd3b2fb1e56a0655671acc7a5ab34d1874c41bd39a4aab8567405cbb71cb189a9dc5c1b38f20fe3be6376a1c1eeef135743ea18747fc622094278197dd08d3f047a15056da03991040514ec10a85abe32a29ddb839c2533824d322b23156f61995af82285a1e64f86e30ade6765d2bcb774d61c5f895c70fb8c0401be9b9192da7a931a2569bb62dec5f589f3bdd88b8a6d13bbb2e65bdcaa536857281086092c904bbb9ce2ffc4677758e1bf7efdfc7d572657e3c8e4842ecbbf70b917e9c0efcb77f1f69e2d70b291dc943646d6d7538245c7cc474184f9b3e54d1d63901f6de4332baba864355b360fbe801b06c91a1748072c24fdccf416f02dedb5a952aa4aa22e50ad56247eded204ad706b11147cd82cff9a9f56bb56534f5e53b2316631a55691acdaddb7778eec5944d68b0bd4b5d8ff60d6c8ed8340f7bdc9ea1486d131ba1130478eb6b13486cffd4f6b1ac20d499b8a5b02b2e782a051c85630554689c3426ab4be128edde9fb5025094b2e3146e476f5a67789f52b84d81d1690b609e09f0656ad3443c5c4c0013fffd802396490367d3226d5ac1eef11becf830dc684d19df05a36b9d705cdaf4c371d5a617e60b81b07cae85f8e6b4b41f88d3be0f0c7cf7de3b28bb2bdb60675bd80df6353f27bac7839713f966e4a15f1faceb7080a208ded8c8e8dd379df08d56cc3ba931f5903e363c968be074458da120276077791fb25c21a1d8cde53e52d9886b5908ec7e9094560898eccc8352762d4d2985f36fd8fcdbc2d554e3a41c49927247a40f426e602d4571f3e9a7813c61379cb11847fbd8be4654614a71e86fec0ffeeeeaac438c730c228e3dae131e7c946d3e04a65d2da6ce1bc36a21f1f894c535031a81d54676339056010aaf6da0a0b5e5554d109d6844d6ce23beda820a4899508b19940ba09aa13b812e135033961d50ab406bf71ac592a096466482563a01269900e5ae5640209800cd806668a590a4d64321e527aa35e16a7b88ea529a1d20c376143b7d87fea130aa5014bcf5d61b80d1c0213ef03e1979e21878df8de99fd4f7df28c4bb640e0a8b4ed41c5d7d049ae296e1a8e698c7a18304eb6a6cfc489cf16f8ce3e97cf4f5342eb545151314bb8b07a8bb479856a3b28d0820718a6fb26a864c12b0aa92889a7f80da92a862bb5d68c758943e0b76e661028543f328ac307b45afdf5214d76e3e0539bb86aa764e8675284745347cfab3c285ef2c8d78716d800d0904c1babb6d060157c453d7ce56fdd076cca2ef4b097d1397655505a9da5263a557a70b806afb2a6aa5908439409542e6554d807900d6aa40999074067482c09938019a2198ed21030b2648e1d5941cd5590fa902ffa7c5f22f76008d4f9f2a1fd87bdc6e2354e4380da289c3c23885e194d2ec3092a83572d68b64532335a1214647226eefe2f67768e1ce59ce99002c78fbddb7ba5f525b8d23bdb5be121f00d8af1162ff1de2995f8b9088f4710c62bef2d18ff1a42c6ff41ac6f763393b81dbab8db26aab008dc983da14ffb65c0e84ab1b34c9269c5854e03e4ef160fa007ee09ffc17b0bdfd1d78e7ea1c579715aa99c45d28bf6873e0366208cf9e4aca436c5272ca21d4ba40f216cf7de0069efdc075545ae7283cb5027e46424a80ad76485248063673c2c906b8352d38bb7813ffceeffbe790dffe1acecb256601e69531f109780df88375aaaaf2466ea0a9b02b0170481db57c7c5f88e3b16fade77b814221d861c65b97c0fffa5ffc43f8ceefffc7f0d25b57d8d519bae4e63330c9c4dfa6716448f37855db7097ab55ba925b53e108aca5b679bda80b405ba685c507203e5d3423a76b771ca929b199173581ba9039019e35e10c900def14f48a52774c93e84b22764931ea02c10e9ffef40b78fed96be6a16a42d9fc2fda20a9c09c66bbb386c6dcba1424379a56da51724e9c72cc57a8d343fc1b7fec5fc62f7efec7b0b9618e5ea25073c1cfb6d96fec97913f4678d2f72781e36935255e01ed755418cccf0203e175d0f6345f87d588c58c98745fba79637c641dbfc7f791f063789be7aba2528f45c2022c17b87a701789d6380a042738a18d416c0ae2b68664566f1257578bc5f688d445b9bfa15a5ee68ce5760b8e5e15aa46c89a20c8f4dc04505570767e034f3dfb01140d6aa68db0e2b77b0d7dec6dd6700254fb26146a7e6b383c7e703ef2a93619d1fc140c6f299c2aad82e614d5e7c6d4324add0142ad216b425620d704543bd4c59637c56c0c6246ca66003643e86e57b0bb2ca8b6296cb705ae2e2b969de0ea52b1bb546c2f145797828b478a8b478a470f8087f7150fdeabb8782878785ff1f03e70ff5ec5fdbbc0fdbb82f7de05eebdab78efdd847b7713de795bf1f65b8277df4e78fb2dc19b6f2ade7cbde28d3780375f075e7bb5e0a59717bcfaaae2e5570a5e7f0578f5a58a975edce1a5af157cedab3bbcfcf51dfe7fd5fd59b46ecb71160a7e9139e7ffaf66efb5d66e4edf4a478d65810c026c8c8d8d6d0cd860b886c2652ee336e38e62dc7aa93b463dd543bde8a56a8c7aad1ab70a0a6e55dd0e8c01c380ba06836d6c0b5b60cb962561614bb27474fa6e9fddeff5373333eae18bc8997ffef35f6beda363a0628f7faf3933736613191919191919f9eaab035efac65d2c17e3ed77c85c6392ee9d717020afd70922918659890e9bc52547a1a7727afc66ff2f96f7f0eeadb7918331219f04c2386239b1bacdc8d897d8393647904682bf28383db4308eef4d5541d04aec4755b1b6704fe30df0a5ca2403a8cc48fd9b5104df66069ea60d6f414c2915a2a08b02ac4f71f7d6db763e840cc10727aa725c4c17a1924ad5ce74d88c956dcfddb75157a7abb29d46edba2bd6c67a14aeaca6f80499c7901598ede3d1a79ec52a67a833a589997fabbd453c25b4b845852fc7bf4b0baed381338c1df8abcbf534d4bd98cd88d5230f0918b8d30053ee6aa2ae42cc241e59ed001699896828273ac596249205113d9d2783cc4eb22d33d0216a07c9be049923e419a033843c47c03ea2ee23c83ea2ce11c301c3c4fec6cb08e100512e4170802847505c429423885c460c57d08563885e42d0cb08e104224788728c104e10e504215c41c02574fd65f4dd3e19bacfec9c4d11edda484a1bae347545a59d5035f270fb0c119e6e1651dcbe770b37efdc44d7d1a9af1803f774de0fed1870980a4313be2bcdfb09014d2577fddd082bda5bfeda8a3ab1967ccbe9baed35525d764de0f5e01cdf474d735000698ddb37de8268a6c35461baa00035665e677e1bd47f95f2ca98460dc350310690e0797e8075a568c641e562af9ac56052e074001e7dfa59283ac0b4ef1b0b6793d4c8bb4c2cd5ca7f883334a53453f0ee78361d46015fb654fde3f97878fd2b61c5e02cb0a56a7e1d4c82725c06a5bd44d4809080685ba1dc0e1d785da3cdc47e1524596425eaaa02eb644b0b33f8b2bb45d468248ad261add18beb4ea8d920d3b69a1685aa4b86c1765068ae2d4568722bce9c03720e80525792072ebd5c07d18788bdde2c75d5b66a075a8eaa7981e7d630b748915194c09c58a8f3aaf550fc296ede79170f4eef1709c56998382073da38793a01f5d868a1eed7f702edb8dc963848b3a3ccb3a3425361a8097702b2701decdfeecaa38daff36cbfa9df25d3e47bd609eebefb162212a29527a23c5ede20d0dfc5bc2ebb522ff8f2c3ef7dc8c072b9c26a39502bef79a4cd1bd29c99a9db62243a8fc9e8b0ca82a79e7d0161364732e47bdaba2e2d43747042abe12c7c0336c077e0193bf2849136f12245421211e435cf418802707d87d94df82e1172268330a3a20ebc4e32c29670eb44a66c568fd15dc7a5f172270ead5149ec69bddc3e466839d0664baff538f9c44a411c43872034b00b42e61e4169270dd90e012ae711e5d50e753f74bd352b5137a3a63c15f3aaa656af72a2d69767008f1168e0f2b630784e626fbcf11a86ec3616c4f794043cd53f0e751a4f57ff6dfbf75c7a790fb07136c4f7ebdb82fd8cc8f85e73ceed5f8419cf7883ecec830ad7de35c88638cee9a088c4250d95892ece0340cc1951124eefdc445e9df2721fb395a845bc603a0680b4bdcebc472257c45a23569584b05ad1641c7e4fa98c567b926dcb0c3c124d2db9ad4721580e09d79e7812072757b04c19d9ea5d7e02c0f408addd8ac717ee5eed8ef86f0b9fd5d912d74f94b4b0819749bcc07847a6eb5b3cffe2a3d214a81c4840b036d252d3885d81a082a8eef741a129d1bdaf496f513878a272e992f3c0fb4e7d099bdcfb13104cc139f6bba20fc21d06356652c553696937c69914a6d9ccb54dcfc4dd0ae1d247cc6cbcd86098c46b75e9fb9e0af18152843bbc81d98a046384cecc7848c598bd9bbefb9915a0dcb01602f0f6db6f02186f5df3fe5167d2669734f6319737759fd7fde974e4614ebf1e4609fce2cc625b9230b0c922947f067585da194fcb0ec0f95037c41be1e1ded8ba911e56a7f359dfdf297c5603202b20bc53f4f4ee4d2c1fdc461f285dd41c7b5c5e50913985d88d7a2910a58366c1f274654cc2068e5926faaca7d5cd64fc4b73df04c15a0571ff129e78f6052c33f5189ed62d4bd14827feaba1c6571b57c74fe1d1e3eb3cda30546517cb5511e890289e53974cc5705674ca89a037fd102d218d71a431dec3240d94228cc99229b06c6e6dd7920407bf5f762dc6c8a3f0262cf7cc0e5fae04f721625286d8723065a8d2831ae04c32d0cad2db6cbb2caa3c4b32acd698cf665cb6ac79f84db39da2cd8a3c30bd6f19bbae8bfa1a328e647797ac57c9ce0e8dcbcbb7de7e1d2172898542d39b63aeeee3297a68c3eaf46d7f9e07174983669c2a77a7aa0a645b476d3106ddf05dd156bc7e67c5f93b2b1dac329b8c8983d3ed7b5ac276f07b44ba90a1cb7bb87be32d44ace96e9e76bfc65d4d595795e10c44dddedf94732466724fc982e5620d318d36ea8169d70d6825be66b34ecc59e96a2d0764edf0fc873f869502c91885fa0c9832f2c0a552ad2f298ca830a0116ff5df1627dbfd4528f81697506878c4cb746880a0a66c239885aa72b68ce878b6c38dd33219661e38503ae9107340ccb4740ca2d0614d5d46ca4c034167065a6ef32203711e855250807bf2ce401ad005672a6c6f08e3a1b4d2f69cd05737af93419159715964b3a2319494d61b78cdc9dce9ad07684ab834df870ca0e31e3f4d6b6db5cd364a0f76780d99c66762c4eabb6854045b5fc680c5fa015e7be365482766df328e2f1f88a2ced4d86762baac7aa0d6d032874217463f8eeb5dd0d2cf2ea8255c154ed98ca8662747689ba90fdefad7022b4ee6e28d6da14642ddd836ed188ec27c005e2a1b607bf33ae0ddb75e46af6b88f2b4a473796477ad37ce3c2d883114274624419488d3fbf791d79ce18252e40c3ad63d58c7e46c6b70e56e404af44db94cc0f3dff271a03f801f754385db527685d7ba4ead87ada9340e35fe5a1c7a785bae18a356f7d3e0f93bc1650106ea1f7cc723e600491921f1346ab403616a0c37ad872259746e27995d5260b864db65c85a9c11212b34b1ef68893b0e7a111387850c2082970947ef071140ede05f192c6cb7ef10e594cad207b614a9f19287352e1dee9b94406f6079a09f4f1dc65d1d972efc70e12859da0035d37357c3e69c70fbce2dbcfdce1b087649cbae3eac69411be9ba05a789f70a0ff36dceb44dca00cf867805bd121a788f465bd99a2839ab4a19c86eb8d1822b751c9c48ebf7f6b9f5f404f3eb59961845dbae88c8b8fbf6ab98cb1abd92983a97f7007481b7a997415144dff1966f17917dd0abf29c0367500174f3ac89788729b741346788f97a18d60929072c07c1d1234fe1e8f167b018369d13033ed3135c5754741156872c28972039785f394c128e2b264dc22b83c8d2250872d55fb41c1c25a500e28883a23efce5033922d81910b19d91a0b45d716524127d56fad582a299ca46db618932d6534c528cc6d089574ee75cba642ab03120082f8b0a21189360bb4200200a094617024a9942c534db569d2d6272d62b245c3eece81038d1255e1eece87d364631c0da33ba1024ce4ca25485ef904816acd76b484878f5f597cc8f85a248bb06decf2a286743ea317616f8b71b618d24b00bdaefce02c795ff902b85a213cc16011a78411b446b0abe119c178df9394c1177fb3e057503bdeca0c05e2fb8f7ee1bc0e22e7ad13283c44a12f1d97f73c9312ad7ea3607800637836075ba34d196eb6b2e3f8cd9a93b9075c9429057193a0872162c0785ce0ef1d14ffc612c878cb5f2442a40a6507776b0a5471dd6fe7570fca9cd3ebb9620354c114f9b2ff3eacaa9cd986963e17a095fab6348b4c1b025547403b34cd19c62b9b54b7844a08fbc210cd667d42b8c3b1a8c3766644b956012046d68785a18a6c388ce7c244084573738c398a2256fab4b1c247ca1123027ccfb80bdb93b38a24293e750387121934686214187d10a953a1d3fcdca254abdfc9608bcf4f2d7b1ca0bc46e1c5fde87fe7368c7601bfe1f1a02ac325e21b11d04d7f44e356604e5afba998be07c685a2bebc4e5331eb6f2b67c0dc6f329633a11012423ea80f5bd1b38bdfd367ae1ece6222a60dec7ad33a374103b37221a4c84e5f2219a024cfc4c49163cb8770ad1ce6611fea8d7f1f52abfcd265efbbe7e1a14eb21e0de3ae0a39ff843c0ec00ebc125877106af51132a3c943616ef4c9b7d50338c76d0039ca5c81c88470d94161d9c5166c9c8c21937bb8d8470b06b32a68a48af61d96ef90a01bd9d110a764b3d07b84b7b6630a6dcc5004c92cb8aa08a1884c649627a0eeb9f281dfad04384f1d465d0a45b9ce98468bb2944a5046ead8648d37eb19d86beef8bf6de195230bf205141df9fd99640bac6e1c10c7d67674a6a9c0ed69fc9fc7098ce67bda2752a72401e48998379fa4661e880868cafbcf8e572742af13e02e43cd889e7cdbef377f2ff71fc797ffb7bfdf7f71a6a7adcd83add8868b677ceaba477541d5f1fc3f534edb3cf782de21ceacef3677eab08507411d0c51ddc7ceb1b887100dc31ad4910b64eda6c171b0ead666797164a3b1170f7ce2972a23356576a51ecf48e8c9456ec0012322d1bd33a63488255eaf0c8d31fc4234fbf80a54654b65e055c8c6ea1c6f9d4bbe3642a4d6993298a6bfcb5e9ebbf3967445bb67189a708181072c6ac0fe83b6e8b42d79805451732661dd045451f037a11f41d10f21af35e30f35f87f237860c4142948cd8015da4bd4c2feccb18144192e50b040ce842468c097d270851114346ec145d50f3b19069cc25ac73b67b63a2ed98888cd26410e51920c33df280eb578f797522c6498c3b425c729291730221999833e7044e4603e35c2a219d263c58dec6cbaf7d1dddace3d6b69d0f6ac709aabe697f4ef31edf8e8516a6c2be19a8cb096de675e5500f6a43c0d4b1684091cdab36bfabbfd96c3800a888fdc61c5a7b0396eb8a43fb557561a766485a21628177dffc06820c80acca2ce30421fc08d004358eae1b8ca1da11d054f6e257ab3516a7eb229964b33370c9c895a741694790d61969bdc66017deac92406697f0f14f7e0796499043b0ab8473a947698fd7d5baa326a63a5ddd5ffe3ee27d0c1f94361f6a3373689812fb24da7913418c3dc4069c4011658d7954ccba84ae1b10b142d415624898758a100674618d282b74326026097d48e825617f26b695bde64f561059a38f19b34e31ef155d97d0756b846e85206bc43020c615e6dd807997308b03e6bd62d667cc66197d97d0f709b359c6ac4fe84242ec322424c4c05d2ba7b118025b9e4719d7bd8dc1fa9a34421a38be74d9b64ad99f398376192661663b55ebe74654858286ed82a5949193d0d06b30bf2948b8f1ee5b78e3edd710cc25ab8840831b836d4a861b9373bd7354ee7c1d1959dd872d4c85bd5f104fae5cfb141a8e5406d1c6d20236acc80c76558ae1fedb059b71ce2864abb1e69cd744dbecdcd7893d08b20814110f528fe73ef61d58cb21141d8635c5e26c17c7080068a6a35b5528a8980c12d82635c5258717a0dc3b3fd89fe3606f0ecd7470c2a4d5153d0ae4643315fb93fbfc56bf1e09570f7afcc6affd32c2fa14bd90d1c530e248ad3dc1f15edd988daa1f38c03771d7be3b6428fc1870a88c99507de325080410ee2fad55f087ffe8f7e0d9a79f4544c2bc53cc6585832ee3b0cf38e813f6bb017bdd1a87f38cc36ec04197b0d70fd8ef07ecf70997e609fbb384bd98b0d70dd89f290e6719f37ee02facb13f4bd89f65fbabd89f27ecf7030ef614f39edfcffa01b37ec0fe3c613e4b98cd06cc66097d9f319f078800c39010a57701929342a6e566ce894bd8ca641e89235033197617123ef2c1abd47b28e920d820d581b48e0ca8eb9bd45ce781d205bd962b82e18fd269469c0ff8d2d73f8b4fffeb9fc16c1fd06076e4425d0c9c8627a476a7efcdb13782344a6fa78d1adaf7f70a1b74f3dcf31f2a357291d5d7cf6365c5e98e6f6734a486910bdac7651030a26da48be475de4cc313931ea789d6702ac02a030f528f3bf238bef73ffd3f62b8fc024e57732cd701799da16bf7ee048a92629af64093e052b6e53d28d7f02209292f707cb28f679ebe8eac4b28d62cd7772a747482124280465e440811c40ee5c8fa89dcc1dffb7ffc5ff0cae77f0957fb84e2c7ca3d7a5b73cb20aeda5ada3c4110fe8de3ab7e56a5aec295a7a26379237ef91c404f5d6b051649f0d16ffbe3b87cfd290c49a0d22399a9bbdb84d4b37808d4e9005cbe30dcebe9ca3c53705a1db90d39323fea8e840e08940808557b524a80dd0406f00ed28c4bb8fec8b7e089c73f86611980a1a749b75dee138ca9d3c98ee74346a2aac8698d90573839eaf0877effa3b6856b37b607ba0714bb0ab3589c2ac3c844c6436330db244542ec80d825cc8f96f83bfff4ff867ffcf3ff23f62f4768b7e23741783e49a4306b97bec77ef1f5aa49bb0dd4d2450dad12fbfd00d6cbfaad66166a83609a594819e41e3745bc359cc72c6a70a44fc1e66d5adca252a503970101ebdce3c6ea08dff2837f0d4f7eebf7e1eeea00a7ab80b44ac8ab6c76fedce6e472c3766ac04b62c4b67353b9eb34609dd7800ce863c6073ef018ba5e9195779822538128a240b47b3642408eb6451aa899df9f77d8ef071c8753bcf2c57f857ff07fff3fe34ab7c21c09bdf900851924d5f89cea7427a629bc4f85d5e0fdb0cd84c678fa0a015659f16021589a8b7b55e1c537aadc4f145384004628a64406bba62ce70afd645bee54a6fac56c7fac871ad302c02580e3a26684995264d67d0cf918ffe95ffd3fe0b9a7bf0dabfbd12e50e676a798e9b5c0b7c3a9905655a461a005870e1896b7f1e10f3c810f3eb70f5daf2100822a99a82bf89d362d2f117afd1ac7c63859200f0833453fcb0897eee0fff4dffeeff195573e8bfe92428596bb34a9b74bc14b9f8dfdef38f37087ba8f43b5d35783d3cd98cf3707a16c3973fcc7e3e32b9f124ad7ac90af9b8933c886e82b65e09f459c259d27178af7e7829888655c37d0b8819a76112e1144a1d92f1336b4c688458ac0de153cfbc18f63a973ac33d77df47434320af7449491a1429fd999726565fdcef45045ca03f6f77beccda27bab34fd4900c40f42195197dbde199673428c2484c7af9fe0773effeb38bdf32e669d14d3742f2e04aaf8bd1f50757a8deb16ef3551b4711ea66e956bfd1ac2b8bc13ef1fb5b688a20f0187b30e87b380fd59c0c12c62afcf383c88d89b01fbf380fdb9d80fd89f01077b1187fb63f8de2ce3703fe060cf7f82833dc1e10c38d813eccd14fb7b197b73c5feccf299671cec05ecf5c0bccf98cf13f6e6197b73603e53ccf704fd4c8010f1810ffc3efcf1eff9110ceb19903b7a08075df74bbdcc44b0539d6c5f50ea643a1920bac073cf3c8abd9ee77e14995d6fdeb9b8996366e4d926a96c6bcd4cbc8a9a95af824b98a008fd801b775fc23ffa99ff09a97f00043f156dd298b86f56f65d4545d68753bf8ab7b85462e3c59fdf6fc8d62cf7803a3abf319a73e6b0c924b6e1acb88bc2541e5acd9eb5fd833332a8b95237ad3f35de19f34e71ebf5179117b7d0eb9ada6d7388e3fe37d5387ace34aaf1533fbc3b759c498a4e220b4405b76ede0540c594d8e00c00959e76d643605ea3d7a3e1972605dd4274d0f911fec8f7fd692cd0232198b4649d5038f888ffd01c0673bcd4cca1662467f59733a592c6766f8ac451f0cd9bb93a19107409c90bc47c8a303c40a70b84e101249f22e8024117885842f2293a5d40f27d203d00d23d48be8f4e5608ba80e453203d189ff180ef78808825f302df050b40ef43f000414e012c20b284c829449608b2440c9414fef0b77f3b2510c4ca93138db182dd7fdb4737fbe6167e50709b553234af70f9700f470734b82a573eb8bec2197676bfa200fc8e53a30bb74a45a6241263cfc928aef03b5ffb12ee2d6e935198d19b9f0bdae86b5a8d78576d4d0e0e75584b036dfcfb0575392847d4cd72d009d4df4742cde586f4c20d6da6deac64b6df988e203c455769fb019818ecbe0ac68e727f010ed523a0c1960e1152eea8c8e825637dfb0ddc79f345f43121f82de9cef8dce0c7cc755d8915d50f414544e5addebcf18aa5e6049c3e58e3c16240362366f11bb6cc553edcc98b02bdd85989c4419906c55a034e73c0c7ffc877e1d2e3cf62851e901ef0331166deed1afb1aa7fe5c067a155eff700ee1e45c9d3635059988318c62ee4ef7f9644a553f2aaf8754f32d196d6b1589c7d3b95b95cd2ec2ac27b39b602b02b29b4472e08247dbc5fa0e6ef5e9e549022421209913663a91092122e50e57af3e8d0f7df0db00ed013b351b03cf80202704a1e52e6d2b7881771780ae0fe802b77083645c3b3e40dfc18e0db891186d29461b105a691613ef64fa15db3519065ef21c10918735b2ae20fd80cf7df15f23cb126276355cd6d09563e92f98c1480101aa25c6e660dd061f2fa50f0d7ccbfc9b05df6ef6b15cb64edb8ad5efdb4c8140a23abb4135ec4adf12799b86e163f9be364bc9cd81391b627d176fbff255ec473af4254318f3f6f2fd2799048fccfb42f24087ab01545e05bbc92cad32eede79606ee5fc4055d51e3b1f512cfa12774360569ec35ab11a22e4e01abefb4ffd792c728721449a1c55ebcbf66ffb8c0946d0c67b58ad3b0078a809665aae6adbd70dde51f5752dd984688331c6229d8969f583ed5475212298c195e7035b6a795e31fa33cff778bace8e048c6995d2817995e25fba2e5c2e323ef9c9efc5defc3ad29a27845dbf1044d0051ab3894914bc26c20cc5cc1e2388a28f8a6b578f8dd1dbb6bf9d241677eb6f571f886d8faa498c29a9b9ffa7940333ca0200e9336edc790d5ff8edcfa2ef29cdfa214ce26f930673e38ea1863afc2c9a68212871f07e82987533074e33983cbcfedb4239d350c0875a0bca9f4b2c45c260787bcfc89664625b7f63ddc83c1c99018aa009fb7dc2dbaf7e0d322c300b40acb620c7a50745479f41383bd0f92accba0e369ba99ad3931c71e7e63dfa3ab0fb2a52f20350761170f2ce37512899ffcaa418d6c05a7bdc5d75f8c4b7ff091c3ffe1c96da2387be286f73cec82a76abd9663f4c411dd78aceaae036af9dddc91686e27bd4f15e9982dbee929f51801348e03d2462fe3fddd0ae30921020314222c5e99492cdd03ef8052228bb48220289115a198ff992d2f3edba1942e84cca74a9ab43468f6bd79ec1273ef15d58ad6790dc4357dc412903249b197a265d0878c63e08cff704cdd0bcc6a5bd0e970f220f83d84e4800ccb0ce7d56108f693d94e3e8ec5f4a20694d833cdf6dcb48089de2b7bef279dc7d7003d2ab0d09d23d85554a133c2bc47ef17e1bc785d177354e6a7e52ce6ec968afd42ac57731a016bc1fa7d2d7716a16bac0190ce1df27b40d2ec455fd6aa2728831a213601633eebef30aeebdfb1a66b2469444b137dbc0d6510a20f3e03bb26058ad4db26027b9214c940e01118b074b9cde5fd9c942934c5c0c746497a3eb569eb9cd0f1ab1381db0c60ca93bc2f7fdf05fc4dd75c44a23d689bb10beeca961aa036bd860185587d7b3b9bffb73fd4dcd945a5c4f7d1f4228a761ebf23ccf182362ac258b11a43a490b8c6273192835f3a8daa302db6d89582e7bfca13ff2fd383c780c69e8905666cf92e9e94ced6060391794153106745d44348bd42819bd245cbf76624b103206f61bfb40c42d35fd1c0be94395e74124ab5d13c19db0d2753143facc2548b784c44d86ef6d84e1caa1ed93f3c09707751fd4303299f3a1edff163c0e3bc4800b17562a7d4efa367e8a133ad4b3dd48700ad58c10621958de088a76142de792a0ab3b78f5ab5fc04178802e70cd1b7cdbce669da0e0f1ea32d879349a6b683201de8fe1cc848471f7e63de82090e4d67de02ddf9e2f4c0a5250bca80f5665c16aa1385d053cffaddf81c73ef0fb703a00c9b66ea5929cc64108d43a9d167c108f128198b28ff8e232402afd8381b7abe4332a0955a9e1d7b4cda8cbcf667c9f31cb0e84f915153bbc31329936ff8a3974269554cca9d04b50f43da58c6198e1d1473e8c4f7ce27bb15e7590d4536f95393d77ea78e6441020e843c725654a800e0892d1858cbd1970f5ca21d28a16c9eab3a69d942523601d7ca0a8d0df66ce5c86b89525603b6c9210e21ab7eebe812ffdce17309b4b71d8cbf351a4593224a1539d72fa8547db8b84974d095dc689d86f13ea81bc117ec6f83a0bdabc9c167de2dca9b3783fe19ba97ccded8ad39b8e032c467a5c768892b1df67bcfc95cf212f6e22ea1a4180b4e67ad291ab85a09c788d73061e8872e2771f165da0a7a57b77171896b41b70c3a29a7121dbbd19e2f77572df3fad123008f21a58ac23d672881ffc0b7f05cbb08f353aac1255f86de78f4c8361eda0add3b5610e6dbfb6ef6dd85459de0f1ee712422d7dd465b75205aa7c297dd8f2c4f4280edbede0601a528f94f7f0dd7ffc4770b0ff04f2ba435a511f242a0889d26214ee2e74218efa01bbd3c4fd5ee4b4c2e1c11c7b1d0fa251b149065af765ae2e3ca60ed6a4d1c465887bf4e639940c8484b89ff19b5ffa55dcb9ff0ea4e32434e273f39c14a13a6829231d4ff5630de3247776ba87855db4e1632cd4c45012bcc7c1ed501ab35df6249c953e9bf38d5a21c741391ac350ebce731fbd0c58dc7c05375efd6df45822042ab5609d404b09764e2a9e996d163131d6b5db5c59d27a909d1d71ebe65d3bd16883c4b5ee76dc9d8a4e5ed4aba6cbc82b3b5cb6e2dd19f7d6114f7cf0e3f8037ff4fb71778848e6342504ee4620036247e1a55a936ee3a85ebad4bb49b6cb613a0bf776dd12c38877324c67002e898c841e98bfb08e1e5e331660c4834b578ecf925f609b9cdea82b12a0f21cedcc228480aeeb01edb14a333cff814fe0631ffd762c4f23f2aa03d6623e35b88b11c5ccaf4df19d0733c197b16f44e97af1912b2710931e73b665481613b4692be3d2a0337d2e278d0e94867ba43f98cdcf0a4338c5affee62f037d02620229d7ed36c67e21aeab7b438c5194fe313f1c0ede3f5b606ddf86dcd0c634b4cca67d87d5494d5a0cbb12bd5fb049dce7439ddeebe504e4b045f442515b84bb223deee2c5dffe2ce66145777ba69527918e5a7e113f67b2a9a5768eef84360e8588bb774ee972cfb619bdf3a3dfbc96ed38b3111bf7e93392394e592c072c8788db0be0bb7ef02f6076f2381ee488a1729c5b0f983a6c6ac6067c308fa0d56ce0ef5330b6779306c284d35f4fe303bdfe79585bbfb6fefeeceb5797503a63409e17eb24807618860e82237ccff7fc79402e43d73dd49d2867ea945031a05a5280fda51d8d2266c5c1fe1c97f67aa4616d4c9d4c46d4fd7370bb74641c5c8206ae7090edb632b7e6747ae9e6c0ab6f7e05bff3f52fa0db5748e4f263c4cb26cec0559681824acc871f876ddf6ed2f1d970569a8dfef29dc736720a7c5038b4fbb8bb249152a071d571c6db2ccfbf6ff3f1c6684adc8e0c42c40620d9e957552a08c1ae4587017b718db75efe324eefbe8179c7e3d0b9bacc56d51d971872ed4e88a27b503713769194fa07d788dfbd75bfd86c04b7ebb7abf92815b8ed85eb4078d620ade9a3f3c1e980d35544de7f04dffb677f1ca7ba8fa57458673a3e20cd7336269a484c7e0b7b99a57c6762a37f38d0c4242f34fda33653d478ce00524d60a6ad77f0fa8420ec83ca2e27845074142afcb6ec7ac5c8bf2200ec3e171640e66b3490336d28c6812408718e8c1e8b658f3ff4c93f89271efb560ca70148e6f75389e76145c98fdb03ee63c4f09195debb2ac9f3ead11107fae0761e9cb579bf08a50d2d5700182d98b409bbf32464b7e3a18160ec00e9137efdf3bf8265ba85d0c1261cb68f821dcf9500dcc1703d4430e3ae62653a39803dfd26f82e620d644eb4437a2fe07da0951d95ff8a6471169769c1159be7419d6719a415d15e14bcd268984c0de4de198201335903ab9b78e5ab9fc75c4e318bf40e9dab0b88bccd4e5c501e1e97409d4617cd704b4c84b519aa0f1deedd3dc57239d013b889da29a5b2f79e4d95ee2ee4dc96830e628d612c817bcb193ef607bf07bfff3bbe1f77d73d529c219b12b7109acf98d54c5dc3343ec681dff641fb9703693a5d0d53656347da31ff71c01482b37ceaefeab6aa029088210b16a71d9e78fca3f8deeffd0b582ff790d633e4354c8f603a229834617dd4d9524e44209a91d340cbba9cb0df071c1fee01993614ee192b0d9438b96412fb396eecde5c0b732c38fd745d808601cbe136fecde73e8d7e4f2161b44571daada52ccfdb7130dd87ef1da6fae42250d70d1877e8a4321adccabc9524b6662623b0f607933a3cbd7b6caadf0b5433405b9e434162a079b4ef7fd31e9f7a0351d3769b422ae50101093359e3d5dffd1cbae50d882e308b23c301689a2d9ad1472a4b599ed5c99714223c1c647bf4d48077d01470eff629825dcbe7f5774f5ca2e38e4d1a0673bfc7ad3dfe15a40158a50ef7871edffd837f09979ffc304ef38ccb913083c4686dac2c5f9db1393e5cf2313cfb5fceecfc665c2797a68f79d522f1c4cc357a1ce5afae43db5f356e6b091285d170862701323f3546c8733afc208400951ec33003e4087fea077f0c7dbc8a3cccb15e09720ed0c4654500f505eedaaf139aea7319629ebf90d141011d70ede432820e34b6b2e505bd77d3614ef1da9d3282f2fa08faa72063724611821f7f57200ee8f6067ce9773f87d7dffe06ba1e863998f4542d575d422bf851d48cbdc6b3264a96a8c6d0084c57f76ddb1fe7c11483dac5bcb21db29c9c2edac43588ade32f023531fafbaeb829f0cafba0a867b77a90c4c8538d21d0f59a800e544edf7e11375efd32f6e31ac00a51127c6d180207614a144f39ab6ccec8c1d69cb06d2fc6058804dcb9731f776edf07b443cef4eaed6ed5808a79baee200b6ff35a658424d041908680d3458778f8047ef847ff0b0cdd3196a9c7a0012ad10c77c6fa38be6ac2f0b6f833309ea9a945d4fafb1a443607760da1e9a791a8c7bef4f83a0e559fa1c64113e744e88c3567c5900386d4e174d1e13bbff3cfe299673e81c5fd0e79dd01d9ce6624f74ae50a542f8712af9ae9b62ab7ce735a63bfef70f9601f30bd922660580ddcd5505b969a197f28974639d3a7b4e113128c61f4b308c50a982df0995fff97e8e6191ab97d5ce3c369b3ed831a870efe5d2bc9b5f8dd15d6c2549fa3610c6d9a3adf8d7660c3a29250662827c666a670a8a5064f4fadf3989f565208eacab9155b55cfb61ea23e93d92c52cd9ed9b5eb95c42280118822ca0ab3fe145ffdedcfa09753cce2805920032041b12e245c5b97d533b1afdb405d85d74d55c92052c0bb37ef61580b34f37eb2083bbde8a2ac6db3718aa2641143800e093145a435b05a2aeede0f78fcf96fc39ff8a11fc7a91c639039ef488d3d75010ac4d841405771f40c45c3b168e2f3c62cb3a1af1889a225aed27e71dd08817a6fa1e56551bea1e822764a8996498656ba8ab11f47509e35091cd0ac17b73dd3bac383071d3efeb1efc177fed11fc1e9bd39864584ae042145a8dde9a109c0dafca1560a5da7b7b2541e3242ceb872f912fb66950b93a0b4c37ee2191fe64d69c38caf1c8f669ddb851e0182d809142bc479c6abef7c15ffee6b9f43dc53846e9c8c8a115aa1f5ea067591a2ab68c71b244265a445d2e0460799be627bfca11a47537d3e05e7a5f1f82db77a53b02b4d3db02f023ed8fc57c227b89fc717e6b223cc9fd5248fe01d2509fb718d9baf7f05776ebc8883b8441f33cf0e8829ea8cc18ce557eb69df96aa080670a20f80462c4e33eedc3e45d088ecaed7dc3ddbc0bb425d6711cc49ae280f9da575069222a70e83ce70fb3ef06ddff183f8b6effc41dc5a02a7dad1f98c9b12e78c6cf5a03444dd48b6adbfba2f54b906cf76e7ac3633dd66ba4ddc96f0ede405cff537ed779ecebeb0df66bf8fdfd82e8652adb04e1d1e2c3b3cfed8c7f0c33ff457a1c33186d50c3a442045c8a0dc2e05cfec04f33be152819a0b3c7ae4e68c104571389fe1f8f012a2db45d896a82f3bfccc4fce1606b06fb2962d6caff3280d0d40376076a8f8ccafff3c16e90ee29c742542c6e7384c89caf529a5638b4354929807b7386ed33bb471bbd2d5a03b24ce1a3c3e9e1c5ffd9407aa9df5a0086783a52acfbbbe2ec0c3eadfc6076d982aa09c473c423d51958188fbc3a0df00066e12ac735c119ee9cf9947d779f9ad4242c02a01439ee1f9173e86e52a226b04c4bc1c79396ed0a37677859d56a4ff0c1e24121daba7aa10f0c2ded57a85c3fd7db2191d5dae09049a93e5652ed720a4e1cc2d0dcd5484a6a4e862c4a0820fbef002de7ae375bcfdd61b9877024142dfd1f5b4aa82322e91e1eef7b2d27f83431020eb38f78b5ae5fdddff8a9b531b1e4ab2f1fffae76e0d5b022b4f1b0f96316b5afa5384d2a0bb37f47933a70eabf50c07074fe3affcd87f834b87cf6379da232d23f210680095127252c42c80729900083ab50b999597338b02d06c77ac0e78e4f804f328f47b9a78352340e94fccac3b0fa4cba0301d050daf442334034182f52595e0714ed779ef2e5fc34ffce3bf85d4df458e2b04bf66b1c28442ecd43569013eb00b9a0245030a74fea7e0d9ff0aacaf387a480b86f492a68c9b52850da8eb3605258feadda12c8c360a3b23d38b702b8776ad8a89ca5c046a84d57fb5b5a0b4fa850074411030e0a04f78e3c52fe2f4e68b98776b7a8f861d2ab24b9c63b45bbf6ddd0b3b3fe25ba9ae587567c5657744238645c2ad1b7720d217631db7adf035ffc6ec9f7ccb8efbcf5cb200f716034e97114338c19ffed1ff12d79efa181ea439d01d629d8487b92a8b47c781b7b9ee17b5d93a361423bea4dc817fef9b5d7d54d3c65974507fdba6f3f79cb3196505a4dc61b18c18d2317ee887ff335cbffe11dcbd052cef2bd20a5468da922ea8ddb36a26dd2efd712b9512211594405a2e7038dfc3debcb76b0a01b5e3e7dcf6a6aec9ba15925d9a30dd0568219c1330987d45ce03fa3e22cb1ad85be3577ff3977067f90eba398fc0b32fb0b115ecfa07efa716cf2dbeeb74fed7c1751f3ab13181095a68a1cd0f17ec2fd492851847128cb3680be48485af5561d3bf425462b320aab8ea1c7f3d6bfbcfff5311ae9deb8162e9d514807c174808201fe7cccafb4380d57a40d21e4f3ef771acf39c26c48322060e27557add42a6c400b04c353139982197cfbc6a22ae803611c390318b1d663db79778ff06a8f916e1095791f1dd6a3f5a5532ff21719775be7f091f7cfe057ced77bf82c5837b749b0f7a7172c7c24404ff506fceca298022bf16e660f5b71d901a046617b1d101ed7be324369bcb3a5bdeb05feb7cc772c4fa1e2e55d820cf29414340ce11439e21a563fc991ffa2ff1898fff20eedc0c48ab19ef6c4966ff62eef29ca9730bdc6c21c0dd039fb583666058a30fc0f5932b0876bbba6435698188ca03715a9687ca659f98f4c71f97355d0cc818d0cf22242a72778a07dddbf8897ff2b7b0c83710e709496991eaf62821d0fea40be696d0f16cdda32a10f08e58232fe2cc18ba0a20815a23ef876ce3498ba7b57130d3080c5b467a755fb4d032071fb3536937739d00d931cbc019c539e0dfb6528657b2cebbadb8876925417898d7cbbf57753d03397a0cc10e8865ec87055efeddcf6379ff2df4f114b390d1c750946b635dea9380546cbac7ed8db25de16a033daf336ebc7313eb158931f909486bb7aa5fc06ccb864c2dbe28f517c32a6158f3b4f4621d70f741c4c1d50fe0cffcc5ff0a7af038ee2e23d632c73a09927286ab71d5f6d1064ef8547c2ab4dfd6ed3f0b3c5d9bb62ddb41ab99b196fe827905cbe06ed07219f1e0fe1ebeeffbfe32bee38ffc39dcb9d321afe640ea787bb9e9298ad2d1ec1e7c8b9392da58a66653240b7072f9081d3b8abb276b9eede092666c8f2aad6be98e40e8d0c6b7beed1e58b5ab3121822c6bcc2e05fcda6ffe125ebff175c479469601317292111be85a3148878d7ea2883a895707c7630d52a4954d1aa8f3689fdb7887366f4fe37feb78932c2c40c0794a7c2618f77ad9234c573ef7cf749c79b2314fd86a140a600741c12be32255b01bb1aaa4e2f9333143c47d55828a3ce52e43015f887b1e2160b1cad0b08f679ef9085643872c3d971cb633c2660b721e68f26b81d18ea40b406db6e6f104a826889d6a4d995bb08787fbe0cc0aa60589b3e81432973f5ebb6c69a8be10622d442cd709872757f0cc33cfe1ab5ff9324e4fef2106e5053de524a955a374aa75b0f7936fd729cbf4992d787f38be0dfcb195f448d06cf798da2351649b12909575b019dc8313524909ed001ce0fefd1edff5c7fe127ee0fbff0aeeddee901633e8c083622183dbcc893e58f3c0a55d4a096226d862fdc7b342ae48ce98f701970f0e00bb3d9dca224a9a7e25a1ef465052e4cd72c8b6b431492388dd5c670e7b340e08f38453bd819ff8e9ff271ee02d74f3848c35cf099934e183534c0a80eb026b6737021b5b46d64ee705b181bd69f4c71ffb80fd62d994f1c1f4c0e620171bc225db1de0365275b23a9f2dc962d7a0ae6152a2d8d81a23d49c6ca3f2d573e160cd09c46de037ce856b0e184218b74f6d20b8ebbd3e0644c9389c67bcfc95cfe2c1cdafe3a04f88d5f57aa25ea78cae39fde9b382e75b83af1f191f70efde0277ee3ca0f25305027a7752e55204d5ce86ef98c00834af338655c26a3560b1542c871e37ef051c3dfe31fcf08ffd35f447cfe0d63260ad7b18ec9a602deb563523a14d2225581846296aec974d9c4d01d30b8d8ba6a4b90968e3fdd05fce302dc30c29cd71e76ec4777fd78fe287fecc7f8ebbb73b0c8b19d2924e96e9eed09607a004d6c7387aaf52e2cdddfb733b8acb8fa01927972e23e4c4e5ce90cc0e866d2163b6dd0fbb72d29975b6dd0e988d4532bf996c43824802662b7ce637ff25debcf90df47b8a2c0342b423e98d82d3a1ed17e2b14d45a8f1ea1723d550f7e1ae3e9882f3d24ec5d761f1f8e4eaa746b2324e6001aa004c8b0b6cb21c85eded972f4d1a81716c0fdbf88eefce294bb8e412e74f1be06bb4cd5ccb6e05938c3a113a553322325b019180210d385dacf1d4f3df8a75a2ff46fa2450330da6b3dd9243e68c1624527fe1f28082879f7286809a7aab2856ab3566b39eb350e69a98b3accfa87ce7accf771db4484759edbac404640d582c075c3abe8ea79e7e0e2f7efd77717a7a9fbe26a9f0b069c34af7bccdcb787d2913943b3c2e8189886dc5520af230119b55c5ce30b8dec348c39a62fa218206eef6f8926db393a8340c314242444e1dd6ab1eabf5257cd777fdaff0277fe0af62717f0f69b90f0c119a789a541310b2ed20402008486b3a270a4a9cbbc41494d3b228105471b47f80fdbe471ed636890924fb2e89ed7628284d543a0c28b74ca3701bd67731620c90a8409791fafbb827afe1277ffa6f61817780f90a900119897dae94606a4e1040cfea8e4ff165614be825de5ec1c14a1a673fb30f4cbaf638c7f52eb0f8292656c3389e098521996dcd06b328e07dee152a01fc532a6999954a943f7cc89946286d25cb5bf3a02e2e6fb59cf5a8756c0c6e034610f1cb6b46e5a888e0ad776ee1daa3cfe2e0d215e4dc2399d24c8bd59ffdcd5c8ee59ced26323210a82298a51f51405cd06e83dfafd76bec1f1c58f5b8a392610db46f72ca147f6dab3740cccf238fb3d3c51e9010b05a03978f4ff0a1173e84575e7e0537dfbd81ae0bac0fc0e590b595c5b8f8ebc818315ae294e76558c7a67f2a85e418cb307e3f4a548c32e925734956838f415aba7658ad3a2cd787f893dfffe3f881efff2b78f0600f69b58fb4ee38a0b33b55f643566678558cf3045122f1a7e38558c8dc263d9ccf717c7040dc949d27ba31f03a0b50dc0ee64c3d05605be452317fd30d88001232342ed11faff1b3bffa53f8fc577f05f170098475e10d6a65886db3aad15ce90843b378b8e1781c1f23bebd9f1867756f06403baece835de94b3f37f15e3eb15398c598880e41ea199cff731222e3e0bf31439f71609cb83091ca75d886c420ce79ad04e3ecdc29a8caad0956ecba42e52e044c7a10312bb732836ef6cdd859dc89c819b87377810fbcf051acd30c12e6487e9828c4b2ee13f793e16d15bb33c20e1489b81d850d5698d61f829c3286f51a7b7b7b2422aba72a2b27603b4270a2e7222ae56ccb0b2dfe385356a876189262b67f191ff8f047f1ce8d1bb87deb5d04f022630924cdb236f64e7734fb4341ee26feb7c1713e2673a9cadb510849c4fc5cfaa9ca516791cdbb992022698fc5aa478c8fe2cffef05fc31ff98ebf807b777be4e51ef23a006b2024ceecfccb011d559087c10e8c8dd218774328f9c94089a2077072b80f19b2f9d674a5b7eda2d8b79aecee992c40a67197981e838cc228b0dc99ab085d467779c01bf7be829ffca7ff1d74ff1ed00d5019002193e40d77235e9c59140c5b7df9c8896212ac8fc4d3d94ea28f855d30a573b8283823f5be85e557e7b5c52c88d1cde2bc5d35a138881321dfaaffc7415b18b5fd6d418da37bb66530362cb9146b65fa7b191ca53e15472cb328895724e0d69d3b98cf0ff1d8531fc283a5028808a13769c1a40a8c8c9c61942a9ce0426d05ea4c4d797a2b4a87d56a0520616f3e07600663961715abc21391a6b8833123c56830964dd791b360488a9405fd6c1f1ff9966fc172b9c2cbafbc6416d8dc1a55e422fdd4fd521493564fffa9e97b1cc67ead673b42ad9fe16ceb6de7601acb2373e696b720e51eab21e27439c3fefc69fce85ffcaff1ad1fff3edcbbdd232fe648cb0e512342b26546e22e148f6b738bb593ae0c70a86d978ab09d59cd002be3caa543740adb2635c23529310d3e09ba0407749851c1a986235392fa0e0824200445d74560b6841cdec73ffcd9ff1eafdcfc12ba831510c82c0a3e4d49ee3fa74327e34d1dd7f9a3dae9d7fbad1d7bd8e8b35197784eb69350f7a743cd78449b65080bb34ea838a218c762edab6589ef1bbb44e158b1b43ed3f8a735d448e325c12ec20924bad460b37c69c0e68c06d36338d1672882dd00067e3996e56bf4404b8ab7debe81279efe30faf93152ee9152b50657e53166dff24b9420e8bc372008cf6888e93ac40814421b8ca08040b15a2c118360d6f7b655eacb19634899b367b02587a899234793e44ce926a057a90cda62a8ccf0ec731fc2dec165bcf6fa9b18562bce7ec2cb755cb283986d8533b820957e683cac34e2739358fcd10995f79af80e0af12f22a0068a65e69c202122861e82198634c3ddfb3d9e7dfe0fe3c77eecbfc1e38ffd01dcbfd34157330ccb800e81ce6cb250a2c8625b43dc1a25a3e00ec6e88bd4ec1f4003ac5e80a38303f4319a83664a14642e02245a48ba6418d54e07db5219b65bc5fe06fad0119f21a0eb049001f17081cfbff48bf8179ff907c0fe29b4a3281482e13870904864bea1da69928a8689f382d86a745478a7805849ec9e7c331fa7f312bf997c0cb7fc26230dea7e2f61cdcba6cec2db600f6d6297110ab3683e9c2a104d2327c30a6d0b99469357cb518b3ad414711ee7a82b382c0c891f88492101098bc50a771e0cf8c0073f8aa4332822869438cb64dd18289d9d6a154e16656b8dcd76db0ece7a3104db02252c174b743162d6cf6982ad76fcd8bff7b6a9d95d84c0b1824a24532ddb68292b8614b11a144f3ffb1c9e7cea19bcfcd22b78f0e001efdbf065a161834d9751115a33f1b64f8ca8987e7b2613729c12467cf833278b103aa8cc300c11abf50c8bd53ebeeb3b7f043ff2e7fe2beced3d83d37b33e87a06ace9e90a49103570e960bb1c69f063dc8653bbb681dbb7264999441172c2c16c86bd7ec6a587f914719c51df44dd8408cb2ccb10c351c85c3a45e104a0aae8ba9e5b856100e6a7b81fdec2dff9e9bf8ebbf90d606f05898339e4a5d258016e06d8242b324ecbf5d2636380cb366d5bb07dbf193e99b6799f8292e2fca4674261161b95f3c31055ee02a38e915514db0ad719d4e4098cdb5e8e9e6ccf9eb2e42fcc8b778e96dcc938d4258c1159cea93d259799b231c0453c3fb29f825453a3871070fbf62d5cba7c82e3ab4f623570bb5395273955397305b199833d3b36069422a054c071763109c3763628412856eb35baae478cd4960b6a1d10971d10fa48283b34d9cea928d7ef6edb91d5aed3931e8b9562ffd2157cf823bf0ff71e9ce2e6bbefd2cb74659449a4d4ed37fc593fc6603a26971c82b54b462db8184eb93b603a159336398f3ace23b2cea13ac3e9628ebd8367f1237fee7f833ff69d7f1eebd51156f723f2d0036b01064570b3789328b8f4300a33736b6e0f61641c155d859cb1379be1703e370743a634264195a95973a6f39aac6c6a6627aa90e94b2223a2de4b8a652f2421f50bcc4f56f8995ffebbf8e24bbf827869090d2b33a8a24d0cc73f75563e8e8a8d8b8d0b05a50f4b3a92be13710de3ca6533788251d4cc678a99602caa7ad8848b481e68b74eab6201367f0cb147ad078c37d813b58d691e9acfca131b5d6bd2c714b5a83c42a94ce91c22caea57a7ac962d8579294f016655bcf9e65b78fe858f23c43d243577644aa212d082af9e1944e82496444c53702bc9f23706e09685ca99ec74b142df752679c0d6c6f43a0e2368d7955074b23310b695aacaedd520943c8681aee45749d0cf0ef1810f7c044747c778f5d537b1385d424410ec96303333022a7cc2baabb4c9980ac4ddbed99ad5b64e99befa5bac08c914a13d32e658ae67582cf6f0b16ff94efcaf7ffc7f87c71eff56ac1ecc919673ac5711214504f34deae76f509d140d3e98339dce441a4443cd8252c07e474ee883e06036a744916dfb3b6733d9264db00c2e37dc66269b752d4fa9fa328dcfb06b2f1509da0de88f56f89dd77e0dffe417fe67c8e17de47e0989195907f69b2b59855cd571d4d2e12ea8e97a93c647a8fb68a30f26be9fcaa3846c4701178877985c86f061d45d8c5235b70b0595b805e3d0538d2e2ccb5eadb3cdc795c5d988da00e398d1caf0d946000d761ad63835f3d844a22f130a7372f1da990a8cd104c583d325ee3f58e0d9e73e844167bccf54eca2e2cc6d3a9f999d4988daa2a07003b64ced59cd1b124f133249ce09ebd50a7bb33915a7a44b1e7536ab4e5a14528a70d4b885a77b03e340f1bc299ea7dc63ad3dae3df21c9e79fe5b70f7de02b7efde2d067d01e67a1f6cb375226742639a1032155ff9381eabee03c09d1ba300d63374006618f20ca78b1966f327f1a7fed45fc50ffcc05f4188d7b05ece919633ac178a0e1dddf727810c19c1ac42dd0f25cf70184a931dd80307327743cc7951e29dab7b5d47294a79404f93e954321982dad283520b452135c6441aa427b2ac64faec372ea7a44fd0f9128bee5dfcc43ffdebb8935e05660b6858994d4c07012d3c9dae20020da3bd4916508fd66051d4064e6357340e7422814affe6db42df9bcbf536dd4698f027e730134b360678b8d57707b3f0d7aa3000596ca019a318138eebdb82b84918970fdc2c1cc5a6cd46305d8071d5aa1e19ecd0b61cffded38b0d080b2c716a4c4200ba640b01efbe7b1bf3834b78e489e7908668774d44c094b96e5a4d26c1da84103818614a3d9fa5cb162dc98075b4360f19cbd512b38e0c83c4cc381a7859755dc030462166eeace05a3bdb05400101547f741834603d44f4f34bf8d0473e86939347f0c65b6fe3c1e91231f6dcc6b6fed360a2b2e3ab222ac7ab88cdf4c2c1c4be0db663005ac86286942256ab1e8bd53e3ef4a1efc05ffacbff353efcc16fc772b987f5b287ae7be47540d00eba563aa349d62799cb0a4de611dd0cc7a84330066a92071d5028825953ee75dcf244ce103fe7619283e8d82e5ac98e33bd2a754c94ee8c7ed494d612212123f60299af118f17f899cffc247eeba55f865c3a05e21aa127bdd73b420ece033c3c08d783e2c5381e61096d41eeb98c63c1024a4cc314bcde16bd7bbc5d0c365bb11de02a86787c72f5536c611d6decbd1e707092b7007f946ae6f6589f1144c67689cd8645adc4ffdbbd5c8287948fc7538fb98edfaa3809da11e8dcd4e242676b5133ebf5adcfa08a37df7a0b8f3ff502e6f323e41c91330786e71514942a2a26e5a752c78e1c3d3651b966f16a0a3000699d90878cd97c3ed6dd0406ee9dba74c208058d8bc888cc77858eaedf4288c843a6a7eba4c81aa1b287e36b4fe1831ffa7d58a588776fdc42ce895b80d6f9bcca8fac8f751b9944b06591446314ea7da95009903033db8f1916cb190e0e9ec59ff9a1ff1c3ff0033f8ed9ec312c4e3b73ae1b90d634dbce2bda4f88e915620ed42124a58f31a399609eabf84cf4f8d1f300a0836216cd36c2972bce504089d21df05265255cf6989937a540573253da00789194aa22ce04d20d089716f8e2ab9fc6cf7ce6ef410fee40bb053458c58c9ed56c5afc2a422956ac367e361680a40f11d842d5c2cad308b4f83449ba9a844b7cc5dcd12c2d0963f917014f652a9e2d70da25b3d8028f9ef8b282d2888a2170208d8dd96c28390bc3ca5189b1f1054c02b1018f22ae195957e9eb673893b0ad543749160b57e362d9ee7c100008dc6e5cad136edebe870f7cf0c310ec43d0d9a53554c2f96ce565aacf6495bf0af8f171e5b6992f9fd80c928d8488d57285613da0ef66451129c62bbcc7b8aeb6b68022b21a99510ca5652999080fb289983f507418528f383fc4b3cfbd80471f7b12376fdec5bbb76e4302f526623a91d255d64fde9f52393856f871eb3920330cab1ecbf51cebf5213ef9c91fc05ffeb1ff2d9e7ef2e358ad0eb03ced7909d010a06be5eec3cafe26f34191dce45a1041c735540c73d6ccaeab088c13734ad44131eb7a043f0fe227414d6109a06c35ab2a1940165e25a1b67c034ffc72ebd12602621fb15348bf46debb8777565fc74ffcd3bf8ed3ee2dc8de0239ae6cd94b137fb1098c5ba6230e39b8ad4f5b4bd70b8e2b4fb6a198b7fc4330266bc1f516ea98762c67a35f3db47ddf7a2038a372e0a9d3adbacbf69793b0298128fcd3515ca82b96c5d659f6f5588a3f35e5ca660a548dafc1c35c3414dbe32e1de59d59b4d55e4d5b62502ac7bdbb779086014f3ef541ac52a097a4c4592b578a4ec9f4a7c8611b20a0e491edee10ea227802d29988fbc2d4ace824220d03d27a8d99310ccd99f626266667637ac028d18899271b9543ecdc8b77aa6645ecbae25e2ee78094032e1d3f860f7ce8e3981d9ee0c6ad7b58af12a514c349500042c72e245100b6fc92d8d127a4f648986148fb58adf6f1dcb39fc48ffee85fc3273ff9a71170058bc50c79d961bd148414a0039716ba561a9dad697add8b2d0132e8f12af37429973cecb3e08c8c8b7e44a5256717bb42723c814afa287881589f9807ac41d96fc54749242d14423567cfc2f6873e61dddfc36aff1dfcdd9ff9eb7873f115c4c3057258f06c4871e06c3f9ff98320c4c8656330fd4899da081bdfed8042af4ea3f592d0f2f0f21c06a51773f1494be45ca6946dac7a6c49d5241fc71991be83595c147655aa7d276ca636926c067e0b35a2eae7165ac4d61c5d8cc9940590d2e59ee68c10ddf9882006e08d37dfc2d1f1753c72fd71ac56a0946016a669304a2b865a02dec2edc3cbeaa61499018ceb7dd377044899fd524e58adaa5d1213d1a9bfa0f4156dbd58a6122b3fb98e43abb6834c8a4e5b14390b52160cb943468feb8f3f8be73ff011acd7196fbf7b17ab941084f794846857f2018098d9bbf4507480ceb15a538179e5ea07f1c37ff6bfc09ff8deff0487979ec5f27486d58388bc8e482b41c89428749de88f2271c9015bca518ab0e506f934a2927a69b96a174dab2966ed96b02ed264dbe3c424432d4cd5b4b999be2b502932b9254edcb8a293bb56fc0b00a14b48b307985d5de29f7de66fe38b2ffe32bacb2be4d9d2d6d9a41988efc98c03da69aeccf24e87d665de3f178176363f8beeb3954f9aaaad71778d4b829392c796544df2b13ce6b7b50c11a18f445b32ed04666422b6abddcbfb9846753c70d545124ddb682264ac5c89b7d385bc099c0395793688731f8685f3336df67312266e8e1c9975f506aa6d510649902078f3cdb7f0f8a38f63ffe00839d9c122f743e1db6e0a446a604751d8062c6fdbb0e9930b7e2b951cda4ae769d6ac58afd688b1635dfd32dd9217a511b5e513402af17f640a03c4b4a2aa740043c9ca8c21151854905204ba7d3cf1f447f0f8d31f41ca3d6edd3bc572bda6ba0401217664201aa0da63bd9ee17435c7d1c907f047ffd87f823ffd67fe333c72fd5bb05cec6175da6158023a04e495dae5cf1cac699d3828337772a21f06cb421d4eb66de044c6aa2a008f59d09ad3b657a3d2c25507a6d7449d8d289de1a89dfda039b7f56d02a23b36569a8d3bae604ad520b6ef218a103352b887f9f5257ef5cb3f8b7ffeab3f89ee64891417d0c8db7143e4b90f986d8a98045bc68b11853893a8680b85c647a6d18e0107d77f384ca5f3bca8c7d994b47d79d58ede3a4d55bd1d019be063bc300be768e233d919df6f379a29372ab44384f2e73a1c15521d4484db6040613e55ecf4bbab9d5d82e0d81bdde295cf363b8e4b87cca3ec41b05e3ec05b6fdfc0d3cf7c1041a8cccb4a6f4d12ccc5bf725f9f67c959a494a2d9eeeceb61a3e3e875cab4d484b54d1558ad1674dc62c65c01269a43909d1a8d21504c07e51ae50e4139a762d3864b3b50b1abf902d68362d00e59f7d0cd2ee1c9675ec0134f3d4fa671e7140f16091266c8895ba18be50c4727cfe1bbbffbcfe34ffec91fc773cf7f12c3ea1256a73d864587b404f2c093a2eec90abcf5a0d8f5695248522087d1eb36a8b0d24c7940cde45d40098c83998e78b99d6c7a0671a983cb1380d2085089e026b9100f0a201426eb7aa76034a1c8d0b0868605fa2b6b7ceddddfc04ffdecff0b7a7817d85b20c735977ad5ce473023b610e83a917465386795f85ca7afc0f352d7ab35e9eab1e1d0be3bd479d57f518d67875d795c04fcdbc22c36322e0db7516083cbd3b47fb7a16ef074dacd3c76e56316858591ec486b6262154049c1d3abd6ea8fc24c60e5ab8bbd5168b5d929eedfbb8d7bf7eee399a79fe3d991dc719654de0f22b05d09845104762665f75c8a06322a2bab2833d5388452fa1005048a61b58668a07b365b12a85bc7aada4131d0751c683a0eb3f9009c41d00889ba124b90798295e2b86048829423d6b943bf77158f3df5613cf1dcb7a09b9de0c6cd25eedf573cfac887f0dd7ffc47f127bef7c7f0d4937f10697d19cbfb330cab085d5092e824226420ad32ad20874c89a0f88b3086679703a95950220bef20cd349aea2440722e4b0e3187bb01ee0d8b9d27e5ac8e35cd9674c88080dec255597686491462b8368e2db6e52c02644dc8dd12e168899be91bf83bffecbfc5fdf826303b85c6359118590fe2175c82d8d6730133154745d70e5303d8198587d57f1dea7ca6be9b82f3c7e534b05df5f8d804b7a096679f7b61b3961b60ecbb90a30d2e6b983f8fc8d84ec3f7f2e82196869dcf4edf5e9e9c076d3953a0a630044c94b7adcdba0334993d83980f090958ac6678b03ac2073ffabdf8d8277e0477eeed63bd9c613db8f72b3523a15cce82681a466e6fa6d0eec1abcc7c926d0bd9ea2fe0b2c5971f00667d87d95e8fe006530015900015ab793494a3d899ecc21e05f7f5ed10531064efe8d0218b9daad5c40b7082a20b8ad865cce21a7bdd0af76ebc86b03cc5273ef671cce311568b08c973a42122af81a0019d490039f1ea40ea126c3b1aa65b5035a331fad084f248b8d0a0dd66792e392431bda68c3ef4b603424601b01c805ba921f05a4164ba23e2bb495ce51e12b6399824a1befba55482d391f380b8af9083fb58edbf85ffe1fffb7fc54bf73e8778e914da271e18892c2f587eb05d14a90e2b9e072d8db674cefe3b9b61b4e10e6ddebbc2ce039f679da6b6811134ca9a107d08de30c679453c6dfdb7aee098970fc83a0c25bffabd8e9faecb36b488df06c69344475b0dceba285c4cc06581826b58cd0921003164bcf5e69b38bc7419d71f790ceb7580c80c392b06d572784c6db92195de05a6e454557a0c572a2d390b52c4a0769e3a1d324cd07a5481613d406d07406d6b5013154211d4bcabe949b8fea674c3d2b87409be2d99785e85275d69db40251fc5f83400690858ad0266f118cf3cf16174f932d60f3ae46587b414e4a5a2d3809079c133065e9204b583acd9f50d994acea4d00c74e0128587bf80a85c765097019efeb41da74edcd08ac6546a92028fe9338f648c9df833e33775a9cafab958c212d7be535296a39a21fd00dd7f8078720f7fff17fe06bef2d667d15d5a22750b5ef920c4b5189341a5abd06a00efa23f69c6943f3b73f0f8369f36bff6bbf71336749355b1ada4e1e3774bc1b909be2d378a4c6d632e06fe4ddb58be8710df13225a91aced1c2a46598c143772b65e35a52b3b2d436133b72a42800d620ee4d75e7f0d574eaee0f2d175acd7b00348ece820e6ae0db065890d027073524031d6e499523fea1db8d5e619086251166b16f389610cc45cddabdf4266079e7c69b31e061bfc194028bb2b39bb152a2f6716f19d19128166da69acd78ad55a319c2a0ee311fabc0f5d46602d9044936c2e256c1b341ba3b0139ca2d457949f9211209b4e28bba4c12586a64cab4ebb9dbeec94244a1b30e64bbcf09c8beb6c9c79c209bba61daf0b580797e87c31a818d0cd32b0bfc0fcfa0afffc577f12bffe959f4577bc40ee16e478411123af100468d919ecb63ba019583b06f7597091342d4c8d8f96dedbb0a9f71abc7d6d8af26e0f3ece2699c5c814a4300abcc70aa1c44f73e2cd7747c8eefceaf453cc6b336cc446455e2654308e16a436409d79c02c0b23956baa6bbcfada2bb8fee893383838c2300834d3e04734d08a32f38e55d8e0044027b766c9196df617f318ed0637aa3ec895fbfde0ac0f558410e94c7620f17235257626856da25b386360e05ada771bd868db8a35c3a69c87b264e09a2bf3a09addc2853570657e097b98016bbb2e3007fad94809621697c826ea83ba07ea73c84483c4b19d76050299abe1c5b636a3803a8accb29db107c359511c9b41976f7d07a1a441ab4cdb4acdc644949d2aa031560c915bc9b6e48d3385ce4eb1777d855ffab73f855ff8fc3f825cbe8fa17f0009b49f89b187084dc0bb481b0d2e09dd8ec2ea654bbf299a6ce9720ace4a574f847519bbd2d7504b2167a5378ad98626829644403cb972ad2c43ea0aed0abbc873fb6bd3c110306e8912da6fce83a974d22c9536c03c59c1ca076c6bb5ca2bc6c8b31781a231342348c27abdc25b6fbd8d279e7c12fbfb47bc250b11ea66d72af46f80516c73fd881f037726e5a233b7e4049d7410e59985c1d7d752164f5055245b4ac48ef52b1c507851b2908fb08f6d3b1299e6e170b15295bb2fb6cb829c79607330fb830cc4417175ef32f6438790e8ea4ed47667ca9283cc0066fdcc81ca65be4b13c88a3424defe655be09a69a825b63ca1c25391d7ae6b000020b904c49e21eebc1d567fbefbd5926406a5ef6d69e84b101ad12966fb01b2b7c4fcda12bff1bb3f877ffaafff36d2c12de87c09e972e5999b26dc62d267086626ef5ba660ffd035a28519fdf8202f7d78c6af662c751ebbe23c9c5db9b99b52433ba6be6930728b57ae5c1bef3aad0659cdd9bc920cb22f9b38ffae7e1e811de0f130648f710e63233181f05dc0a8b15e6d5a29632b43c5edf77d3d6ca35b39dad415913afa160d0284a0582eefe1e6cd77f1c4134fa39f1f22ad798624544b12d8b69f20da4e4818dba5762ac0ac4da350ac0f7ef8daa486e0753406e34c279b07f2601ea701335d574156f74cee0c8bede3d6add96c289b0ae53d9eea9b5d76380d83421270b2770933045e44ac6246531c9c9a8060ba12d8b90cb17c7800cff517c6cc5cf1a9d45904bb9b34a50cc0b74f0540a0ae48c1333942fd4b10a661da4486617d263917b375554a598090f106db5eb625489c01b95fa03f59e04b6ffc2bfce35ffa1f301cdc84ecafc8288c5389f0a4710cf4553129593bcd5664c6382e5beb6f50f545f9befaeb03bb6632ed786ac36bfa6edfdf4f28f5b0fc37962175e5fdef661c89b66ca554e96ba81ba6d6714ce769a71a57e7b38980a9321c36eb3095afb12a536e929cac83aa72f8574adb5cece48c4549a38fc0bd3bb771e3e62d3cfdccf3884267bfa28127197dcb149c89bcedb5ff4daf0fe9dd6a933970c499949d39b14c8a4d46089c29734eb41d30259fda4086b9bd5323ceba2fc5241a9fdda11ce8945802309817aa21e3dafe65cc10698e3d0c64a0b61d2b99cb0a4a119426d4ec24e097fd384e4cc2886a07c5cc7f05592adbe6164da25c92a84905fc8d4b0bdf0657c365cedc3161db99632ecc8638d1ac1051747301fa53f4270bbcf8ee6fe21ffcecdfc06aef1d60be84c63544b24912363185302ac39b81cd3e62d76c939bd3fc36cdd6f48c7a203661ff31c1583fe2251e1f5f29ccc2b5a398e060047618261a3f0d63faad700d3630a710b4d94153e0c8ae1b34461a39ba5c5b76293848c2a855305f1cc0605eb114243255b3f977514f29838708dcbf7f1befde780b4f3cf114ba6e0e05d7c554c255a2a1dde4d5879ea2ab596f6a26c355e511f9ae51b8aa820c4dc1faf8cc63eda17153663fd940628c3193e4879dcc9a4fad4c7733c74fcbf913b19d116445c88a2bfb47d80fbd31068af9b132cb8ef0331664ae623e29342b44a3d959d85625ec2262e55174552e7bd4742d02e6035fa6c076335c42b330b6c1967b76d787207277c4f01d7da9808868975e875ea1dd03f4579778f1f66fe0efffdcdfc069f726c2fe1239aea0a023241141089bdeb9c79f5b45928ec43d5e55e3807ff953976cb6e20935a3d8a6e3edb135c5586a382fbe05f165e9399f50dae2ae1a541ba32c2bd035c7530dacffd669a61bbb19c6229c51581e94294b3a4bddbc6fc2f988b17867162dd8ecc321a9c8e6664f2c3cda1ad59590d98fb36b8620a1eb80bbb76fe2dd9bb7f0ecb3cfa1eff678fb98dab61a05300489083618294ed3ea42cc502bdaba570c0d6e93d1f9002c4c8e180a6acb09ab3b94acc4ed0c1864c7e9d5f5155c5e04f09e54556342d9fab12805f95d4c82eb8727d80b76ba535d1ab065842f490cbd397136d7648a4b3537834ac6c33b3f8c39a89fed20438ca07ec3ad30b96524c4bc52f90a7059c37a2b7430e6624b3fc7076d327cb9c525739c0139dec7ecda0aafdefb2dfcfd9ffd9bb827af211c2e90bb152472c76c5cfb9b7e22d24ec5f5596a74e164277efad3394843931eb78b4e9df69927d3d469dbefdaf716a6f2380b4aaa73935bbef6371e1d5ff994569c12a6f4f306394c55a85d679d0562844c3064bad5cd986ab205db48f0efda70031f7d5b609d63c5a81165b47d79cfae0c2475efcd360882adab434617158bfbb771e3ed37f1c493cfa09bcda13942d1516109fbc62d1555496c6ac8670212a489746217e8209729d710674c009c5d359371f1c4290770b25957ac2daae0bd26ca76ab727358844a410e363f1a6e064c0988497165ef12e66a569509e8108b731a32179322320732c00364dced0182e92e24b1ac604b2d67c69279964732a58c3ed2253fb5a063bedc6981eda2988d8add1d226690456f5b4a25af0de22e0afa1930c83df4579778f9de17f10f7eee6fe28ebcca8b813a5e37085b7ea8926988318460d3a5d36bad83f030fe352bdac2504ab249a819888f9df3609bf6b7a1ce976d38e71b4367793d53d230de2040bc7af5faa77c462bd1f65a17da56e02c31ab4d8ba6416a66dc63c33852a7be9b8231dd76faa93cdab02daeee11f62036b8dcb90dd43c1e595d058a101531643cb87f176fbef5361e7ffc49ec1d1c9a17ab08f5adc560ab6de1320430e32a2b4ee13cc1f8b72a031448d98ec51702b5ed3f0484401dc606b59a9f4eb81f0eb56d5cdb8d80da7171651b604b183a97019079e0ebdade31e6a147349d03457e6ec1526a1148327b956ccb13537af21bf7d4cd709e9075e6c49d105a590a60e73a345109a26a0c14be2ca1e2920cd06d4404e207cfed5a06188e630462afc8b307985d5be3b5bbbf8dbfff737f13b7f425c8e102d2af00d341b92e888e94d911940aece8bac5931118ad54b4447d16977b75784b6fa868ee3c68d3b4ef53d0329e8b7c53434bff236cb6291e9f5cfd54e00a77e367b4b491b87edee4b0bb2a486268bff5bf4420d38dc81cf363dc588b31bd83bf8c6926ab51c0f2b6f1c84b64cc347a6399c4d412790131e378ba5082cd3b4ae28e1178707a0b6fbef52aae3ff2080e0f8f909240947e25683568a5db96a75879d998819fcc05bc7df4991978560940b6f322f6ae7e46c4fc4cc2cfa0b8a462fda29ca1f9cd78b6242811a539591e19d1702f0370edf004bdb9e7e7012fda42b895288f9cc3ac39dd92938c41cd42b4e27905dfa2dcf511b32ce5b5638c0bb0e583d04e8487bfb85ca1e9b70bc3284a5ca87b3be380ed2210fa04cc16e88e17f8ca8d5fc54ffdc27f873b7819e1d212d2ad81405d1407b829b2bdff4344885d25945af9d6ffec1bd68bef239318e351c26b5aacc7403d59b5bf8b321534797e535008eb2cd051c1e905e74c1f926a62770b75836a4439d3a8d38d701e023cafcd3c5ad8cea37d27d4bb355320d580f5b66c30223b83e04ca248516e8463f102eecdf751b158dcc35bafbf81ab57afe0f2e5130c83294ccd064133bd978fccd55ccfd7f74e1442b2bf3ec0b51afcd5369cef4e51010588f831766378cef0cd541a261da82d694481208a281169584320e8327075ef18735051e9e7382839d8f22399ed4256732b630c48c17053225312d032985595971abb2e4289f0604b0be286f9b25d6c47c438288907b6df8dd8421084a8081deff808c7a7f8cdaffd227efa337f1b8bee0d63144b480400bb52d1063ba0085d0754f4e2cba5912ec73832a791dec7f0506c3dbc9e3be9afcaf3ac7435b469fcdb162e9adf7b817872e5daa7b8f61a39a6c28f501bdb6f06a5f597217caad29ebe0d3f1bce5e3bed86edef36cbdd421efb7ba39e7507963b218c60fcf8b733170e042a4649ac195d0086741fafbff60d1c1f1fe3ead5ab18d6bcc58c0a39de652a3198f196e39647ccc9df8c51e444e9c1ce7a075b5e7037c5991a95799c893332dce98d1dbc1214cf50aef053631aaadc7e1c1910a549494018048f1e5e418f80a83c292aca8b8090b31d1c2373702622f0a3e3943cb8fc40394896d7f402e65bc426f3f3642800319fa8802d799444e68e6e4646626920e882495f51a98f9cade9bce6da029ffee23fc62f7cee1f62d8bb011c2c8030403aa50d4b601d43a05429c2836f41046ae6fd94a0304188263135304e4e5e4f546387e3c7c70ad3f9b831bbf8ad722a5c786c956c948c9bcf3cef321ecad70db4e1fece9fef46b59fc69393ab9f82add546f1c953f920da149164421bbc099b33f5d660dd0125d5c59217d8fddd564081ba2d6df5446a02a8a40fdfa9b0f60b00043abf9590d0758a94d678f9e56f606f3ec7a38f3c0e9a4398c563e09d2470e39d3218dc4c7c1c80c1d6efaee788b6fc7142283feb82daf9ae98269f7a0a90990c038dba946731789931076e109a8521035d169ccc2e615f7aee8e088f97e7612053800d62c355cea38e84c657b6ad6a34a06e2391015ea494e95c2753ca61ca51b20c12a0eb7206ddc00716372a3a334a939080a8e8f73364fe00e1e81e7ef6d7fe013ef3ef7e1a7ae90eb0ff00d2ad4ca2a0542042432b5a656ed2335c8f66124fadd8e4fb6e7a22f87831c9a9c0ae49d5dfdb7cd9bb6da80794f0ad0484317e4782ad0f37df77e51f4f4eae7e8a22e266041b4651cd91e4bb26be4c390b76d5b346f8c6a937141c4d480ae7807dd782fa72a274ca66bb3699619dae6edff86d3db0392a4d9c172e330085202148c2ebafbc08cd098f3c72adec920425d5c6fa2223d709b805a31891941bb21431743c0f9168c198136ca09b0e2293f164b1595b4d32614b8a75223c6fb3fa2c78b668cd8a9802aecc2fe3a0db830e099d29379d40ca0e88d96b887277838c899d908b15acef5cb88e46b91c713378b14eb22d58be52421125b313b8dec72c5b83dd8d2b092128c27c0decddc77aef1dfc93cffc7ff0c5973f8d78780fd85b0071b0f591d39d33a57132abe9d197734e50dbcca1a285adb81a9c9e980f76a4cf423b9fed18f03b56b0cea644f19d34c77caa24fedd06336a33980a1fe984c19bf58f4747271b9eb26a10b33170ae68b4c0996207021e063cbf3697b1d1f6c7ca69ff9e075eef3abd6c484e25b47927d40cd1bf133111cd580340f7ff210832068864cc7a81c81a6fbef51a1e3cb88f471f7b125de86d40996b411b9c9c7dfd57e9132066e7315e290048d1c05b0df9a76cf55a4bb4c8ee656b948a50d353b452a1313f3a9e01aeef1d6106bb394c1539997492b8152b955456fc660ab5176207e6521e4a074b833f2dcb195a8f8e7561798ee1925e4d2f11cc174650f43340fb0566c76bdcca2fe21ffec2ff1b5f7bfbd7814b77a1fd6254668ad94e5434be85bfa273a80797a5702659d1cc06ee2e0075faba1c0a7666926fc072a6e9711b3c9f11cf8436bff1b97edf068fdb4ce3f8b265c8eeed172e4fec596c3d792e5cacc13b5335115e7efbb7c4379248bd661bd3b60818df55eb4e1a7f52b954ab7fae8063fe1cda392772f7001e48978cbe53dcb97303b76fbe8d471fbd8ebdfd23d30f70eb900b0757e4d1c02a44ced600906ca783db97a6d8738940c16d528069209428dc9e01b0d9d81a68f622b493009991dfc96a042b2ae835e2caec0873f4e62f930a4832389314dc116e51dc765c56a802a644a5d937cbe216ab332f73dc6b9255dd17ea8c42895b3f742201e8ba8e761f11881148dd03ccaeaef0caed2fe21ffde2dfc2dbcbaf40f61f40e64b848e3a1c119ed645391836d283db55d474ef922e15cf568532e19464e7d25f0b75fa8de732f1d63f6c30b11ab62471a7d3f265dec8a75e31b01de33341272a5dbd57072fe10a4e1aa6d46bf8edc639d26a68d356316dc0ef2994d2ec617cb7a7a6d135b00d2418ce6023f1d4f8a8f100632ef5f901cea8dc5d101104c990981143c6fdfbb7f1cedb6fe3ca952bb87c7419c83697081064d4c487003be66d034f6ca655eea86c8a962413ee369804084532bf165c2a826b7b633841e8b98b2eede8d5aad61b5067117132bf8c99cc1000da8d98c9b52a0dc0c42c30cbb2a20c7e2ed1820f7cb354f58370ee40b778aeb27614ba32263c7615073be93321ce04719e91ba7bd8bb3ee00bdff845fc2f9ffe9f703fbc867078ca7b48c3c05beb8233fad15ea2edcfba4fd99f363194c9833099b68af75d2daf769b7e439a68c61061cceb2c10b4cca2051ffcbb536c83a59d1c2396977bbf3f39b9faa9ba215289ee5c, '2026-06-19', NULL);
INSERT INTO `user` (`user_id`, `admin_id`, `name`, `email`, `password`, `phone`, `gender`, `date_of_birth`, `address`, `role`, `profile_picture`, `registration_date`, `last_login`) VALUES
(105, 1, 'Taha Azeem', 'donor@gmail.com', '12345678', '0300000000', 'M', '2026-07-24', 'sahiwal', 'donor', NULL, '2026-07-08', '2026-07-09 07:41:18'),
(106, 1, 'Taha Azeem', 'finder@gmail.com', '12345678', '0300000000', NULL, '2026-07-30', 'sahiwal', 'finder', NULL, '2026-07-08', '2026-07-08 13:45:43');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`admin_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `blood_bank`
--
ALTER TABLE `blood_bank`
  ADD PRIMARY KEY (`blood_bank_id`),
  ADD KEY `admin_id` (`admin_id`),
  ADD KEY `city_id` (`city_id`);

--
-- Indexes for table `blood_group`
--
ALTER TABLE `blood_group`
  ADD PRIMARY KEY (`blood_group_id`);

--
-- Indexes for table `blood_request`
--
ALTER TABLE `blood_request`
  ADD PRIMARY KEY (`request_id`),
  ADD KEY `finder_id` (`finder_id`),
  ADD KEY `blood_group_id` (`blood_group_id`),
  ADD KEY `city_id` (`city_id`),
  ADD KEY `admin_id` (`admin_id`);

--
-- Indexes for table `blood_stock`
--
ALTER TABLE `blood_stock`
  ADD PRIMARY KEY (`stock_id`),
  ADD KEY `blood_bank_id` (`blood_bank_id`),
  ADD KEY `blood_group_id` (`blood_group_id`),
  ADD KEY `admin_id` (`admin_id`);

--
-- Indexes for table `city`
--
ALTER TABLE `city`
  ADD PRIMARY KEY (`city_id`);

--
-- Indexes for table `donation_history`
--
ALTER TABLE `donation_history`
  ADD PRIMARY KEY (`donation_id`),
  ADD KEY `donor_id` (`donor_id`),
  ADD KEY `blood_bank_id` (`blood_bank_id`),
  ADD KEY `blood_group_id` (`blood_group_id`);

--
-- Indexes for table `donor`
--
ALTER TABLE `donor`
  ADD PRIMARY KEY (`donor_id`),
  ADD UNIQUE KEY `user_id` (`user_id`),
  ADD KEY `blood_group_id` (`blood_group_id`),
  ADD KEY `city_id` (`city_id`);

--
-- Indexes for table `donor_allergies`
--
ALTER TABLE `donor_allergies`
  ADD PRIMARY KEY (`donor_allergy_id`),
  ADD KEY `donor_id` (`donor_id`);

--
-- Indexes for table `donor_chronic_conditions`
--
ALTER TABLE `donor_chronic_conditions`
  ADD PRIMARY KEY (`donor_chronic_id`),
  ADD KEY `donor_id` (`donor_id`);

--
-- Indexes for table `donor_diseases`
--
ALTER TABLE `donor_diseases`
  ADD PRIMARY KEY (`donor_disease_id`),
  ADD KEY `donor_id` (`donor_id`);

--
-- Indexes for table `finder`
--
ALTER TABLE `finder`
  ADD PRIMARY KEY (`finder_id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `admin_id` (`admin_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `blood_bank`
--
ALTER TABLE `blood_bank`
  MODIFY `blood_bank_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `blood_group`
--
ALTER TABLE `blood_group`
  MODIFY `blood_group_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `blood_request`
--
ALTER TABLE `blood_request`
  MODIFY `request_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `blood_stock`
--
ALTER TABLE `blood_stock`
  MODIFY `stock_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT for table `city`
--
ALTER TABLE `city`
  MODIFY `city_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `donation_history`
--
ALTER TABLE `donation_history`
  MODIFY `donation_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=82;

--
-- AUTO_INCREMENT for table `donor`
--
ALTER TABLE `donor`
  MODIFY `donor_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=66;

--
-- AUTO_INCREMENT for table `donor_allergies`
--
ALTER TABLE `donor_allergies`
  MODIFY `donor_allergy_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- AUTO_INCREMENT for table `donor_chronic_conditions`
--
ALTER TABLE `donor_chronic_conditions`
  MODIFY `donor_chronic_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT for table `donor_diseases`
--
ALTER TABLE `donor_diseases`
  MODIFY `donor_disease_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63;

--
-- AUTO_INCREMENT for table `finder`
--
ALTER TABLE `finder`
  MODIFY `finder_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=107;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `blood_bank`
--
ALTER TABLE `blood_bank`
  ADD CONSTRAINT `blood_bank_ibfk_1` FOREIGN KEY (`admin_id`) REFERENCES `admin` (`admin_id`),
  ADD CONSTRAINT `blood_bank_ibfk_2` FOREIGN KEY (`city_id`) REFERENCES `city` (`city_id`);

--
-- Constraints for table `blood_request`
--
ALTER TABLE `blood_request`
  ADD CONSTRAINT `blood_request_ibfk_1` FOREIGN KEY (`finder_id`) REFERENCES `finder` (`finder_id`),
  ADD CONSTRAINT `blood_request_ibfk_2` FOREIGN KEY (`blood_group_id`) REFERENCES `blood_group` (`blood_group_id`),
  ADD CONSTRAINT `blood_request_ibfk_3` FOREIGN KEY (`city_id`) REFERENCES `city` (`city_id`),
  ADD CONSTRAINT `blood_request_ibfk_4` FOREIGN KEY (`admin_id`) REFERENCES `admin` (`admin_id`);

--
-- Constraints for table `blood_stock`
--
ALTER TABLE `blood_stock`
  ADD CONSTRAINT `blood_stock_ibfk_1` FOREIGN KEY (`blood_bank_id`) REFERENCES `blood_bank` (`blood_bank_id`),
  ADD CONSTRAINT `blood_stock_ibfk_2` FOREIGN KEY (`blood_group_id`) REFERENCES `blood_group` (`blood_group_id`),
  ADD CONSTRAINT `blood_stock_ibfk_3` FOREIGN KEY (`admin_id`) REFERENCES `admin` (`admin_id`);

--
-- Constraints for table `donation_history`
--
ALTER TABLE `donation_history`
  ADD CONSTRAINT `donation_history_ibfk_1` FOREIGN KEY (`donor_id`) REFERENCES `donor` (`donor_id`),
  ADD CONSTRAINT `donation_history_ibfk_2` FOREIGN KEY (`blood_bank_id`) REFERENCES `blood_bank` (`blood_bank_id`),
  ADD CONSTRAINT `donation_history_ibfk_3` FOREIGN KEY (`blood_group_id`) REFERENCES `blood_group` (`blood_group_id`);

--
-- Constraints for table `donor`
--
ALTER TABLE `donor`
  ADD CONSTRAINT `donor_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`),
  ADD CONSTRAINT `donor_ibfk_2` FOREIGN KEY (`blood_group_id`) REFERENCES `blood_group` (`blood_group_id`),
  ADD CONSTRAINT `donor_ibfk_3` FOREIGN KEY (`city_id`) REFERENCES `city` (`city_id`);

--
-- Constraints for table `donor_allergies`
--
ALTER TABLE `donor_allergies`
  ADD CONSTRAINT `donor_allergies_ibfk_1` FOREIGN KEY (`donor_id`) REFERENCES `donor` (`donor_id`);

--
-- Constraints for table `donor_chronic_conditions`
--
ALTER TABLE `donor_chronic_conditions`
  ADD CONSTRAINT `donor_chronic_conditions_ibfk_1` FOREIGN KEY (`donor_id`) REFERENCES `donor` (`donor_id`);

--
-- Constraints for table `donor_diseases`
--
ALTER TABLE `donor_diseases`
  ADD CONSTRAINT `donor_diseases_ibfk_1` FOREIGN KEY (`donor_id`) REFERENCES `donor` (`donor_id`);

--
-- Constraints for table `finder`
--
ALTER TABLE `finder`
  ADD CONSTRAINT `finder_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`);

--
-- Constraints for table `user`
--
ALTER TABLE `user`
  ADD CONSTRAINT `user_ibfk_1` FOREIGN KEY (`admin_id`) REFERENCES `admin` (`admin_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
