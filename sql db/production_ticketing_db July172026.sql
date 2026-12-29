-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 17, 2026 at 08:35 AM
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
-- Database: `production_ticketing_db`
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
(6, 'Others', '2026-03-02 05:24:27', '2026-03-02 05:24:27'),
(7, 'ABSS', '2026-04-13 06:57:19', '2026-04-13 06:59:34'),
(8, 'DocuVu', '2026-04-13 06:57:19', '2026-04-13 06:59:31');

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
(7, 'Okamura', '2026-03-19 06:09:55', '2026-04-20 03:42:43'),
(8, 'FSD', '2026-03-19 06:09:55', '2026-03-19 06:30:39'),
(9, 'Billing', '2026-03-19 06:09:55', '2026-03-19 06:09:55'),
(10, 'T&W', '2026-03-19 06:09:55', '2026-03-19 06:09:55'),
(11, 'Imports', '2026-03-19 06:09:55', '2026-03-19 06:09:55'),
(12, 'Admin', '2026-03-19 06:09:55', '2026-03-19 06:09:55'),
(13, 'Purchasing', '2026-03-19 06:09:55', '2026-03-19 06:09:55'),
(14, 'Refurbishing', '2026-03-19 06:33:22', '2026-03-19 06:33:22'),
(15, 'MMD', '2026-03-19 06:33:22', '2026-03-19 06:33:22'),
(16, 'SAD', '2026-04-06 02:02:05', '2026-04-06 02:02:05'),
(17, 'C&C', '2026-04-06 02:02:05', '2026-04-30 02:02:51'),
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
  `accepted_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `is_accepted` tinyint(1) DEFAULT 0,
  `is_resolved` tinyint(1) DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `attachment` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tickets`
--

