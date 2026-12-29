-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 10, 2026 at 08:23 AM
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
-- Database: `ultra_ticket_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `attachments`
--

CREATE TABLE `attachments` (
  `attachment_id` int(11) NOT NULL,
  `ticket_id` int(11) NOT NULL,
  `message_id` int(11) DEFAULT NULL,
  `file_path` varchar(255) NOT NULL,
  `uploaded_by` int(11) NOT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `branches`
--

CREATE TABLE `branches` (
  `branch_id` int(11) NOT NULL,
  `branch_name` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `branches`
--

INSERT INTO `branches` (`branch_id`, `branch_name`, `created_at`) VALUES
(1, 'Head Office (Angono)', '2026-02-10 09:01:34'),
(2, 'Pet Plans (Guadalupe)', '2026-02-10 09:01:34'),
(3, 'Sucat Office', '2026-02-10 09:01:34');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `category_name`, `created_at`, `updated_at`) VALUES
(1, 'Hardware', '2026-01-09 03:58:31', '2026-01-09 03:58:31'),
(2, 'Software', '2026-01-09 03:58:31', '2026-01-09 03:58:31'),
(3, 'Network', '2026-01-09 03:58:31', '2026-01-09 03:58:31'),
(4, 'NetSuite', '2026-01-09 03:58:31', '2026-03-02 05:26:26'),
(5, 'Accounts', '2026-01-09 03:58:31', '2026-03-02 05:26:49'),
(6, 'Others', '2026-03-02 05:24:27', '2026-03-02 05:24:27');

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `department_id` int(11) NOT NULL,
  `department_name` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`department_id`, `department_name`, `created_at`, `updated_at`) VALUES
(1, 'MIS', '2026-01-09 03:58:31', '2026-01-09 03:58:31'),
(2, 'HR', '2026-01-09 03:58:31', '2026-01-09 03:58:31'),
(3, 'Sales', '2026-01-09 03:58:31', '2026-01-09 03:58:31'),
(4, 'Finance', '2026-01-09 03:58:31', '2026-01-09 03:58:31'),
(5, 'E-Commerce', '2026-01-09 03:58:31', '2026-02-11 02:48:42'),
(6, 'Managers', '2026-01-09 03:58:31', '2026-02-11 02:48:58'),
(7, 'UIC', '2026-03-19 06:09:55', '2026-03-19 06:30:31'),
(8, 'FSD', '2026-03-19 06:09:55', '2026-03-19 06:30:39'),
(9, 'Billing', '2026-03-19 06:09:55', '2026-03-19 06:09:55'),
(10, 'T&W', '2026-03-19 06:09:55', '2026-03-19 06:09:55'),
(11, 'Imports', '2026-03-19 06:09:55', '2026-03-19 06:09:55'),
(12, 'Admin', '2026-03-19 06:09:55', '2026-03-19 06:09:55'),
(13, 'Purchasing', '2026-03-19 06:09:55', '2026-03-19 06:09:55'),
(14, 'Refurbishing', '2026-03-19 06:33:22', '2026-03-19 06:33:22'),
(15, 'MMD', '2026-03-19 06:33:22', '2026-03-19 06:33:22'),
(16, 'SAD', '2026-04-06 02:02:05', '2026-04-06 02:02:05'),
(17, 'CNC', '2026-04-06 02:02:05', '2026-04-06 02:02:05'),
(18, 'Marketing', '2026-04-07 02:49:40', '2026-04-07 02:49:40');

-- --------------------------------------------------------

--
-- Table structure for table `priorities`
--

CREATE TABLE `priorities` (
  `priority_id` int(11) NOT NULL,
  `priority_name` varchar(50) NOT NULL,
  `sla_hours` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `priorities`
--

INSERT INTO `priorities` (`priority_id`, `priority_name`, `sla_hours`, `created_at`, `updated_at`) VALUES
(1, 'Low', 72, '2026-01-09 03:58:31', '2026-01-09 03:58:31'),
(2, 'Medium', 48, '2026-01-09 03:58:31', '2026-01-09 03:58:31'),
(3, 'High', 24, '2026-01-09 03:58:31', '2026-01-09 03:58:31'),
(4, 'Critical', 4, '2026-01-09 03:58:31', '2026-01-09 03:58:31'),
(5, 'Emergency', 1, '2026-01-09 03:58:31', '2026-01-09 03:58:31');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `role_id` int(11) NOT NULL,
  `role_name` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`role_id`, `role_name`, `created_at`, `updated_at`) VALUES
(1, 'admin', '2026-01-09 03:58:31', '2026-01-09 03:58:31'),
(2, 'tech_support', '2026-01-09 03:58:31', '2026-01-09 03:58:31'),
(3, 'employee', '2026-01-09 03:58:31', '2026-01-09 03:58:31');

-- --------------------------------------------------------

--
-- Table structure for table `tickets`
--

CREATE TABLE `tickets` (
  `ticket_id` int(11) NOT NULL,
  `ticket_number` varchar(30) NOT NULL,
  `created_by` varchar(11) NOT NULL,
  `assigned_to` varchar(11) DEFAULT NULL,
  `department_id` int(11) NOT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `category_id` int(11) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `status_id` int(11) NOT NULL,
  `priority_id` int(11) NOT NULL,
  `closed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `is_resolved` tinyint(1) DEFAULT NULL,
  `remarks` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tickets`
--

INSERT INTO `tickets` (`ticket_id`, `ticket_number`, `created_by`, `assigned_to`, `department_id`, `branch_id`, `category_id`, `subject`, `description`, `status_id`, `priority_id`, `closed_at`, `created_at`, `updated_at`, `is_resolved`, `remarks`) VALUES
(162, 'TKT-0000001', '01-20159-25', '07-19745-22', 1, 1, 6, 'COMPUTER UNABLE TO OPEN ', 'Computer started to hang first then after awhile it was totally block out. already initiated to restart  from AVR but still unable to open. ', 4, 1, '2026-03-31 05:13:48', '2026-03-31 04:01:30', '2026-03-31 05:13:48', 1, 'fixed'),
(163, 'TKT-0000002', '01-20182-25', '00000001', 5, 1, 1, 'Request Printer Connection', 'Connect the PC to Showroom Printer ', 4, 1, '2026-04-01 02:40:57', '2026-04-01 02:38:46', '2026-04-01 02:40:57', 1, 'connected ecom pc to showroom printer'),
(164, 'TKT-0000003', '01-11413-02', '00000001', 3, 1, 1, 'sad new printer set up', 'Re installation of new printer at sales admin. dept.', 4, 2, '2026-04-06 01:59:45', '2026-04-06 01:54:59', '2026-04-06 01:59:45', 1, 'Ticket Resolved'),
(165, 'TKT-0000004', '01-20250-26', '00000001', 3, 1, 6, 'No scanning access', 'Please add my email to the printer to allow me to use the scan function. Thank you', 4, 1, '2026-04-06 03:17:51', '2026-04-06 03:15:10', '2026-04-06 03:17:51', 1, 'registered device IP address to scanner'),
(166, 'TKT-0000005', '01-20201-25', '00000001', 2, 1, 6, 'Biometrics Enrollment', 'Pa-enroll po si Sir Miki for biometrics:\n\nName: Paul Michael Arnaiz\nPosition: Team Leader - Duck Donuts\nEmployee No.: 04-20292-26\nBiometrics No.: 3032\n\nthank you!', 4, 1, '2026-04-07 03:11:52', '2026-04-07 02:34:41', '2026-04-07 03:11:52', 1, 'done. enrolled'),
(167, 'TKT-0000006', '01-20284-26', '00000001', 16, 1, 6, 'Adding User in New Printer ', 'Sir Good Morning po need ko additional name sa printer namin both Scanning & Printing here.\n\n\nThank you Sir.', 4, 1, '2026-04-07 03:24:48', '2026-04-07 02:56:49', '2026-04-07 03:24:48', 1, 'Registered to scanner & printer'),
(168, 'TKT-0000007', '011912717', '00000001', 18, 1, 6, 'Request shared folders for ecom/marketing', 'Please create shared folder for ecom and mktg team for easy access for priting', 4, 1, '2026-04-07 03:51:03', '2026-04-07 03:09:06', '2026-04-07 03:51:03', 1, 'done. shared folder can be accessed by ecommerce and marketing department'),
(169, 'TKT-0000008', '01-19710-22', '00000003', 16, 1, 2, 'ADJUSTMENT OF DATE & TIME', 'set to the correct time and date. ', 4, 1, '2026-04-07 03:24:08', '2026-04-07 03:18:53', '2026-04-07 03:24:08', 1, 'synced date and time'),
(170, 'TKT-0000009', '01-18323-11', '07-19745-22', 11, 3, 1, 'MONITOR ', 'POWER INTERRUPTION-MONITOR', 4, 1, '2026-04-07 09:36:19', '2026-04-07 05:15:20', '2026-04-07 09:36:19', 1, 'done'),
(171, 'TKT-0000010', 'CHARLOTTE', '00000001', 16, 1, 6, 'WEB/INTERNET CONCERN', '\nGood day MIS team,\n\nRequesting assistance re-web/internet concern.\n\"Can\'t reach this page\'\' encounter in my Microsoft edge web.\n\nThank you.', 4, 1, '2026-04-07 06:16:11', '2026-04-07 05:45:55', '2026-04-07 06:16:11', 1, 'fixed issue by restarting device'),
(172, 'TKT-0000011', '01-30492-14', '00000001', 3, 1, 3, 'cannot print', 'Cannot Print to Printer', 4, 1, '2026-04-07 06:34:35', '2026-04-07 06:06:31', '2026-04-07 06:34:35', 1, 'wrong TCP port for printer. resolved'),
(173, 'TKT-0000012', '01-19456-19', '00000001', 3, 1, 3, 'CANNOT ACCESS DOCUVU', 'can\'t reach this page ', 4, 1, '2026-04-08 02:31:45', '2026-04-08 01:55:34', '2026-04-08 02:31:45', 1, 'resolved dns issue'),
(174, 'TKT-0000013', '01-19710-22', '00000001', 16, 1, 5, 'Request for Zoom link for Friday Mass', 'May I request the zoom link for our Thanksgiving Mass this coming Friday April 10, 2026, at 12:15pm. Thank you', 4, 1, '2026-04-08 02:19:37', '2026-04-08 02:18:31', '2026-04-08 02:19:37', 1, 'done creating zoom link for friday mass'),
(175, 'TKT-0000014', '01-19486-19', '00000001', 3, 1, 1, 'MONITOR POWER', 'Cánt open the monitor', 4, 1, '2026-04-08 05:39:56', '2026-04-08 05:36:01', '2026-04-08 05:39:56', 1, 'Loose VGA Cable'),
(176, 'TKT-0000015', '01-20265-26', '00000001', 3, 1, 5, 'One Drive Assistance', 'Further assistance in One Drive connection', 4, 1, '2026-04-08 09:27:46', '2026-04-08 09:25:07', '2026-04-08 09:27:46', 1, 'Logged in onedrive');

-- --------------------------------------------------------

--
-- Table structure for table `ticket_history`
--

CREATE TABLE `ticket_history` (
  `history_id` int(11) NOT NULL,
  `ticket_id` int(11) NOT NULL,
  `changed_by` int(11) NOT NULL,
  `old_status_id` int(11) NOT NULL,
  `new_status_id` int(11) NOT NULL,
  `remarks` varchar(255) DEFAULT NULL,
  `changed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ticket_messages`
--

CREATE TABLE `ticket_messages` (
  `message_id` int(11) NOT NULL,
  `ticket_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `parent_message_id` int(11) DEFAULT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ticket_messages`
--

INSERT INTO `ticket_messages` (`message_id`, `ticket_id`, `user_id`, `parent_message_id`, `message`, `created_at`) VALUES
(52, 51, 1, NULL, 'tapos ana', '2026-02-20 10:23:50'),
(115, 162, 34, NULL, 'good afternoon mam, na check nyo po if nakasaksak ng ayo yung cables po nung monitor?', '2026-03-31 05:11:52'),
(116, 167, 34, NULL, 'hi mam remote ko po pc mo po', '2026-04-07 03:15:47'),
(117, 171, 34, NULL, 'na try mo na po mag restart ng pc mam?', '2026-04-07 05:47:29'),
(118, 173, 34, NULL, 'naka connect naman po ba sa tamang wifi po sir?', '2026-04-08 02:02:15');

-- --------------------------------------------------------

--
-- Table structure for table `ticket_status`
--

CREATE TABLE `ticket_status` (
  `status_id` int(11) NOT NULL,
  `status_name` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ticket_status`
--

INSERT INTO `ticket_status` (`status_id`, `status_name`, `created_at`, `updated_at`) VALUES
(1, 'Open', '2026-01-09 03:58:31', '2026-01-13 03:54:51'),
(2, 'In Progress', '2026-01-09 03:58:31', '2026-01-09 03:58:31'),
(3, 'On Hold', '2026-01-09 03:58:31', '2026-01-09 03:58:31'),
(4, 'Closed', '2026-01-09 03:58:31', '2026-02-18 06:31:02');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `employee_id` varchar(50) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `position` varchar(150) NOT NULL,
  `department_id` int(11) NOT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `role_id` int(11) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `employee_id`, `first_name`, `last_name`, `position`, `department_id`, `branch_id`, `role_id`, `email`, `password_hash`, `is_active`, `created_at`, `updated_at`) VALUES
(1, '02-20233-25', 'Nathaniel', 'Talag', 'Programmer', 1, 1, 1, 'admin@ubix.com.ph', '1234', 0, '2026-01-09 03:58:31', '2026-04-06 01:49:32'),
(2, '00000001', 'Marcus', 'Sausa', 'IT Support', 1, 1, 2, 'itsupport@ubix.com.ph', '1234', 1, '2026-01-09 03:58:31', '2026-03-17 00:16:05'),
(29, '00000003', 'Nathaniel', 'Talag', 'Programmer', 2, 1, 2, 'itsupport2@ubix.com.ph', '1234', 1, '2026-03-02 08:47:49', '2026-03-17 08:16:57'),
(33, '01-30469-24', 'Bon', 'Bidan', 'MIS Manager', 1, 1, 1, 'demetrio.bidan@ubix.com.ph', 'M1s@dm1n', 1, '2026-03-16 09:17:24', '2026-03-17 00:15:08'),
(34, '01-20152-25', 'Marcus', 'Sausa', 'IT Support', 1, 1, 1, 'marcus.sausa@ubix.com.ph', 'ballIslife_24', NULL, '2026-03-16 09:20:48', '2026-03-18 07:48:43'),
(35, '01-20198-25', 'Elijah Luis', 'Mayrina', 'Programmer', 1, 1, 1, 'elijah.mayrina@ubix.com.ph', 'Ubix@12345!', 0, '2026-03-17 05:18:11', '2026-03-17 05:50:21'),
(36, '00000002', 'Elijah Luis', 'Mayrina', 'pro gamer', 1, 1, 2, 'itsupport1@ubix.com.ph', '1234', 1, '2026-03-17 05:31:51', '2026-03-17 06:25:45'),
(38, '01-20201-25', 'Bianca', 'Bartolome', 'Recruitment Assistant', 2, 1, 3, 'bianca.bartolome@ubix.com.ph', 'Rachmaninoff01!', 1, '2026-03-17 06:55:31', '2026-03-17 06:55:31'),
(39, '07-19745-22', 'Jutham', 'Igana', 'IT Technical Support', 1, 3, 2, 'jutham.igana@ubix.com.ph', 'm1s@dm1n', 1, '2026-03-18 03:54:11', '2026-03-18 05:08:17'),
(40, '01-32603-25', 'Andre Thomas Luis', 'Enero', 'Management Trainee', 5, 1, 3, 'andre.enero@ubix.com.ph', '123456789', 1, '2026-03-18 07:42:01', '2026-03-18 07:42:01'),
(41, '3010', 'Mark Kenneth', 'Morales', 'Audit Supervisor ', 4, 3, 3, 'mark.morales@ubix.com.ph', 'mandy@18', 1, '2026-03-18 23:38:55', '2026-03-18 23:38:55'),
(42, '00-13127-09', 'Allan Eric', 'Galicha', 'Senior Billing Specialist', 4, 3, 3, 'allan.galicha@ubix.com.ph', 'bading', 1, '2026-03-19 00:08:29', '2026-03-19 00:08:29'),
(43, '01-19979-24', 'JUDY', 'FABON', 'Billing Specialist', 4, 3, 3, 'judy.fabon@ubix.com.ph', 'September14.', 1, '2026-03-19 00:12:02', '2026-03-19 00:12:02'),
(44, '01-20080-24', 'Allyca Rose', 'Garcia', 'Billing Specialist', 4, 3, 3, 'allyca.rose@ubix.com.ph', 'Armg2828', 1, '2026-03-19 00:14:12', '2026-03-19 00:14:12'),
(45, '01-18323-11', 'JOHN RIYDH', 'DE ASIS', 'SR. BILLING SPECIALIST', 11, 3, 3, 'jr.deasis@ubix.com.ph', '08152016', 1, '2026-03-19 00:16:01', '2026-04-07 05:37:59'),
(46, '01-19869-23', 'Anna Patricia', 'Yatco', 'Billing Assistant', 4, 3, 3, 'annapatricia.yatco@ubix.com.ph', 'aicirtap20', 1, '2026-03-19 00:16:02', '2026-03-19 00:16:02'),
(47, '01-20057-24', 'Jenalyn', 'Padilla', 'Billing Specialist', 4, 3, 3, 'jenalyn.padilla@ubix.com.ph', 'Bahalaka', 1, '2026-03-19 00:16:37', '2026-03-19 00:16:37'),
(48, '01-19955-24', 'Mary Joy', 'Abinal', 'Work Controller', 6, 3, 3, 'maryjoy.abinal@ubix.com.ph', 'Fsdsouth1234', 1, '2026-03-19 00:19:39', '2026-03-19 00:19:39'),
(49, '01-19505-20', 'Arnold', 'Dato', 'T&W ASSISTANT MANAGER', 5, 3, 3, 'arnold.dato@ubix.com.ph', '246810', 1, '2026-03-19 00:33:16', '2026-03-19 00:33:16'),
(50, '12-30763-22', 'catherine', 'montajes', 'admin staff', 6, 3, 3, 'catherine.lanaria@ubix.com.phf', 'Vanellope28', 1, '2026-03-19 03:40:17', '2026-03-19 03:40:17'),
(51, '01-20159-25', 'MARIEL', 'RAMOS', 'Transport & Warehouse Assistant', 12, 3, 3, 'mariel.ramos@ubix.com.ph', '923502@Yael', NULL, '2026-03-31 03:57:09', '2026-03-31 03:57:54'),
(52, '01-20182-25', 'Jaslee', 'Cabrera', 'Multimedia Designer', 5, 1, 3, 'jaslee.cabrera@ubix.com.ph', 'Zehadon.120402', NULL, '2026-04-01 02:03:11', '2026-04-07 07:12:20'),
(53, '01-11413-02', 'MARICEL', 'REYES', 'Asst Manager ', 16, 1, 3, 'maricel.reyes@ubix.com.ph', 'cel0828', 1, '2026-04-06 01:53:23', '2026-04-06 02:09:26'),
(54, '01-20250-26', 'Kenneth', 'Esguerra', 'Account Executive', 3, 1, 3, 'kenneth.esguerra@ubix.com.ph', 'Esguerra@1998', 1, '2026-04-06 03:05:48', '2026-04-06 03:05:48'),
(55, '01-20284-26', 'Ana Mae', 'Cantado', 'Sales Administrative Assistant', 16, 1, 3, 'ana.cantado@ubix.com.ph', 'Nam@01231998', 1, '2026-04-07 02:54:46', '2026-04-07 02:54:46'),
(56, '011912717', 'Jr', 'Bubon', 'Asst. Graphic artist supervisor', 18, 1, 3, 'jr.bubon@ubix.com.ph', 'jrbubon', 1, '2026-04-07 03:07:10', '2026-04-07 03:07:10'),
(57, '01-19710-22', 'Rhea Mae', 'Dionglay', 'Sales Admin Assistant', 16, 1, 3, 'rhea.dionglay@ubix.com.ph', 'rhea@2026', 1, '2026-04-07 03:16:11', '2026-04-07 03:16:11'),
(58, '011839111', 'Carla', 'Azura', 'HR', 2, 1, 3, 'carla.azura@ubix.com.ph', '0303', 1, '2026-04-07 03:23:33', '2026-04-07 03:23:33'),
(59, 'CHARLOTTE', 'CHARLOTTE', 'CORCUERA', 'ADMIN ASSISTANT SUPERVISOR', 16, 1, 3, 'csd.admin@ubix.com.ph', 'Charlotte10', NULL, '2026-04-07 05:37:52', '2026-04-07 05:39:04'),
(60, '01-19456-19', 'Reynaldo', 'Francisco', 'SALES SUPERVISOR', 3, 1, 3, 'reynaldo.francisco@ubix.com.ph', 'UBIX@52', 1, '2026-04-07 06:04:48', '2026-04-07 06:04:48'),
(61, '01-30492-14', 'Ron', 'Cabrera', 'Sr. Sales Manager', 3, 1, 3, 'ron.cabrera@ubix.com.ph', 'Rileigh@06', 1, '2026-04-07 06:05:12', '2026-04-07 06:05:12'),
(62, '013088802', 'Maria Lucila', 'Zosa', 'AM', 15, 3, 3, 'candi.zosa@ubix.com', 'purchasing', 1, '2026-04-07 06:09:02', '2026-04-07 06:09:02'),
(63, '01-19473-19', 'Janet', 'Belando', 'Sales Assistant', 3, 1, 3, 'janet.belando@ubix.com.ph', 'Sales@246810', 1, '2026-04-07 06:09:42', '2026-04-07 06:09:42'),
(64, '011946119', 'BIEN FLOR', 'VALDEZ', 'CSO', 3, 1, 3, 'bien.valdez@ubix.com.ph', 'Sys@dm123', 1, '2026-04-08 00:02:34', '2026-04-08 00:02:34'),
(65, '01-19486-19', 'ALLEN ROSE', 'CAHILIG', 'CSO', 3, 1, 3, 'allen.cahilig@ubix.com.ph', 'allenubix', 1, '2026-04-08 05:33:44', '2026-04-08 05:33:44'),
(66, '01-20265-26', 'Timothy', 'Austria', 'Account Executive - PP', 3, 1, 3, 'timothy.austria@ubix.com.ph', 'Tinay152356!', 1, '2026-04-08 09:24:01', '2026-04-08 09:24:01');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `attachments`
--
ALTER TABLE `attachments`
  ADD PRIMARY KEY (`attachment_id`),
  ADD KEY `ticket_id` (`ticket_id`),
  ADD KEY `message_id` (`message_id`),
  ADD KEY `uploaded_by` (`uploaded_by`);