INSERT INTO `tickets` (`ticket_id`, `ticket_number`, `created_by`, `assigned_to`, `department_id`, `branch_id`, `category_id`, `subject`, `description`, `status_id`, `priority_id`, `closed_at`, `created_at`, `accepted_at`, `updated_at`, `is_accepted`, `is_resolved`, `remarks`, `attachment`) VALUES
(162, 'TKT-0000001', '01-20159-25', '07-19745-22', 1, 1, 6, 'COMPUTER UNABLE TO OPEN ', 'Computer started to hang first then after awhile it was totally block out. already initiated to restart  from AVR but still unable to open. ', 4, 1, '2026-03-31 05:13:48', '2026-03-31 04:01:30', NULL, '2026-03-31 05:13:48', 0, 1, 'fixed', NULL),
(163, 'TKT-0000002', '01-20182-25', '01-20152-25', 5, 1, 1, 'Request Printer Connection', 'Connect the PC to Showroom Printer ', 4, 1, '2026-04-01 02:40:57', '2026-04-01 02:38:46', NULL, '2026-05-05 04:54:30', 0, 1, 'connected ecom pc to showroom printer', NULL),
(164, 'TKT-0000003', '01-11413-02', '01-20152-25', 3, 1, 1, 'sad new printer set up', 'Re installation of new printer at sales admin. dept.', 4, 2, '2026-04-06 01:59:45', '2026-04-06 01:54:59', NULL, '2026-05-05 04:41:26', 0, 1, 'Ticket Resolved', NULL),
(165, 'TKT-0000004', '01-20250-26', '01-20152-25', 3, 1, 6, 'No scanning access', 'Please add my email to the printer to allow me to use the scan function. Thank you', 4, 1, '2026-04-06 03:17:51', '2026-04-06 03:15:10', NULL, '2026-05-05 04:54:53', 0, 1, 'registered device IP address to scanner', NULL),
(166, 'TKT-0000005', '01-20201-25', '01-20152-25', 2, 1, 6, 'Biometrics Enrollment', 'Pa-enroll po si Sir Miki for biometrics:\n\nName: Paul Michael Arnaiz\nPosition: Team Leader - Duck Donuts\nEmployee No.: 04-20292-26\nBiometrics No.: 3032\n\nthank you!', 4, 1, '2026-04-07 03:11:52', '2026-04-07 02:34:41', NULL, '2026-05-05 04:55:09', 0, 1, 'done. enrolled', NULL),
(167, 'TKT-0000006', '01-20284-26', '01-20152-25', 16, 1, 6, 'Adding User in New Printer ', 'Sir Good Morning po need ko additional name sa printer namin both Scanning & Printing here.\n\n\nThank you Sir.', 4, 1, '2026-04-07 03:24:48', '2026-04-07 02:56:49', NULL, '2026-05-05 04:55:34', 0, 1, 'Registered to scanner & printer', NULL),
(168, 'TKT-0000007', '011912717', '01-20152-25', 18, 1, 6, 'Request shared folders for ecom/marketing', 'Please create shared folder for ecom and mktg team for easy access for priting', 4, 1, '2026-04-07 03:51:03', '2026-04-07 03:09:06', NULL, '2026-05-05 04:56:17', 0, 1, 'done. shared folder can be accessed by ecommerce and marketing department', NULL),
(169, 'TKT-0000008', '01-19710-22', '02-20233-25', 16, 1, 2, 'ADJUSTMENT OF DATE & TIME', 'set to the correct time and date. ', 4, 1, '2026-04-07 03:24:08', '2026-04-07 03:18:53', NULL, '2026-06-30 06:23:02', 0, 1, 'synced date and time', NULL),
(170, 'TKT-0000009', '01-18323-11', '07-19745-22', 11, 3, 1, 'MONITOR ', 'POWER INTERRUPTION-MONITOR', 4, 1, '2026-04-07 09:36:19', '2026-04-07 05:15:20', NULL, '2026-04-07 09:36:19', 0, 1, 'done', NULL),
(171, 'TKT-0000010', 'CHARLOTTE', '01-20152-25', 16, 1, 6, 'WEB/INTERNET CONCERN', '\nGood day MIS team,\n\nRequesting assistance re-web/internet concern.\n\"Can\'t reach this page\'\' encounter in my Microsoft edge web.\n\nThank you.', 4, 1, '2026-04-07 06:16:11', '2026-04-07 05:45:55', NULL, '2026-05-05 04:56:39', 0, 1, 'fixed issue by restarting device', NULL),
(172, 'TKT-0000011', '01-30492-14', '01-20152-25', 3, 1, 3, 'cannot print', 'Cannot Print to Printer', 4, 1, '2026-04-07 06:34:35', '2026-04-07 06:06:31', NULL, '2026-05-05 04:56:52', 0, 1, 'wrong TCP port for printer. resolved', NULL),
(173, 'TKT-0000012', '01-19456-19', '01-20152-25', 3, 1, 3, 'CANNOT ACCESS DOCUVU', 'can\'t reach this page ', 4, 1, '2026-04-08 02:31:45', '2026-04-08 01:55:34', NULL, '2026-05-05 04:58:55', 0, 1, 'resolved dns issue', NULL),
(174, 'TKT-0000013', '01-19710-22', '01-20152-25', 16, 1, 5, 'Request for Zoom link for Friday Mass', 'May I request the zoom link for our Thanksgiving Mass this coming Friday April 10, 2026, at 12:15pm. Thank you', 4, 1, '2026-04-08 02:19:37', '2026-04-08 02:18:31', NULL, '2026-05-05 04:58:55', 0, 1, 'done creating zoom link for friday mass', NULL),
(175, 'TKT-0000014', '01-19486-19', '01-20152-25', 3, 1, 1, 'MONITOR POWER', 'Cánt open the monitor', 4, 1, '2026-04-08 05:39:56', '2026-04-08 05:36:01', NULL, '2026-05-05 04:58:55', 0, 1, 'Loose VGA Cable', NULL),
(176, 'TKT-0000015', '01-20265-26', '01-20152-25', 3, 1, 5, 'One Drive Assistance', 'Further assistance in One Drive connection', 4, 1, '2026-04-08 09:27:46', '2026-04-08 09:25:07', NULL, '2026-05-05 04:58:55', 0, 1, 'Logged in onedrive', NULL),
(177, 'TKT-0000016', '01-32602-25', '01-20152-25', 2, 1, 3, 'No internet connection', 'No internet connection', 4, 2, '2026-04-13 07:22:53', '2026-04-13 07:17:16', NULL, '2026-05-05 04:58:55', 0, 1, 'resolved IP address conflict', NULL),
(178, 'TKT-0000017', '01-19104-17', '01-20152-25', 3, 1, 2, 'ADOBE ACROBAT INSTALLATION', 'Requesting for assistance on the installation of Adobe Acrobat to access PDF file.', 4, 1, '2026-04-14 00:49:07', '2026-04-14 00:34:36', NULL, '2026-05-05 04:58:55', 0, 1, 'Installed Adobe Acrobat Rdr', NULL),
(179, 'TKT-0000018', '01-20201-25', '01-20152-25', 2, 1, 1, 'Request of Peripheral Equipment for the New Hire', 'Hello! Can we request for the ff. equipment for my successor (Nicole Jesusa Rafols - Recruitment Assistant):\n- Keyboard\n- Mouse\n- Webcam\n\nShe can have the equipment on or before Monday, April 20 since may gagamitin pa naman kami rito (my personal keyboard & mouse).\n\nThank you!', 4, 1, '2026-04-14 05:29:11', '2026-04-14 00:39:52', NULL, '2026-05-05 04:58:55', 0, 1, 'Deployed desktop accessories ', NULL),
(180, 'TKT-0000019', '01-20250-26', '01-20152-25', 3, 1, 6, 'Outgoing Call Issue', 'I’m experiencing an issue and cannot make outgoing calls.', 4, 1, '2026-04-14 05:29:43', '2026-04-14 02:17:01', NULL, '2026-05-05 04:58:55', 0, 1, 'Already reported to telephone provider', NULL),
(181, 'TKT-0000020', '01-32602-25', '01-20152-25', 2, 1, 6, 'Scanning not working', 'Scanning is not working when it is selected under my name, but it works for others.', 4, 1, '2026-04-14 07:07:45', '2026-04-14 06:14:20', NULL, '2026-05-05 04:58:55', 0, 1, 'resolved scanning issue, IP address conflict', NULL),
(182, 'TKT-0000021', '01-20071-24', '01-20152-25', 3, 1, 3, 'No Internet Connection', 'Can\'t access internet', 4, 1, '2026-04-14 08:48:06', '2026-04-14 08:44:49', NULL, '2026-05-05 04:58:55', 0, 1, 'Network switch was turned off', NULL),
(183, 'TKT-0000022', '01-20081-24', '01-20152-25', 3, 1, 2, 'TRANSFER OF EMAIL ACCOUNT TO NEW CSO', 'Change name prior to my existing email for Mr. AARON CAMACHO as the new Customer Service Officer', 4, 1, '2026-04-15 06:22:34', '2026-04-15 03:14:03', NULL, '2026-05-05 04:58:55', 0, 1, 'no on boarding date from HR', NULL),
(184, 'TKT-0000023', 'CHARLOTTE', '01-20152-25', 16, 1, 3, 'CONNECTION PROBLEM ENCOUNTER', 'Hi MIS,\n\nMay I please request for your assistance re connection problem encounter.\n\n\nThanks and regards,\nCharlotte', 4, 1, '2026-04-15 06:42:01', '2026-04-15 06:20:13', NULL, '2026-05-05 04:58:55', 0, 1, 'checked DNS issue', NULL),
(185, 'TKT-0000024', 'CHARLOTTE', '01-20152-25', 16, 1, 3, 'CONNECTION PROBLEM ENCOUNTER', '\nHi Marcus, \n\nThe issue with the internet earlier are not yet resolve. \nFor your checking again. Thank you\n\n', 4, 1, '2026-04-15 08:36:36', '2026-04-15 07:28:15', NULL, '2026-05-05 04:58:55', 0, 1, 'resolved', NULL),
(186, 'TKT-0000025', '011946119', '01-20152-25', 3, 1, 2, 'MS Excel Blank sceen', 'Unable to used MS Excel due to white/blank screen.', 4, 1, '2026-04-16 01:37:08', '2026-04-16 00:58:18', NULL, '2026-05-05 04:58:55', 0, 1, 'browser issue', NULL),
(187, 'TKT-0000026', '01-20056-24', '01-20152-25', 3, 1, 3, 'connection', 'Cant open the website', 4, 1, '2026-04-16 09:07:52', '2026-04-16 09:04:07', NULL, '2026-05-05 04:58:55', 0, 1, 'reslved internet issue', NULL),
(188, 'TKT-0000027', '01-20284-26', '02-20233-25', 3, 1, 4, 'Di makasearch ng SI', 'kapg nagoopen ako nag eerror sya tulad ng sent ko sayo sa teams sir marc', 4, 1, '2026-04-17 01:47:46', '2026-04-16 09:25:06', NULL, '2026-06-30 06:23:02', 0, 1, 'Need to Switch roles in Netsuite to be able to search Sales Invoice', NULL),
(189, 'TKT-0000028', '01-20295-26', '01-20152-25', 2, 1, 2, 'MS Teams Error', 'Nagloloko po yung Teams ayaw magload ng messages thanks po', 4, 1, '2026-04-17 03:52:46', '2026-04-17 03:00:28', NULL, '2026-05-05 04:58:55', 0, 1, 'relogged in MS accunt', NULL),
(190, 'TKT-0000029', '01-19710-22', '01-20152-25', 16, 1, 1, 'REPLACEMENT OF BATTERY', 'Replacement of battery to set automatically the date & time once turn on the PC', 4, 1, '2026-04-17 09:32:23', '2026-04-17 09:30:03', NULL, '2026-05-05 04:58:55', 0, 1, 'replaced cmos battery', NULL),
(191, 'TKT-0000030', '01-19710-22', '01-20152-25', 16, 1, 2, 'Software assistance', 'Assistance for preview details of documents', 4, 1, '2026-04-17 09:36:16', '2026-04-17 09:33:07', NULL, '2026-05-05 04:58:55', 0, 1, 'resolved issue', NULL),
(193, 'TKT-0000032', '02-20233-25', NULL, 4, 1, 6, 'galing 5th floor dapat to', 'dapat sa 5th floor HO wifi to', 4, 4, '2026-04-20 03:11:18', '2026-04-20 00:20:55', NULL, '2026-04-20 03:11:18', 0, 1, 'test ticket', NULL),
(194, 'TKT-0000033', '01-19486-19', '01-20152-25', 3, 1, 2, 'COMPUTER HANG OR LAG', 'CANT OPEN THE DOCUMENTS AND CAN\'T SCAN.', 4, 1, '2026-04-20 07:04:35', '2026-04-20 02:58:35', NULL, '2026-05-05 04:58:55', 0, 1, 'Unblocked scanning from firewall', NULL),
(195, 'TKT-0000034', '01-19677-21', '02-20233-25', 4, 1, 4, 'NS- REPORT ', 'To customize report for VAT ', 4, 2, '2026-04-20 03:40:21', '2026-04-20 03:15:07', NULL, '2026-06-30 06:23:02', 0, 1, 'Edited the Amount (Transaction TAX Total) to Amount (Tax) in the Income Statement for VAT Filing Saved Search', NULL),
(198, 'TKT-0000035', '012014925', '01-20152-25', 4, 1, 4, 'VENDOR CODE CREATION', 'Requesting for vendor code creation of ARCELI AZADA with TIN 747-047-079 ', 4, 1, '2026-04-20 03:40:10', '2026-04-20 03:17:16', NULL, '2026-05-05 04:58:55', 0, 1, 'Vendor Code created. kindly verify', NULL),
(199, 'TKT-0000036', '012014925', '02-20233-25', 4, 1, 4, 'PASSWORD RESET', 'Hello\n\nThe password for NetSuite user shaira.dayo@ubix.com.ph will expire soon in the following account(s):\n\nCompany Id	Company	      Days Before Expiration	   Account Type\n4815401	    U-Bix Corporation	     2	                              PRODUCTION\n\n\n*new password/s created always invalid', 4, 2, '2026-04-20 03:28:04', '2026-04-20 03:19:53', NULL, '2026-06-30 06:23:02', 0, 1, 'The password has been reset please use \n\nUbix@12345! as a temporary password', NULL),
(201, 'TKT-0000038', '01-19473-19', NULL, 3, 1, 2, 'Microsoft app issue', 'Microsoft app issue', 4, 1, '2026-04-20 07:05:18', '2026-04-20 06:11:56', NULL, '2026-04-20 07:05:18', 0, 1, 'Signed in/activated ms account', NULL),
(202, 'TKT-0000039', '07-19745-22', '02-20233-25', 11, 3, 6, 'Request to add Sir Dale Lovely In MR TEAM ', 'Hi team, \n\npwede pa help sana ako ndi ko pa maaus ung Authenticator ko eh di ko mapasok ung admin console ng ms 365 \npasuyo nalang sana palagay si sir Dale lovely sa MR. TEAM request sya ni sir Larry \n\nthen penge nadin ako ng copy ng MR Team \nsalaamt ', 4, 2, '2026-04-20 06:51:19', '2026-04-20 06:47:27', NULL, '2026-06-30 06:23:02', 0, 1, 'Added Sir Dale Lovely on MR Team (mrteam@ubix.com.ph)', NULL),
(203, 'TKT-0000040', '01-11413-02', NULL, 16, 1, 3, 'cannot print & scan due to full memory error', 'with error - cannot print & scan due to full memory error', 4, 1, '2026-04-20 07:06:19', '2026-04-20 07:05:09', NULL, '2026-04-20 07:06:19', 0, 1, 'Excel app crashed, resolved by restarting excel app', NULL),
(204, 'TKT-0000041', '01-30648-20', '01-20152-25', 11, 3, 5, 'update on mr team group email', 'pls update the list of member in mrteam@ubix.com.ph\n pls add dale lovely\nthen remove john roque and dups corro', 4, 1, '2026-04-20 08:16:20', '2026-04-20 07:10:04', NULL, '2026-05-05 04:58:55', 0, 1, 'Added and removed stated members', NULL),
(205, 'TKT-0000042', '01-20279-26', '01-20152-25', 4, 1, 7, 'abss support', 'replace signatory name in abss forms', 4, 1, '2026-04-20 08:13:01', '2026-04-20 07:49:13', NULL, '2026-05-05 04:58:55', 0, 1, 'done', NULL),
(207, 'TKT-0000043', '013259625', NULL, 4, 1, 2, 'Google Chrome Unresponsive', 'Nagcrcrash Google Chrome', 4, 1, '2026-04-20 09:24:29', '2026-04-20 09:22:47', NULL, '2026-04-20 09:24:29', 0, 1, 'Updated the Google Chrome ', NULL),
(210, 'TKT-0000044', '01-20131-25', '02-20233-25', 12, 3, 4, 'Request for the Visibility of TO# on Inventory Movement in Netsuite', 'I would like to request to view specific TO# during generation of UBIX INV: INVENTORY MOVEMENT file. Thank you', 4, 1, '2026-04-23 09:11:19', '2026-04-20 09:29:49', NULL, '2026-06-30 06:23:02', 0, 1, 'The Report can\'t display the TO# because of  Report Builder\'s limited options ', NULL),
(211, 'TKT-0000045', '01-11413-02', '01-20152-25', 16, 1, 2, 'scanning problem', 'I can\'t scan with error ', 4, 1, '2026-04-21 01:09:45', '2026-04-21 00:21:18', NULL, '2026-05-05 04:58:55', 0, 1, 'Unblocked scanning form firewall', NULL),
(212, 'TKT-0000046', '01-20266-26', '01-20152-25', 4, 1, 4, 'Vendor Code Creation', 'JOHN MARVIN C. DE VERA - TIN: 650-440-047\n\n\nMARK ANGELO R. DE GUZMAN - TIN: 474-227-766\n', 4, 1, '2026-04-21 01:39:37', '2026-04-21 01:13:52', NULL, '2026-05-05 04:58:55', 0, 1, 'Created vendor code, kindly verify', NULL),
(213, 'TKT-0000047', '01-19581-21', '02-20233-25', 4, 1, 5, 'TICKET ISSUE', 'asdfghjkl', 4, 2, '2026-04-21 01:27:04', '2026-04-21 01:23:06', NULL, '2026-06-30 06:23:02', 0, 1, 'Pet Plans Ticketing test done', NULL),
(214, 'TKT-0000048', '04-20193-25', '01-20152-25', 4, 1, 6, 'Request to Delete Previously Sent Email', 'request the deletion of the email I sent to all recipients, as it was incomplete', 4, 1, '2026-04-21 01:42:19', '2026-04-21 01:29:55', NULL, '2026-05-05 04:58:55', 0, 1, 'resolved', NULL),
(215, 'TKT-0000049', '013259625', '01-20152-25', 4, 1, 2, 'Google Chrome Unresponsive', 'Nagcrcrash ', 4, 1, '2026-04-21 03:05:07', '2026-04-21 01:37:39', NULL, '2026-05-05 04:58:55', 0, 1, 're installed chrome', NULL),
(216, 'TKT-0000050', '01-20279-26', '01-20152-25', 4, 1, 7, 'abss support', 'add Ms. Jonabelle Bulaquiño for signatory in abss forms', 4, 1, '2026-04-21 10:53:54', '2026-04-21 01:58:01', NULL, '2026-05-05 04:58:55', 0, 1, 'Done editing ABSS forms', NULL),
(217, 'TKT-0000051', '01-20279-26', '01-20152-25', 4, 1, 4, 'netsuite account', 'pahingi daw access si maam belle sa netsuite', 4, 1, '2026-04-21 08:23:34', '2026-04-21 01:59:00', NULL, '2026-05-05 04:58:55', 0, 1, 'Netsuite Login Credentials:\n\njonabelle.bulaquinos@ubix.com.ph\nUbix@12345!', NULL),
(218, 'TKT-0000052', '01-19456-19', '01-20152-25', 3, 1, 3, 'CAN\'T SCAN FROM MACHINE TO LOPTOP', 'unable to scan from km machine to my laptop using ftp. ', 4, 1, '2026-04-21 03:59:11', '2026-04-21 02:09:54', NULL, '2026-05-05 04:58:55', 0, 1, 'unblocked scanning from control panel firewall', NULL),
(219, 'TKT-0000053', '01-30648-20', '02-20233-25', 11, 3, 4, 'Save search request', 'Pls create a save seach for all customers, need all customers information are available (e.g. email address, revenue segment, ect) in the extraction, thanks.', 4, 1, '2026-04-21 06:12:21', '2026-04-21 03:35:45', NULL, '2026-06-30 06:23:02', 0, 1, 'Added Revenue Segment and emails for Billing, FSD, and Meter Reading', NULL),
(220, 'TKT-0000054', '01-30426-23', '01-20152-25', 6, 1, 1, 'Printer Issue', 'Cannot print', 4, 1, '2026-04-21 03:54:42', '2026-04-21 03:51:42', NULL, '2026-05-05 04:58:55', 0, 1, 'checked network cable', NULL),
(222, 'TKT-0000055', '01-20191-25', '02-20233-25', 4, 1, 4, 'Request to add account on department section', 'Request to add account FINANCE & COMPLIANCE : INVENTORY ACCOUNTING on department section on NetSuite for accurate tagging.', 4, 1, '2026-04-21 06:55:37', '2026-04-21 03:54:03', NULL, '2026-06-30 06:23:02', 0, 1, 'Added the FINANCE & COMPLIANCE : INVENTORY ACCOUNTING in the Departments List', NULL),
(223, 'TKT-0000056', '01-30426-23', '01-20152-25', 6, 1, 1, 'Scanning Issue', 'Document was scanned but nowhere to be found on scanned documents folder', 4, 1, '2026-04-21 07:00:38', '2026-04-21 05:06:57', NULL, '2026-05-05 04:58:55', 0, 1, 'Resolved', NULL),
(224, 'TKT-0000057', '02-11808-14', '01-20152-25', 6, 1, 1, 'scanner issue', 'hindi makapag scan.', 4, 1, '2026-04-21 07:00:16', '2026-04-21 05:18:42', NULL, '2026-05-05 04:58:55', 0, 1, 'FTP Utility not running', NULL),
(225, 'TKT-0000058', '02-19935-24', '01-20152-25', 4, 1, 7, 'abss support', 'request of access on the company file of affiliates .', 4, 1, '2026-04-21 09:15:21', '2026-04-21 06:59:16', NULL, '2026-05-05 04:58:55', 0, 1, 'Done', NULL),
(226, 'TKT-0000059', '04-20193-25', '01-20152-25', 4, 1, 2, 'Outlook Group Email Inquiry', 'can\'t receive verification code using group email', 4, 1, '2026-04-21 07:42:37', '2026-04-21 07:38:27', NULL, '2026-05-05 04:58:55', 0, 1, 'Identified that group email cannot receive OTP code, but individual email can receive OTP code', NULL),
(227, 'TKT-0000060', '01-30492-14', '01-20152-25', 3, 1, 2, 'cannot print', 'Cannot Print', 4, 1, '2026-04-21 09:26:55', '2026-04-21 08:58:12', NULL, '2026-05-05 04:58:55', 0, 1, 'Printing issue fixed', NULL),
(228, 'TKT-0000061', '012023525', '02-20233-25', 4, 1, 5, 'RESET EMAIL PASSWORD (donalyn.mendoza@ubix.com.ph)', 'Ms. Donalyn Mendoza forgot her outlook password', 4, 1, '2026-04-22 01:19:30', '2026-04-22 01:04:05', NULL, '2026-06-30 06:23:02', 0, 1, 'Password has been reset please use the temp password:\nUbix@123456!', NULL),
(229, 'TKT-0000062', '01-19768-22', '02-20233-25', 3, 1, 2, 'reset email password', 'reset email password', 4, 1, '2026-04-22 02:54:23', '2026-04-22 02:27:50', NULL, '2026-06-30 06:23:02', 0, 1, 'The password has been reset for lorie.baltar@ubix.com.ph\n\ntemp password: Ubix@123456!', NULL),
(231, 'TKT-0000064', '01-32602-25', '02-20233-25', 2, 1, 1, 'Scanning not working', 'Scanned documents cannot be found in the designated folder.', 4, 1, '2026-04-22 08:04:08', '2026-04-22 06:59:58', NULL, '2026-06-30 06:23:02', 0, 1, 'Changed the IP Address of User: MC in the Printer/Scanner to 192.168.3.160', NULL),
(232, 'TKT-0000065', '01-20131-25', '07-19745-22', 12, 3, 3, 'Warehouse Custodian\'s PC can\'t connect to local network files', 'Warehouse Custodian\'s PC can\'t connect to local network files. He can\'t open MIP file.', 4, 1, '2026-04-24 01:43:49', '2026-04-22 09:05:29', NULL, '2026-04-24 01:43:49', 0, 1, 'Resolved', NULL),
(233, 'TKT-0000066', '012014925', '01-20152-25', 4, 1, 4, 'NETSUITE ISSUE', 'having trouble logging in', 4, 1, '2026-04-23 00:48:22', '2026-04-23 00:42:30', NULL, '2026-05-05 04:58:55', 0, 1, 'Issue resolved', NULL),
(234, 'TKT-0000067', '01-20191-25', '01-20152-25', 4, 1, 5, 'password reset', 'password reset for Ms. Shanne Causapin', 4, 1, '2026-04-23 00:52:26', '2026-04-23 00:43:50', NULL, '2026-05-05 04:58:55', 0, 1, 'Reset password to Ubix@12345!', NULL),
(235, 'TKT-0000068', '012023525', '01-20152-25', 4, 1, 4, '(NETSUITE) CHANGE OF POSITION IN SIGNATORY', 'Please edit the position under my name from treasury supervisor to treasury assistant', 4, 1, '2026-04-23 02:08:36', '2026-04-23 02:03:25', NULL, '2026-05-05 04:58:55', 0, 1, 'done editing the form, kindly verify', NULL),
(236, 'TKT-0000069', '01-20114-25', '02-20233-25', 4, 1, 4, 'Print Preview in AP Voucher ', 'The lower section in the print preview of the APV--tabular breakdown of the transaction which typically includes line items, reference numbers, and particulars. However, the specific entries in this section are not legible in the print preview. ', 4, 1, '2026-04-23 03:48:57', '2026-04-23 03:43:20', NULL, '2026-06-30 06:23:02', 0, 1, 'Changed the Address format of the Vendor because of overlapping description that\'s why the table data are squished when printing', NULL),
(237, 'TKT-0000070', '01-20250-26', '01-20152-25', 3, 1, 6, 'Cannot access scanner', 'Unable to access the scanner', 4, 1, '2026-04-23 07:55:55', '2026-04-23 06:43:03', NULL, '2026-05-05 04:58:55', 0, 1, 'FTP Utility Application not running', NULL),
(238, 'TKT-0000071', '01-20114-25', '02-20233-25', 4, 1, 4, 'EWT - DIFFERENT DEPARTMENT ', 'The EWT department column is different from the department tagged in the item/PO', 4, 1, '2026-05-21 08:02:23', '2026-04-23 07:39:33', '2026-05-21 08:02:07', '2026-05-21 08:02:23', 1, 0, 'Cant edit the Segment due to Netsuite Limitation', NULL),
(239, 'TKT-0000072', '01-20020-24', '01-20152-25', 4, 1, 1, 'Keyboard keys repair', 'The letter K keys is detached.', 4, 1, '2026-04-24 00:30:31', '2026-04-23 10:03:38', NULL, '2026-05-05 04:58:55', 0, 1, 'Fixed by reattaching the K key on April 23 2026 5:50 PM', NULL),
(240, 'TKT-0000073', '01-19473-19', '01-20152-25', 3, 1, 1, 'Display issue', 'adjust monitor resolution', 4, 1, '2026-04-24 01:44:38', '2026-04-24 01:33:28', NULL, '2026-05-05 04:58:55', 0, 1, 'Changed monitor resolution', NULL),
(241, 'TKT-0000074', '01-20295-26', '02-20233-25', 2, 1, 6, 'Scanning docu sa printer', 'Hello po pwede po ba machange na yung name sa scanning from Bianca to Nicole sa printer di po ako maka scan kasi to my PC thank you', 4, 1, '2026-04-24 07:13:02', '2026-04-24 05:24:36', NULL, '2026-06-30 06:23:02', 0, 1, 'Configured the FTP and Renamed BIANCA into Nicole in the Printer/Scanner', NULL),
(242, 'TKT-0000075', '01-20114-25', '02-20233-25', 4, 1, 4, 'PRINT PREVIEW APV#54168 EWT', 'EWT is seen in the print preview of the APV when it should be zero', 4, 1, '2026-04-27 03:08:59', '2026-04-24 06:01:31', NULL, '2026-06-30 06:23:02', 0, 1, 'PDF template error the Admin fields of withholding tax should not display the PHP69.64 in the pdf print of APV000054168', NULL),
(243, 'TKT-0000076', '04-20193-25', '02-20233-25', 4, 1, 7, 'ABSS error', 'unable to open the ABSS', 4, 1, '2026-04-24 09:20:12', '2026-04-24 08:39:51', NULL, '2026-06-30 06:23:02', 0, 1, 'Restarted and Optimized the Bravo Best Food Company in the ABSS ', NULL),
(244, 'TKT-0000077', '012023525', '01-20152-25', 4, 1, 4, 'RESET NETSUITE PASSWORD (lara.cruz@ubix.com.ph)', 'Forgot the security question answer', 4, 1, '2026-04-27 01:03:15', '2026-04-27 00:30:41', NULL, '2026-05-05 04:58:55', 0, 1, 'New Password:\nUbix@12345!', NULL),
(247, 'TKT-0000078', '01-20279-26', '01-20152-25', 4, 1, 7, 'cannot access chart of account in bravo best food abss', 'pahingi po access sa chart of accounts ng bravo best katulad nung ibang affi idodownload para kay maam belle.', 4, 1, '2026-04-27 01:08:32', '2026-04-27 00:34:29', NULL, '2026-05-05 04:58:55', 0, 1, 'Done. Kindly verify', NULL),
(248, 'TKT-0000079', '01-20279-26', '01-20152-25', 4, 1, 7, 'cannot access abss', 'abss not working', 4, 1, '2026-04-27 03:08:13', '2026-04-27 01:34:47', NULL, '2026-05-05 04:58:55', 0, 1, 'Repaired application', NULL),
(249, 'TKT-0000080', '011839111', '01-20152-25', 2, 1, 6, 'Cannot access attendance log', 'Not responding', 4, 1, '2026-04-27 05:00:33', '2026-04-27 03:49:38', NULL, '2026-05-05 04:58:55', 0, 1, 'Resolved', NULL),
(250, 'TKT-0000081', '01-32615-26', '01-20152-25', 4, 1, 2, 'VPN installation', 'VPN installation to access ABSS outside HO', 4, 1, '2026-04-30 00:52:34', '2026-04-27 05:17:16', NULL, '2026-05-05 04:58:55', 0, 1, 'Installed VPN\nBelow are the Login Credentials:\nJonabelle\nUbix@12345!', NULL),
(251, 'TKT-0000082', '01-20284-26', '01-20152-25', 16, 1, 8, 'Access for download in DocuVu', 'can\'t access for download in docuvu', 4, 1, '2026-04-27 07:28:26', '2026-04-27 06:47:30', NULL, '2026-05-05 04:58:55', 0, 1, 'Added permission to download documents', NULL),
(252, 'TKT-0000083', '011965821', '01-20152-25', 8, 2, 6, 'REQUEST TO UNINSTALL WPS OFFICE APP', 'requesting to uninstall wps office app', 4, 1, '2026-04-27 08:20:42', '2026-04-27 08:17:56', NULL, '2026-05-05 04:58:55', 0, 1, 'Uninstalled WPS via anydesk', NULL),
(254, 'TKT-0000085', '01-32615-26', '01-20152-25', 4, 1, 2, 'Cannot access one drive file, MS teams and outlook back up', 'Can\'t access the file created from previous email account', 4, 1, '2026-04-30 01:20:48', '2026-04-27 09:28:02', NULL, '2026-05-05 04:58:55', 0, 1, 'resolved', NULL),
(255, 'TKT-0000086', '01-19710-22', '01-20152-25', 16, 1, 8, 'can\'t open my docuvu', 'Hmmm… can\'t reach this page\n192.168.5.9 took too long to respond\nTry:\n\nSearch the web for 192 168 5 9\nChecking the connection\nChecking the proxy and the firewall\nERR_CONNECTION_TIMED_OUT\n\nThe internet is okay but can\'t open my docuvu.', 4, 1, '2026-04-28 00:31:03', '2026-04-28 00:06:07', NULL, '2026-05-05 04:58:55', 0, 1, 'please temporarily use this link to access DocuVu:\nhttp://126.209.29.226/Docuvu/Default.aspx', NULL),
(256, 'TKT-0000087', '02-19935-24', '01-20152-25', 4, 1, 1, 'PC won\'t turn on', 'Please check if pc is okay', 4, 1, '2026-04-28 02:23:12', '2026-04-28 02:20:13', NULL, '2026-05-05 04:58:55', 0, 1, 'System Unit was not plugged in', NULL),
(257, 'TKT-0000088', '02-19935-24', '01-20152-25', 4, 1, 3, 'internet ', 'Internet of the pc is not working', 4, 1, '2026-04-28 02:23:34', '2026-04-28 02:20:51', NULL, '2026-05-05 04:58:55', 0, 1, 'LAN Cable was not plugged in properly', NULL),
(258, 'TKT-0000089', '01-11561-02', '01-20152-25', 8, 2, 8, 'Docuvu', 'docuvu log in error', 4, 1, '2026-04-28 03:14:29', '2026-04-28 02:56:23', NULL, '2026-05-05 04:58:55', 0, 1, 'Password reset to \"Ubix@12345!\"', NULL),
(259, 'TKT-0000090', '01-20279-26', '01-20152-25', 4, 1, 7, 'cannot access bbf in abss', 'login error in bbf', 4, 1, '2026-04-28 05:12:36', '2026-04-28 04:56:15', NULL, '2026-05-05 04:58:55', 0, 1, 'Resolved', NULL),
(260, 'TKT-0000091', '011839111', '01-20152-25', 2, 1, 6, 'Cannot scan docs', 'cannot connect to the network', 4, 1, '2026-04-28 05:32:29', '2026-04-28 05:25:21', NULL, '2026-05-05 04:58:55', 0, 1, 'Unblocked scanner from firewall', NULL),
(262, 'TKT-0000092', '04-20193-25', '01-20152-25', 4, 1, 1, 'PRINTER ISSUE', 'can\'t print', 4, 1, '2026-04-28 05:51:33', '2026-04-28 05:50:07', NULL, '2026-05-05 04:58:55', 0, 1, 'Resolved. Can print again', NULL),
(263, 'TKT-0000093', '01-20284-26', '01-20198-25', 16, 1, 6, 'REPLACE MS. LAILANIELYN IN OPF', 'Replace ms. lailanielyn in OPF so i can issue my OPF tru my name thanks.', 4, 1, '2026-04-28 08:09:01', '2026-04-28 06:12:42', NULL, '2026-05-06 06:10:17', 0, 1, 'Was able to transfer the name from Ms. Lailanielyn to Ms. Ana, and other approvers. ', NULL),
(264, 'TKT-0000094', '01-20159-25', '01-20152-25', 12, 3, 4, 'NO INVOICE NUMBER GENERATED', 'NO GENERATED INVOICE NUMBER FOR SO#53339 KNUTSEN', 4, 1, '2026-04-28 08:10:00', '2026-04-28 08:01:44', NULL, '2026-05-05 04:58:55', 0, 1, 'resolved', NULL),
(265, 'TKT-0000095', '01-19843-23', '01-20152-25', 17, 2, 1, 'SCANNER ISSUE', 'Can\'t scan to printer', 4, 1, '2026-04-29 01:23:52', '2026-04-29 01:13:18', NULL, '2026-05-05 04:58:55', 0, 1, 'Unblocked scanner from pc firewall', NULL),
(266, 'TKT-0000096', '01-11887-04', '01-20152-25', 17, 2, 3, 'Port network issue', 'It\'s always lost connection on network due to switching/change of IP address.', 4, 1, '2026-04-29 02:12:27', '2026-04-29 01:42:11', NULL, '2026-05-05 04:58:55', 0, 1, 'resolved issue', NULL),
(267, 'TKT-0000097', '011839111', '01-20152-25', 2, 1, 3, 'CONNECTING IFPD TO WIFI', 'Help connect IFPD to wifi showroom', 4, 1, '2026-04-29 02:44:18', '2026-04-29 02:25:08', NULL, '2026-05-05 04:58:55', 0, 1, 'CONNECTED IFPD TO WIFI SHOWROOM', NULL),
(268, 'TKT-0000098', '010001111', '02-20233-25', 7, 2, 4, 'Changing of Tax Code to Zaro Rated', 'SI#000020740 - Changing of tax code from VAT Exempt Sales to Zero Rated Sales.', 4, 1, '2026-04-29 06:04:59', '2026-04-29 05:45:13', NULL, '2026-06-30 06:23:02', 0, 1, 'Changed the tax code from Vat Exempt to Zero Rate in the Expenses/Item line of SI#000020740', NULL),
(269, 'TKT-0000099', '01-30450-16', '02-20233-25', 2, 1, 6, 'No Notification on my MS Teams', 'No pop-up notifications are appearing on my Microsoft Teams, even when I receive new messages or activity updates.', 4, 1, '2026-04-29 07:11:45', '2026-04-29 06:30:18', NULL, '2026-06-30 06:23:02', 0, 1, 'The MS tab has frozen, so I created a new tab for a fresh Microsoft Teams session.', NULL),
(270, 'TKT-0000100', '01-20080-24', '07-19745-22', 11, 3, 2, 'Netsuite ERROR ', 'automatic log out ', 4, 1, '2026-04-29 08:12:47', '2026-04-29 06:49:55', NULL, '2026-04-29 08:12:47', 0, 1, 'Refresh browser and clear cache ', NULL),
(271, 'TKT-0000101', '01-19710-22', '07-19745-22', 16, 3, 1, 'MOUSE HANG', 'Mouse hang', 4, 1, '2026-04-29 08:57:27', '2026-04-29 08:56:23', NULL, '2026-04-29 08:57:27', 0, 1, 'Unplug and plug mouse ', NULL),
(272, 'TKT-0000102', '012024126', '01-20152-25', 4, 1, 4, 'NETSUITE RESET', 'Password reset', 4, 1, '2026-04-30 00:53:07', '2026-04-30 00:42:33', NULL, '2026-05-05 04:58:55', 0, 1, 'Reset netsuite password to:\nUbix@12345!', NULL),
(273, 'TKT-0000103', '01-20093-25', '07-19745-22', 10, 3, 6, 'date and time', 'The date and time in my computer are not updated.', 4, 1, '2026-04-30 00:50:14', '2026-04-30 00:48:13', NULL, '2026-04-30 00:50:14', 0, 1, 'adjust the time and date', NULL),
(274, 'TKT-0000104', '12-29767-21', '02-20233-25', 12, 3, 4, 'NO GENERATED DELIVERY RECEIPT NUMBER', 'Upon creating for dr, there\'s no generating delivery receipt reflected on system as well in printing', 4, 2, '2026-04-30 01:10:36', '2026-04-30 00:55:56', NULL, '2026-06-30 06:23:02', 0, 1, 'Resolved, DR series no. has been generated', NULL),
(275, 'TKT-0000105', '01-18323-11', '07-19745-22', 11, 3, 1, 'KEYBOARD MALFUNCTION', 'Random Characters / Auto‑Typing', 4, 1, '2026-04-30 01:12:21', '2026-04-30 01:05:59', NULL, '2026-04-30 01:12:21', 0, 1, 'replace new keyboard ', NULL),
(276, 'TKT-0000106', '013261926', '01-20152-25', 5, 1, 6, 'Cannot access meta business suites', 'Needed help with getting access to meta business suites.', 4, 1, '2026-04-30 01:11:08', '2026-04-30 01:08:45', NULL, '2026-05-05 04:58:55', 0, 1, 'Granted access to meta', NULL),
(277, 'TKT-0000107', '01-32603-25', '01-20152-25', 2, 1, 2, 'Installation of Microsoft Visio', 'I needed support for the installation of my Microsoft Visio. ', 4, 1, '2026-04-30 05:37:59', '2026-04-30 05:36:58', NULL, '2026-05-05 00:23:51', 0, 1, 'Installed Microsoft Visio onto device', NULL),
(278, 'TKT-0000108', '012014925', '02-20233-25', 4, 1, 4, 'VENDOR CODE CREATION', 'NAME: Red Kristofer Caridad, no TIN employee of PhilHealth Regional Office VII', 4, 1, '2026-04-30 06:53:43', '2026-04-30 06:48:29', NULL, '2026-06-30 06:23:02', 0, 1, 'Vendor Code has been Created\n\nVC002638 Red Kristofer Caridad PhilHealth Regional Office VII', NULL),
(279, 'TKT-0000109', '01-20191-25', '02-20233-25', 4, 1, 4, 'Add account title on NetSuite', '700100007 - Gain/loss on sale of property and equipment\n \n700100008 - Gain/loss on sale of investment properties\n \n700100009 - Gain/loss on sales of shares investment\n ', 4, 1, '2026-04-30 09:23:34', '2026-04-30 07:02:42', NULL, '2026-06-30 06:23:02', 0, 1, 'The accounts have been created\n\n700100008\nGain/loss on sale of investment properties\n700100007\nGain/loss on sale of property and equipment\n700100009\nGain/loss on sales of shares investment', NULL),
(280, 'TKT-0000110', '01-20266-26', '02-20233-25', 4, 1, 4, 'Vendor Code Creation', 'BLUEHIVE MDS EVENTS INCORPORATED - TIN:010312-377-00000', 4, 2, '2026-04-30 09:33:06', '2026-04-30 09:27:59', NULL, '2026-06-30 06:23:02', 0, 1, 'Vendor Code has been created\n\nVC002639 BLUEHIVE MDS EVENTS INCORPORATED', NULL),
(281, 'TKT-0000111', '01-20093-25', NULL, 10, 3, 2, 'Outlook login', 'I can\'t login to my outlook account', 4, 1, '2026-05-04 00:27:27', '2026-05-04 00:18:58', NULL, '2026-05-04 00:27:27', 0, 1, 'Correct the time and date of the PC ', NULL),
(282, 'TKT-0000112', '01-20114-25', '01-20152-25', 4, 1, 3, 'No Internet Connection', 'connected but no internet connection', 4, 1, '2026-05-04 00:42:40', '2026-05-04 00:41:36', NULL, '2026-05-05 04:58:55', 0, 1, 'Fixed the conflict on IP address', NULL),
(286, 'TKT-0000113', '01-20093-25', NULL, 10, 3, 3, 'MS Teams', 'I can\'t open my MS teams', 4, 1, '2026-05-04 01:09:40', '2026-05-04 01:07:35', NULL, '2026-05-04 01:09:40', 0, 1, 'Done clearing cookies and caches', NULL),
(289, 'TKT-0000114', '01-20057-24', '07-19745-22', 11, 3, 4, 'cant use netsuite', 'Please reset authenticator on my netsuite account ', 4, 1, '2026-05-04 03:55:53', '2026-05-04 01:11:36', NULL, '2026-05-04 03:55:53', 0, 1, 'Reset the Password and authentication of the user ', NULL),
(293, 'TKT-0000115', '01-32602-25', '01-20152-25', 2, 1, 6, 'Images in the email do not appear.', 'Images in the email do not appear.', 4, 1, '2026-05-04 01:59:20', '2026-05-04 01:14:29', NULL, '2026-05-05 04:58:55', 0, 1, 'Click trust sender to load image', NULL),
(299, 'TKT-0000116', '01-20278-26', '07-19745-22', 11, 3, 5, 'CANNOT RECEIVE E-INVOICING EMAIL ', 'hindi po ako maka receive ng reply email regarding po sa e-invoicing na email', 4, 1, '2026-05-05 00:38:07', '2026-05-04 01:18:12', NULL, '2026-05-05 00:38:07', 0, 1, 'join her to the email group\n', NULL),
(300, 'TKT-0000117', '01-20229-25', '01-20152-25', 4, 1, 6, 'ebir form update to version 7.9.6', 'ebir form update from version 7.9.5 to version 7.9.6', 4, 1, '2026-05-04 02:49:27', '2026-05-04 01:47:31', NULL, '2026-05-05 04:58:55', 0, 1, 'Updated eBIR', NULL),
(301, 'TKT-0000118', '01-20072-24', '07-19745-22', 11, 3, 8, 'Cant log in to Docuvu ', 'My Account is expired', 4, 1, '2026-05-04 03:15:38', '2026-05-04 03:13:39', NULL, '2026-05-04 07:46:53', 0, 1, 'Adjust the expiration date of the account ', NULL),
(310, 'TKT-0000119', '012014925', '02-20233-25', 4, 1, 4, 'VENDOR CODE CREATION', 'AMADEO Q. MOSLARES II, no TIN Istana Overseas Manpower Services Inc employee', 4, 2, '2026-05-05 01:25:02', '2026-05-05 00:40:39', NULL, '2026-06-30 06:23:02', 0, 1, 'VC002641 AMADEO Q MOSLARES II \n\nVendor Code Created', NULL),
(315, 'TKT-0000121', '00-13127-09', '07-19745-22', 11, 3, 4, 'Request for creation of product code in Netsuite', 'As requested to create invoice for item , description (606C61-6 6.00-6 6 PR TIRE 120 MPH TT FS II )\nurgent as requested by sir Jim Bravo as per sir larry. Thanks', 4, 1, '2026-05-06 02:59:24', '2026-05-06 00:32:01', '2026-05-06 02:57:57', '2026-05-06 02:59:24', 1, 1, 'Done creating ITEM TYPE and add the inventory with the help of Accounting/Inventory team', NULL),
(316, 'TKT-0000122', '04-20193-25', '01-20152-25', 4, 1, 7, 'REQUEST TO CHANGE THE FISCAL YEAR IN ABSS ', 'Need to extract the financial report of CTI FTY 2024.', 4, 1, '2026-05-06 03:30:31', '2026-05-06 00:40:35', '2026-05-06 03:24:38', '2026-05-06 03:30:31', 1, 1, 'Resolved', NULL),
(317, 'TKT-0000123', '01-19985-24', '01-20152-25', 5, 1, 3, 'E-Commerce Network', 'New wirings for LAN', 4, 1, '2026-05-06 03:31:19', '2026-05-06 03:27:56', '2026-05-06 03:30:36', '2026-05-06 03:31:19', 1, 1, 'Re-layout of e-commerce network cables', NULL),
(319, 'TKT-0000125', '01-20279-26', '01-20152-25', 4, 1, 7, 'abss support', 'access sa coffee tonya purchase register ', 4, 1, '2026-05-06 05:43:00', '2026-05-06 03:35:40', '2026-05-06 05:35:04', '2026-05-06 05:43:00', 1, 1, 'Provided access to purchase register, kindly verify', NULL),
(320, 'TKT-0000126', '01-19768-22', '01-20152-25', 3, 1, 2, 'Set up pc', 'set up pc for centralized Docuvu V4', 4, 1, '2026-05-06 08:09:13', '2026-05-06 06:11:03', '2026-05-06 07:47:25', '2026-05-06 08:09:13', 1, 1, 'Finished setting up DocuVu PC', NULL),
(321, 'TKT-0000127', '01-18323-11', '07-19745-22', 11, 3, 4, 'NO SERVICE INVOICE UPON APPROVAL', 'Upon approval there is no Service Invoice show in INV#000567398\n', 4, 1, '2026-05-06 09:02:51', '2026-05-06 06:18:18', '2026-05-06 09:02:24', '2026-05-06 09:02:51', 1, 1, 'Just edit and save the invoice the print ', NULL),
(322, 'TKT-0000128', '01-19813-23', '01-20152-25', 17, 2, 6, 'To add on Group Email of C & C', 'Please add our new to employee Ms. Janel Bravo & Ms. Jeremi Agcaoili to the group email of c & c , Billing & cnc. thanks', 4, 1, '2026-05-06 08:21:30', '2026-05-06 07:51:21', '2026-05-06 08:10:37', '2026-05-06 08:21:30', 1, 1, 'added to users to group, kindly verify', NULL),
(323, 'TKT-0000129', '01-19882-23', '01-20152-25', 3, 1, 2, 'scanning issue', 'can\'t scan', 4, 1, '2026-05-06 08:10:27', '2026-05-06 08:07:13', '2026-05-06 08:09:22', '2026-05-06 08:10:27', 1, 1, 'Resolved scanning issue', NULL),
(324, 'TKT-0000130', '01-20279-26', '01-20152-25', 4, 1, 7, 'abss support', 'as per maam belle, pahingi daw po access sa lahat ng affis. same access with bbf daw.', 4, 1, '2026-05-06 09:35:45', '2026-05-06 08:13:32', '2026-05-06 09:21:05', '2026-05-06 09:35:45', 1, 1, 'This is done, kindly verify.', NULL),
(327, 'TKT-0000131', '01-20191-25', '02-20233-25', 4, 1, 4, 'Request to add account type in charts of accounts creation', 'Create additional account type named Income Tax', 4, 1, '2026-05-06 09:05:48', '2026-05-06 08:14:14', '2026-05-06 08:40:47', '2026-06-30 06:23:02', 1, 1, 'Cannot create new or modify existing account types.\n\nNetSuite System Limits\n\nhttps://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_3947502870.html#Related-Topics%3A ', NULL),
(333, 'TKT-0000132', '01-19665-21', '01-20152-25', 17, 2, 8, 'Request Access to Docuvu', 'Request Access to Docuvu for Ms. Janel Bravo and Ms. Jeremi Agcaoili. New hirees', 4, 1, '2026-05-07 01:22:29', '2026-05-07 01:03:08', '2026-05-07 01:06:21', '2026-05-07 01:22:29', 1, 1, 'DocuVu Login Credentials:\n\njanel\nUbix@12345!\n\njeremi\nUbix@12345!', NULL),
(334, 'TKT-0000133', '011993424', '07-19745-22', 11, 3, 4, 'Validation Gap: Inventory Transfer Can Proceed Even with Zero On-Hand Quantity', 'Nag conduct po ako ng testing for inventory transactions specifically sa Inventory Adjustment (IA), Transfer Order (TO), Sales Order (SO) at Inventory Transfer.\nConfirmed po na working na yung implemented restriction sa IA, SO at TO, wherein hindi na siya nagpo-proceed kapag 0 on hand quantity.\nHowever, during testing, napansin ko po na sa Inventory Transfer process, nakakapag-proceed pa rin ang transaction kahit na zero (0) na yung on hand quantity sa source location.\nBased on observation, mukhang hindi pa po siya covered ng same validation logic na ginamit sa IA,SO at TO.\nExpected behavior:\n\nHindi dapat mag-proceed ang Inventory Transfer kapag 0 ang on hand quantity sa source location.\n\nActual behavior:\n\nNakakapag-process pa rin ang Inventory Transfer kahit zero ang available quantity.\n\nRecommend ko po na ma-include ang Inventory Transfer sa existing validation para maging consistent ang restriction across all inventory transactions at maiwasan ang potential negative inventory.', 3, 3, NULL, '2026-05-07 01:50:47', NULL, '2026-05-13 06:04:45', 0, NULL, NULL, NULL),
(335, 'TKT-0000134', '01-32604-25', '01-20152-25', 4, 1, 1, 'Scanning assistance', 'Helped in scanning documents', 4, 1, '2026-05-07 03:22:15', '2026-05-07 03:21:20', '2026-05-07 03:21:47', '2026-05-07 03:22:15', 1, 1, 'Assisted in scanning docs', NULL),
(336, 'TKT-0000135', '00-13127-09', '07-19745-22', 11, 3, 4, 'NO SPECIMEN SIGNATURE ', 'Hi Netsuite Team,\n\nGood Day!\n\nFor your assistance , no specimen signature of Jesza Pacala for todays service invoices.', 4, 1, '2026-05-07 09:17:13', '2026-05-07 07:57:09', '2026-05-07 09:16:44', '2026-05-07 09:17:13', 1, 1, 'Done isolating the SVR Invoce \n', NULL),
(337, 'TKT-0000136', '013039422', '01-20152-25', 2, 1, 2, 'Downloading of RAR ', 'Assist for RAR downloading', 4, 1, '2026-05-07 08:44:03', '2026-05-07 08:24:22', '2026-05-07 08:42:03', '2026-05-07 08:44:03', 1, 1, 'installed .rar reader', NULL),
(338, 'TKT-0000137', '01-20266-26', '01-20152-25', 4, 1, 4, 'Vendor Code Creation', ' LAILANIELYN M. FRANCISCO - TIN:352-572-647', 4, 1, '2026-05-07 09:00:01', '2026-05-07 08:56:16', '2026-05-07 08:57:35', '2026-05-07 09:00:01', 1, 1, 'vendor code created, please verify', NULL),
(339, 'TKT-0000138', '013047725', '01-20152-25', 4, 1, 8, 'Password Reset ', 'Need to access Docuvu', 4, 1, '2026-05-08 01:28:47', '2026-05-08 00:43:50', '2026-05-08 01:28:02', '2026-05-08 01:28:47', 1, 1, 'Password was reset', NULL),
(340, 'TKT-0000139', '12-30763-22', '07-19745-22', 9, 3, 4, 'OPEN CLOSED TRANSFER ORDER (272267)', 'WHEN I WAS ABOUT TO RECEIVE MY T.O I NOTICED THAT IT WAS ALREADY CLOSED AFTER DR BY THE WAREHOUSE PERSONNEL, SO I WANT TO REQUEST TO OPEN THE T.O #272267 AS THE ITEMS IS ALREADY LOCATED IN REFURBISHING INCOMING. ', 4, 1, '2026-05-08 06:28:45', '2026-05-08 00:58:03', '2026-05-08 06:26:30', '2026-05-08 06:28:45', 1, 1, 'done open the TO#', NULL),
(341, 'TKT-0000140', '12-30763-22', '07-19745-22', 9, 3, 2, 'FIXING OF COMPUTER', 'THE COMPUTER SUDDENLY SHUT DOWN AT QUALITY CONTROL AREA. ', 4, 1, '2026-05-13 06:47:56', '2026-05-08 00:59:18', '2026-05-08 01:06:59', '2026-05-13 06:47:56', 1, 1, 'Done replacing the power adapter to the monitor ', NULL),
(342, 'TKT-0000141', '01-20057-24', '07-19745-22', 11, 3, 4, 'discrepancy service invoice versus uploaded template', 'discrepancy service invoice SVR-INV#000078035 versus uploaded template 04/13/2026', 4, 1, '2026-05-08 02:25:45', '2026-05-08 02:09:16', '2026-05-08 02:25:26', '2026-05-08 02:25:45', 1, 1, 'Disregard as per Jen ', NULL),
(343, 'TKT-0000142', '04-20193-25', '01-20152-25', 4, 1, 7, 'ABSS FORM', 'Request separate PO form in ABSS for entities BBF and Pivo', 4, 1, '2026-05-08 02:52:33', '2026-05-08 02:41:21', '2026-05-08 02:42:51', '2026-05-08 02:52:33', 1, 1, 'resolved', NULL),
(355, 'TKT-0000143', '01-19542-21', '02-20233-25', 16, 1, 4, 'Creation of  Proforma Invoice for SO#000053512', 'Please edit PFI# of SO#000053512 CC003025 AMZEN INDUSTRIES INC\nFrom PFI#000000001 to PFI#000000023.', 4, 1, '2026-05-08 06:33:01', '2026-05-08 06:28:14', '2026-05-08 06:30:59', '2026-05-08 06:33:01', 1, 1, 'had been given the series number for the proforma invoice ', NULL),
(356, 'TKT-0000144', '012014925', '02-20233-25', 4, 1, 4, 'VENDOR CODE CREATION', 'company name: QINGDAO WL MACHINERY CO. , LTD\ncompany address: NO.38 4/F BLDG 2 378 HEDONG RD QINGDAO HTDZ CHINA', 4, 1, '2026-05-08 07:36:24', '2026-05-08 07:32:35', '2026-05-08 07:33:12', '2026-05-08 07:36:24', 1, 1, 'Vendor code has been created\n\nVC002643 QINGDAO WL MACHINERY CO. , LTD', NULL),
(357, 'TKT-0000145', '01-19542-21', '01-20152-25', 16, 1, 4, 'RAF#SAL-19487 for REVLV Solutions Inc.', 'Adjustment of Revenue Segment of SI#000020739', 4, 1, '2026-05-08 08:05:50', '2026-05-08 07:56:14', '2026-05-08 08:04:55', '2026-05-08 08:05:50', 1, 1, 'This is done, kindly verify.', NULL),
(358, 'TKT-0000146', '012014925', '02-20233-25', 4, 1, 4, 'VENDOR CODE CREATION', 'name: ARMAN SARA, no tin - ebb property caretaker', 4, 1, '2026-05-08 08:18:16', '2026-05-08 08:13:57', '2026-05-08 08:16:08', '2026-05-08 08:18:16', 1, 1, 'Vendor Code for Arman Sara\n\nVC002644 ARMAN SARA ', NULL),
(359, 'TKT-0000147', '01-19542-21', '02-20233-25', 16, 1, 4, 'Creation of Proforma Invoice for SO#000053521', 'Please change PFI# series to PFI#000000024', 4, 1, '2026-05-08 09:16:26', '2026-05-08 08:27:12', '2026-05-08 09:16:08', '2026-05-08 09:16:26', 1, 1, 'Proforma Invoice number has been set to 24\n\nYou can print now', NULL),
(360, 'TKT-0000148', '012014925', '02-20233-25', 4, 1, 4, 'VENDOR CODE CREATION', 'name: RICO CONELIO, no tin - ebb property caretaker', 4, 1, '2026-05-08 08:48:28', '2026-05-08 08:42:54', '2026-05-08 08:45:58', '2026-05-08 08:48:28', 1, 1, 'Vendor code Created\n\nVC002645 RICO CONELIO RICO CONELIO', NULL),
(361, 'TKT-0000149', '01-20300-26', '01-20152-25', 2, 1, 3, 'cannot connect to internet outside UBIX', 'hindi po maka connect yung laptop sa wifi sa apartment, pwede po paayos. thank you po', 4, 1, '2026-05-08 09:59:50', '2026-05-08 09:49:44', '2026-05-08 09:56:55', '2026-05-08 09:59:50', 1, 1, 'Resolved, should be able to connect to networks outside of the office', NULL),
(362, 'TKT-0000150', '01-20295-26', '02-20233-25', 2, 1, 6, 'Connect bluetooth mouse ', 'Hello po paano po tanggalin yung wired mouse magccoconnect na po sana ako ng bluetooth mouse thank you', 4, 1, '2026-05-11 01:12:44', '2026-05-11 00:01:48', '2026-05-11 00:50:52', '2026-05-11 01:12:44', 1, 1, 'Removed wired mouse peripheral; replaced with user\'s personal Bluetooth mouse.', NULL),
(363, 'TKT-0000151', '01-11413-02', '02-20233-25', 16, 1, 4, 'requesting to change the amount of Sales Invoice stated on the approved Memo - AIR FORCE GENERAL HOSPITAL', 'RAF# SAL#19467 - DTD 4/27/26\n\n                From Amt                                          to Amt\nC251       306,000                                               265,000\nSF5230   298,800                                               255,000', 4, 3, '2026-05-11 09:05:04', '2026-05-11 02:48:20', '2026-05-11 02:54:42', '2026-05-11 09:05:04', 1, 1, 'disabled the HANDLE CVAT.js script with the internal ID of 14717\n\nCustomization>Scripting>Script Deployments', NULL),
(364, 'TKT-0000152', '01-20114-25', '02-20233-25', 4, 1, 4, 'VENDOR CREATION', 'Hello Sir,\n\nKindly requesting for a new vendor code:\n\nName: TENFOLD CUSTOMS BROKERAGE & TRANSPORT CORP\nAddress: #3 ACM Bldg. Rm. 2 P. Maguya St., Tambo 1701, Parañaque City\nTel: 8851-4882\nTIN: 223-574-807-00000\n\nThank you,', 4, 1, '2026-05-11 03:48:52', '2026-05-11 03:31:46', '2026-05-11 03:48:34', '2026-05-11 03:48:52', 1, 1, 'vendor code created \n\nVC002646 TENFOLD CUSTOMS BROKERAGE & TRANSPORT CORP', NULL),
(365, 'TKT-0000153', '01-20300-26', '01-20152-25', 2, 1, 1, 'Request for earphones (jack plug)', 'Requesting po ng 2pcs na earphones, jack plug. Thank you.', 4, 1, '2026-05-12 03:00:07', '2026-05-11 08:12:41', '2026-05-12 02:57:14', '2026-05-12 03:53:11', 1, 0, 'No on-hand/in stock earphone/headset', NULL),
(366, 'TKT-0000154', '12370', '01-20152-25', 3, 1, 1, 'Printing / Scanning installation', 'For installation of Printing and Scanning', 4, 1, '2026-05-12 02:57:55', '2026-05-12 01:04:33', '2026-05-12 02:57:23', '2026-05-12 02:57:55', 1, 1, 'Resolved printing and scanning issue', NULL),
(367, 'TKT-0000155', '01-20114-25', '02-20233-25', 4, 1, 4, 'Extraction of 2GO 2017-Present Transactions ', 'Kindly extract all 2GO transactions from 2017 to present, including complete details such as memo, assignment, location, particulars, and references. Please also ensure that all corresponding amounts and invoice details are clearly reflected in the extracted file, as these are essential for the reconciliation process. Thank you!\n', 4, 2, '2026-05-12 03:31:12', '2026-05-12 03:14:21', '2026-05-12 03:16:49', '2026-05-12 03:31:12', 1, 1, 'Created a New Saved Search titled 2GO Transactions\n\nNetSuite Link: https://4815401.app.netsuite.com/app/common/search/savedsearchresults.nl?searchid=2336&saverun=T&whence=', NULL),
(368, 'TKT-0000156', '01-20114-25', '02-20233-25', 4, 1, 4, 'Vendor Creation - EBB Caretakers', 'Hello Sir,\n\nKindly requesting for a vendor code for Rolando Tuayon. \n\nThank you!', 4, 1, '2026-05-12 05:41:03', '2026-05-12 05:37:48', '2026-05-12 05:40:37', '2026-05-12 05:41:03', 1, 1, 'Vendor Code created for Rolando Tuayon\n\nVC002647 Rolando Tuayon', NULL),
(369, 'TKT-0000157', '01-20229-25', '01-20152-25', 4, 1, 8, 'Unable to Print or Download Documents from DocuVu', 'Unable to Print or Download Documents from DocuVu', 4, 1, '2026-05-12 09:24:58', '2026-05-12 08:41:27', '2026-05-12 08:57:35', '2026-05-12 09:24:58', 1, 1, 'RESOLVED', NULL),
(370, 'TKT-0000158', '01-11561-02', '01-20152-25', 8, 2, 8, 'Docuvu', 'Please reset my Docuvu Portal account, as I am currently restricted from logging in. Thank you.\n\n', 4, 1, '2026-05-13 00:44:07', '2026-05-12 23:08:20', '2026-05-13 00:37:46', '2026-05-13 00:44:07', 1, 1, 'Resolved, forced logout of account', NULL),
(371, 'TKT-0000159', '01-19882-23', '01-20152-25', 3, 1, 5, 'email password', 're set email  password', 4, 1, '2026-05-13 00:37:29', '2026-05-13 00:20:04', '2026-05-13 00:37:04', '2026-05-13 00:37:29', 1, 1, 'email has been reset', NULL),
(372, 'TKT-0000160', '011995124', '01-20152-25', 18, 1, 2, 'Adobe Acrobat 7.0 Installation and Adobe Illustrator CC', 'request for installation of adobe acrobat 7.0 and Adobe Illustrator CC (same as installed on Sir JR Bubon\'s PC)', 4, 2, '2026-05-13 03:09:00', '2026-05-13 00:42:33', '2026-05-13 02:23:04', '2026-05-13 03:09:00', 1, 1, 'Installed applications', NULL),
(373, 'TKT-0000161', '011839111', '01-20152-25', 2, 1, 1, 'Assistance in setting up for meeting', 'having trouble turning on tv and hdmi', 4, 1, '2026-05-13 06:40:35', '2026-05-13 06:34:06', '2026-05-13 06:39:00', '2026-05-13 06:40:35', 1, 1, 'Done', NULL),
(374, 'TKT-0000162', '02-19935-24', '01-20152-25', 4, 1, 6, 'printer scanner', 'request for assistance the scan files are note sending or received on the scan folder of Pc ', 4, 1, '2026-05-13 06:58:51', '2026-05-13 06:48:19', '2026-05-13 06:53:35', '2026-05-13 06:58:51', 1, 1, 'Done connecting PC to scanner', NULL),
(378, 'TKT-0000163', '123456789', '02-20233-25', 3, 1, 1, 'Lenovo Laptop - Freeze', 'I am requesting a laptop check-up for my Lenovo unit. The system has completely frozen, and the keyboard is unresponsive; none of the keys are working.', 4, 2, '2026-05-13 07:43:38', '2026-05-13 06:52:08', '2026-05-13 07:25:44', '2026-05-13 07:43:38', 1, 1, 'Performed a hardware diagnostic. The system freeze was due to high memory (RAM) usage. We have optimized your startup apps to free up resources and cleaned the internal cooling fan to prevent overheating.', NULL),
(380, 'TKT-0000165', '01-20102-25', '01-20152-25', 5, 1, 6, 'Change password for Duck Donuts Inquiry', 'Change password for inquiry@duckdonutsph.com', 4, 1, '2026-05-14 00:51:13', '2026-05-14 00:38:13', '2026-05-14 00:50:06', '2026-05-14 00:51:13', 1, 1, 'Password has been reset to:\nUbix@12345!', NULL),
(381, 'TKT-0000166', '04-20193-25', '01-20152-25', 4, 1, 7, 'CHANGE CURRENCY TO ABSS', 'change symbol ', 4, 1, '2026-05-14 01:32:48', '2026-05-14 01:21:02', '2026-05-14 01:21:51', '2026-05-14 01:32:48', 1, 1, 'changed peso symbol', NULL);
INSERT INTO `tickets` (`ticket_id`, `ticket_number`, `created_by`, `assigned_to`, `department_id`, `branch_id`, `category_id`, `subject`, `description`, `status_id`, `priority_id`, `closed_at`, `created_at`, `accepted_at`, `updated_at`, `is_accepted`, `is_resolved`, `remarks`, `attachment`) VALUES
(382, 'TKT-0000167', '01-20266-26', '02-20233-25', 4, 1, 4, 'Vendor Code Creation', 'RONAN JUSTIN D. DE CHAVEZ-TIN:660-656-032\nBIANCA KAYE E. BARTOLOME-TIN:512-392-687', 4, 2, '2026-05-14 01:55:56', '2026-05-14 01:43:53', '2026-05-14 01:50:04', '2026-05-14 01:55:56', 1, 1, 'Vendor codes has been created \n\nVC002648 RONAN JUSTIN D DE CHAVEZ\n\nVC002649 BIANCA KAYE E BARTOLOME ', NULL),
(390, 'TKT-0000168', '01-20114-25', '01-20152-25', 4, 1, 4, 'Vendor Creation and Employee Code - CHARLOTTE ERFE', 'Hello Sir,\n\nKindly requesting for a vendor and employee code:\n\nName: CHARLOTTE ERFE\nEmployee ID: 01-20299-26\nTIN: 626-494-822\n\nThank you!', 4, 1, '2026-05-14 01:53:22', '2026-05-14 01:47:58', '2026-05-14 01:50:23', '2026-05-14 01:53:22', 1, 1, 'EMPLOYEE CODE CRATED KINDLY VERIFY', NULL),
(391, 'TKT-0000169', '01-19542-21', '01-20152-25', 16, 1, 4, 'RAF#SAL-19527 for Dela Salle University', 'Adjustment of PO# in SI#000020794', 4, 1, '2026-05-14 03:30:14', '2026-05-14 03:16:32', '2026-05-14 03:22:45', '2026-05-14 03:30:14', 1, 1, 'Adjusted PO#', NULL),
(392, 'TKT-0000170', '01-11413-02', '01-20152-25', 16, 1, 2, 'Request for employee code ', 'Request for the following employee code on the creation of Sales Order in NetSuite under \nAE/CSO - KENNETH ESGUERRA & TIMOTHY ED AUSTRIA', 4, 1, '2026-05-14 03:44:34', '2026-05-14 03:28:06', '2026-05-14 03:34:09', '2026-05-14 03:44:34', 1, 1, 'Created employee code and assign as sales rep, kindly verify', NULL),
(393, 'TKT-0000171', '01-20114-25', '01-20152-25', 4, 1, 4, 'EC - MIRA MERCED', 'KINDLY REQUESTING EC: MERA MERCED', 4, 1, '2026-05-14 03:54:45', '2026-05-14 03:52:30', '2026-05-14 03:52:57', '2026-05-14 03:54:45', 1, 1, 'Created employee code', NULL),
(394, 'TKT-0000172', '01-20191-25', '02-20233-25', 4, 1, 4, ' Request to add account on department section', 'Request to add account AFFILIATES: BRAVO COLVILLE AVIATION SERVICES INC and AFFILIATES: BRAVO SHOOTING RANGE INC. on department section on NetSuite for accurate tagging.', 4, 1, '2026-05-14 05:34:36', '2026-05-14 05:18:04', '2026-05-14 05:20:23', '2026-05-14 05:34:36', 1, 1, 'added those departments in the Setup>Company>Departments>New', NULL),
(395, 'TKT-0000173', '012024926', '01-20152-25', 3, 1, 2, 'Issue with Printing', 'I would like to request assistance regarding an issue with printing. I am experiencing incorrect paper size settings whenever I print documents. Despite selecting the appropriate paper size in Microsoft, the print preview and actual output automatically default to A4. This results in misaligned formatting and incorrect print layout. I have already tried adjusting the settings within the document and print dialog, but the issue persists. ', 4, 1, '2026-05-14 05:55:34', '2026-05-14 05:46:53', '2026-05-14 05:48:46', '2026-05-14 05:55:34', 1, 1, 'Manually selected paper tray where legal sized paper was placed', NULL),
(398, 'TKT-0000174', '04-20193-25', '01-20152-25', 4, 1, 2, 'unable to receive emails', 'newly created outlook account is unable to receive incoming emails', 4, 1, '2026-05-14 06:43:53', '2026-05-14 06:24:55', '2026-05-14 06:25:08', '2026-05-14 06:43:53', 1, 1, 'auto forwarding of email was on', NULL),
(399, 'TKT-0000175', '01-19151-17', '07-19745-22', 10, 3, 6, 'Saved file dated 2014', 'I saved a file, but its timestamp shows 1/12014.', 4, 1, '2026-05-14 08:57:22', '2026-05-14 08:53:56', '2026-05-14 08:56:12', '2026-05-14 08:57:22', 1, 1, 'Done fixing the time of NAS ', NULL),
(400, 'TKT-0000176', '01-20266-26', '02-20233-25', 4, 1, 4, 'Vendor Code Creation', 'KENNETH ESGUERRA - TIN:759-948-641', 4, 1, '2026-05-15 01:51:31', '2026-05-15 01:48:34', '2026-05-15 01:49:10', '2026-05-15 01:51:31', 1, 1, 'Vendor Code Created\n\nVC002651 KENNETH ESGUERRA ', NULL),
(401, 'TKT-0000177', '01-20114-25', '02-20233-25', 4, 1, 4, 'REQUESTING EMPLOYEE CODE - JESTONI TUBUSA ', 'Hello Sir,\n\nKindly requesting EC creation for JESTONI TUBOSA, for Sir EBB properties purposes.\n\nThank you.', 4, 1, '2026-05-15 08:55:52', '2026-05-15 08:48:15', '2026-05-15 08:49:06', '2026-05-15 08:55:52', 1, 1, 'Employee Code Created\n\nEC001149 JESTONI TUBOSA \n\n', NULL),
(402, 'TKT-0000178', '01-20191-25', '01-20152-25', 4, 1, 6, 'LAPTOP CONNECT TO TREASURY PRINTER', 'Connect the laptop to the treasury printer to enable scanning.', 4, 1, '2026-05-18 01:27:08', '2026-05-15 11:26:45', '2026-05-18 01:26:52', '2026-05-18 01:27:08', 1, 1, 'resolved by basic troubleshooting', NULL),
(403, 'TKT-0000179', '01-19882-23', '01-20152-25', 3, 1, 3, 'PRINTER MACHINE', 'No Network printer', 4, 2, '2026-05-19 05:46:44', '2026-05-18 00:39:18', '2026-05-18 01:05:41', '2026-05-19 05:46:44', 1, 1, 'replaced damaged LAN cable ', NULL),
(404, 'TKT-0000180', '011986023', '02-20233-25', 3, 1, 2, 'Cannot access shared drive', 'Cannot access all shared files in shared drive', 4, 1, '2026-05-18 01:24:46', '2026-05-18 01:13:53', '2026-05-18 01:24:12', '2026-05-18 01:24:46', 1, 1, 'Re sign in the account to access the shared files', NULL),
(405, 'TKT-0000181', '01-11561-02', '02-20233-25', 8, 2, 8, 'Docuvu', 'log in error at docuvu', 4, 1, '2026-05-18 03:48:00', '2026-05-18 02:09:58', '2026-05-18 03:47:40', '2026-05-18 03:48:00', 1, 1, 'Account has been fixed please log in again', NULL),
(406, 'TKT-0000182', '01-19984-24', '01-20152-25', 5, 1, 5, 'Cannot access danielle.alejandro@ubixcollegesinc.edu.ph', 'We\'re requesting to access the login codes for design platforms (Adobe, Freepik)', 4, 1, '2026-05-19 01:06:16', '2026-05-19 01:00:53', '2026-05-19 01:02:08', '2026-05-19 01:06:16', 1, 1, 'Password reset to:\nUbix@12345!', NULL),
(407, 'TKT-0000183', '01-20191-25', '01-20152-25', 4, 1, 2, 'unhide cell from excel', 'unhide column A to C from my excel file', 4, 1, '2026-05-19 03:28:48', '2026-05-19 03:10:43', '2026-05-19 03:11:12', '2026-05-19 03:28:48', 1, 1, 'resolved', NULL),
(408, 'TKT-0000184', '01-19542-21', '02-20233-25', 16, 1, 4, 'Adjustment of Proforma Invoice Series Number', 'Please adjust proforma invoice # of below SO#.  Thank you\n\nSO#000053639 CC007270 SKY PRINTING CO., INC.  - PFI#000000026\nSO#000053640 CC003864 ASIASEC EQUITIES - PFI#000000027\n', 4, 1, '2026-05-19 07:28:29', '2026-05-19 03:45:11', '2026-05-19 07:08:32', '2026-05-19 07:28:29', 1, 1, 'edited the Proforma Invoice number for 26 and 27 in the print pdf template', NULL),
(409, 'TKT-0000185', '01-32597-25', '01-20152-25', 2, 1, 2, 'Couldnt see converter from webpage to pdf', 'Just for documentation - this is to request assistance on the conversion of a webpage file to pdf as I couldnt find it earlier. Thank you! ', 4, 1, '2026-05-19 05:47:10', '2026-05-19 05:36:37', '2026-05-19 05:45:57', '2026-05-19 05:47:10', 1, 1, 'resolved', NULL),
(410, 'TKT-0000186', '01-20114-25', '02-20233-25', 4, 1, 4, 'VC - LIONS CLUB INTERNATIONAL DISTRCIT  301-D2 INC', 'Hello Sir,\n\nKindly requesting a vendor code for LIONS CLUB INTERNATIONAL DISTRCIT  301-D2 INC\nTIN: 010-769-593-00000\nAddress: Second Floor Lions Bldg, Epifanio Delos Santos Ave., cor. K-3rd Street, Kamuning 1103, Quezon City, NCR, 2nd District\n\nThank you!', 4, 1, '2026-05-19 07:41:45', '2026-05-19 06:38:08', '2026-05-19 07:36:38', '2026-05-19 07:41:45', 1, 1, 'Vendor Code Created\n\n\"Corrected some minor spelling\"\n\nVC002652 LIONS CLUB INTERNATIONAL DISTRICT 301-D2 INC', NULL),
(412, 'TKT-0000188', '04-20193-25', '01-20152-25', 4, 1, 2, 'Unable To Receive External Emails', 'newly created outlook account is unable to receive external incoming emails', 4, 1, '2026-05-19 09:04:39', '2026-05-19 09:01:56', '2026-05-19 09:02:04', '2026-05-19 09:04:39', 1, 1, 'gave access to receive external emails', NULL),
(413, 'TKT-0000189', '01-20284-26', '02-20233-25', 16, 1, 4, 'ADJUST THE PROFORMA #PFI#000000027 TO PFI#000000028', 'Please adjust the Proforma #PFI#000000027 TO PFI#000000028', 4, 1, '2026-05-19 09:11:00', '2026-05-19 09:06:40', '2026-05-19 09:09:23', '2026-05-19 09:11:00', 1, 1, 'proforma invoice no. changed to 28 ', NULL),
(414, 'TKT-0000190', '01-11561-02', '01-20152-25', 8, 2, 8, 'Docuvu', 'can\'t use docuvu portal, its in use another account.', 4, 1, '2026-05-20 01:11:11', '2026-05-20 00:58:41', '2026-05-20 01:08:53', '2026-05-20 01:11:11', 1, 1, 'forced logout of account, kindly verify if can login into account', NULL),
(415, 'TKT-0000191', '01-19813-23', '01-20152-25', 17, 2, 6, 'CONNECT TO PRINTER', 'Please connect our two new employee to the office printer', 4, 2, '2026-05-20 06:53:38', '2026-05-20 02:57:12', '2026-05-20 02:57:47', '2026-05-20 06:53:38', 1, 1, 'Connected PC\'s to printers', NULL),
(416, 'TKT-0000192', '011981318', '01-20152-25', 17, 2, 2, 'ERROR SCAN', 'Unable to scan.', 4, 1, '2026-05-20 07:02:33', '2026-05-20 07:01:30', '2026-05-20 07:02:14', '2026-05-20 07:02:33', 1, 1, 'FTP Utility was not running', NULL),
(417, 'TKT-0000193', '011972722', '01-20152-25', 17, 2, 2, 'scanner issue', 'Can\'t scan ', 4, 1, '2026-05-20 07:15:08', '2026-05-20 07:13:32', '2026-05-20 07:13:56', '2026-05-20 07:15:08', 1, 1, 'Root folder was moved to a different folder, affecting the file path of the scanned document', NULL),
(418, 'TKT-0000194', '01-11887-04', '01-20152-25', 17, 2, 3, 'IP address conflict', 'Lost of internet connection due to IP address conflict', 4, 1, '2026-05-20 07:26:16', '2026-05-20 07:22:36', '2026-05-20 07:23:27', '2026-05-20 07:26:16', 1, 1, 'Changed IP address from 5.101 to 5.109', NULL),
(419, 'TKT-0000195', '011965821', '01-20152-25', 8, 2, 6, 'defective keyboard', 'sira po ung keyboard sa spacing nya. ayaw na po gumana ng space', 4, 1, '2026-06-04 01:27:50', '2026-05-20 08:07:42', '2026-05-21 00:10:22', '2026-06-04 01:27:50', 1, 1, 'keyboard has been replaced', NULL),
(421, 'TKT-0000196', '01-19665-21', '01-20152-25', 17, 2, 8, 'Reset Access on Docuvu', 'New laptop. Was not able to save my Docuvu Username and password. Need to reset. Thank you.', 4, 1, '2026-05-21 02:31:37', '2026-05-21 02:09:22', '2026-05-21 02:29:54', '2026-05-21 02:31:37', 1, 1, 'Password reset to:\nUbix@12345!', NULL),
(422, 'TKT-0000197', '02-19935-24', '01-20152-25', 4, 1, 7, 'abss support', 'Access is lock based on the system', 4, 1, '2026-05-21 02:46:29', '2026-05-21 02:32:27', '2026-05-21 02:32:58', '2026-05-21 02:46:29', 1, 1, 'Resolved, kindly check on your end', NULL),
(423, 'TKT-0000198', '01-20300-26', '01-20152-25', 2, 1, 6, 'Microsoft Office Forms', 'assistance in ms forms', 4, 1, '2026-05-21 06:00:15', '2026-05-21 05:07:46', '2026-05-21 05:49:14', '2026-05-21 06:00:15', 1, 0, 'In Microsoft Forms, the File Upload question type only works when respondents are required to sign in with a Microsoft account.\n\nThat’s why the Upload File option is grayed out when you select “Anyone can respond.”\n\nMicrosoft disables it because uploaded files are stored in your organization’s OneDrive/SharePoint, so Forms needs to identify who is uploading the files.\n\nNote:\n\nExternal users/public respondents cannot upload files in standard Microsoft Forms.\nIf you need public uploads, alternatives are:\nMicrosoft Power Apps + SharePoint\nGoogle Forms\nJotform\nTypeform\nA shared OneDrive upload link separately from the form', NULL),
(424, 'TKT-0000199', '04-20193-25', '01-20152-25', 4, 1, 2, 'Request to Remove Finance Affiliates as Member', 'Remove “Finance Affiliates” from the members list of Accounting Affiliates. ', 4, 1, '2026-05-21 05:45:14', '2026-05-21 05:43:13', '2026-05-21 05:43:49', '2026-05-21 05:45:14', 1, 1, 'Done', NULL),
(425, 'TKT-0000200', '01-20114-25', '02-20233-25', 4, 1, 4, 'VC FOR REESE MACUHA', 'Hello Sir,\n\nKindly requesting a vendor creation for Ms. REESE MACUHA\nTIN: 640-715-298', 4, 1, '2026-05-21 08:01:44', '2026-05-21 06:15:17', '2026-05-21 06:15:51', '2026-05-21 08:01:44', 1, 1, 'Vendor Code for Reese Macuha Created\n\nVC002653 REESE MACUHA ', NULL),
(426, 'TKT-0000201', '01-19676-21', '01-20152-25', 17, 2, 6, 'Unable to Scan', 'Good Day,\n\nRequesting assistance with scanning. IP on the printer is the same with my unit but scanning won\'t proceed. I don\'t know if this notif in my desktop had something to do but it says \"Root Folder does not exist or there is no right to access. Select Root Folder using FTP Utility Settings.\" \n\nThank you,', 4, 1, '2026-05-22 01:47:29', '2026-05-22 00:43:58', '2026-05-22 00:58:59', '2026-05-22 01:47:29', 1, 1, 'Resolved, can scan again', NULL),
(427, 'TKT-0000202', '02-19935-24', '01-20152-25', 4, 1, 7, 'request access of vpn for abss Aeronavigation Accounting Assistance', 'For accessing the abss of Aeronavigation accounting assistant.', 4, 2, '2026-06-09 07:34:25', '2026-05-22 00:53:58', '2026-06-08 02:52:15', '2026-06-09 07:34:25', 1, 0, 'Fortinet VPN incompatible with Device OS (Windows 7)', NULL),
(428, 'TKT-0000203', '01-32603-25', '01-20152-25', 5, 1, 5, 'Access to Danielle\'s Outlook Account', 'Access to U-BIX\'s Facebook Page requires confirmation code, which will be sent to Danielle\'s Outlook. ', 4, 1, '2026-05-22 02:41:34', '2026-05-22 02:36:06', '2026-05-22 02:40:07', '2026-05-22 02:41:34', 1, 1, 'Here are the Login Credentials:\ndanielle.alejandro@ubix.com.ph\nUbix@12345!\n\nYou will be prompted to change the password after logging in', NULL),
(429, 'TKT-0000204', '01-18915-15', '02-20233-25', 8, 2, 6, 'RAF - REQUEST TO CHANGE THE PAYMENT TERMS ', 'To request a printed sales invoice with corrected payment terms from \"cod check to 1 month\"\nDetails SO#52276, DR#270433 and SI#20852 dated 20th May 2026.\n', 4, 1, '2026-05-22 03:31:39', '2026-05-22 03:17:13', '2026-05-22 03:18:53', '2026-05-22 03:31:39', 1, 1, 'Changed the terms in both SI#000020852 and SO#SO#000052276 to 1 month ', NULL),
(430, 'TKT-0000205', '013261926', '01-20152-25', 5, 1, 6, 'Wi-fi assisstance', 'Could not connect to wi-fi', 4, 1, '2026-05-22 03:24:53', '2026-05-22 03:24:04', '2026-05-22 03:24:36', '2026-05-22 03:24:53', 1, 1, 'Reconnected to UBIXAP@HO', NULL),
(431, 'TKT-0000206', '01-11561-02', '01-20152-25', 8, 2, 1, 'HANG PC', 'ADDTL RAM (4G RAM)', 4, 2, '2026-06-09 07:35:17', '2026-05-22 04:22:52', '2026-06-04 01:28:17', '2026-06-09 07:35:17', 1, 1, 'RAM was added on June 4 2026', NULL),
(435, 'TKT-0000207', '01-20266-26', '02-20233-25', 4, 1, 4, 'Vendor Code Creation', 'GABRIELA RIÑO - 409-830-770\nJERICO LAZARO - 258-074-248', 4, 1, '2026-05-22 06:17:14', '2026-05-22 05:13:09', '2026-05-22 06:12:05', '2026-05-22 06:17:14', 1, 1, 'Vendor Code Created\n\nVC002654 GABRIELA RIÑO\nVC002655 JERICO LAZARO', NULL),
(436, 'TKT-0000208', '011912717', '01-20152-25', 18, 1, 2, 'Can\'t open Sketchup', 'Windows blocking Sketchup', 4, 1, '2026-05-22 06:17:06', '2026-05-22 05:17:17', '2026-05-22 06:14:17', '2026-05-22 06:17:06', 1, 1, 'Reinstalled Sketchup', NULL),
(437, 'TKT-0000209', '02-19935-24', '01-20152-25', 4, 1, 7, 'REQUEST OF CHANGE CURRENCY', 'change of currency of abss system', 4, 1, '2026-05-22 06:14:08', '2026-05-22 05:18:41', '2026-05-22 06:12:49', '2026-05-22 06:14:08', 1, 1, 'Change currency to P, system does not recognise the Philippine peso sign', NULL),
(438, 'TKT-0000210', '02-19935-24', '01-20152-25', 4, 1, 6, 'request scan ', 'request of scanner connection the printer ', 4, 1, '2026-05-22 06:26:39', '2026-05-22 05:19:36', '2026-05-22 06:19:52', '2026-05-22 06:26:39', 1, 1, 'registered device to scanner', NULL),
(439, 'TKT-0000211', '02-19935-24', '01-20152-25', 4, 1, 7, 'request of unlock my access on abss', 'unlock access on abss system', 4, 1, '2026-05-22 06:19:44', '2026-05-22 05:20:24', '2026-05-22 06:18:20', '2026-05-22 06:19:44', 1, 1, 'Please check if you can access the abss again', NULL),
(440, 'TKT-0000212', '013261926', '01-20152-25', 5, 1, 2, 'Installation help', 'Help with the installation Anydesk', 4, 1, '2026-05-22 06:26:56', '2026-05-22 06:24:29', '2026-05-22 06:26:15', '2026-05-22 06:26:56', 1, 1, 'Done', NULL),
(444, 'TKT-0000215', '01-19882-23', '01-20152-25', 3, 1, 6, 'printing', 'can\'t print ', 4, 1, '2026-05-26 02:13:15', '2026-05-25 05:27:41', '2026-05-26 02:12:30', '2026-05-26 02:13:15', 1, 1, 'Issue Resolved, user closed other open excel / restarted excel.', NULL),
(445, 'TKT-0000216', '00-13127-09', '02-20233-25', 11, 3, 4, 'DOUBLE GENERATED FOR SVR-INV#000082153', 'Hi Sir,\n\nPlease check po. tahnks', 3, 2, NULL, '2026-05-25 05:40:02', '2026-05-25 05:52:30', '2026-06-03 09:47:08', 1, NULL, NULL, NULL),
(450, 'TKT-0000217', '01-20114-25', '02-20233-25', 4, 1, 4, 'VC - SIBULAN WATER DISTRICT', 'Hello Sir,\n\nKindly requesting vendor creations\nName: SIBULAN WATER DISTRICT\n\nFor Sir EBB\'s properties transactions.\n\nThank you!', 4, 1, '2026-05-25 07:02:05', '2026-05-25 06:55:30', '2026-05-25 07:01:50', '2026-05-25 07:02:05', 1, 1, 'vendor created\n\nVC002656 SIBULAN WATER DISTRICT\n', NULL),
(451, 'TKT-0000218', '01-20266-26', '02-20233-25', 4, 1, 4, 'EMPLOYEE CODE CREATION', 'Hi All,\n\nMay we request for employee code for Mr. Dale G. Lovely, please see details below:\n\n\nEMPLOYEE NO.01-32614-26\nTIN:225-768-076', 4, 1, '2026-05-26 01:29:15', '2026-05-26 01:21:27', '2026-05-26 01:24:49', '2026-05-26 01:29:15', 1, 1, 'employee code created\n\nEC001150 Dale G Lovely', NULL),
(453, 'TKT-0000219', '01-20114-25', '02-20233-25', 4, 1, 4, 'VC - INCA PHILIPPINES INC.', 'Hello Sir,\n\nKindly requesting vendor creation:\n\nINCA PHILIPPINES INC.\nBldg 4, Philcrest Compound West Service Rd, Cupang, Muntinlupa City, Metro Manila\nTIN: 000-123-172-000\n\nThank you!', 4, 1, '2026-05-26 01:30:52', '2026-05-26 01:23:13', '2026-05-26 01:29:27', '2026-05-26 01:30:52', 1, 1, 'Vendor Code Created\nVC002657 INCA PHILIPPINES INC.', NULL),
(454, 'TKT-0000220', '01-30426-23', '01-20152-25', 6, 1, 1, 'Hardware', 'Noisy CPU', 4, 1, '2026-05-26 02:08:59', '2026-05-26 01:32:10', '2026-05-26 02:08:48', '2026-05-26 02:08:59', 1, 1, 'Resolved', NULL),
(455, 'TKT-0000221', '01-19813-23', '01-20152-25', 17, 2, 5, 'Reset Email', 'reset email of patrick.garcia@ubix.com.ph', 4, 1, '2026-05-26 02:08:41', '2026-05-26 01:44:36', '2026-05-26 02:07:44', '2026-05-26 02:08:41', 1, 1, 'Password has been reset to:\nUbix@12345!', NULL),
(456, 'TKT-0000222', '013039422', '01-20152-25', 2, 1, 6, 'EPSON Application', 'Request for downloading epson printer application for ID preparation / printing - Carla\'s Desktop', 4, 1, '2026-05-26 03:49:18', '2026-05-26 02:23:09', '2026-05-26 02:32:12', '2026-05-26 03:49:18', 1, 1, 'application installed', NULL),
(457, 'TKT-0000223', '012023525', '01-20152-25', 4, 1, 4, 'UPDATE VOUCHER SIGNATORY', 'Please include Ms. Maricris Abad (Assistant Manager) as signatory on cv and jv', 4, 1, '2026-05-26 06:10:24', '2026-05-26 05:26:12', '2026-05-26 05:29:31', '2026-05-26 06:10:24', 1, 1, 'Signatory for CV and JV has been changed', NULL),
(460, 'TKT-0000224', '01-19151-17', '07-19745-22', 10, 3, 6, 'Opening folders on the NAS', 'Opening folders on the NAS takes an unusually long time.\nFolder Name: Cris_Copied Files', 4, 1, '2026-05-26 08:40:25', '2026-05-26 05:31:52', '2026-05-26 08:39:46', '2026-05-26 08:40:25', 1, 1, 'Recreate a shortcut local shared folder', NULL),
(461, 'TKT-0000225', '01-12864-08', '01-20152-25', 8, 2, 6, 'Reset password of  Outlook', 'please reset my  outlook password ', 4, 1, '2026-05-26 06:34:25', '2026-05-26 06:31:25', '2026-05-26 06:33:16', '2026-05-26 06:34:25', 1, 1, 'Your password has been reset to:\nUbix@12345!', NULL),
(462, 'TKT-0000226', '01-20266-26', '01-20152-25', 4, 1, 4, 'EMPLOYEE CODE CREATION', 'Requesting employee code of Camille Mendoza.\n\nEmployee# - 01-32602-25\nTin:450-530-768', 4, 1, '2026-05-26 06:46:26', '2026-05-26 06:40:17', '2026-05-26 06:44:00', '2026-05-26 06:46:26', 1, 1, 'This is done, kindly verify', NULL),
(463, 'TKT-0000227', '04-20193-25', '01-20152-25', 4, 1, 7, 'ABSS credentials have been locked', 'unable to access ABSS account because the credentials are currently locked \nentity: Coffee Tonya', 4, 1, '2026-05-26 08:23:56', '2026-05-26 07:59:48', '2026-05-26 08:19:01', '2026-05-26 08:23:56', 1, 1, 'Can access ABSS again', NULL),
(464, 'TKT-0000228', '01-20266-26', '02-20233-25', 4, 1, 4, 'VOID EMPLOYEE CODE', 'Please void the latest creation code of Camille Mendoza.\n\nEmployee#01-32602-25\nTin:450-530-768\n\nThank you so much.', 4, 1, '2026-05-26 08:35:01', '2026-05-26 08:31:26', '2026-05-26 08:32:34', '2026-05-26 08:35:01', 1, 1, 'Duplicate of Camille Mendoza has been deleted', NULL),
(467, 'TKT-0000229', '01-20114-25', '02-20233-25', 4, 1, 4, 'VC - PREMIUM GRAPHICS ASIA CENTER INC', 'Hello Sir, kindly requesting vendor creation for:\n\nPREMIUM GRAPHICS ASIA CENTER INC\nTIN: 006-507-143-010\n\nThank you!', 4, 1, '2026-05-26 09:11:37', '2026-05-26 09:03:15', '2026-05-26 09:04:37', '2026-05-26 09:11:37', 1, 1, 'Vendor already created\n\nVC001031 PREMIUM GRAPHICS ASIA CENTER INC.', NULL),
(468, 'TKT-0000230', '01-20114-25', '02-20233-25', 4, 1, 4, 'EC - ANDRE THOMAS LUIS ', 'Hello Sir,\n\nKindly requesting EC for Sir ANDRE THOMAS LUIS ENERO\nID Number: 01-32603-25 / TIN: 632-785-195\n\nThank you,', 4, 1, '2026-05-26 09:23:51', '2026-05-26 09:21:14', '2026-05-26 09:22:22', '2026-05-26 09:23:51', 1, 1, 'Employee Code Created\n\nEC001151 ANDRE THOMAS LUIS ENERO ', NULL),
(469, 'TKT-0000231', '01-19984-24', '01-20152-25', 5, 1, 3, 'No internet', 'No internet upon opening the PC and the problem is recurring every time', 4, 2, '2026-05-28 01:02:43', '2026-05-28 00:19:17', '2026-05-28 00:45:15', '2026-05-28 01:02:43', 1, 1, 'No DNS ', NULL),
(470, 'TKT-0000232', '01-32625-26', '01-20152-25', 5, 1, 1, 'Request for Mouse', 'Requesting a wired mouse for smoother work experience using the company unit. Thank you!', 4, 1, '2026-05-28 01:04:22', '2026-05-28 00:39:20', '2026-05-28 00:46:56', '2026-05-28 01:04:22', 1, 1, 'issued temporary mouse', NULL),
(472, 'TKT-0000233', '01-20271-26', '01-20152-25', 4, 1, 2, 'Microsoft Excel error', 'excel file has been locked and cannot be open', 4, 1, '2026-05-28 01:14:59', '2026-05-28 01:13:50', '2026-05-28 01:14:30', '2026-05-28 01:14:59', 1, 1, 'Unblocked excel, user should be able to have access to the file again', NULL),
(473, 'TKT-0000234', '01-19813-23', '01-20152-25', 17, 2, 6, 'remote desktop to retrieve files', 'need to retrieve all files in the PC of Ms. Janel Bravo', 4, 1, '2026-05-28 03:08:38', '2026-05-28 02:13:17', '2026-05-28 02:29:24', '2026-05-28 03:08:38', 1, 1, 'missing files is in this file path C:\\Users\\Arcelie Azada\\Downloads', NULL),
(474, 'TKT-0000235', '01-20114-25', '01-20152-25', 4, 1, 4, 'VC - PRINTWISE SOLOMON ISLANDS', 'Hello Sir,\n\nKindly requesting a vendor creation for PRINTWISE SOLOMON ISLANDS. No TIN, this is an international account but we\'ll transfer it through our peso account.\n\nThank you! ', 4, 1, '2026-05-28 02:58:48', '2026-05-28 02:43:08', '2026-05-28 02:57:43', '2026-05-28 02:58:48', 1, 1, 'Done, kindly verify', NULL),
(475, 'TKT-0000236', '01-20114-25', '01-20152-25', 4, 1, 4, 'EC - ARVIN MARASIGAN', 'Hello Sir,\n\nKindly requesting an employee creation for Sir ARVIN MARASIGAN with an employee ID: 01-20281-26\n \nThank you!', 4, 1, '2026-05-28 03:01:15', '2026-05-28 02:52:07', '2026-05-28 03:00:46', '2026-05-28 03:01:15', 1, 1, 'This is done, kindly verify', NULL),
(476, 'TKT-0000237', '011912717', '01-20152-25', 18, 1, 1, 'mouse and keyboard  not working again', 'not working again mouse and keyboard\n', 4, 1, '2026-05-28 06:51:56', '2026-05-28 03:23:48', '2026-05-28 05:50:54', '2026-05-28 06:51:56', 1, 1, 'Isse has been fixed', NULL),
(477, 'TKT-0000238', '01-20300-26', '01-20152-25', 2, 1, 6, 'Problem with google forms', 'Assistance sa google forms, nag kaka problem po kasi kapag nag s-submit na po ng response. Pero before po okay naman po.', 4, 1, '2026-05-28 05:50:46', '2026-05-28 03:41:22', '2026-05-28 05:50:23', '2026-05-28 05:50:46', 1, 1, 'user created a new google form', NULL),
(478, 'TKT-0000239', '011912717', '01-20152-25', 18, 1, 2, 'please install excel in my pc', 'excell not working ', 4, 1, '2026-05-28 06:52:17', '2026-05-28 05:33:57', '2026-05-28 05:50:56', '2026-05-28 06:52:17', 1, 1, 'Issue resolved', NULL),
(479, 'TKT-0000240', '04-20193-25', '01-20152-25', 4, 1, 7, 'ABSS credentials have been locked', 'unable to access ABSS account because the credentials are currently locked \nentity: Coffee Tonya', 4, 1, '2026-05-28 07:29:44', '2026-05-28 06:06:40', '2026-05-28 07:25:15', '2026-05-28 07:29:44', 1, 1, 'Resolved, check of can login again', NULL),
(482, 'TKT-0000241', '01-20114-25', '02-20233-25', 4, 1, 4, 'EC - CATHRENE LEE B. NUAY', 'Kindly requesting vendor creation for CATHRENE LEE B. NUAY. \nTo follow TIN as per Ms. Rachelle. This is for Sir EBB\'s property.\n\nThank you!', 4, 1, '2026-05-28 06:36:06', '2026-05-28 06:27:52', '2026-05-28 06:35:54', '2026-05-28 06:36:06', 1, 1, 'Vendor Code Created:\n\nVC002659 CATHRENE LEE B NUAY ', NULL),
(483, 'TKT-0000242', '01-32617-26', '01-20152-25', 4, 1, 4, 'NetSuite Access - UBIX Corp', 'Requesting access with the following credentials (the same was emailed to you by Jocelyn last May 22:\nUBIX Corporation Production:\nAccounting / C&C\nAccounting Manager\nAP Supervisor\nAP Processor\nFinance\nFixed Asset Management - NS Standard\nTreasury OR/CR\nWithholding Tax Account\n\n', 4, 2, '2026-06-01 00:09:00', '2026-05-28 07:50:51', '2026-06-01 00:02:55', '2026-06-01 00:09:00', 1, 1, 'Account has been created below are your Login credentials:\n\nmonette.devera@ubix.com.ph\nUbix@12345!\n\n*note that you will be prompted to change your password on your first login', NULL),
(484, 'TKT-0000243', '01-20191-25', '01-20152-25', 4, 1, 1, 'hindi pumapasok yung scanned file sa laptop', 'hindi pumapasok yung scanned file sa laptop', 4, 1, '2026-05-29 00:34:22', '2026-05-28 10:51:37', '2026-05-29 00:34:10', '2026-05-29 00:34:22', 1, 1, 'FTP utility not running', NULL),
(485, 'TKT-0000244', '01-20114-25', '02-20233-25', 4, 1, 4, 'ADD ENTRY IN ER: OUTSIDE SERVICES : Collection Fees and Services  ', 'Hello Sir,\n\nKindly add the entry OUTSIDE SERVICES : Collection Fees and Services in Expense Report, since this is only available in AP Voucher. \n\nThank you!', 4, 1, '2026-05-29 01:13:45', '2026-05-29 01:10:23', '2026-05-29 01:13:23', '2026-05-29 01:13:45', 1, 1, 'Added the OUTSIDE SERVICES : Collection Fees and Services in the Expense Categories in Netsuite', NULL),
(486, 'TKT-0000245', '011981318', '01-20152-25', 17, 2, 6, 'COMPUTER ISSUE -GROUNDING ISSUE', 'I would like to request your assistance regarding our CPU/computer unit which appears to have a grounding issue. Thank you!', 4, 3, '2026-06-16 07:43:09', '2026-05-29 05:37:37', '2026-06-16 05:56:39', '2026-06-16 07:43:09', 1, 1, 'Changed the avr', NULL),
(487, 'TKT-0000246', '01-19985-24', '01-20152-25', 5, 1, 3, 'E-Commerce Network', 'Reconnection of the department\'s internet connection.', 4, 2, '2026-05-29 09:34:30', '2026-05-29 09:31:57', '2026-05-29 09:33:45', '2026-05-29 09:34:30', 1, 1, 'done laying new network cables (layout)', NULL),
(488, 'TKT-0000247', '011993424', '02-20233-25', 11, 3, 6, 'Request to add User to Inventory Transaction Email Group', 'Please add Ma\'am Monette and Sir Ike to the Inventory Transactions Email Group.\nThis email group is used for receiving and sending inventory-related transaction notifications and updates. The addition is requested since Ma\'am Jocelyn has already separated from the company, and Ma\'am Monette and Sir Ike will need visibility of the inventory transaction emails moving forward.\n\nEmail addresses:\nMa\'am Monette: monette.devera@ubix.com.ph\nSir Ike: ike.tolentino@ubix.com.ph\n\nEmail Group: inventoryaccounting@ubix.com.ph', 4, 2, '2026-06-01 00:32:16', '2026-06-01 00:29:02', '2026-06-01 00:30:12', '2026-06-01 00:32:16', 1, 1, 'Sir Ike and Ma\'am Monette has been added to the group email INVENTORY ACCOUNTING', NULL),
(489, 'TKT-0000248', '01-19768-22', '01-20152-25', 16, 1, 2, 'connect laptop to photocopier', 'connect laptop to photocopier', 4, 1, '2026-06-01 05:35:12', '2026-06-01 02:54:25', '2026-06-01 03:29:21', '2026-06-01 05:35:12', 1, 1, 'Device can now scan', NULL),
(490, 'TKT-0000249', '011154702', '01-20152-25', 8, 2, 8, 'Log in to DOCUVU', 'Account Expired', 4, 1, '2026-06-01 03:29:13', '2026-06-01 03:10:12', '2026-06-01 03:28:09', '2026-06-01 03:29:13', 1, 1, 'Issue fixed, kindly retry logging in', NULL),
(491, 'TKT-0000250', '01-11561-02', '01-20152-25', 8, 2, 8, 'Docuvu', 'error on sign in / log in', 4, 1, '2026-06-01 05:49:53', '2026-06-01 05:41:12', '2026-06-01 05:45:51', '2026-06-01 05:49:53', 1, 1, 'issue resolved', NULL),
(492, 'TKT-0000251', '01-19843-23', '02-20233-25', 17, 2, 2, 'TEAMS FILE ATTACHMENT ERROR', 'Can\'t attached file/document on my TEAMS', 4, 1, '2026-06-01 08:53:25', '2026-06-01 08:17:52', '2026-06-01 08:52:28', '2026-06-01 08:53:25', 1, 1, 'The user has successfully uploaded the file using the right methods\n', NULL),
(493, 'TKT-0000252', '04-20193-25', '01-20152-25', 4, 1, 7, 'abss credentials have been locked', 'unable to access ABSS account because the credentials are currently locked \nentity: Coffee Tonya', 4, 1, '2026-06-02 00:40:43', '2026-06-01 08:57:23', '2026-06-01 09:00:32', '2026-06-02 00:40:43', 1, 1, 'The Account has been successfully re opened', NULL),
(494, 'TKT-0000253', '01-18915-15', '01-20152-25', 8, 2, 3, 'URGENT - NO INTERNET DUE TO LOOSE CABLE WIRE (DYNA ALBANGCO)', 'No connection due to a loose cable wire... to replace and fix the connection asap today. \nPlease prioritize because she is handling the service request for the Makati area. We don\'t have extra cable wire in the office and need your immediate assistance. ', 4, 2, '2026-06-16 07:54:09', '2026-06-01 23:51:49', '2026-06-16 05:56:49', '2026-06-16 07:54:09', 1, 1, 'Resolved, replaced worn out RJ45', NULL),
(495, 'TKT-0000254', '01-20191-25', '02-20233-25', 4, 1, 4, 'Netsuite Password Reset', 'Please reset my password on NetSuite, thanks!\n', 4, 1, '2026-06-02 01:00:14', '2026-06-02 00:40:43', '2026-06-02 01:00:01', '2026-06-02 01:00:14', 1, 1, 'Password successfully changed', NULL),
(496, 'TKT-0000255', '01-20279-26', '01-20152-25', 4, 1, 1, 'monitor black screen', 'nagloloose yung saksakan sa avr', 4, 1, '2026-06-02 02:24:05', '2026-06-02 02:04:39', '2026-06-02 02:23:52', '2026-06-02 02:24:05', 1, 1, 'issue resolved', NULL),
(497, 'TKT-0000256', '01-19486-19', '01-20152-25', 3, 1, 6, 'ZOOM LINK FOR FRIDAY MASS', 'Request a link for online mass on Friday', 4, 1, '2026-06-02 02:35:21', '2026-06-02 02:28:24', '2026-06-02 02:30:16', '2026-06-02 02:35:21', 1, 1, 'Below is the invitation link for the Zoom meeting\n\nUBIX Corporation is inviting you to a scheduled Zoom meeting.\n\nTopic: First Friday Mass\nTime: Jun 5, 2026 12:30 PM Singapore\nJoin Zoom Meeting\nhttps://us06web.zoom.us/j/89452033098?pwd=Ed5NVaXxCbTR5Tuaj9oCXnbKWXaqb8.1\n\nMeeting chat link\nhttps://us06web.zoom.us/launch/jc/89452033098\n\nMeeting ID: 894 5203 3098\nPasscode: 185392\n\n---\n\nOne tap mobile\n+13017158592,,89452033098#,,,,*185392# US (Washington DC)\n+13052241968,,89452033098#,,,,*185392# US\n\n\n---\n\nJoin by SIP\n• 89452033098@zoomcrc.com\n\nJoin instructions\nhttps://us06web.zoom.us/meetings/89452033098/invitations?signature=Z0zPi1q2huO0RfklZaS4z0NEhuaRi1b64pOYi1JIOOg\n\n', NULL),
(504, 'TKT-0000257', '013261926', '01-20152-25', 5, 1, 3, 'Printer connection', 'Hello po, pa-connect po ako sa printer ng HR. Thank you po', 4, 1, '2026-06-02 02:34:15', '2026-06-02 02:30:59', '2026-06-02 02:33:14', '2026-06-02 02:34:15', 1, 1, 'Upon checking device is already connected to printer', NULL),
(505, 'TKT-0000258', '01-20266-26', '01-20152-25', 4, 1, 4, 'ADDING DEPARTMENT FOR AUDIT', 'Hi Sir,\n\nPlease add FINANCE & COMPLIANCE: AUDIT for department.\n\nThanks.', 4, 1, '2026-06-02 03:55:34', '2026-06-02 03:50:06', '2026-06-02 03:54:47', '2026-06-02 03:55:34', 1, 1, 'Audit Department already exists in the system, but named as Internal Audit', NULL),
(506, 'TKT-0000259', '04-20193-25', '01-20152-25', 4, 1, 7, 'ABSS credentials have been locked', 'unable to access ABSS account because the credentials are currently locked \nentity: Coffee Tonya', 4, 1, '2026-06-02 05:15:34', '2026-06-02 05:11:37', '2026-06-02 05:11:56', '2026-06-02 05:15:34', 1, 1, 'user can relogin', NULL),
(507, 'TKT-0000260', '01-20114-25', '01-20152-25', 4, 1, 4, 'VC - TOMEOGAWA HONG KONG CO., LTD', 'Hello Sir,\n\nKindly requesting vendor creation for TOMEOGAWA HONG KONG CO., LTD \nAddress: Unit 1213, 12/F, Tower II, Cheung Sha Wan Plaza, 833 Cheung Sha Wan Road, Kowloon, Hong Kong\n\nThank you', 4, 1, '2026-06-02 07:21:38', '2026-06-02 06:22:29', '2026-06-02 07:17:47', '2026-06-02 07:21:38', 1, 1, 'This is done kindly verify on your end', NULL),
(508, 'TKT-0000261', '04-20193-25', '01-20152-25', 4, 1, 7, 'Request to access 2024 fiscal year of CTI', 'Request to access 2024 fiscal year of CTI', 4, 1, '2026-06-03 02:02:54', '2026-06-03 01:18:37', '2026-06-03 01:48:45', '2026-06-03 02:02:54', 1, 1, 'Sent the needed extracted files', NULL),
(509, 'TKT-0000262', '12445', '01-20152-25', 8, 2, 8, 'DOCUVU', 'Your account is expired please contact your administrator.', 4, 1, '2026-06-03 01:48:20', '2026-06-03 01:43:59', '2026-06-03 01:47:07', '2026-06-03 01:48:20', 1, 1, 'Issue resolved, kindly re-logging in to your DocuVu Account', NULL),
(510, 'TKT-0000263', '01-20295-26', '01-20152-25', 2, 1, 6, 'Pre-filled Buddy Forms Access', 'Hello di ko po ma-access si prefilled-buddy forms help hehe thank you', 4, 1, '2026-06-03 02:35:13', '2026-06-03 02:15:49', '2026-06-03 02:16:44', '2026-06-03 02:35:13', 1, 1, 'Pre filled forms link has expired', NULL),
(511, 'TKT-0000264', '013262626', '01-20152-25', 4, 1, 6, 'To install PDF reader and ZIP File', 'Need to open PDF file but being converted in words and also please include zip to open zipped files', 4, 1, '2026-06-03 09:44:03', '2026-06-03 03:41:20', '2026-06-03 05:24:00', '2026-06-03 09:44:03', 1, 1, 'resolved', NULL),
(512, 'TKT-0000265', '02-19935-24', '01-20152-25', 4, 1, 7, 'Request of change currency abss', 'for change currency of abss ', 4, 1, '2026-06-03 05:57:20', '2026-06-03 05:45:46', '2026-06-03 05:55:41', '2026-06-03 05:57:20', 1, 1, 'Currency has been set to Peso', NULL),
(513, 'TKT-0000266', '02-19935-24', '01-20152-25', 4, 1, 7, 'request shared file of the abss per entity', 'Access for log in of per company of affiliates ', 4, 1, '2026-06-03 05:55:29', '2026-06-03 05:46:50', '2026-06-03 05:47:29', '2026-06-03 05:55:29', 1, 1, 'ABSS Shared folder has been registered', NULL),
(514, 'TKT-0000267', '011912717', '01-20152-25', 18, 1, 1, 'replace keyboard and mouse', 'not working properly again and again\n', 4, 1, '2026-06-03 07:10:18', '2026-06-03 06:22:43', '2026-06-03 07:09:52', '2026-06-03 07:10:18', 1, 1, 'Issue resolved, user restarted desktop', NULL),
(515, 'TKT-0000268', '011912717', '01-20152-25', 18, 1, 2, 'Installation of new Sketchup version', 'pre pa install ako sketchup', 4, 1, '2026-06-03 07:11:20', '2026-06-03 06:56:07', '2026-06-03 07:10:38', '2026-06-03 07:11:20', 1, 1, 'Installed latest version of sketchup', NULL),
(516, 'TKT-0000269', '012024926', '01-20152-25', 16, 1, 2, 'Request for Assistance regarding PDF Software', 'Hi Team,\nI would like to request assistance regarding automatic conversion of PDF files to editable Microsoft Word format (.docx) even scanned documents', 4, 1, '2026-06-03 09:54:33', '2026-06-03 09:45:50', '2026-06-03 09:53:44', '2026-06-03 09:54:33', 1, 1, 'Changed default app to open PDF File', NULL),
(517, 'TKT-0000270', '01-19843-23', '01-20152-25', 17, 2, 1, 'DEFFECTIVE AVR ', 'Requesting for new AVR', 4, 1, '2026-06-04 01:29:12', '2026-06-03 09:49:28', '2026-06-04 01:28:24', '2026-06-04 01:29:12', 1, 1, 'avr has been replaced', NULL),
(518, 'TKT-0000271', '01-20271-26', '01-20152-25', 4, 1, 1, 'printer connection', 'connect laptop to treasury printer', 4, 1, '2026-06-04 01:19:48', '2026-06-04 01:10:41', '2026-06-04 01:19:30', '2026-06-04 01:19:48', 1, 1, 'Device has been connected to Treasury printer', NULL),
(519, 'TKT-0000272', '01-20271-26', '02-20233-25', 4, 1, 4, 'Change of APV/ JV & ER reviewer and approvers name', 'For approver section \nRename Finance Controller from Jocelyn Nipa to Ma. Monette De Vera\n      -applicable to ER, JV and APV\n\nFor checked and reviewed section\nAssigned to Ike Tom Tolentino (Finance Manager) /Marissa Montero (AP Supervisor)\n       -applicable to both ER and APV\n\nFor checked and reviewed section\nAssigned to Maricris Abad (Treasury Assistant Manager) / Ike Tom Tolentino (Finance Manager) \n       -applicable to JV only', 4, 1, '2026-06-04 02:01:32', '2026-06-04 01:27:50', '2026-06-04 01:28:31', '2026-06-04 02:01:32', 1, 1, 'successfully renamed all JV, ER, and APV in the names section', NULL),
(520, 'TKT-0000273', '01-20191-25', '01-20152-25', 4, 1, 4, 'NetSuite Home Page', 'Bring back the layout', 4, 1, '2026-06-04 02:00:54', '2026-06-04 01:54:43', '2026-06-04 02:00:36', '2026-06-04 02:00:54', 1, 1, 'issue resolved', NULL),
(521, 'TKT-0000274', '012024926', '01-20152-25', 3, 1, 3, 'LOST INTERNET CONNECTION', 'I would like to kindly request your assistance regarding a lost internet connection. ', 4, 1, '2026-06-04 02:39:05', '2026-06-04 02:10:43', '2026-06-04 02:23:55', '2026-06-04 02:39:05', 1, 1, 'IP address conflict, changed IP from 3.26 to 3.28', NULL),
(522, 'TKT-0000275', '01-20296-26', '01-20152-25', 3, 1, 6, 'LAPTOP CONCERN', 'DONE TRANFER MAYFILES FROM COMPUTER TO LAPTOP', 4, 1, '2026-06-05 00:13:52', '2026-06-04 06:59:24', '2026-06-05 00:13:38', '2026-06-05 00:13:52', 1, 1, 'Previous PC has been pulled out', NULL),
(528, 'TKT-0000277', '012023525', '01-20152-25', 4, 1, 2, 'TROUBLESHOOT EXCEL FILE', 'CAN\'T ACCESS MACROS', 4, 1, '2026-06-04 09:10:19', '2026-06-04 08:52:27', '2026-06-04 09:02:14', '2026-06-04 09:10:19', 1, 1, 'Features was blocked', NULL),
(529, 'TKT-0000278', '01-20114-25', '02-20233-25', 4, 1, 4, 'VC - JMCL REF AND AIRCON SUPPLY SERVICES', 'Hello Sir,\n\nKindly create vendor code for:\nName: JMCL REF AND AIRCON SUPPLY SERVICES\nAddress: Brgy. Buray, Oton, Iloilo\nTIN: 434-646-560-000', 4, 1, '2026-06-04 09:34:36', '2026-06-04 09:31:43', '2026-06-04 09:34:24', '2026-06-04 09:34:36', 1, 1, 'Duplicate of Vendor Code', NULL),
(530, 'TKT-0000279', '01-20295-26', '01-20152-25', 2, 1, 6, 'Training Room', 'Hi po pinapasuyo po ni Sir Rod na i-prepare yung TV and room for their meeting before 10 AM daw po thank you', 4, 1, '2026-06-05 00:46:50', '2026-06-05 00:10:53', '2026-06-05 00:20:47', '2026-06-05 00:46:50', 1, 1, 'Zoom setup is finished', NULL),
(531, 'TKT-0000280', '013262626', '01-20152-25', 4, 1, 6, 'Create Internal Audit Sharepoint', 'Create Internal Audit SharePoint with Ellen Giray as Owner', 4, 1, '2026-06-05 04:10:30', '2026-06-05 01:07:21', '2026-06-05 02:17:30', '2026-06-05 04:10:30', 1, 1, 'Successfully created a Sharepoint site for Internal Audit', NULL),
(532, 'TKT-0000281', '01-20020-24', '01-20152-25', 4, 1, 5, 'ONE DRIVE ACCESS', 'need makita yung onedrive access para mashare at makita yung mga nasa shared file.\n', 4, 1, '2026-06-08 00:21:08', '2026-06-05 06:03:52', '2026-06-05 06:05:04', '2026-06-08 00:21:08', 1, 1, 'Created a sharepoint for treasury files (June 5, 2026)', NULL),
(533, 'TKT-0000282', '01-20295-26', '01-20152-25', 2, 1, 2, 'Microsoft Forms', 'Hi I am creating a pre registration form I was able to access it yesterday but ayaw nanaman po ngayon help thankss', 4, 1, '2026-06-08 00:22:05', '2026-06-05 06:41:34', '2026-06-08 00:21:21', '2026-06-08 00:22:05', 1, 1, 'user created a new microsoft form (June 5, 2026)', NULL),
(534, 'TKT-0000283', '02-19935-24', '01-20152-25', 4, 1, 6, 're arrange  PC  accounting affiliates', 'transfer of PC to another table .', 4, 1, '2026-06-08 00:36:49', '2026-06-08 00:11:19', '2026-06-08 00:30:12', '2026-06-08 00:36:49', 1, 1, 'Done assembling PC', NULL),
(535, 'TKT-0000284', '01-11413-02', '01-20152-25', 16, 1, 2, 'request to reset the email access of Ana Mae Cantado ', 'Request to reset the outlook/one drive access of Ana Mae Cantado ', 4, 1, '2026-06-08 00:27:45', '2026-06-08 00:15:15', '2026-06-08 00:23:49', '2026-06-08 00:27:45', 1, 1, 'Pass word has been reset, below are the logi credentials:\n\nana.cantado@ubix.com.ph\nUbix@12345!', NULL),
(536, 'TKT-0000285', '012014525', '02-20233-25', 8, 2, 4, 'cannot open my netsuite account', 'i cannot log in', 4, 1, '2026-06-08 00:28:22', '2026-06-08 00:26:47', '2026-06-08 00:27:07', '2026-06-08 00:28:22', 1, 1, 'NetSuite account has been reset', NULL),
(537, 'TKT-0000286', '01-19542-21', '01-20152-25', 16, 1, 5, 'Request Access to Ms. Danica Zarsata Email', 'Hi Sir Marcus,\n\nRequesting for the Email Credentials of Ms. Danica Mae Zarsata.\nWill check for the Riso South Clients Directory as my basis for the email blast on the Riso Price Increase.  Thank you', 4, 1, '2026-06-08 00:40:28', '2026-06-08 00:30:24', '2026-06-08 00:37:19', '2026-06-08 00:40:28', 1, 1, 'Done resetting the email, here the new login credentials:\n\ndanica.zarsata@ubix.com.ph\nUbix@12345!', NULL),
(538, 'TKT-0000287', '01-19818-23', '01-20152-25', 17, 2, 8, 'Unable to log in to DOCUVU', 'Unable to log in to Docuvu,  it says my \"account is already in use on another device.”', 4, 1, '2026-06-08 02:30:49', '2026-06-08 02:19:05', '2026-06-08 02:29:53', '2026-06-08 02:30:49', 1, 1, 'account has been forced logout, please retry logging in', NULL),
(539, 'TKT-0000288', '01-20114-25', '02-20233-25', 4, 1, 4, 'ADD DUE/TO FROM IN ER', 'Hello Sir,\n\nKindly add the following affiliate companies to a specified due to/from in expense report:\nAFFILIATES : CARLTON HOTEL INC.\nAFFILIATES : COMPUFAX CORPORATION\nAFFILIATES : PHOTO MAGIC CORPORATION\nAFFILIATES : UBIX 3D SYSTEMS CORP.\nAFFILIATES : ISTANA FINANCE CORPORATION\n\nThese are already specified in the department column.\n\nThank you!', 4, 1, '2026-06-08 02:34:59', '2026-06-08 02:22:50', '2026-06-08 02:23:12', '2026-06-08 02:34:59', 1, 1, 'done adding new Expense Categories', NULL),
(541, 'TKT-0000289', '012024926', '01-20152-25', 3, 1, 6, 'Request a Mouse', 'Hi Sir, may I request a mouse for our new CSO? A used unit would be fine. Thank you.', 4, 1, '2026-06-08 06:31:17', '2026-06-08 02:46:29', '2026-06-08 03:34:49', '2026-06-08 06:31:17', 1, 1, 'Mouse has been provided', NULL),
(542, 'TKT-0000290', '01-32617-26', '01-20152-25', 4, 1, 7, 'ABSS FC001 Access', 'I can\'t access ---- someone else has already signed on with the same User ID ', 4, 1, '2026-06-08 06:32:41', '2026-06-08 06:23:13', '2026-06-08 06:31:30', '2026-06-08 06:32:41', 1, 1, 'User was able to re login, will trace the cause of the error during backup of abss', NULL),
(543, 'TKT-0000291', '011993424', '01-20152-25', 11, 3, 4, 'Unable to Access NetSuite – Additional Authentication Issue', 'Hi Sir,\nHindi ko po ma‑access ang NetSuite account ko dahil nagre‑require ito ng “Additional Authentication Required.” Kaso nakalimutan ko na po ang sagot sa security question kaya hindi ko ma‑proceed ang login.\nRequest ko po sana kung pwede ma‑reset ns para makapag login ulit ako.\nDetails:\n\nUsername / Email: gilbert.masagca@ubix.com.ph\nDepartment: Inventory Accounting\n\n\nSalamat po', 4, 1, '2026-06-08 06:58:47', '2026-06-08 06:34:55', '2026-06-08 06:58:34', '2026-06-08 06:58:47', 1, 1, 'please try re logging in', NULL),
(549, 'TKT-0000292', '04-20193-25', '01-20152-25', 4, 1, 7, 'Purchase Order format', 'Error in Purchase Order forms when printing. ', 4, 1, '2026-06-08 09:47:15', '2026-06-08 07:00:06', '2026-06-08 09:46:58', '2026-06-08 09:47:15', 1, 1, 'Done', NULL),
(550, 'TKT-0000293', '01-19542-21', '01-20152-25', 16, 1, 5, 'Request Netsuite and Docuvu Credentials', 'Requesting for Netsuite and Docuvu Log In Credentials of Ms. Ana Mae Cantado. ', 4, 1, '2026-06-08 08:00:14', '2026-06-08 07:41:34', '2026-06-08 07:57:12', '2026-06-08 08:00:14', 1, 1, 'Docuvu:\nanac\nUbix@12345!\n\nNetsuite:\nana.cantado@ubix.com.ph\nUbix@12345!', NULL),
(551, 'TKT-0000294', '04-20193-25', '01-20152-25', 4, 1, 7, 'ABSS credentials have been locked', 'unable to access ABSS account because the credentials are currently locked \nentity: Coffee Tonya', 4, 1, '2026-06-08 09:49:03', '2026-06-08 09:25:27', '2026-06-08 09:48:24', '2026-06-08 09:49:03', 1, 1, 'Retry logging in', NULL),
(552, 'TKT-0000295', '01-20114-25', '02-20233-25', 4, 1, 4, 'ADD DUE/TO FROM IN ER', 'Hello Sir,\n\nKindly add: AFFILIATES : LAUNDRIBEST INC in ER\n\nThank you\n', 4, 1, '2026-06-08 09:45:44', '2026-06-08 09:38:11', '2026-06-08 09:45:27', '2026-06-08 09:45:44', 1, 1, 'laundribest added to expense category', NULL),
(553, 'TKT-0000296', '01-20114-25', '01-20152-25', 4, 1, 4, 'EC - FRIENDALY COLOMA', 'Hello Sir,\n\nKindly requesting an employee creation for FRIENDALY COLOMA\nTin no. 218-439-058\n \nThank you!', 4, 1, '2026-06-09 00:37:43', '2026-06-08 09:52:20', '2026-06-08 23:32:12', '2026-06-09 00:37:43', 1, 1, 'EC created ', NULL),
(554, 'TKT-0000297', '01-20020-24', '01-20152-25', 4, 1, 1, 'Swapping laptop', 'Giving my laptop to may kapalit, and laptop of maam dona is to me.', 4, 2, '2026-06-09 07:33:45', '2026-06-09 00:36:48', '2026-06-09 00:38:20', '2026-06-09 07:33:45', 1, 1, 'resolved', NULL),
(555, 'TKT-0000298', '01-20309-26', '02-20233-25', 4, 1, 2, 'Transfer of NetSuite Access ', 'Good day. This is to request the NetSuite access of Melody Mendoza to be transferred to Princess Rentutar. \nThank you.', 4, 1, '2026-06-09 01:03:54', '2026-06-09 00:49:22', '2026-06-09 00:53:25', '2026-06-09 01:03:54', 1, 1, 'Netsuite Access has been transferred and Account Creation for EC001156 Princess Rentutar ', NULL),
(556, 'TKT-0000299', '01-20020-24', '02-20233-25', 4, 1, 5, 'PASSWORD RESET', 'Password change in outlook email', 4, 1, '2026-06-09 01:38:00', '2026-06-09 01:26:35', '2026-06-09 01:37:44', '2026-06-09 01:38:00', 1, 1, 'Password has been reset', NULL),
(557, 'TKT-0000300', '01-20300-26', '01-20152-25', 2, 1, 6, 'for creation of zoom meeting', 'Zoom meeting for Virtual Job Fair in June 19,2026', 4, 1, '2026-06-09 02:13:46', '2026-06-09 01:50:16', '2026-06-09 01:54:08', '2026-06-09 02:13:46', 1, 1, 'Zoom link created\n\nUBIX Corporation is inviting you to a scheduled Zoom meeting.\n\nTopic: Virtual Job Fair\nTime: Jun 19, 2026 08:00 AM Singapore\nJoin Zoom Meeting\nhttps://us06web.zoom.us/j/88473766424?pwd=14UGVLoX3DFJtp54cc0yyk2WBaM1uB.1\n\nMeeting chat link\nhttps://us06web.zoom.us/launch/jc/88473766424\n\nMeeting ID: 884 7376 6424\nPasscode: 741165\n\n---\n\nOne tap mobile\n+15642172000,,88473766424#,,,,*741165# US\n+16469313860,,88473766424#,,,,*741165# US\n\n\n---\n\nJoin by SIP\n• 88473766424@zoomcrc.com\n\nJoin instructions\nhttps://us06web.zoom.us/meetings/88473766424/invitations?signature=NReSlJVDXHeSsZy_vgeEKlogIvMTUjNasp3Vrhh51tw\n\n', NULL),
(558, 'TKT-0000301', '013262626', '02-20233-25', 4, 1, 5, 'To request full access to generate reports', 'There are notifications to some specific reports that \"You do not have access to this report.\"', 4, 2, '2026-06-09 02:18:21', '2026-06-09 01:53:00', '2026-06-09 01:53:38', '2026-06-09 02:18:21', 1, 1, 'Access Granted for UBIX UBIX AR Aging of Trade Receivables (1st and 2nd Report) ', NULL),
(559, 'TKT-0000302', 'CHARLOTTE', '02-20233-25', 16, 1, 3, 'Request Assistance to Check my Desktop', 'Hi MIS team,\n\nMay I please request assistance to check my computer due to lagging/hangging encounter in microsoft edge and WPS office. Thank you.', 4, 1, '2026-06-09 07:12:50', '2026-06-09 05:57:56', '2026-06-09 07:11:20', '2026-06-09 07:12:50', 1, 1, 'Refresh the dns in cmd', NULL),
(560, 'TKT-0000303', '01-20020-24', '01-20152-25', 4, 1, 5, 'SCAN FOLDER', 'wala akong access sa scan folder', 4, 1, '2026-06-09 07:10:52', '2026-06-09 07:00:27', '2026-06-09 07:02:50', '2026-06-09 07:48:33', 1, 1, 'resolved', NULL),
(561, 'TKT-0000304', '01-20296-26', '01-20152-25', 3, 1, 3, 'Wifi Connection', 'Wifi connection to my laptop', 4, 1, '2026-06-09 08:31:23', '2026-06-09 07:58:49', '2026-06-09 08:31:02', '2026-06-09 08:31:23', 1, 1, 'resolved, device can connect to outside network', NULL),
(562, 'TKT-0000305', '02-19935-24', '01-20152-25', 4, 1, 6, 'request scan ', 'request scan for the pc ', 4, 1, '2026-06-09 10:10:14', '2026-06-09 09:45:06', '2026-06-09 10:09:55', '2026-06-09 10:10:14', 1, 1, 'Resolved, pc able to scan kindly test', NULL),
(563, 'TKT-0000306', '01-11561-02', '01-20152-25', 8, 2, 4, 'NetSuite Log Error', 'I am unable to log in to my NetSuite account.', 4, 1, '2026-06-09 23:52:05', '2026-06-09 23:05:40', '2026-06-09 23:47:03', '2026-06-09 23:52:05', 1, 1, 'Password has been reset please retry logging in to your netsuite account', NULL),
(564, 'TKT-0000307', '01-20020-24', '02-20233-25', 4, 1, 4, 'NETSUITE ACCOUNT', 'Netsuite access account for Mr. Jomar. ', 4, 1, '2026-06-10 00:43:54', '2026-06-10 00:21:33', '2026-06-10 00:28:45', '2026-06-10 00:43:54', 1, 1, 'Account created on Netsuite for Mr. Jomar', NULL),
(565, 'TKT-0000308', '01-19486-19', '02-20233-25', 3, 1, 2, 'COMPUTER HANG OR LAG', 'CAN\'T OPEN THE FILES ', 4, 1, '2026-06-10 00:55:22', '2026-06-10 00:37:57', '2026-06-10 00:44:56', '2026-06-10 00:55:22', 1, 1, 'Hard reset on windows Explorer ', NULL),
(566, 'TKT-0000309', '01-20300-26', '02-20233-25', 2, 1, 2, '2026 Onboarding spreadsheet', 'hindi po nag s-show sa second sheet yung nailagay na sa first sheet', 4, 1, '2026-06-10 02:13:45', '2026-06-10 00:54:17', '2026-06-10 00:54:52', '2026-06-10 02:13:45', 1, 1, 'Using manual processes in spreadsheet rather than formulas.', NULL),
(567, 'TKT-0000310', '01-20020-24', '02-20233-25', 4, 1, 4, 'Netsuite Shorcut', 'Maglalagay po ng shorcuts sa netsuite how po?\n', 4, 1, '2026-06-10 07:28:31', '2026-06-10 07:27:01', '2026-06-10 07:27:26', '2026-06-10 07:28:31', 1, 1, 'Hover on the star icon and click add to shortcuts', NULL);
INSERT INTO `tickets` (`ticket_id`, `ticket_number`, `created_by`, `assigned_to`, `department_id`, `branch_id`, `category_id`, `subject`, `description`, `status_id`, `priority_id`, `closed_at`, `created_at`, `accepted_at`, `updated_at`, `is_accepted`, `is_resolved`, `remarks`, `attachment`) VALUES
(568, 'TKT-0000311', '01-20114-25', '02-20233-25', 4, 1, 4, 'VC - CITY GOVERNMENT OF MUNTINLUPA', 'Hello Sir,\n\nKindly requesting for a vendor creation:\nCITY GOVERNMENT OF MUNTINLUPA\n\nThank you!', 4, 1, '2026-06-11 02:30:42', '2026-06-11 02:26:49', '2026-06-11 02:27:23', '2026-06-11 02:30:42', 1, 1, 'Vendor Created f\n\nVC002663 CITY GOVERNMENT OF MUNTINLUPA', NULL),
(569, 'TKT-0000312', '01-20182-25', '01-20152-25', 5, 1, 1, 'Wet Keyboard', 'Basa yung keyboard ni Jynoe huhu', 4, 1, '2026-06-11 06:31:08', '2026-06-11 03:09:03', '2026-06-11 06:30:57', '2026-06-11 06:31:08', 1, 1, 'Resolved', NULL),
(570, 'TKT-0000313', '01-20020-24', '01-20152-25', 4, 1, 1, 'Printer Issue', 'I can\'t print, please see issue', 4, 1, '2026-06-11 06:30:48', '2026-06-11 05:56:55', '2026-06-11 06:30:29', '2026-06-11 06:30:48', 1, 1, 'Device was connected to the wrong network', NULL),
(571, 'TKT-0000314', '01-20020-24', '01-20152-25', 4, 1, 3, 'Scanner Issue', 'Can\'t scan, network error popping up on sceen', 4, 1, '2026-06-11 09:33:38', '2026-06-11 09:05:00', '2026-06-11 09:33:12', '2026-06-11 09:33:38', 1, 1, 'FTP Utility was not running', NULL),
(572, 'TKT-0000315', '02-19935-24', '01-20152-25', 4, 1, 6, 'request assistance for pc of ms. trex ', 'request of transfering of the pc of ms. trex', 4, 1, '2026-06-15 00:49:36', '2026-06-15 00:02:50', '2026-06-15 00:48:17', '2026-06-15 00:49:36', 1, 1, 'Done relocationg PC', NULL),
(573, 'TKT-0000316', 'CHARLOTTE', '01-20152-25', 16, 1, 3, 'NETWORK PROBLEM CONNECTION', '\nGood day, \n\nHi Marcus, \n\nFor assistance in Network connection. Thank you', 4, 1, '2026-06-15 00:54:22', '2026-06-15 00:53:15', '2026-06-15 00:53:44', '2026-06-15 00:54:22', 1, 1, 'Internet connection was restored; LAN cable was loose', NULL),
(574, 'TKT-0000317', '01-20300-26', '01-20152-25', 2, 1, 6, 'Assistance on Training Room', 'CSO Training', 4, 1, '2026-06-15 01:36:46', '2026-06-15 01:18:01', '2026-06-15 01:33:17', '2026-06-15 01:36:46', 1, 1, 'done', NULL),
(575, 'TKT-0000318', '01-19151-17', '07-19745-22', 10, 3, 2, 'Issue Encountered When Saving Document (Incorrect Year)', 'When saving a document, the system automatically sets the year to 2014, which appears to be incorrect. This is a repeating issue. Thank you.', 4, 1, '2026-06-15 06:09:04', '2026-06-15 02:05:06', '2026-06-15 06:08:45', '2026-06-15 06:09:04', 1, 1, 'Change the time and date of NAS ', NULL),
(576, 'TKT-0000319', '01-20305-26', '01-20152-25', 17, 2, 6, 'KEYBOARD LIGHTS ARE ON BUT STILL NOT WORKING. ', 'My keyboard is not working the backspace key and some others number keys don\'t work , even though the keyboard lights are on. I\'ve already tired other keyboards , but the problem is still the same , also the copy/paste is not working even though the keyboard lights are on still experiencing the same issue. ', 4, 1, '2026-06-15 06:05:16', '2026-06-15 04:00:42', '2026-06-15 05:14:24', '2026-06-15 06:05:16', 1, 1, 'Issue resolved, fixed corrupted windows file', NULL),
(577, 'TKT-0000320', '01-20114-25', '02-20233-25', 4, 1, 4, 'VC - RSL88 CUSTOMS BROKERAGE ', 'Hello Sir,\n\nKindly requesting for a vendor creation:\nVC - RSL88 CUSTOMS BROKERAGE \nTIN: 238-596-334-00000\nAddress: Unit 6 Casa Intramuros Town house Anda St., Zone 069 Brgy. 655, 1002 Intramuros, NCR, City of Manila\n\nThank you,', 4, 1, '2026-06-15 05:19:10', '2026-06-15 05:14:32', '2026-06-15 05:15:07', '2026-06-15 05:19:10', 1, 1, 'Vendor Code Created\n\nVC002664 RSL88 CUSTOMS BROKERAGE', NULL),
(579, 'TKT-0000321', '01-20300-26', '01-20152-25', 2, 1, 2, 'Zoom meeting practice link', 'Zoom meeting practice link', 4, 1, '2026-06-16 00:52:24', '2026-06-16 00:25:27', '2026-06-16 00:47:49', '2026-06-16 00:52:24', 1, 1, 'UBIX Corporation is inviting you to a scheduled Zoom meeting.\n\nTopic: Practice Virtual Fair Zoom\nTime: Jun 16, 2026 09:00 AM Singapore\nJoin Zoom Meeting\nhttps://us06web.zoom.us/j/82484428470?pwd=526UaKDItBG3AbBtUFJ3T02sJqSVQN.1\n\nMeeting chat link\nhttps://us06web.zoom.us/launch/jc/82484428470\n\nMeeting ID: 824 8442 8470\nPasscode: 238116\n\n---\n\nOne tap mobile\n+17193594580,,82484428470#,,,,*238116# US\n+19292056099,,82484428470#,,,,*238116# US (New York)\n\n\n---\n\nJoin by SIP\n• 82484428470@zoomcrc.com\n\nJoin instructions\nhttps://us06web.zoom.us/meetings/82484428470/invitations?signature=89CvpMhCczvqJ8f6v9J6fT2X79McNdoD4u7kIyLgacM\n\n', NULL),
(580, 'TKT-0000322', '01-20300-26', '01-20152-25', 2, 1, 6, 'Zoom Meeting for Career Fair', 'May existing na po na meeting, pero may change po sa schedule ng Virtual Career Fair. Nalipat po ng June 23, 2026 pero same time pa rin po. 8am to 6pm po, 4 breakout rooms. Pwede pa rin po ba magamit yung link na bigay ni Sir Marcus?', 4, 1, '2026-06-16 05:04:06', '2026-06-16 03:32:35', '2026-06-16 05:03:22', '2026-06-16 05:04:06', 1, 1, 'Date has been changed', NULL),
(581, 'TKT-0000323', '01-02112-25', '01-20152-25', 17, 2, 3, 'Scanner Issue', 'Can\'t scan my files, network error showing', 4, 1, '2026-06-16 07:40:25', '2026-06-16 07:38:37', '2026-06-16 07:39:40', '2026-06-16 07:40:25', 1, 1, 'Reeolved, different ip registered on device', NULL),
(582, 'TKT-0000324', '01-11561-02', NULL, 8, 2, 1, 'stuck up keyboard/grounded', 'grounded wiring of the keyboard', 3, 1, NULL, '2026-06-16 23:37:18', NULL, '2026-06-18 01:46:08', 0, NULL, NULL, NULL),
(583, 'TKT-0000325', '01-19542-21', '01-20152-25', 16, 1, 4, 'RAF#SAL-19651 for Sigma Medical Solutions', 'Revenue Segment Adjustment ', 4, 1, '2026-06-18 01:45:49', '2026-06-18 00:49:47', '2026-06-18 01:33:46', '2026-06-18 01:45:49', 1, 1, 'RAF has been completed', NULL),
(584, 'TKT-0000326', '01-20114-25', '01-20152-25', 4, 1, 4, 'EC - NICOLE RAFOLS', 'Hello Sir,\n\nKindly requesting employee code creation for NICOLE RAFOLS\nEmployee ID: 01-20295-26\n\nThank you!', 4, 1, '2026-06-18 01:33:23', '2026-06-18 01:12:24', '2026-06-18 01:32:15', '2026-06-18 01:33:23', 1, 1, 'Employee Code created, kindly verify on your end', NULL),
(585, 'TKT-0000327', '01-20313-26', '01-20152-25', 4, 1, 7, 'ABSS Lock', 'ABSS ACCESS LOCK', 4, 1, '2026-06-18 02:05:42', '2026-06-18 01:59:43', '2026-06-18 02:03:56', '2026-06-18 02:05:42', 1, 1, 'ABSS unlocked', NULL),
(586, 'TKT-0000328', '011986023', '01-20152-25', 3, 1, 6, 'Error in Scanning', 'Error in Scanning', 4, 1, '2026-06-18 04:20:50', '2026-06-18 03:18:13', '2026-06-18 03:27:42', '2026-06-18 04:20:50', 1, 1, 'Issue resolved, windows firewall blocked KM', NULL),
(587, 'TKT-0000329', '01-19882-23', '01-20152-25', 3, 1, 5, 'email', 'requesting assistance for sending accreditation due to large  file ', 4, 1, '2026-06-18 05:14:17', '2026-06-18 03:32:07', '2026-06-18 03:34:32', '2026-06-18 05:14:17', 1, 1, 'done', NULL),
(592, 'TKT-0000330', '01-20093-25', '02-20233-25', 10, 3, 4, 'Issue with PO approval ', 'Good day Sir Bon and Team,\n\nI would like to report an issue regarding the Purchase Order (PO) approval. When I create a PO using netsuite username (EC000785 Regine Loyola 2), the PO is successfully created but does not appear to Ma\'am ERG account/dashboard for approval. As a result, the approval process cannot proceed. However, I noticed that when I change the employee\'s name on the PO to another employee (EC000324 CRISANTA CALIMBO), the PO correctly reflects in Ma\'am ERG\'s account/dashboard and becomes available for approval. The issue seems to occur only when my name (EC001068 Vinz Adrianne Oliveros) is used on the PO. Please refer to PUR#11677.', 3, 2, NULL, '2026-06-18 05:22:05', '2026-06-18 06:28:20', '2026-06-23 06:26:46', 1, NULL, NULL, NULL),
(593, 'TKT-0000331', '01-20114-25', '02-20233-25', 4, 1, 4, 'EC - KIMBERLY SALDO', 'Hello Sir,\n\nKindly requesting EC: KIMBERLY SALDO\n\nThank you!', 4, 1, '2026-06-18 08:26:39', '2026-06-18 08:20:29', '2026-06-18 08:26:25', '2026-06-18 08:26:39', 1, 1, 'EC Created\n\nEC001160 KIMBERLY SALDO', NULL),
(594, 'TKT-0000332', '01-20114-25', '02-20233-25', 4, 1, 4, 'EMPLOYEE ID NUMBER OF KIMBERLY SALDO', 'Hello Sir,\n\nKindly add the ID number of Engr Kim: 01-32613-26 for employee code creation.\n\nThank you!', 4, 1, '2026-06-18 08:44:45', '2026-06-18 08:32:22', '2026-06-18 08:44:23', '2026-06-18 08:44:45', 1, 1, 'Thankies for the wonderful follow up', NULL),
(595, 'TKT-0000333', '01-20114-25', '02-20233-25', 4, 1, 4, 'VC - ROSE ANN GOMEZ', 'Hello Sir,\n\nKindly requesting vendor creation for ROSE ANN GOMEZ with TIN: 698-568-619\n \nThank you!', 4, 1, '2026-06-19 00:12:23', '2026-06-18 09:37:50', '2026-06-19 00:11:59', '2026-06-19 00:12:23', 1, 1, 'VC Created:\nVC002665 Rose Ann Gomez', NULL),
(596, 'TKT-0000334', '01-20131-25', '07-19745-22', 12, 3, 3, 'Request for internet connection for Warehouse PC (Machine Custodian)', 'No connection upon boot up', 4, 1, '2026-06-19 00:41:04', '2026-06-19 00:39:54', '2026-06-19 00:40:18', '2026-06-19 00:41:04', 1, 1, 'Done checking the LAN cable and Power cycle the hub ', NULL),
(597, 'TKT-0000335', '01-20295-26', '01-20152-25', 2, 1, 2, 'U-BIX Virtual Career Hub Zoom', 'Pahelp po sa zoom breakout rooms for the virtual fair thank you', 4, 1, '2026-06-19 07:46:36', '2026-06-19 07:24:42', '2026-06-19 07:31:05', '2026-06-19 07:46:36', 1, 1, 'User must be host to have access to breakout rooms', NULL),
(598, 'TKT-0000336', '01-20114-25', '01-20152-25', 4, 1, 4, 'VC - DAWN GRACE AGUILAR', 'Hello Sir,\n\nKindly requesting vendor creation for:\n DAWN GRACE L. AGUILAR \nEMP. ID - 01-19941-24\nTIN- 703-608-000\n\nThank you!\n\n', 4, 1, '2026-06-19 09:55:48', '2026-06-19 09:46:28', '2026-06-19 09:52:38', '2026-06-19 09:55:48', 1, 1, 'VC Created', NULL),
(599, 'TKT-0000337', '01-20114-25', '01-20152-25', 4, 1, 4, 'VC -  E. PEREZ OPTICAL CLINIC', 'Hello Sir,\n\nKindly requesting vendor creation for:\n E. PEREZ OPTICAL CLINIC\nTIN- 153-945-743-000\n\nThank you!', 4, 1, '2026-06-19 10:00:06', '2026-06-19 09:54:27', '2026-06-19 09:59:21', '2026-06-19 10:00:06', 1, 1, 'VC Created', NULL),
(600, 'TKT-0000338', '01-20296-26', '01-20152-25', 3, 1, 3, 'WIFI CONNECTION UNDER NEW CSO CYRENE', 'No internet connection ', 4, 1, '2026-06-22 01:07:04', '2026-06-22 00:31:06', '2026-06-22 01:06:47', '2026-06-22 01:07:04', 1, 1, 'Loose LAN Cable', NULL),
(601, 'TKT-0000339', '01-18915-15', '02-20233-25', 8, 2, 4, 'NETSUITE - REQUEST FOR NAME CREATION', 'I am requesting to add the name below to the NETSUITE in CASE, TRANSFER ORDER, and SALES ORDER.\n\nEmployee Name :  WELMAR GOBRIN (Customer Engineer)\nEmployee Number :   01-20320-26\n\n ', 4, 2, '2026-06-22 02:22:34', '2026-06-22 01:20:10', '2026-06-22 01:39:42', '2026-06-22 02:22:34', 1, 1, 'Welmar Gobrin has successfully been added to the list. Kindly review and confirm that his details are accurate', NULL),
(602, 'TKT-0000340', '013040122', '01-20152-25', 3, 1, 1, 'QC ORTIGAS AREA PC WORSTATIONS FOR NEWLY HIRES', 'NEWLY HIRE CYRENE - WORKSTATION ALWAYS LOADING\nREQUEST FOR ADDITIONAL WORKSTATION FOR TWO (2) ADDITIONAL NEWLY HIRES\nREQUEST FOR ADDITIONAL ONE (1) WORKSTASTION TO DEPLOYED AT OFFICE OF THE OMBUDSMAN FOR IN HOUSE TECHNICIAN DAILY & MONTHLY REPORTS (INSTRUCTION AS PER JAF (Joey Francisco).', 4, 1, '2026-07-03 06:45:36', '2026-06-22 01:48:17', '2026-07-03 06:44:43', '2026-07-03 06:45:36', 1, 1, 'PC that is to be deployed to client is now ready for transfer, kindly coordinate with SAD with the details of the transfer', NULL),
(603, 'TKT-0000341', '012024926', '01-20152-25', 3, 1, 6, 'Request Laptop Charger', 'Requesting of spare Laptop Charger for our new CSO. Thank you.', 4, 2, '2026-06-22 02:23:47', '2026-06-22 01:52:41', '2026-06-22 02:01:38', '2026-06-22 02:23:47', 1, 1, 'Issued temporary charger', NULL),
(604, 'TKT-0000342', '011912717', '01-20152-25', 18, 1, 2, 'share as3600 file folder extension to my new pc', 'pa share ako nung as3600 network ko dito sa bagong pc ko hindi ko ma access\n', 4, 1, '2026-06-22 08:56:44', '2026-06-22 06:11:27', '2026-06-22 08:45:15', '2026-06-22 08:56:44', 1, 1, 'Mapped shared drive', NULL),
(605, 'TKT-0000343', '01-20279-26', '01-20152-25', 4, 1, 7, 'abss support', 'abss not working', 4, 1, '2026-06-22 08:45:07', '2026-06-22 07:49:43', '2026-06-22 07:51:25', '2026-06-22 08:45:07', 1, 1, 'reinstalled abss', NULL),
(606, 'TKT-0000344', '01-19581-21', '02-20233-25', 17, 2, 4, 'to Download and customization of all payments CR created', 'For customize of needed details and payments, hard to download the files.', 2, 1, NULL, '2026-06-22 08:16:02', '2026-06-23 00:05:02', '2026-06-23 02:37:39', 1, NULL, NULL, NULL),
(608, 'TKT-0000345', '02-19935-24', '01-20152-25', 4, 1, 6, 'request to pull out', 'request of pullout of pc set ', 4, 1, '2026-06-23 01:50:01', '2026-06-23 00:14:43', '2026-06-23 01:37:13', '2026-06-23 01:50:01', 1, 1, 'Done', NULL),
(609, 'TKT-0000346', '011848512', '07-19745-22', 10, 3, 4, 'Cannot access - FIELD SERVICE REPORT - METER READING (SUBLIST)', 'Hi May we request to help to access FIELD SERVICE REPORT - METER READING (SUBLIST) ', 4, 1, '2026-06-24 06:22:14', '2026-06-23 01:24:00', '2026-06-23 02:37:30', '2026-06-24 06:22:14', 1, 1, 'Added roles to the CRM List to display the Machine Serial Number column in FSR saved search', NULL),
(610, 'TKT-0000347', '01-20313-26', '01-20152-25', 4, 1, 7, 'ABSS ', 'cannot access to ABSS  PORTAL', 4, 1, '2026-06-23 03:17:41', '2026-06-23 02:39:55', '2026-06-23 03:08:08', '2026-06-23 03:17:41', 1, 1, 'ABSS Reinstalled', NULL),
(611, 'TKT-0000348', '01-19542-21', '01-20152-25', 16, 1, 4, 'RAF#SAL-19674 for Manila Doctors Hospital ', 'Requesting for your assistance on the adjustment of Customer Code and Company Name in SI#000020930 and DR#000271787.', 4, 1, '2026-06-23 03:38:43', '2026-06-23 02:51:57', '2026-06-23 03:19:25', '2026-06-23 03:38:43', 1, 1, 'Done changing Costumer code for SI#000020930, but DR#0000271787 cannot be changed and manually edit the PDF file.', NULL),
(612, 'TKT-0000349', '01-20114-25', '02-20233-25', 4, 1, 4, 'VC - TITAN GANDARA SCALE CO', 'Hello Sir,\n\nKindly create VC for: TITAN GANDARA SCALE CO\nAddress: Bulak, Dauin, Negros Occidental\n\nThank you!', 4, 1, '2026-06-23 05:31:57', '2026-06-23 05:23:45', '2026-06-23 05:24:33', '2026-06-23 05:31:57', 1, 1, 'VC Created:\nVC002669 TITAN GANDARA SCALE CO', NULL),
(613, 'TKT-0000350', '01-20114-25', '02-20233-25', 4, 1, 4, 'VC - HACIENDA BIGAA FARM', 'Hello Sir,\n\nKindly create vc for: HACIENDA BIGAA FARM\n\nThank you!', 4, 1, '2026-06-23 05:34:35', '2026-06-23 05:25:44', '2026-06-23 05:34:25', '2026-06-23 05:34:35', 1, 1, 'VC Created:\nVC002670 HACIENDA BIGAA FARM', NULL),
(614, 'TKT-0000351', '01-20020-24', '02-20233-25', 4, 1, 4, 'NETSUITE', 'Netsuite report for trust receipts payable account, I want to view all the remarks or particulars or memo in AP Voucher.', 4, 1, '2026-06-23 07:59:31', '2026-06-23 06:20:40', '2026-06-23 07:45:59', '2026-06-23 07:59:31', 1, 1, 'Custom Report for Trust Receipt Payable to add Memo and Particulars \n\noks na\n-Angge', NULL),
(615, 'TKT-0000352', '0120004019', '01-20152-25', 8, 2, 6, 'Ms. Eileen Sumilang want to reset her email she cannot remember the password', 'outlook email', 4, 1, '2026-06-24 00:38:25', '2026-06-24 00:34:47', '2026-06-24 00:38:07', '2026-06-24 00:38:25', 1, 1, 'email pass has been reset to Ubix@12345!\n', NULL),
(616, 'TKT-0000353', 'CHARLOTTE', '01-20152-25', 16, 1, 8, 'Request for Reset Password in New Docuvu', '\nHi Marcus, \n\nMay I please request to reset my docuvu access password in new version.\n\nThank you.', 4, 1, '2026-06-24 03:44:54', '2026-06-24 01:44:42', '2026-06-24 03:41:57', '2026-06-24 03:44:54', 1, 1, 'Password has been reset', NULL),
(617, 'TKT-0000354', 'CHARLOTTE', '01-20152-25', 16, 1, 6, 'Desktop Printer Connection', '\nGood day, \n\nMay I please request to connect my computer in 2 Copier machines. Thank you', 4, 1, '2026-06-24 02:49:40', '2026-06-24 01:53:46', '2026-06-24 02:47:29', '2026-06-24 02:49:40', 1, 1, 'Printer Installed onto desktop', NULL),
(618, 'TKT-0000355', '01-20114-25', '02-20233-25', 4, 1, 4, 'VC - D&E PRINTING SERVICES', 'Hello Sir,\n\nKindly create vendor code for D&E PRINTING SERVICES\nTIN: 163-863-667\n\nThank you!', 4, 1, '2026-06-24 02:19:55', '2026-06-24 02:10:30', '2026-06-24 02:17:35', '2026-06-24 02:19:55', 1, 1, 'VC Created:\nVC002673 D&E PRINTING SERVICES', NULL),
(619, 'TKT-0000356', '012023525', '01-20152-25', 4, 1, 1, 'SCREEN DISPLAY ISSUE', 'LAPTOP STOP WORKING ', 4, 1, '2026-06-25 09:41:26', '2026-06-25 09:23:57', '2026-06-25 09:41:15', '2026-06-25 09:41:26', 1, 1, 'Restarted Device', NULL),
(620, 'TKT-0000357', '3010', '02-20233-25', 14, 3, 5, 'Request to Generate list of roles per Department', 'I would like to request list of roles on NetSuite per department\n- Sales Admin\n- Billing\n- Finance \n-Treasury \n-Credit and Collection', 4, 1, '2026-06-29 00:58:25', '2026-06-25 09:54:26', '2026-06-29 00:45:09', '2026-06-29 00:58:25', 1, 1, 'Here are the roles for the requested per department \n\n1. Sales Admin\nUBIX : SALES ADMIN\nUBIX : SALES\nUBIX: SO and TO Edit priviledge\n \n2. Billing\nUBIX : BILLING SUPERVISOR/MANAGER\nUBIX : ACCOUNTING/BILLING\nUBIX : ACCOUNTS RECEIVABLE\n \n3. Finance \nManagement Overlook:\nUBIX : ACCOUNTING MANAGER\nUBIX : FINANCE\nUBIX : CFO (Executive Center oversight)\n \nAccounts Payable (AP) Team:\nUBIX : AP SUPERVISOR\nUBIX : AP PROCESSOR ADMIN\nUBIX : AP PROCESSOR\nUBIX : AP PROCESSOR - TB Test (Testing/Temporary role)\n \nAudit & Review:\nUBIX : AUDIT\nUBIX : AUDIT-Roles\n \nFixed Assets & Taxes:\nUBIX : ACCOUNTING INVENTORY\nUBIX : FIXED ASSET MANAGEMENT\nUBIX : FIXED ASSET MANAGEMENT - NS Standard\nUBIX : Withholding Tax Accountant\n \nUtility / Specialized Finance:\nUBIX : Journal Approval (Dedicated role or permission-subset for journal vouchers)\nUBIX : BRANCHES\n \n \n4.Treasury \nOperational / Staff:\nUBIX : TREASURY\n \nSpecialized Transaction Roles:\nUBIX : TREASURY OR/CR (Specific to issuing Official Receipts / Collection Receipts)\n \n5.Credit and Collection\nManagement / Supervisor:\nUBIX : C&C HEAD\n \nOperational / Staff:\nUBIX : ACCOUNTING/C&C\n \nRead-Only & Specialized Receipting:\nUBIX : ACCOUNTING/C&C - Read Only\nUBIX : C&C OR/CR\n\nwill also send the list thru teams ', NULL),
(621, 'TKT-0000358', '01-20114-25', '02-20233-25', 4, 1, 4, 'VC - SHAIRA MAE DAYO', 'Hello Sir,\n\nKindly create vendor code for: SHAIRA MAE DAYO\nTIN: 775-012-227-000\n\nThank you!', 4, 1, '2026-06-26 00:30:56', '2026-06-26 00:27:13', '2026-06-26 00:30:35', '2026-06-26 00:30:56', 1, 1, 'VC Createad:\nVC002674 SHAIRA MAE DAYO ', NULL),
(622, 'TKT-0000359', '01-20114-25', '02-20233-25', 4, 1, 4, 'VC - NATHANIEL TALAG', 'Hello Sir,\n\nKindly create vendor code for: NATHANIEL TALAG\nTIN: 692-294-200-00000\n\nThank you!', 4, 1, '2026-06-26 02:43:59', '2026-06-26 02:40:27', '2026-06-26 02:40:51', '2026-06-26 02:43:59', 1, 1, 'VC created:\nVC002675 Nathaniel Talag ', NULL),
(623, 'TKT-0000360', '01-32623-26', '01-20152-25', 4, 1, 2, 'Group email-Treasury@ubi.com.ph', 'Access on the email of treasury@ubix.com.ph', 4, 1, '2026-06-29 01:57:27', '2026-06-29 00:55:12', '2026-06-29 01:45:00', '2026-06-29 01:57:27', 1, 1, 'Added to group email', NULL),
(624, 'TKT-0000361', '01-18237-10', '01-20152-25', 8, 2, 5, 'Cannot access email', 'unable to forgot password and also from branch leonides.barata@ubix.com.ph', 4, 1, '2026-06-29 03:17:59', '2026-06-29 02:27:06', '2026-06-29 03:17:42', '2026-06-29 03:17:59', 1, 1, 'Done resetting email', NULL),
(625, 'TKT-0000362', '011912717', '01-20152-25', 18, 1, 2, 'photoshop crushing down ', 'lagi nag ka crash yung photoshop ko tuweing gagamitin ko\n', 4, 1, '2026-06-29 07:06:57', '2026-06-29 02:55:11', '2026-06-29 07:06:29', '2026-06-29 07:06:57', 1, 1, 'reinstalled PS 2026 and installed PS 2025 as a backup', NULL),
(626, 'TKT-0000363', '01-18915-15', '07-19745-22', 8, 2, 3, 'CONNECTION FOR BIOMETRIC (OLD & NEW)', 'To have access to the biometric system for attendance purposes. ', 4, 1, '2026-06-30 03:26:09', '2026-06-30 00:32:54', '2026-06-30 00:51:22', '2026-06-30 03:26:09', 1, 1, 'Done installing FS device for old and new biomentrics ', NULL),
(627, 'TKT-0000364', '01-18915-15', '01-20152-25', 8, 2, 6, 'BACK-UP FILES', 'To request backup files from the old computer to the new computer.\n', 4, 2, '2026-07-03 06:44:34', '2026-06-30 00:58:52', '2026-06-30 01:07:37', '2026-07-03 06:44:34', 1, 1, 'Files has been backed up to Onedrive with the file name \"PC Files\"', NULL),
(628, 'TKT-0000365', '012024926', '01-20152-25', 3, 1, 6, 'Request Assistance in connecting Ms. Arianne’s laptop', 'Requesting assistance to set up and connect Ms. Arianne’s laptop to another available printer.', 4, 1, '2026-06-30 01:58:31', '2026-06-30 01:28:02', '2026-06-30 01:47:16', '2026-06-30 01:58:31', 1, 1, 'done installing printer unto laptop', NULL),
(629, 'TKT-0000366', '02-19935-24', '01-20152-25', 4, 1, 6, 'REQUEST ACCESS ON ABSS', 'no access on share drive of abss', 4, 1, '2026-06-30 03:25:08', '2026-06-30 02:03:57', '2026-06-30 02:06:47', '2026-06-30 03:25:08', 1, 1, 'Restored connection', NULL),
(630, 'TKT-0000367', '01-32615-26', '01-20152-25', 4, 1, 2, 'Access in Sales module on ABSS', 'Requesting to have an access in viewing the sales transaction on ABSS for all affiliates.', 4, 1, '2026-06-30 06:09:35', '2026-06-30 02:51:56', '2026-06-30 03:52:38', '2026-06-30 06:09:35', 1, 1, 'Added access to sales register, kindly check on your side', NULL),
(631, 'TKT-0000368', '01-11561-02', '01-20152-25', 8, 2, 8, 'Docuvu log in error', 'I can\'t log in at docuvu', 4, 1, '2026-06-30 06:04:08', '2026-06-30 03:53:16', '2026-06-30 03:53:38', '2026-06-30 06:04:08', 1, 1, 'Account has been forced logout', NULL),
(632, 'TKT-0000369', '01-11561-02', '01-20152-25', 8, 2, 8, 'undelete date at docuvu protal', 'kindly delete the unprocess data at my docuvu, this will happen when wrong uploading process at docuvu. ', 4, 1, '2026-06-30 06:15:20', '2026-06-30 04:01:54', '2026-06-30 06:09:51', '2026-06-30 06:15:20', 1, 1, 'CSV files has been removed, kindly verify on your side', NULL),
(633, 'TKT-0000370', '01-19486-19', '01-20152-25', 3, 1, 2, 'COMPUTER HANG OR LAG', 'Cant open the excel file', 4, 1, '2026-06-30 06:34:05', '2026-06-30 05:26:58', '2026-06-30 06:15:52', '2026-06-30 06:34:05', 1, 1, 'Upon checking PC uptime was 14 days, restated PC to reset uptime back to 0\n\n\n\nNote:\nRestart and Shutdown has different effects to reset the uptime', NULL),
(638, 'TKT-0000371', '02-19935-24', '01-20152-25', 4, 1, 6, 'Request of  1 Laptop & 3 access of Abss for managerial access ', '1 Laptop with abss and 3 access  for outsource Alas Oplas the affiliates accounting outsource', 4, 2, '2026-07-01 01:59:23', '2026-06-30 05:33:14', '2026-06-30 07:53:43', '2026-07-01 01:59:23', 1, 1, 'Done', NULL),
(639, 'TKT-0000372', '02-19935-24', '01-20152-25', 4, 1, 6, 'REQUEST OF ABSS APPLICATION FOR MAM PRINCESS ACCTG SUPERVISOR', 'Installation of Abss on laptop', 4, 1, '2026-06-30 07:53:21', '2026-06-30 06:57:20', '2026-06-30 07:52:02', '2026-06-30 07:53:21', 1, 1, 'Reconnected ABSS Shared Folder', NULL),
(640, 'TKT-0000373', '01-20295-26', '01-20152-25', 2, 1, 3, 'Cannot connect to printer', 'Need help daw po i-connect sa printer di makapag print dito po kay sir sa training room thank you ', 4, 1, '2026-07-01 00:51:17', '2026-06-30 23:49:26', '2026-07-01 00:37:55', '2026-07-01 00:51:17', 1, 1, 'Device was not connected to the right network', NULL),
(641, 'TKT-0000374', '01-20309-26', '01-20152-25', 4, 1, 7, 'Request to Access Books from ABSS FTY 2024', 'Good day. May we request to access the books from ABSS for the year 2024. This will be used for generating reports needed in compliance with BIR LOA.\n\nThank you.', 4, 1, '2026-07-01 01:35:45', '2026-07-01 00:31:11', '2026-07-01 01:27:27', '2026-07-01 01:35:45', 1, 1, 'Resolved', NULL),
(642, 'TKT-0000375', '11737', '07-19745-22', 9, 3, 6, 'BIOMETRICS logs', 'copy of biometrics period June 16-30 ,2026', 4, 1, '2026-07-01 00:56:33', '2026-07-01 00:35:13', '2026-07-01 00:35:39', '2026-07-01 00:56:33', 1, 1, 'provide the requested bio logs', NULL),
(648, 'TKT-0000376', '02-11808-14', '01-20152-25', 6, 1, 2, 'Install Winstock for Accounting Supervisor  Princess Rentutar', 'Please proceed with the installation of the SFI server on the designated laptop, as directed by Accounting Supervisor Princess Rentutar. Thank you for your attention to this matter.', 4, 2, '2026-07-03 06:44:05', '2026-07-01 00:47:07', '2026-07-03 06:26:36', '2026-07-03 06:44:05', 1, 1, 'Winstockss has been installed', NULL),
(649, 'TKT-0000377', '010001111', '01-20152-25', 7, 2, 3, 'CAN\'T CONNECT TO WIFI - MS DORIES LAPTOP', 'Hi, Ms. Dories\' laptop cannot connect to the network. We tried the WiFi on and off, but there was still no internet. Can you please fix it ASAP? Thanks.\n\n', 4, 4, '2026-07-01 01:26:55', '2026-07-01 01:06:18', '2026-07-01 01:08:40', '2026-07-01 01:26:55', 1, 1, 'Issue resolved', NULL),
(650, 'TKT-0000378', '011993424', NULL, 11, 3, 6, 'Temporary Assignment of 3 Laptops/PCs for 2026 Mid-Year Inventory Count', 'We would like to request the temporary use of three (3) laptops/PCs for the 2026 Mid-Year Inventory Count. These will be used for real-time inventory encoding and reconciliation during the physical inventory count.\n\nThe laptops/PCs will only be needed for the duration of the inventory count and will be returned after the activity.\n\nSchedule: July 22–24, 2026\n\nThank you.', 3, 1, NULL, '2026-07-01 02:12:29', NULL, '2026-07-01 07:09:59', 0, NULL, NULL, NULL),
(651, 'TKT-0000379', '011986023', '01-20152-25', 3, 1, 8, 'Request access in Docuvu', 'Request access in Docuvu', 3, 1, NULL, '2026-07-01 03:22:24', '2026-07-01 05:57:53', '2026-07-01 06:00:02', 1, NULL, NULL, NULL),
(652, 'TKT-0000380', '01-20309-26', '01-20152-25', 4, 1, 7, 'Request for VPN Access ABSS', 'Good day.  This is to request for VPN access to ABSS, for our outsourcing partner.', 4, 2, '2026-07-01 05:16:43', '2026-07-01 05:09:36', '2026-07-01 05:13:56', '2026-07-01 05:16:43', 1, 1, 'VPN accounts has been created see below for their login credentials:\n\n\n\nUsername: Guest Acc 1\n                  Guest Acc 2\n                  Guest Acc 3\n\nPassword: 123456', NULL),
(653, 'TKT-0000381', '01-32603-25', '01-20152-25', 5, 1, 1, 'Cable Availability', 'Do we have a mini USB to USB-A cable?', 4, 1, '2026-07-01 06:47:21', '2026-07-01 06:43:08', '2026-07-01 06:46:43', '2026-07-01 06:47:21', 1, 0, 'Sorry but we do not have a Macro usb cable', NULL),
(654, 'TKT-0000382', '01-18237-10', '01-20152-25', 8, 2, 8, 'Cannot access docuvu', 'forgot password but the verification not sent on my email', 4, 1, '2026-07-01 07:09:44', '2026-07-01 06:51:03', '2026-07-01 07:07:43', '2026-07-01 07:09:44', 1, 1, 'Password has been reset to default password : Ubix@12345!', NULL),
(655, 'TKT-0000383', '01-32617-26', '01-20152-25', 4, 1, 6, 'Cannot open the file', 'MS blocked the file from opening. \nPlease help. Thanks!', 4, 1, '2026-07-01 09:16:19', '2026-07-01 08:43:19', '2026-07-01 09:09:58', '2026-07-01 09:16:19', 1, 1, 'The Macros of the file is being blocked by Microsoft Excel, I have unblocked the files from Microsoft Excel', NULL),
(656, 'TKT-0000384', '01-19486-19', '01-20152-25', 3, 1, 2, 'ZOOM LINK FOR MASS IN HEAD OFFICE', 'Requesting a zoom link for friday mass tomorrow. July 3,2026 at 1:00 PM\n', 4, 1, '2026-07-02 00:22:33', '2026-07-02 00:14:49', '2026-07-02 00:21:29', '2026-07-02 00:22:33', 1, 1, 'UBIX Corporation is inviting you to a scheduled Zoom meeting.\n\nTopic: First Friday Mass\nTime: Jul 3, 2026 01:00 PM Singapore\nJoin Zoom Meeting\nhttps://us06web.zoom.us/j/85751996265?pwd=CDA5HsfWIUcHr4K7hnN1CCLybVb43K.1\n\nMeeting chat link\nhttps://us06web.zoom.us/launch/jc/85751996265\n\nMeeting ID: 857 5199 6265\nPasscode: 983133\n\n---\n\nOne tap mobile\n+15642172000,,85751996265#,,,,*983133# US\n+16469313860,,85751996265#,,,,*983133# US\n\n\n---\n\nJoin by SIP\n• 85751996265@zoomcrc.com\n\nJoin instructions\nhttps://us06web.zoom.us/meetings/85751996265/invitations?signature=x0KO24wTQStJ0mgMBHBfvAiwfxLXYvHZwG_9ZqxWyQg\n\n', NULL),
(657, 'TKT-0000385', '01-18915-15', '01-20152-25', 8, 2, 5, 'ACCOUNT IS AT TEMPORARY DRIVE ', 'My access is temporary user....therefore all saved files & changes will not not be available on next day or to access the files. \n', 4, 2, '2026-07-02 02:20:56', '2026-07-02 00:26:55', '2026-07-02 00:30:15', '2026-07-02 02:20:56', 1, 1, 'Created a new Local user acc', NULL),
(658, 'TKT-0000386', '010001111', '01-20152-25', 7, 2, 3, 'CAN\'T CONNECT TO WIFI', 'Hi, Ms. Dories\' laptop cannot connect again to the network. Can you please fix it ASAP? Thanks.', 4, 1, '2026-07-03 06:26:20', '2026-07-02 00:46:26', '2026-07-02 01:03:50', '2026-07-03 06:26:20', 1, 1, 'resolved', NULL),
(660, 'TKT-0000387', '01-19665-21', '01-20152-25', 4, 1, 6, 'Access to Scan features on Printer at 5th floor', 'I need to have the scan features on the printer at the 5th floor ', 4, 1, '2026-07-02 01:31:10', '2026-07-02 01:14:46', '2026-07-02 01:22:26', '2026-07-02 01:31:10', 1, 1, 'User has been registered to scanner, kindly verify', NULL),
(661, 'TKT-0000388', '02-19935-24', '01-20152-25', 4, 1, 7, 'ACCESS DENIED ON ABSS', 're access on the account NVS001', 4, 1, '2026-07-02 01:28:23', '2026-07-02 01:20:02', '2026-07-02 01:20:29', '2026-07-02 01:28:23', 1, 1, 'Access restored, kindly verify on your end', NULL),
(662, 'TKT-0000389', '02-19935-24', '01-20152-25', 4, 1, 7, 'REQUEST TO UPDATE FORMS ABSS FOR APV SET UP', 'Please include on the apv forms Ma\'am Princess Rentutar for noted by & Approved by Sir Ferdinand De Leon', 4, 2, '2026-07-07 02:12:50', '2026-07-02 01:30:35', '2026-07-07 01:31:32', '2026-07-07 02:12:50', 1, 1, 'APV forms has been updated', NULL),
(663, 'TKT-0000390', '01-32623-26', '02-20233-25', 4, 1, 2, 'NETSUITE-JV REPORT', 'Customization of JV Report where you can filter it by USER (CREATED BY) and Status of JV (e.g. Pending for approval)', 4, 1, '2026-07-02 09:03:57', '2026-07-02 06:02:28', '2026-07-02 08:57:45', '2026-07-02 09:03:57', 1, 1, 'Please see the link for the JV Saved Search\n\nor search in the Netsuite search bar: JV Status Report\n\nlink: https://4815401.app.netsuite.com/app/common/search/searchresults.nl?scrollid=2357&searchid=2357&refresh=&whence=', NULL),
(664, 'TKT-0000391', '01-20114-25', '02-20233-25', 4, 1, 4, 'VC - HAZEL JANE SERDAN', 'Hello Sir,\n\nKindly create vc for: HAZEL JANE SERDAN\nTIN: 619-756-203\n\nThank you!', 4, 1, '2026-07-02 08:39:38', '2026-07-02 06:57:32', '2026-07-02 08:39:28', '2026-07-02 08:39:38', 1, 1, 'VC Created:\nVC002677 HAZEL JANE SERDAN ', NULL),
(665, 'TKT-0000392', '01-20114-25', '01-20152-25', 4, 1, 4, 'EC - HAZEL JANE SERDAN', 'Hello Sir,\n\nKindly create ec for:\nHAZEL JANE SERDAN\nEmployee ID: 01-20329-06\n\nThank you!', 4, 1, '2026-07-02 08:41:47', '2026-07-02 07:00:47', '2026-07-02 08:39:27', '2026-07-02 08:41:47', 1, 1, 'Done creating EC for Hazel Jane Serdan', NULL),
(666, 'TKT-0000393', '01-18915-15', '01-20152-25', 8, 2, 4, 'NETSUITE - ERROR (URGENT)', 'Item processed for delivery is unable to search the reference TO#. \nThe reference TO is included in the list of all references processed yesterday. \n\n\"To request to check and for T&W to process the delivery, Transfer Order #TO#000277161\n', 4, 3, '2026-07-03 01:05:33', '2026-07-03 00:25:46', '2026-07-03 00:27:20', '2026-07-03 01:05:33', 1, 1, 'Kindly verify if this is the correct TO#\n\nhttps://4815401.app.netsuite.com/app/accounting/transactions/trnfrord.nl?id=4189200&whence=&cmid=1783040317030_49140', NULL),
(669, 'TKT-0000394', '01-20093-25', '02-20233-25', 10, 3, 6, 'Reset outlook password', 'Kindly reset the outlook password for cris.calimbo@ubix.com.ph', 4, 1, '2026-07-03 00:33:15', '2026-07-03 00:27:28', '2026-07-03 00:32:08', '2026-07-03 00:33:15', 1, 1, 'Password has been reset please check my message on teams', NULL),
(670, 'TKT-0000395', '01-20271-26', '02-20233-25', 4, 1, 4, 'revolving fund subsidiary search', 'please help to pull a subsidiary report specific to revolving under custodian subsidiary', 4, 2, '2026-07-03 02:25:37', '2026-07-03 02:19:38', '2026-07-03 02:21:05', '2026-07-03 02:25:37', 1, 1, 'created a saved search on Netsuite Cash On Hold Search', NULL),
(671, 'TKT-0000396', '01-20323-26', '01-20152-25', 3, 1, 2, 'Teams need an update', '\"You are using an old version of Teams. Update Teams for a secure and reliable experience.\" Is it okay po ba na idownload yung teams? Kasi sa baba may naka lagay na download. Thank you\n', 4, 1, '2026-07-03 03:23:13', '2026-07-03 02:43:23', '2026-07-03 03:06:49', '2026-07-03 03:23:13', 1, 1, 'Updated Teams', NULL),
(672, 'TKT-0000397', '01-20322-26', '01-20152-25', 4, 1, 5, 'Request for access to treasury email', 'Access to treasury email', 4, 1, '2026-07-03 07:53:41', '2026-07-03 07:52:38', '2026-07-03 07:53:09', '2026-07-03 07:53:41', 1, 1, 'user has been added to treasury group email', NULL),
(673, 'TKT-0000398', '02-19935-24', '01-20152-25', 4, 1, 7, 'Re activation of access on Abss', 'Re activation access', 4, 1, '2026-07-06 00:40:32', '2026-07-06 00:30:50', '2026-07-06 00:39:09', '2026-07-06 00:40:32', 1, 1, 're activated acc', NULL),
(675, 'TKT-0000400', '01-11413-02', '01-20152-25', 16, 1, 2, 'email address ', 'Hi Marcus,\n\nRequesting to change the email address assigned to Ana Mae Cantado to the newly hired Sales admin Esperanza Lucena.', 4, 1, '2026-07-06 08:08:32', '2026-07-06 07:52:48', '2026-07-06 08:07:25', '2026-07-06 08:08:32', 1, 1, 'Email has been provided to user', NULL),
(676, 'TKT-0000401', '01-19571-21', '01-20152-25', 3, 1, 6, 'cannot access one drive', 'Access illustration\nYou can\'t access this item\nYou don\'t have permission to access this item.\n\nView technical details', 4, 1, '2026-07-07 00:36:40', '2026-07-07 00:28:13', '2026-07-07 00:32:00', '2026-07-07 00:36:40', 1, 1, 'Issue resolved', NULL),
(677, 'TKT-0000402', '01-20020-24', '01-20152-25', 4, 1, 2, 'COLUMN A MISSING', 'COLUMN A IN THIS SHEET IS MISSING, WHAT ACTION WE NEED TO THIS PROBLEM??? \n', 4, 1, '2026-07-07 02:28:19', '2026-07-07 02:10:36', '2026-07-07 02:13:14', '2026-07-07 02:28:19', 1, 1, 'worksheet has frozen panes on, clicked unfrozen panes and unhide Column A', NULL),
(678, 'TKT-0000403', '01-32623-26', '01-20152-25', 4, 1, 2, 'Scanned files/docs', 'Scanned files destination to my desktop', 4, 1, '2026-07-07 02:41:14', '2026-07-07 02:34:44', '2026-07-07 02:40:35', '2026-07-07 02:41:14', 1, 1, 'Routing of scanned files was wrong, corrected the routing of the files.\n\nScanning has been restored', NULL),
(679, 'TKT-0000404', '01-20114-25', '02-20233-25', 4, 1, 4, 'EC AND VC - PAUL CALDERON', 'Hello Sir,\n\nKindly create vendor code and employee code for:\nName: PAUL CALDERON\nEmployee ID: 01-20230-25\nTIN: 693-200-457\n\nThank you!', 4, 1, '2026-07-07 05:30:03', '2026-07-07 05:27:04', '2026-07-07 05:27:25', '2026-07-07 05:30:03', 1, 1, 'VC and EC Created:\nVC002678 PAUL CALDERON \nEC001163 Paul Calderon', NULL),
(680, 'TKT-0000405', '01-20114-25', '01-20152-25', 4, 1, 4, 'EC - JAMES AMELO', 'Hello Sir,\n\nKindly create employee code for: \nName: JAMES AMELO\nEmployee ID: 01-20327-26\n\nThank you!\n', 4, 1, '2026-07-07 05:30:33', '2026-07-07 05:29:39', '2026-07-07 05:29:50', '2026-07-07 05:30:33', 1, 1, 'EC has been created refer to EC no.\n\nEC001164 James Amelo', NULL),
(681, 'TKT-0000406', '01-30454-09', '01-20152-25', 8, 2, 8, 'cannot log-in to docuvu', 'Docuvu access says that my account is still open in another pc or location', 4, 1, '2026-07-07 06:25:22', '2026-07-07 06:02:45', '2026-07-07 06:25:06', '2026-07-07 06:25:22', 1, 1, 'Docuvu account has been force logged out', NULL),
(682, 'TKT-0000407', '01-19818-23', '01-20152-25', 17, 2, 8, 'Unable to log in to DOCUVU', 'Unable to log in ', 4, 1, '2026-07-07 07:22:38', '2026-07-07 07:05:54', '2026-07-07 07:20:39', '2026-07-07 07:22:38', 1, 1, 'Docuvu account has been force logged out', NULL),
(683, 'TKT-0000408', '01-11561-02', '01-20152-25', 8, 2, 8, 'Docuvu log in error', 'I am unable to log in to my NetSuite account.', 4, 1, '2026-07-07 08:10:01', '2026-07-07 07:58:02', '2026-07-07 08:08:41', '2026-07-07 08:10:01', 1, 1, 'Docuvu account has been force logged out, please try to re login', NULL),
(685, 'TKT-0000409', '01-20020-24', '01-20152-25', 4, 1, 2, 'Restrcition of Columns and Rows ', 'Pa tulong mag restrict ng mga specific na cell/columns/rows sa shared excel sheet namen', 4, 1, '2026-07-07 08:47:59', '2026-07-07 08:29:48', '2026-07-07 08:46:59', '2026-07-07 08:47:59', 1, 1, 'Locked specified cells in the shared excel file', NULL),
(686, 'TKT-0000410', '01-20250-26', '01-20152-25', 3, 1, 6, 'Request to download Teams ', 'I would like to request to download Teams ', 4, 1, '2026-07-08 01:25:17', '2026-07-08 01:17:03', '2026-07-08 01:25:05', '2026-07-08 01:25:17', 1, 1, 'issue resolved', NULL),
(687, 'TKT-0000411', '02-19935-24', '01-20152-25', 4, 1, 7, 'Request of access of account abss', 'my access on the abss denied bravo best foods\n', 4, 1, '2026-07-08 01:47:05', '2026-07-08 01:18:35', '2026-07-08 01:46:55', '2026-07-08 01:47:05', 1, 1, 'Issue resloved', NULL),
(688, 'TKT-0000412', '01-20229-25', '01-20152-25', 4, 1, 6, 'Printer is not working', 'The printer suddenly turned off.', 4, 1, '2026-07-08 03:44:43', '2026-07-08 03:37:11', '2026-07-08 03:44:29', '2026-07-08 03:44:43', 1, 1, 'power cable was loose', NULL),
(689, 'TKT-0000413', '01-32618-26', '02-20233-25', 4, 1, 4, 'NetSuite account name', 'Please edit the ff names in NetSuite\nFrom: Ike Tolentino \nTo: Ike Tom Tolentino\n\nFrom: Ma. Monnete De Vera\nTo: Ma. Monette De Vera', 4, 1, '2026-07-08 05:11:56', '2026-07-08 03:43:30', '2026-07-08 05:05:36', '2026-07-08 05:11:56', 1, 1, 'The name for EC (Employee Code) has been updated from Ike Tolentino to Ike Tom Toletino.\nNo changes were made for Monette De Vera, as the name is already recorded correctly in the system as Monette De Vera.', NULL),
(690, 'TKT-0000414', '02-19935-24', '01-20152-25', 4, 1, 7, 'ABSS Forms', 'pa lagyan po ng updated forms ng abss ang mga outsource po naten', 4, 1, '2026-07-08 06:43:13', '2026-07-08 06:01:19', '2026-07-08 06:02:08', '2026-07-08 06:43:13', 1, 1, 'Copied updated ABSS forms', NULL),
(691, 'TKT-0000415', '01-30426-23', '01-20152-25', 6, 1, 1, 'Printer Issue', 'Not printing', 4, 2, '2026-07-08 06:44:47', '2026-07-08 06:36:47', '2026-07-08 06:43:17', '2026-07-08 06:44:47', 1, 1, 'Zipped file name was too long (detecting error), extracted zipped file and shortened folder name', NULL),
(692, 'TKT-0000416', '01-20114-25', '02-20233-25', 4, 1, 5, 'REQUEST FOR VENDOR CREATION', 'Hello Sir,\n\nKindly create vendor codes for the ff:\nName:  JEREMI AGCAOILI\nTIN: 760-280-128-00000\n\nName: JANEL BRAVO\nTIN: 616-046-481\n\nThank you', 4, 1, '2026-07-08 08:15:53', '2026-07-08 08:11:32', '2026-07-08 08:13:52', '2026-07-08 08:15:53', 1, 1, 'Vendor Code Created:\nVC002679 JEREMI AGCAOILI \nVC002680 JANEL BRAVO ', NULL),
(693, 'TKT-0000417', '01-32603-25', '01-20152-25', 5, 1, 5, 'Cannot Access E-Commerce Email (ecommerce@ubix.com.ph)', 'The password that was turned over is incorrect. May I kindly request the reset of credentials?', 4, 1, '2026-07-08 09:12:01', '2026-07-08 09:07:07', '2026-07-08 09:08:26', '2026-07-08 09:12:01', 1, 1, 'Password has been reset to : Ecom.dept@12345!', NULL),
(694, 'TKT-0000418', '01-20114-25', '02-20233-25', 4, 1, 5, 'VC - DONALYN MENDOZA', 'Hello Sir,\n\nKindly create vendor code for:\nName: DONALYN MENDOZA\nTIN: 328052583000\n\nThank you', 4, 1, '2026-07-09 00:27:20', '2026-07-08 09:40:35', '2026-07-09 00:21:59', '2026-07-09 00:27:20', 1, 1, 'Vendor Code Created:\nVC002681 DONALYN MENDOZA ', NULL),
(695, 'TKT-0000419', '010001111', '01-20152-25', 7, 2, 3, 'INTERNET PROBLEM', 'Hello, Ms. Dories\' laptop is unable to re-connect to the internet.  Can you please fix it ASAP? Thanks.', 4, 2, '2026-07-09 01:41:58', '2026-07-09 00:58:57', '2026-07-09 01:21:23', '2026-07-09 01:41:58', 1, 1, 'IP was set to static and not DHCP', NULL),
(696, 'TKT-0000420', '013047725', '01-20152-25', 4, 1, 5, 'Need to change password for PSE Tradex (Need Password for Admin)', 'Need to save new password for PSE tradex. Need MIS Password to do so.', 4, 1, '2026-07-09 01:45:47', '2026-07-09 01:38:03', '2026-07-09 01:45:19', '2026-07-09 01:45:47', 1, 1, 'IT entered admin password', NULL),
(697, 'TKT-0000421', '01-20114-25', '02-20233-25', 4, 1, 4, 'VC - AUSTRIA, TIMOTHY ED', 'Hello Sir,\n\nKindly create vendor code for:\nName: AUSTRIA, TIMOTHY ED\nTIN: 314-942-759\n \nThank you!', 4, 1, '2026-07-09 02:14:11', '2026-07-09 01:49:52', '2026-07-09 02:13:59', '2026-07-09 02:14:11', 1, 1, 'Vendor Code Created:\nVC002682 TIMOTHY ED AUSTRIA ', NULL),
(698, 'TKT-0000422', '012023525', '01-20152-25', 4, 1, 4, 'UPDATE VOUCHER SIGNATORY', 'Include Sir Joaquin Escalona as an approver signatory on the Check and Journal Voucher', 4, 1, '2026-07-09 06:20:03', '2026-07-09 05:32:02', '2026-07-09 05:40:06', '2026-07-09 06:20:03', 1, 1, 'CV and JV signatories has been updated', NULL),
(699, 'TKT-0000423', '01-18915-15', '02-20233-25', 8, 2, 4, 'RAF - ZAMBALES DIVERSIFIED - CHANGE FROM WITH VAT TO ZERO', 'Request to change the issued Service Invoice no. 80545 dated 5/5/2026 under the account \"ZAMBALES DIVERSIFIED METALS CORP. with vat to zero. \n', 4, 1, '2026-07-09 06:39:45', '2026-07-09 05:59:06', '2026-07-09 06:02:13', '2026-07-09 06:39:45', 1, 1, 'Tax has been changed from 12% Vat to Zero Rated', NULL),
(700, 'TKT-0000424', '01-18915-15', '02-20233-25', 8, 2, 4, 'REMOVAL OF LINK MACHINE SERIAL NO. ', 'To remove the link machine serial no on created TO# 277317. ', 2, 1, NULL, '2026-07-09 06:59:01', '2026-07-09 07:00:21', '2026-07-13 01:32:09', 1, NULL, NULL, NULL),
(703, 'TKT-0000425', '01-20333-26', '07-19745-22', 14, 3, 3, 'Request Internet connection at Dyno', 'Requesting internet connection at DYNO Control room. Thank you!', 3, 1, NULL, '2026-07-09 07:47:46', '2026-07-09 09:58:00', '2026-07-09 09:58:19', 1, NULL, NULL, NULL),
(704, 'TKT-0000426', '01-18486-12', '02-20233-25', 12, 3, 4, 'no save icon', 'upon fulfillment no save icon', 4, 1, '2026-07-10 01:35:45', '2026-07-10 00:45:13', '2026-07-10 00:59:47', '2026-07-10 01:35:45', 1, 1, 'Restarted the PC to refresh the Network Connection issue in Netsuite resulting to multiple errors', NULL),
(705, 'TKT-0000427', '01-19813-23', '01-20152-25', 17, 2, 5, 'Reset Email', 'please reset the email of ubixcebu@ubix.com.ph for the new admin\n\nname of new admin : Ms. Hazel Jane Serdan ', 4, 1, '2026-07-10 02:45:45', '2026-07-10 02:41:23', '2026-07-10 02:42:38', '2026-07-10 02:45:45', 1, 1, 'Updated the display name of the email and password has been reset to Ubix@12345!', NULL),
(706, 'TKT-0000428', '01-19676-21', '01-20152-25', 17, 2, 6, 'Unable to Scan', 'Good Day,\n\nRequesting assistance with scanning. IP on the printer is the same with my unit but scanning won\'t proceed. I don\'t know if this notification in my desktop had something to do but it says \"Root Folder does not exist or there is no right to access. Select Root Folder using FTP Utility Settings.\" Another notification is from one drive, \"Delete Shared Item? This will delete the item for everyone and send this item to the owner\'s recycle bin on OneDrive.com\"\n\nThank you,', 4, 1, '2026-07-13 01:50:43', '2026-07-10 02:53:11', '2026-07-13 01:46:14', '2026-07-13 01:50:43', 1, 1, 'Root folder for scanned files was missing; error in routing of scanned files', NULL),
(707, 'TKT-0000429', '012032526', '02-20233-25', 3, 1, 2, 'Cannot access scan on the printer', 'My computer is not connected to the machine so I cannot scan. ', 4, 1, '2026-07-10 09:17:26', '2026-07-10 08:32:17', '2026-07-10 08:49:36', '2026-07-10 09:17:26', 1, 1, 'Created an account and connected the ip address in the printer.', NULL),
(708, 'TKT-0000430', '01-20114-25', '02-20233-25', 4, 1, 4, 'VC - JEROME MANDANI', 'Hello Sir,\n\nKindly create vendor code:\nName: JEROME MANDANI\nTIN: 317026737\n\nThank you!', 4, 1, '2026-07-10 08:40:38', '2026-07-10 08:35:25', '2026-07-10 08:37:45', '2026-07-10 08:40:38', 1, 1, 'Vendor Code Created:\nVC002683 JEROME MANDANI ', NULL),
(709, 'TKT-0000431', '01-18915-15', '02-20233-25', 8, 2, 4, 'NETSUITE - RESET PASSWORD (REYNALYN MANANGO)', 'Please reset her password because she forgot the security question. ', 4, 1, '2026-07-13 00:18:57', '2026-07-13 00:06:02', '2026-07-13 00:18:10', '2026-07-13 00:18:57', 1, 1, 'Account has been retrieved by the user ', NULL),
(710, 'TKT-0000432', '01-20131-25', '07-19745-22', 12, 3, 3, 'Account Can\'t Sign In', 'Our warehouse custodian (Lito) can\'t sign in his account to the network. Thank you.', 4, 1, '2026-07-13 02:40:53', '2026-07-13 01:01:47', '2026-07-13 01:10:03', '2026-07-13 02:40:53', 1, 1, 'Create new user account due to the old account is corrupted \n', NULL),
(711, 'TKT-0000433', '01-32623-26', '01-20152-25', 4, 1, 1, 'Network system at Treasury (Printer)', 'Unable to connect to printer for scanning of documents', 4, 1, '2026-07-13 01:09:06', '2026-07-13 01:05:55', '2026-07-13 01:08:41', '2026-07-13 01:09:06', 1, 1, 'Issue resolved', NULL),
(715, 'TKT-0000434', '01-20336-26', '01-20152-25', 16, 1, 2, ' CREATE ACCOUNT TO NETSUITE and DOCUVU', 'Create account to role in Netsuite to add sales admin associate / docuvu access. \nName: Esperanza Lucena', 4, 1, '2026-07-13 01:30:50', '2026-07-13 01:07:51', '2026-07-13 01:14:11', '2026-07-13 01:30:50', 1, 1, 'Accounts have been created please login using these login credentials:\n\nDocuvu:\nesperanza\nUbix@12345!\n\nNetsuite:\nesperanza.lucena@ubix.com.ph\nUbix@12345!', NULL),
(716, 'TKT-0000435', '01-20114-25', '01-20152-25', 4, 1, 6, 'SHARED FILE ERROR', 'Hello Sir,\n\nCannot access AP shared file: 2023 Monitoring. Please fix. \n\nThank you.', 4, 1, '2026-07-13 02:25:50', '2026-07-13 02:23:24', '2026-07-13 02:25:16', '2026-07-13 02:25:50', 1, 1, 'Re open shared file directly in Onedrive not the saved old link', NULL),
(717, 'TKT-0000436', '011912717', '01-20152-25', 18, 1, 2, 'PHOTOSOP STILL CRUSHING DOWN', 'EVERTIME A OPEN MAY PHOTOSHOP IT WILL CRUSH DOWN AFTER A FEW MINUTES PLEASE REPAIR IT ASAP ', 4, 1, '2026-07-13 06:04:26', '2026-07-13 03:33:21', '2026-07-13 06:02:02', '2026-07-13 06:04:26', 1, 1, 'Use PS 2025 version instead 2026 version', NULL),
(718, 'TKT-0000437', '01-20271-26', '01-20152-25', 4, 1, 6, 'cannot print ', 'not printing while printing ', 4, 1, '2026-07-13 03:56:23', '2026-07-13 03:51:02', '2026-07-13 03:56:01', '2026-07-13 03:56:23', 1, 1, 'Issue resolved', NULL),
(719, 'TKT-0000438', '01-32623-26', '02-20233-25', 4, 1, 2, 'Netsuite-Short term loans (Notes Payables) Report', 'Customize report of Notes Payables same as the Trust Receipts report (with memo and remarks)', 4, 1, '2026-07-13 06:20:52', '2026-07-13 05:48:01', '2026-07-13 05:53:05', '2026-07-13 06:20:52', 1, 1, 'reports created with added memo and message column\n', NULL),
(720, 'TKT-0000439', '01-20323-26', '01-20152-25', 3, 1, 8, 'Cannot access Docuvu.', 'Naklimutan po ni Sir Rey ang password. Hindi ko po mabuksan. Thank you', 4, 1, '2026-07-13 07:47:58', '2026-07-13 06:57:21', '2026-07-13 07:45:54', '2026-07-13 07:47:58', 1, 1, 'password has been reset to : Ubix@12345!', NULL),
(721, 'TKT-0000440', '01-20114-25', '01-20152-25', 4, 1, 4, 'VC - JASLEE CABRERA', 'Hello Sir,\n\nKindly create vendor code for:\nName: JASLEE CABRERA\nTIN: 641-093-114\n \nThank you!\n ', 4, 1, '2026-07-13 07:56:11', '2026-07-13 07:41:16', '2026-07-13 07:48:09', '2026-07-13 07:56:11', 1, 1, 'VC has been created', NULL),
(722, 'TKT-0000441', '011965821', '01-20152-25', 8, 2, 8, 'REQUEST FOR DELETION OF CSV LIST IN DOCUVU', 'Kindly delete the unprocessed data from my Docuvu. This issue occurred during an incorrect upload process on Docuvu.', 4, 1, '2026-07-13 09:06:01', '2026-07-13 08:03:43', '2026-07-13 08:49:58', '2026-07-13 09:06:01', 1, 1, 'Deleted the the incorrect CSV files, kindly check on your end', NULL),
(724, 'TKT-0000442', '01-32623-26', '01-20152-25', 4, 1, 2, 'Netsuite Access', 'Transfer of Netsuite access from Shiela Dupitas to me', 4, 1, '2026-07-14 01:14:48', '2026-07-14 00:52:10', '2026-07-14 00:59:27', '2026-07-14 01:14:48', 1, 1, 'Access of Sheila Dupitas has been transferred to Maricris Abad. \n\nyou may now login through the provided email by Netsuite.', NULL),
(726, 'TKT-0000444', '01-20271-26', '02-20233-25', 4, 1, 4, 'netsuite account for Christine Joy Obrero and  John Lenn Pelongco', 'Same access with Cas please. Thanks', 4, 3, '2026-07-14 02:34:15', '2026-07-14 01:13:16', '2026-07-14 01:31:32', '2026-07-14 02:34:15', 1, 1, 'Accounts have been created for:\nChristine Joy Obrero \nJohn Lenn Pelongco\n\nThey can login through the email provided by Netsuite.\n\nplease use the temporary password: Ubix@123456!', NULL),
(727, 'TKT-0000445', '01-20296-26', '01-20152-25', 3, 1, 3, 'Wifi Connection', 'DISCONNECTED WIFI', 4, 1, '2026-07-14 03:51:05', '2026-07-14 03:27:18', '2026-07-14 03:43:23', '2026-07-14 03:51:05', 1, 1, 'IP address was set to static instead of DHCP', NULL),
(728, 'TKT-0000446', '01-20333-26', '07-19745-22', 14, 3, 3, 'Installation of cable internet connection & wirings', 'Installation of cable internet connection & wirings at MMD Dept office', 3, 1, NULL, '2026-07-15 00:15:44', '2026-07-15 00:23:02', '2026-07-15 00:23:11', 1, NULL, NULL, NULL),
(729, 'TKT-0000447', '01-19818-23', '01-20152-25', 17, 2, 8, 'Unable to log in to DOCUVU', 'Unable to log in to DOCUVU', 4, 1, '2026-07-15 05:21:56', '2026-07-15 00:44:43', '2026-07-15 05:20:55', '2026-07-15 05:21:56', 1, 1, 'Docuvu account has been force logged out', NULL),
(730, 'TKT-0000448', '01-18915-15', NULL, 8, 2, 3, 'CONNECTION FOR BIOMETRIC (OLD & NEW) ', 'The previously installed access is no longer active or no longer exists. Please retrieve or reinstall both old and new biometric access. ', 1, 1, NULL, '2026-07-15 00:53:39', NULL, '2026-07-15 00:53:39', 0, NULL, NULL, NULL);
INSERT INTO `tickets` (`ticket_id`, `ticket_number`, `created_by`, `assigned_to`, `department_id`, `branch_id`, `category_id`, `subject`, `description`, `status_id`, `priority_id`, `closed_at`, `created_at`, `accepted_at`, `updated_at`, `is_accepted`, `is_resolved`, `remarks`, `attachment`) VALUES
(731, 'TKT-0000449', '01-20295-26', '01-20152-25', 2, 1, 2, 'Request for microsoft link for learning session for branches', 'hi sir pwede po magpagawa ng link for learning session ulit on monday for branches kasabay kasi ulit ng HO pero sa showroom ang mga taga dito thank you', 4, 1, '2026-07-15 05:33:32', '2026-07-15 03:18:45', '2026-07-15 05:22:20', '2026-07-15 05:33:32', 1, 1, 'If Microsoft Teams is the video conferencing platform selected for the event, the user can create the event meeting link in Teams.', NULL),
(732, 'TKT-0000450', '012024926', '07-19745-22', 9, 3, 6, 'Request for 3-Meter LAN Cable with RJ-45', 'Requesting one (1) 3-meter LAN cable with RJ-45 connectors for direct printing use at Dusit Thani Manila.\nKindly arrange delivery tomorrow to our Sucat Branch and please look for Ms. Lanie Valenzuela (Refurbishing Department) upon delivery.', 4, 1, '2026-07-15 09:53:06', '2026-07-15 08:44:56', '2026-07-15 08:45:58', '2026-07-15 09:53:06', 1, 1, 'create a 3 Meters LAN cable and handled it to Ms. Lanie as requested ', NULL),
(734, 'TKT-0000451', '01-20114-25', '01-20152-25', 4, 1, 6, 'NO INTERNET CONNECTION - AP LENN\'S PC', 'Hello Sir,\n\nSeeking assistance for restoring AP Lenn\'s internet connection. \n\nThank you.', 4, 1, '2026-07-15 09:21:53', '2026-07-15 08:45:48', '2026-07-15 08:59:14', '2026-07-15 09:21:53', 1, 1, 'DO NOT UNPLUG NETWORK SWITCH', NULL),
(735, 'TKT-0000452', '01-20131-25', '07-19745-22', 12, 3, 3, 'Assistance for network connection of copier machine in T&W Office', 'Assistance needed due to office re-layout', 4, 1, '2026-07-17 00:12:31', '2026-07-16 00:31:37', '2026-07-16 00:44:03', '2026-07-17 00:12:31', 1, 1, 'Done making lan cable ', NULL),
(736, 'TKT-0000453', '01-19818-23', '01-20152-25', 17, 2, 8, 'Unable to log in to DOCUVU', 'Unable to log in to DOCUVU', 4, 1, '2026-07-16 00:41:23', '2026-07-16 00:35:54', '2026-07-16 00:40:52', '2026-07-16 00:41:23', 1, 1, 'Docuvu account has been force logged out', NULL),
(737, 'TKT-0000454', '01-20114-25', '01-20152-25', 4, 1, 4, 'VC MARIA LYSS SANTOS', 'Hello Sir,\n\nKindly create vendor code for Maria Lyss Santos.\nTIN is to follow as per Ms. Rachelle.\n\nThank you!', 4, 1, '2026-07-16 00:51:20', '2026-07-16 00:43:24', '2026-07-16 00:48:56', '2026-07-16 00:51:20', 1, 1, 'VC has been created', NULL),
(741, 'TKT-0000455', '011946119', '01-20152-25', 3, 1, 3, '(SALES PRINTER) OFFLINE AND UPDATE PRINTER DRIVER (CSD PRINTER).', 'SALES PRINTER IS OFFLINE. AND ALSO REQUESTING FOR PRINTER DRIVER UPDATE FOR CSD PRINTER.\n', 4, 1, '2026-07-17 03:16:25', '2026-07-16 00:58:37', '2026-07-16 03:52:01', '2026-07-17 03:16:25', 1, 1, 'Installed new printer driver', NULL),
(742, 'TKT-0000456', '01-20229-25', '01-20152-25', 4, 1, 6, 'GLOBE CWT APPROVAL (ONLINE)', 'GLOBE CWT APPROVAL (ONLINE)', 4, 1, '2026-07-16 02:24:46', '2026-07-16 01:37:45', '2026-07-16 02:22:24', '2026-07-16 02:24:46', 1, 1, 'Issue resolved', NULL),
(743, 'TKT-0000457', '01-20271-26', '02-20233-25', 4, 1, 4, 'Cannot access some saved search in netsuite', 'Please provide access in specific customed search in NetSuite as emailed today by Sir Ike to Sir Bon:\n\nSubject: Re: NetSuite Access & Closing of NetSuite May 2026 Books\n', 1, 1, NULL, '2026-07-16 02:24:49', '2026-07-17 03:20:08', '2026-07-17 03:20:08', 1, NULL, NULL, NULL),
(744, 'TKT-0000458', '01-2011325', '02-20233-25', 3, 1, 2, 'reset email password', 'forgot email password\naaron.camacho@ubix.com.ph', 4, 1, '2026-07-16 02:50:19', '2026-07-16 02:48:00', '2026-07-16 02:48:38', '2026-07-16 02:50:19', 1, 1, 'Account has been reset please use temporary \npassword:Ubix@123456!', NULL),
(745, 'TKT-0000459', '011981318', '01-20152-25', 17, 2, 1, 'LAPTOP REGISTRATION FOR SCANNING', 'LAPTOP REGISTRATION FOR SCANNING', 4, 1, '2026-07-16 03:51:49', '2026-07-16 03:39:37', '2026-07-16 03:51:30', '2026-07-16 03:51:49', 1, 1, 'Device has been registered, kindly try scanning now', NULL),
(746, 'TKT-0000460', '01-20296-26', '01-20152-25', 3, 1, 5, 'EMAIL CONCERN', 'CONCERN REGARDING TWO EMAIL UBIX ACCOUNT ', 4, 1, '2026-07-16 06:02:06', '2026-07-16 05:53:50', '2026-07-16 06:01:31', '2026-07-16 06:02:06', 1, 1, 'there is only one existing email address for the user', NULL),
(747, 'TKT-0000461', '01-20279-26', '01-20152-25', 4, 1, 7, 'cannot access abss', 'reinstall abss', 4, 1, '2026-07-16 08:14:09', '2026-07-16 06:52:01', '2026-07-16 08:14:03', '2026-07-16 08:14:09', 1, 1, 'issue resolved', NULL),
(748, 'TKT-0000462', '01-32625-26', NULL, 5, 1, 3, 'Slow wifi connection', 'Very slow wifi connection for the past week', 1, 1, NULL, '2026-07-17 00:48:52', NULL, '2026-07-17 00:48:52', 0, NULL, NULL, NULL),
(750, 'TKT-0000463', '011946119', '01-20152-25', 3, 1, 2, 'MS WORD AND MS EXCEL PROBLEM', 'I encountered a logging issue when opening MS Word and MS Excel after updating the printer driver yesterday.', 4, 1, '2026-07-17 03:16:08', '2026-07-17 00:49:36', '2026-07-17 02:42:16', '2026-07-17 03:16:08', 1, 1, 'Corrupted printer driver causing word ta crash when attempting to print', NULL),
(751, 'TKT-0000464', '01-20279-26', NULL, 4, 1, 7, 'APPROVER IN CHECK VOUCHER', 'PLEASE CHANGE THE APPROVER NAME IN CHECK VOUCHER FROM SIR JIM TO SIR JOAQUIN. THANKS!', 1, 1, NULL, '2026-07-17 01:07:25', NULL, '2026-07-17 01:07:25', 0, NULL, NULL, NULL),
(752, 'TKT-0000465', '01-20020-24', '02-20233-25', 4, 1, 4, 'Additional bank account GL', 'Please create a new account in netsuite the Bank of Commerce bank.', 4, 1, '2026-07-17 02:23:44', '2026-07-17 01:34:30', '2026-07-17 01:39:11', '2026-07-17 02:23:44', 1, 1, 'Bank of Commerce Created please check the GL list now ', NULL),
(753, 'TKT-0000466', '013262626', '01-20152-25', 4, 1, 5, 'Access Denied in Email and Teams', 'Shows access denied and error in log in', 4, 1, '2026-07-17 02:38:23', '2026-07-17 01:50:06', '2026-07-17 02:13:27', '2026-07-17 02:38:23', 1, 1, 'Issue Resolved', NULL),
(754, 'TKT-0000467', '01-19542-21', '01-20152-25', 16, 1, 3, 'Internet Connection', 'Scan concern in photocopier machine', 4, 1, '2026-07-17 03:53:19', '2026-07-17 03:37:36', '2026-07-17 03:41:44', '2026-07-17 03:53:19', 1, 1, 'Issue Resolved', NULL);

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
(118, 173, 34, NULL, 'naka connect naman po ba sa tamang wifi po sir?', '2026-04-08 02:02:15'),
(120, 199, 1, NULL, 'wait lang pu', '2026-04-20 03:24:35'),
(127, 213, 1, NULL, 'test po', '2026-04-21 01:24:01'),
(128, 213, 92, NULL, 'sff', '2026-04-21 01:25:21'),
(129, 213, 1, NULL, 'kita na po yung chat', '2026-04-21 01:26:44'),
(130, 213, 92, NULL, 'yes po', '2026-04-21 01:27:02'),
(131, 220, 96, NULL, 'marcus pakicheck', '2026-04-21 03:52:01'),
(132, 223, 96, NULL, 'bakit low prio kami HAHAHA', '2026-04-21 05:08:49'),
(133, 238, 102, NULL, 'sample APV000054149', '2026-04-23 07:41:30'),
(134, 242, 1, NULL, 'send apv no. pls', '2026-04-24 07:34:37'),
(135, 250, 104, NULL, 'Follow up on this request please', '2026-04-27 09:29:22'),
(136, 278, 1, NULL, 'VC002638 Red Kristofer Caridad PhilHealth Regional Office VII', '2026-04-30 06:53:59'),
(137, 280, 1, NULL, 'VC002639 BLUEHIVE MDS EVENTS INCORPORATED', '2026-04-30 09:32:50'),
(138, 333, 34, NULL, 'sir ano po role and document access nila?', '2026-05-07 01:08:00'),
(140, 356, 1, NULL, 'VC002643 QINGDAO WL MACHINERY CO. , LTD', '2026-05-08 07:36:12'),
(141, 358, 1, NULL, 'VC002644 ARMAN SARA ', '2026-05-08 08:17:56'),
(142, 364, 1, NULL, 'VC002646 TENFOLD CUSTOMS BROKERAGE & TRANSPORT CORP', '2026-05-11 03:48:39'),
(143, 368, 1, NULL, 'VC002647 Rolando Tuayon ', '2026-05-12 05:40:35'),
(144, 378, 1, NULL, 'Hello Sir are you at the head office right now?', '2026-05-13 07:22:55'),
(145, 378, 139, NULL, 'Yes I am on the 4th floor now', '2026-05-13 07:23:21'),
(149, 382, 1, NULL, 'VC002648 RONAN JUSTIN D DE CHAVEZ ', '2026-05-14 01:53:44'),
(150, 382, 1, NULL, 'VC002649 BIANCA KAYE E BARTOLOME ', '2026-05-14 01:55:06'),
(151, 400, 1, NULL, 'VC002651 KENNETH ESGUERRA ', '2026-05-15 01:51:18'),
(152, 410, 1, NULL, 'VC002652 LIONS CLUB INTERNATIONAL DISTRCIT 301-D2 INC', '2026-05-19 07:36:43'),
(153, 410, 1, NULL, 'Corrected the VC Name', '2026-05-19 07:41:11'),
(154, 410, 1, NULL, 'VC002652 LIONS CLUB INTERNATIONAL DISTRICT 301-D2 INC', '2026-05-19 07:41:12'),
(155, 425, 1, NULL, 'VC002653 REESE MACUHA ', '2026-05-21 08:01:22'),
(156, 435, 1, NULL, 'VC002654 GABRIELA RIÑO ', '2026-05-22 06:14:09'),
(157, 435, 1, NULL, 'VC002655 JERICO LAZARO ', '2026-05-22 06:16:50'),
(158, 451, 1, NULL, 'EC001150 Dale G Lovely', '2026-05-26 01:29:02'),
(159, 453, 1, NULL, 'VC002657 INCA PHILIPPINES INC.', '2026-05-26 01:30:37'),
(160, 482, 102, NULL, 'VC - CATHRENE LEE B. NUAY', '2026-05-28 06:30:39'),
(161, 482, 102, NULL, 'Apologies, the request is for vendor creation not employee creation. Thanks!', '2026-05-28 06:31:30'),
(162, 482, 1, NULL, 'VC002659 CATHRENE LEE B NUAY ', '2026-05-28 06:35:52'),
(163, 532, 103, NULL, 'tapos na?', '2026-06-05 06:15:29'),
(164, 532, 103, NULL, 'tagal naman', '2026-06-05 06:15:36'),
(165, 553, 34, NULL, 'ID no. kailangan pag Employee code hindi TIN', '2026-06-08 23:33:44'),
(166, 553, 102, NULL, '01-20298-26  ', '2026-06-09 00:19:31'),
(167, 560, 103, NULL, 'tapo na?', '2026-06-09 07:01:11'),
(168, 560, 34, NULL, 'hindi pa mag antay ka hahaha', '2026-06-09 07:01:44'),
(169, 564, 103, NULL, 'pakibilis ', '2026-06-10 00:25:10'),
(170, 564, 103, NULL, 'HAHHAHAHHAA', '2026-06-10 00:25:13'),
(171, 564, 1, NULL, 'kailangan ko employee id', '2026-06-10 00:28:55'),
(172, 564, 1, NULL, 'plsssss', '2026-06-10 00:28:58'),
(173, 567, 1, NULL, 'hover through the star', '2026-06-10 07:27:49'),
(174, 567, 1, NULL, 'then click add to shortcuts', '2026-06-10 07:28:09'),
(175, 577, 1, NULL, 'VC002664 RSL88 CUSTOMS BROKERAGE', '2026-06-15 05:18:55'),
(176, 579, 113, NULL, 'June 16, 2026 | 9am to 6pm | 4 breakout rooms', '2026-06-16 00:51:05'),
(177, 593, 1, NULL, 'EC001160 KIMBERLY SALDO', '2026-06-18 08:26:28'),
(178, 595, 1, NULL, 'VC002665 Rose Ann Gomez\'', '2026-06-19 00:11:57'),
(179, 613, 1, NULL, 'VC002670 HACIENDA BIGAA FARM', '2026-06-23 05:34:24'),
(180, 609, 183, NULL, 'may we follow up our concern, ', '2026-06-24 00:46:22'),
(181, 618, 1, NULL, 'VC002673 D&E PRINTING SERVICES', '2026-06-24 02:19:47'),
(182, 621, 1, NULL, 'VC002674 SHAIRA MAE DAYO ', '2026-06-26 00:30:49'),
(183, 622, 1, NULL, 'VC002675 Nathaniel Talag ', '2026-06-26 02:42:54'),
(184, 620, 1, NULL, '1. Sales Admin UBIX : SALES ADMIN UBIX : SALES UBIX: SO and TO Edit priviledge   2. Billing UBIX : BILLING SUPERVISOR/MANAGER UBIX : ACCOUNTING/BILLING UBIX : ACCOUNTS RECEIVABLE   3. Finance  Management Overlook: UBIX : ACCOUNTING MANAGER UBIX : FINANCE UBIX : CFO (Executive Center oversight)   Accounts Payable (AP) Team: UBIX : AP SUPERVISOR UBIX : AP PROCESSOR ADMIN UBIX : AP PROCESSOR UBIX : AP PROCESSOR - TB Test (Testing/Temporary role)   Audit & Review: UBIX : AUDIT UBIX : AUDIT-Roles   Fixed Assets & Taxes: UBIX : ACCOUNTING INVENTORY UBIX : FIXED ASSET MANAGEMENT UBIX : FIXED ASSET MANAGEMENT - NS Standard UBIX : Withholding Tax Accountant   Utility / Specialized Finance: UBIX : Journal Approval (Dedicated role or permission-subset for journal vouchers) UBIX : BRANCHES     4.Treasury  Operational / Staff: UBIX : TREASURY   Specialized Transaction Roles: UBIX : TREASURY OR/CR (Specific to issuing Official Receipts / Collection Receipts)   5.Credit and Collection Management / Supervisor: UBIX : C&C HEAD   Operational / Staff: UBIX : ACCOUNTING/C&C   Read-Only & Specialized Receipting: UBIX : ACCOUNTING/C&C - Read Only UBIX : C&C OR/CR', '2026-06-29 00:57:58'),
(185, 630, 34, NULL, 'mam ano po account na gamit mo po', '2026-06-30 03:53:19'),
(186, 633, 65, NULL, 'follow up on this po', '2026-06-30 06:10:20'),
(187, 677, 34, NULL, 'ah nawala?', '2026-07-07 02:12:21'),
(188, 679, 1, NULL, 'EC001163 Paul Calderon', '2026-07-07 05:29:33'),
(189, 679, 1, NULL, 'VC002678 PAUL CALDERON ', '2026-07-07 05:29:38'),
(190, 692, 1, NULL, 'VC002679 JEREMI AGCAOILI ', '2026-07-08 08:14:35'),
(191, 692, 1, NULL, 'VC002680 JANEL BRAVO ', '2026-07-08 08:15:29'),
(192, 694, 1, NULL, 'VC002681 DONALYN MENDOZA ', '2026-07-09 00:27:00'),
(193, 697, 1, NULL, 'VC002682 TIMOTHY ED AUSTRIA ', '2026-07-09 02:13:58'),
(194, 698, 99, NULL, 'hi', '2026-07-09 05:38:28'),
(195, 698, 99, NULL, 'nako', '2026-07-09 05:38:32'),
(196, 698, 99, NULL, 'Treasury, FP and A Manager', '2026-07-09 05:39:25'),
(197, 699, 1, NULL, 'nakikipag coordinate lang po sa tax kung may effect ba sa kanila yon since May 5 pa yung Date', '2026-07-09 06:01:59'),
(198, 698, 34, NULL, 'oks na pa check', '2026-07-09 06:15:31'),
(199, 708, 1, NULL, 'VC002683 JEROME MANDANI ', '2026-07-10 08:40:23'),
(200, 709, 149, NULL, 'please cancel this request, she able to retrieve. thanks', '2026-07-13 00:10:03'),
(201, 715, 34, NULL, 'ano pong role access ang need nyo po para sa netsuite?', '2026-07-13 01:14:26');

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
(1, '02-20233-25', 'Nathaniel', 'Talag', 'Programmer', 1, 1, 1, 'admin@ubix.com.ph', '1234', NULL, '2026-01-09 03:58:31', '2026-05-08 00:43:09'),
(33, '01-30469-24', 'Bon', 'Bidan', 'MIS Manager', 1, 1, 1, 'demetrio.bidan@ubix.com.ph', 'M1s@dm1n', 1, '2026-03-16 09:17:24', '2026-03-17 00:15:08'),
(34, '01-20152-25', 'Marcus', 'Sausa', 'IT Support', 1, 1, 2, 'marcus.sausa@ubix.com.ph', 'ballIslife_24', 0, '2026-03-16 09:20:48', '2026-05-04 08:08:25'),
(35, '01-20198-25', 'Elijah Luis', 'Mayrina', 'Programmer', 1, 1, 3, 'elijah.mayrina@ubix.com.ph', 'Ubix@12345!', 0, '2026-03-17 05:18:11', '2026-06-09 07:45:18'),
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
(56, '011912717', 'Jr', 'Bubon', 'Asst. Graphic artist supervisor', 18, 1, 3, 'jr.bubon@ubix.com.ph', '123456', 1, '2026-04-07 03:07:10', '2026-05-22 05:01:41'),
(57, '01-19710-22', 'Rhea Mae', 'Dionglay', 'Sales Admin Assistant', 16, 1, 3, 'rhea.dionglay@ubix.com.ph', 'rhea@2026', 1, '2026-04-07 03:16:11', '2026-04-07 03:16:11'),
(58, '011839111', 'Carla', 'Azura', 'HR', 2, 1, 3, 'carla.azura@ubix.com.ph', '0303', 1, '2026-04-07 03:23:33', '2026-04-07 03:23:33'),
(59, 'CHARLOTTE', 'CHARLOTTE', 'CORCUERA', 'ADMIN ASSISTANT SUPERVISOR', 16, 1, 3, 'csd.admin@ubix.com.ph', '1', NULL, '2026-04-07 05:37:52', '2026-06-24 01:41:57'),
(60, '01-19456-19', 'Reynaldo', 'Francisco', 'SALES SUPERVISOR', 3, 1, 3, 'reynaldo.francisco@ubix.com.ph', 'UBIX@52', 1, '2026-04-07 06:04:48', '2026-04-07 06:04:48'),
(61, '01-30492-14', 'Ron', 'Cabrera', 'Sr. Sales Manager', 3, 1, 3, 'ron.cabrera@ubix.com.ph', 'Rileigh@06', 1, '2026-04-07 06:05:12', '2026-04-07 06:05:12'),
(62, '013088802', 'Maria Lucila', 'Zosa', 'AM', 15, 3, 3, 'candi.zosa@ubix.com', 'purchasing', 1, '2026-04-07 06:09:02', '2026-04-07 06:09:02'),
(63, '01-19473-19', 'Janet', 'Belando', 'Sales Assistant', 3, 1, 3, 'janet.belando@ubix.com.ph', 'Sales@246810', 1, '2026-04-07 06:09:42', '2026-04-07 06:09:42'),
(64, '011946119', 'BIEN FLOR', 'VALDEZ', 'CSO', 3, 1, 3, 'bien.valdez@ubix.com.ph', 'Sys@dm123', 1, '2026-04-08 00:02:34', '2026-04-08 00:02:34'),
(65, '01-19486-19', 'ALLEN ROSE', 'CAHILIG', 'CSO', 3, 1, 3, 'allen.cahilig@ubix.com.ph', 'allenubix', 1, '2026-04-08 05:33:44', '2026-04-08 05:33:44'),
(66, '01-20265-26', 'Timothy', 'Austria', 'Account Executive - PP', 3, 1, 3, 'timothy.austria@ubix.com.ph', 'Tinay152356!', 1, '2026-04-08 09:24:01', '2026-04-08 09:24:01'),
(67, '01-32602-25', 'Camille', 'Mendoza', 'Asst Manager, HR', 2, 1, 3, 'camille.mendoza@ubix.com.ph', 'Rec@2026', 1, '2026-04-13 07:16:43', '2026-04-13 07:16:43'),
(68, '01-19104-17', 'Carlos', 'Ramirez', 'Assistant Manager', 3, 1, 3, 'carlos.ramirez@ubix.com.ph', 'carlosramirez12345', 1, '2026-04-14 00:32:38', '2026-04-14 00:32:38'),
(69, '01-20071-24', 'Bianca', 'Inocencio', 'Customer Service Officer', 3, 1, 3, 'bianca.inocencio@ubix.com.ph', '_biancaaa19', 1, '2026-04-14 08:43:38', '2026-04-14 08:43:38'),
(70, '01-20081-24', 'Mark', 'Brutas', 'CSO ', 3, 1, 3, 'mark.brutas@ubix.com.ph', '12345678', 1, '2026-04-15 03:11:52', '2026-04-15 03:11:52'),
(71, '01-20295-26', 'Nicole', 'Rafols', 'Recruitment Assistant', 2, 1, 3, 'nicole.rafols@ubix.com.ph', 'Iloveasawa04!', 1, '2026-04-15 07:29:52', '2026-04-15 07:29:52'),
(72, '01-20056-24', 'Hannah Mae', 'Pangan', 'Customer Service Officer', 3, 1, 3, 'hannah.pangan@ubix.com.ph', '102201', 1, '2026-04-16 09:03:04', '2026-04-16 09:03:04'),
(73, '01-20131-25', 'Raymond', 'Briones', 'T&W SUPERVISOR', 12, 3, 3, 'raymond.briones@ubix.com.ph', '1234', 1, '2026-04-20 01:51:12', '2026-04-20 01:51:12'),
(81, '01-19677-21', 'Julie', 'Piad', 'Tax Supervisor', 4, 1, 3, 'julie.estoesta@ubix.com.ph', '1', 1, '2026-04-20 03:12:14', '2026-04-20 03:12:14'),
(82, '012014925', 'SHAIRA', 'DAYO', 'ACCOUNTING ASSITANT', 4, 1, 3, 'shaira.dayo@ubix.com.ph', 'Spalmes.30', 1, '2026-04-20 03:14:26', '2026-04-20 03:14:26'),
(83, '01-30648-20', 'Larry', 'Guevarra', 'Billing Manager', 11, 3, 3, 'larry.guevarra@ubix.com.ph', 'Kirstenlayne18*', 1, '2026-04-20 07:05:22', '2026-04-20 07:05:22'),
(84, '01-20279-26', 'SHEILA MAE ANNE', 'DUPITAS', 'TREASURY ANALYST', 4, 1, 3, 'sheila.dupitas@ubix.com.ph', 'D.21.16.9.20a19', 1, '2026-04-20 07:47:53', '2026-04-20 07:47:53'),
(85, '123123123', 'Ako Si Test', 'Boom', 'test', 1, 1, 3, 'test@gmail.com', '1', NULL, '2026-04-20 07:53:38', '2026-05-08 05:15:38'),
(90, '013259625', 'John Matthew', 'Hilbero', 'FP&A', 4, 1, 3, 'jm.hilbero@ubix.com.ph', 'delasalleuniversity', 1, '2026-04-20 09:21:45', '2026-04-20 09:21:45'),
(91, '01-20266-26', 'MARLON', 'PEPITO', 'ACCOUNTS PAYABLE', 4, 1, 3, 'marlon.pepito@ubix.com.ph', 'Finance@12345', 1, '2026-04-21 01:12:30', '2026-04-21 01:12:30'),
(92, '01-19581-21', 'Winnalyn', 'Burgos', 'Team Leader', 17, 2, 3, 'winnalyn.burgos@ubix.com.ph', 'Wengmarvin22.', 1, '2026-04-21 01:20:01', '2026-04-21 01:20:01'),
(93, '04-20193-25', 'Psalm', 'Sernat', 'Accounting Assistant', 4, 1, 3, 'psalm.sernat@ubix.com.ph', '1234', 1, '2026-04-21 01:22:46', '2026-04-29 07:22:14'),
(94, '01-20069-24', 'EMANUEL', 'SAEZ', 'ACCOUNT EXECUTIVE', 3, 1, 3, 'emanuel.saez@ubix.com.ph', 'it1905541', 1, '2026-04-21 01:25:36', '2026-07-10 09:13:20'),
(95, '01-20191-25', 'Melody', 'Mendoza', 'Accounting Assistant', 4, 1, 3, 'melody.mendoza@ubix.com.ph', 'Melody9172', 1, '2026-04-21 03:46:38', '2026-04-21 03:46:38'),
(96, '01-30426-23', 'Rachelle', 'Lastimoza', 'EA', 6, 1, 3, 'rachelle.lastimoza@ubix.com.ph', 'Ubix123$$', 1, '2026-04-21 03:50:56', '2026-04-21 03:50:56'),
(97, '02-11808-14', 'JULIE', 'DETOYATO', 'PARALEGAL', 6, 1, 3, 'legaldocs@ubix.com.ph', 'Ewcc_04212026', 1, '2026-04-21 05:17:46', '2026-04-21 05:17:46'),
(99, '012023525', 'LARA JOY', 'CRUZ', 'TREASURY ASSISTANT', 4, 1, 3, 'lara.cruz@ubix.com.ph', 'Quaker77!', 1, '2026-04-22 01:01:59', '2026-04-22 01:01:59'),
(100, '01-19768-22', 'Ma. Lorie Mae', 'Baltar', 'Assistant Analyst / Telemarketer', 3, 1, 3, 'satelemarketing02@ubix.com.ph', 'Ubix@12345!', 1, '2026-04-22 02:25:24', '2026-05-06 02:22:43'),
(101, '01-2011325', 'Aaron', 'Camacho', 'CSO ', 3, 1, 3, 'aaron.camacho@ubix.com.ph', '1234', 1, '2026-04-22 03:32:18', '2026-07-16 02:46:02'),
(102, '01-20114-25', 'Cassandra', 'Bacalla', 'Accounting Assistant', 4, 1, 3, 'cassandra.bacalla@ubix.com.ph', 'Cascutie@25!', 1, '2026-04-23 03:34:16', '2026-04-23 03:34:16'),
(103, '01-20020-24', 'Angeline ', 'Villarama', 'Treasury Specialist', 4, 1, 3, 'angeline.villarama@ubix.com.ph', 'Ubix@12345', 1, '2026-04-23 10:01:41', '2026-04-23 10:01:41'),
(104, '01-32615-26', 'Jonabelle', 'Bulaquino', 'Assistant Treasury Manager', 4, 1, 3, 'jonabelle.bulaquino@ubix.com.ph', 'Elleb@20', 1, '2026-04-27 05:14:57', '2026-04-27 05:14:57'),
(105, '011965821', 'jasmin', 'dicipulo', 'work controller', 8, 2, 3, 'jasmin.dicipulo@ubix.com.ph', 'Admin@2026', 1, '2026-04-27 08:04:20', '2026-04-27 08:04:20'),
(107, '02-19935-24', 'lauren nicole', 'santos', 'accounting assistant', 4, 1, 3, 'nicole.santos@ubix.com.ph', '123456', 1, '2026-04-28 02:17:09', '2026-04-28 02:17:09'),
(108, '01-11561-02', 'Luisito', 'Lizarondo', 'Work Controller', 8, 2, 3, 'louie.lizarondo@ubix.com.ph', 'OrtigasTeam@2026', 1, '2026-04-28 02:54:49', '2026-04-28 02:54:49'),
(109, '01-19843-23', 'Jhemare', 'Arat', 'Credit and Collection Analyst', 17, 2, 3, 'jhemare.arat@ubix.com.ph', 'Jhem2012', 1, '2026-04-29 01:10:41', '2026-04-29 01:10:41'),
(110, '01-11887-04', 'Rodolfo, Jr', 'Llorico', 'C&C Analyst', 17, 2, 3, 'jhun.llorico@ubix.com.ph', 'jueenkevraiN13', 1, '2026-04-29 01:33:26', '2026-04-29 01:33:26'),
(111, '010001111', 'Luigi', 'Pellejera', 'FURNITURE ADMIN ASSISTANT', 7, 2, 3, 'furniture.admin@ubix.com.ph', 'okamura@1234', 1, '2026-04-29 05:40:57', '2026-04-29 06:03:53'),
(112, '01-30450-16', 'Marie', 'Guitering', 'Sr.HR Officer', 2, 1, 3, 'marie.guitering@ubix.com.ph', 'R3cruitm3nt@#2026', 1, '2026-04-29 06:27:33', '2026-04-29 06:27:33'),
(113, '01-20300-26', 'ALLYANAH', 'MERCADO', 'Recruitment Assistant', 2, 1, 3, 'allyanah.mercado@ubix.com.ph', 'R3cruitm3nt@#2026', 1, '2026-04-29 06:44:11', '2026-04-29 06:44:11'),
(114, '012024126', 'DONALYN ', 'MENDOZA', 'Treasury Supervisor', 4, 1, 3, 'donalyn.mendoza@ubix.com.ph', '081721', 1, '2026-04-30 00:41:43', '2026-04-30 00:41:43'),
(115, '01-20093-25', 'Vinz', 'Oliveros', 'Materials Analyst', 10, 3, 3, 'vinz.oliveros@ubix.com.ph', 'Ubix@1234', 1, '2026-04-30 00:46:05', '2026-06-17 03:55:39'),
(116, '12-29767-21', 'JEAN', 'ALIBAN', 'TRANSPORT ASSISTANT', 12, 3, 3, 'jean.aliban@ubix.com.ph', 'Ubixsucatplant25', 1, '2026-04-30 00:52:59', '2026-04-30 00:52:59'),
(117, '013261926', 'Trevin Zade ', 'Lopez', 'Management Trainee', 5, 1, 3, 'trevin.lopez@ubix.com.ph', 'Tr3v1nl0p3z', 1, '2026-04-30 01:07:36', '2026-04-30 01:07:36'),
(118, '01-20278-26', 'JESZA', 'PACALA', 'BILLING SPECIALIST', 11, 3, 3, 'jesza.pacala@ubix.com', 'Ubix@12345', 1, '2026-05-04 01:13:50', '2026-05-04 01:13:50'),
(119, '01-20229-25', 'Mary Joy', 'Bugarin', 'Tax Assistant', 4, 1, 3, 'maryjoy.bugarin@ubix.com.ph', 'Heisable@19', 1, '2026-05-04 01:40:18', '2026-05-04 01:40:18'),
(120, '01-20072-24', 'Racquel', 'Dasigan', 'Inventory Analyst', 11, 3, 3, 'racquel.dasigan@ubix.com.ph', ' R4cQU3L-1234', 1, '2026-05-04 03:08:35', '2026-05-04 03:08:35'),
(121, '012001424', 'jenina mae', 'jumaquio', 'Inventory Accounting', 11, 3, 3, 'Jeninamae.Jumaquio@ubix.com.ph', 'Jeninamae14*', 1, '2026-05-04 03:30:21', '2026-05-04 03:30:21'),
(123, '01-19985-24', 'Jynoe', 'Sabido', 'UI/UX Designer', 5, 1, 3, 'jynoe.sabido@ubix.com.ph', 'jynoe2ndworkspace', 1, '2026-05-06 03:26:41', '2026-05-06 03:26:41'),
(124, '01-19813-23', 'Erika', 'Bueza', 'C & C Analyst', 17, 2, 3, 'erika.bueza@ubix.com.ph', 'cnc2026', 1, '2026-05-06 07:48:25', '2026-05-06 07:48:25'),
(125, '01-19882-23', 'Reymund', 'Rodelas', 'cso', 3, 1, 3, 'reymund.rodelas@ubix.com.ph', 'Ubix@12345', 1, '2026-05-06 08:06:18', '2026-05-06 08:06:18'),
(126, '01-19984-24', 'Michael John', 'Palalimpa', 'UI/UX Designer', 5, 1, 3, 'mj.palalimpa@ubix.com.ph', 'MJPalalimpa0811!', 1, '2026-05-07 00:28:45', '2026-05-07 00:28:45'),
(127, '01-19665-21', 'Peter Raymond', 'Lacandula', 'Senior Supervisor', 17, 2, 3, 'peter.lacandula@ubix.com.ph', 'Plak091022!!', 1, '2026-05-07 00:58:54', '2026-05-07 00:58:54'),
(128, '011993424', 'Gilbert', 'Masagca', 'Inventory Supervisor', 11, 3, 3, 'gilbert.masagca@ubix.com.ph', 'Ghilghil11@', 1, '2026-05-07 01:44:22', '2026-05-07 01:44:22'),
(129, '01-32604-25', 'Lois', 'Martin', 'FP&A', 4, 1, 3, 'lois.martin@ubix.com.ph', 'Ljrmartin05!', 1, '2026-05-07 03:17:50', '2026-05-07 03:17:50'),
(130, '013039422', 'Jewel', 'Adduru', 'HR Operations Supervisor', 2, 1, 3, 'jewel.adduru@ubix.com.ph', '123456', 1, '2026-05-07 08:23:12', '2026-05-26 02:21:42'),
(131, '013047725', 'Joaquin Shealtiel', 'Escalona', 'MT / FP&A Manager', 4, 1, 3, 'joaquin.escalona@ubix.com.ph', 'JoaquinE1', NULL, '2026-05-08 00:41:51', '2026-05-08 00:43:22'),
(132, '01-19542-21', 'Mary Grace', 'Bendaña', 'Sales Admin Assistant', 16, 1, 3, 'consumables@ubix.com.ph', '@Van$12345', 1, '2026-05-08 06:24:27', '2026-05-08 06:24:27'),
(133, '01-20305-26', 'JANEL MAE ', 'BRAVO', 'CREDIT & COLLECTION ANALYST ', 17, 2, 3, 'janel.bravo@ubix.com.ph', '1', 1, '2026-05-11 03:06:52', '2026-06-15 03:48:33'),
(134, '12370', 'neil', 'estrella', 'sales manager', 3, 1, 3, 'neil.estrella@ubix.com.ph', 'neiljoy23', 1, '2026-05-12 01:03:49', '2026-05-12 01:03:49'),
(135, '011995124', 'Mariella', 'Sinad', 'Marketing Assistant', 18, 1, 3, 'marketing@ubix.com.ph', 'marketing123!', 1, '2026-05-13 00:37:56', '2026-05-13 00:37:56'),
(139, '123456789', 'Ubix Employee', 'B', 'Employee', 1, 1, 3, 'ubix.employee@ubix.com.ph', '1', NULL, '2026-05-13 06:06:19', '2026-05-13 08:12:30'),
(140, '01-20102-25', 'Gester Ivan', 'Sibal', 'Multimedia Designer', 5, 1, 3, 'gesterivan.sibal@ubix.com.ph', 'Gesgionix0285', NULL, '2026-05-14 00:34:58', '2026-05-14 00:36:05'),
(141, '012024926', 'Michaela', 'Cedilla', 'CSO', 3, 1, 3, 'michaela.cedilla@ubix.com.ph', 'Calista31,', 1, '2026-05-14 05:41:25', '2026-05-14 05:41:25'),
(142, '01-19151-17', 'Crisanta', 'Calimbo', 'Supervicor', 10, 3, 3, 'cris.calimbo@ubix.com.ph', 'MmdCris', 1, '2026-05-14 08:43:46', '2026-05-14 08:43:46'),
(143, '011986023', 'MERALYNN', 'DORIA', 'Customer Service officer', 3, 1, 3, 'meralynn.doria@ubix.com.ph', 'Reigh@1101', 1, '2026-05-18 01:11:30', '2026-05-18 01:11:30'),
(144, '01-32597-25', 'Kristine', 'Policarpio', 'HR Director', 2, 1, 3, 'kristine.policarpio@ubix.com.ph', 'Kristine081585', 1, '2026-05-19 05:35:03', '2026-05-19 05:35:03'),
(145, '01-20296-26', 'Rose Ann', 'Gomez', 'Customer Service Officer - Rental', 3, 1, 3, 'roseann.gomez@ubix.com.ph', 'Rose@042726', 1, '2026-05-19 07:49:04', '2026-05-19 07:49:04'),
(146, '011981318', 'APPLE VEE', 'ANASTACIO', 'METER READING & DISPATCHING- TEAM LEADER', 17, 2, 3, 'apple.anastacio@ubix.com.ph', 'Applekevin@051819', 1, '2026-05-20 06:59:24', '2026-05-20 06:59:24'),
(147, '011972722', 'Joiada ', 'Barcelon', 'Credit and collection analyst', 17, 2, 3, 'joiada.barcelon@ubix.com.ph', 'a', 1, '2026-05-20 07:11:57', '2026-07-07 07:40:45'),
(148, '01-19676-21', 'Phillip Louie', 'Reyes', 'Assistant Manager', 17, 2, 3, 'phillip.reyes@ubix.com.ph', 'Felipe24', 1, '2026-05-22 00:39:03', '2026-07-10 02:47:03'),
(149, '01-18915-15', 'EILEEN', 'SUMILANG', 'SR ADMIN SUPERVISOR', 8, 2, 3, 'eileen.sumilang@ubix.com.ph', 'Ubix@12345', 1, '2026-05-22 03:11:04', '2026-05-22 03:11:04'),
(150, '01-32623-26', 'Maricris', 'Abad', 'Treasury Assistant Manager', 4, 1, 3, 'maricris.abad@ubix.com.ph', 'Seventeen@13!', 1, '2026-05-26 00:37:59', '2026-05-26 00:37:59'),
(151, '01-12864-08', 'reynalyn', 'manango', 'admin branch supervisor', 8, 2, 3, 'reynalyn.manango@ubix.com.ph', 'Rav@102274', 1, '2026-05-26 06:29:39', '2026-05-26 06:29:39'),
(152, '01-32625-26', 'Maybelline', 'Tee', 'Management Trainee', 6, 1, 3, 'maybelline.tee@ubix.com.ph', 'Maybs@0523', 1, '2026-05-28 00:37:19', '2026-05-28 00:37:19'),
(153, '01-20271-26', 'MARISSA', 'MONTERO', 'ACCTG. SUPERVISOR', 4, 1, 3, 'marissa.montero@ubix.com.ph', '12181984', 1, '2026-05-28 01:12:31', '2026-05-28 01:12:31'),
(154, '01-32617-26', 'Ma Monette', 'De Vera', 'Finance Controller', 4, 1, 3, 'monette.devera@ubix.com.ph', 'Mod@962972', 1, '2026-05-28 07:45:04', '2026-05-28 07:45:04'),
(155, '011154702', 'Analiza', 'Abarca', 'Work Controller', 8, 2, 3, 'analiza.abarca@ubix.com.ph', 'UBIXQC1121', 1, '2026-06-01 03:08:24', '2026-06-01 03:08:24'),
(156, '12445', 'dyna', 'albangco', 'work controller', 8, 2, 3, 'dyna.albangco@ubix.com.ph', 'Albangco@123456', 1, '2026-06-03 01:42:30', '2026-06-03 01:42:30'),
(157, '013262626', 'Ellen', 'Giray', 'Audit Manager', 4, 1, 3, 'ellen.giray@ubix.com.ph', 'P@ssw0rdz.728', 1, '2026-06-03 03:38:23', '2026-06-03 03:38:23'),
(158, '012014525', 'Homer', 'Cascabel', 'Admin Assistant', 8, 2, 3, 'homer.cascabel@ubix.com.ph', 'homer123456', 1, '2026-06-08 00:25:34', '2026-06-08 00:25:34'),
(159, '01-19818-23', 'Ma. Isabel', 'Apole', 'Credit and Collection Analyst', 17, 2, 3, 'isabel.apole@ubix.com.ph', 'sab_analyst', 1, '2026-06-08 02:13:42', '2026-06-08 02:13:42'),
(160, '01-20309-26', 'PRINCESS', 'RENTUTAR', 'ACCOUNTING SUPERVISOR', 4, 1, 3, 'princess.rentutar@ubix.com.ph', 'FaithJuneyth0824*', 1, '2026-06-09 00:45:13', '2026-06-09 00:45:13'),
(179, '01-02112-25', 'Angelyn', 'Buena', 'Admin Assistant', 17, 2, 3, 'angelyn.buena@ubix.com.ph', '1', 1, '2026-06-16 07:37:28', '2026-06-16 07:37:28'),
(180, '01-20313-26', 'Luzeth', 'Granada', 'Accounting Specialist', 4, 1, 3, 'luzeth.granada@ubix.com.ph', 'Vince.2014', 1, '2026-06-18 01:58:09', '2026-06-18 01:58:09'),
(181, '013040122', 'Jane', 'Mendoza', 'Sales Manager', 3, 1, 3, 'jane.mendoza@ubix.com.ph', '1234', 1, '2026-06-22 01:42:40', '2026-06-22 01:42:40'),
(182, '1', 'Qwerty', 'zxcvbn', 'Test', 3, 1, 3, 'test@ubix.com.ph', '1', 1, '2026-06-22 08:29:10', '2026-06-22 08:29:10'),
(183, '011848512', 'Gemini Pops', 'Abarilles', 'Sr Material Analyst', 10, 3, 3, 'geminipops.abarilles@ubix.com.ph', 'Mmd@2026', 1, '2026-06-23 01:22:31', '2026-06-23 01:22:31'),
(184, '0120004019', 'Jerrelyn', 'Peralta', 'Admin assistant', 8, 2, 3, 'jeralyn.peralta@ubix.com.ph', 'Jerrelyn3030.', 1, '2026-06-24 00:30:49', '2026-06-24 00:30:49'),
(185, '01-18237-10', 'Dwane ', 'Millamena', 'Technical Supervisor', 8, 2, 3, 'dwane.millamena@ubix.com.ph', 'sysadm123', 1, '2026-06-29 02:25:17', '2026-06-29 02:25:17'),
(186, '01-19471-19', 'Vhan', 'Elpedes', 'HR Asst.', 2, 1, 3, 'vanessa.elpedes@ubix.com.ph', '210', 1, '2026-06-30 03:09:28', '2026-06-30 03:09:28'),
(187, '01-19070-17', 'Jay', 'Magpayo', 'Purchasing Supervisor ', 15, 3, 3, 'jay.magpayo@ubix.com.ph', 'Ubix12345', 1, '2026-07-01 00:28:42', '2026-07-01 00:28:42'),
(188, '11737', 'LANIE', 'VALENZUELA', 'Supervisor', 9, 3, 3, 'lanie.valenzuela@ubix.com.ph', 'L4nIE1234', 1, '2026-07-01 00:32:48', '2026-07-01 00:32:48'),
(189, '01-20323-26', 'Erika', 'Casao', 'Customer Sales Representative', 3, 1, 3, 'erika.casao@ubix.com.ph', 'EJamilla@11', 1, '2026-07-03 02:37:50', '2026-07-03 02:37:50'),
(190, '01-20322-26', 'Jomar', 'Acob', 'Treasury Analyst', 4, 1, 3, 'jomar.acob@ubix.com.ph', 'Makati@0608', 1, '2026-07-03 07:46:35', '2026-07-03 07:46:35'),
(191, '01-19571-21', 'JOY', 'TIEMPO', 'ACCOUNT EXECUTIVE', 3, 1, 3, 'joy.tiempo@ubix.com.ph', 'Ubix@20232', 1, '2026-07-07 00:25:11', '2026-07-07 00:25:11'),
(192, '01-30454-09', 'Marlon', 'Andal', 'Manager', 8, 2, 3, 'marlon.andal@ubix.com.ph', '@ndAL01', 1, '2026-07-07 06:01:00', '2026-07-07 06:01:00'),
(196, '01-32618-26', 'Ike Tom', 'Tolentino', 'Accountant', 4, 1, 3, 'ike.tolentino@ubix.com.ph', 'Brigida01', 1, '2026-07-08 03:40:32', '2026-07-08 03:40:32'),
(197, '01-20333-26', 'LOISY ANN', 'CORPUZ', 'ADMIN ASSISTANT', 14, 3, 3, 'loisy.corpuz@ubix.com.ph', 'John3:16', 1, '2026-07-09 00:54:59', '2026-07-09 00:54:59'),
(199, '01-18486-12', 'Josephine', 'Gozon', 't&w assistant', 12, 3, 3, 'josephine.gozon@ubix.com.ph', 'Margauxmj090219', 1, '2026-07-10 00:43:02', '2026-07-10 00:43:02'),
(201, '012032526', 'Hannie Rose', 'Lontoc', 'Account Executive', 3, 1, 3, 'hannie.lontoc@ubix.com.ph', 'OP_Sales@28', 1, '2026-07-10 08:29:04', '2026-07-10 08:29:04'),
(202, '01-20336-26', 'ESPERANZA', 'LUCENA', 'SALES ADMIN ASSISTANT', 16, 1, 3, 'esperanza.lucena@ubix.com.ph', 'Espie@1234', 1, '2026-07-13 00:27:32', '2026-07-13 00:27:32');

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
  MODIFY `ticket_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=755;

--
-- AUTO_INCREMENT for table `ticket_messages`
--
ALTER TABLE `ticket_messages`
  MODIFY `message_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=203;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=208;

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