--
-- Indexes for table `branches`
--
ALTER TABLE `branches`
  ADD PRIMARY KEY (`branch_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`),
  ADD UNIQUE KEY `category_name` (`category_name`);

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`department_id`),
  ADD UNIQUE KEY `department_name` (`department_name`);

--
-- Indexes for table `priorities`
--
ALTER TABLE `priorities`
  ADD PRIMARY KEY (`priority_id`),
  ADD UNIQUE KEY `priority_name` (`priority_name`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`role_id`),
  ADD UNIQUE KEY `role_name` (`role_name`);

--
-- Indexes for table `tickets`
--
ALTER TABLE `tickets`
  ADD PRIMARY KEY (`ticket_id`),
  ADD UNIQUE KEY `ticket_number` (`ticket_number`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `assigned_to` (`assigned_to`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `status_id` (`status_id`),
  ADD KEY `priority_id` (`priority_id`),
  ADD KEY `tickets_ibfk_6` (`department_id`),
  ADD KEY `tickets_ibfk_7` (`branch_id`);

--
-- Indexes for table `ticket_history`
--
ALTER TABLE `ticket_history`
  ADD PRIMARY KEY (`history_id`),
  ADD KEY `ticket_id` (`ticket_id`),
  ADD KEY `changed_by` (`changed_by`),
  ADD KEY `old_status_id` (`old_status_id`),
  ADD KEY `new_status_id` (`new_status_id`);

--
-- Indexes for table `ticket_messages`
--
ALTER TABLE `ticket_messages`
  ADD PRIMARY KEY (`message_id`),
  ADD KEY `ticket_id` (`ticket_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `parent_message_id` (`parent_message_id`);

--
-- Indexes for table `ticket_status`
--
ALTER TABLE `ticket_status`
  ADD PRIMARY KEY (`status_id`),
  ADD UNIQUE KEY `status_name` (`status_name`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `employee_id` (`employee_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `department_id` (`department_id`),
  ADD KEY `role_id` (`role_id`),
  ADD KEY `users_ibfk_3` (`branch_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `branches`
--
ALTER TABLE `branches`
  MODIFY `branch_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tickets`
--
ALTER TABLE `tickets`
  MODIFY `ticket_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=177;

--
-- AUTO_INCREMENT for table `ticket_messages`
--
ALTER TABLE `ticket_messages`
  MODIFY `message_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=119;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tickets`
--
ALTER TABLE `tickets`
  ADD CONSTRAINT `tickets_ibfk_6` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`),
  ADD CONSTRAINT `tickets_ibfk_7` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`branch_id`);

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_3` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`branch_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
