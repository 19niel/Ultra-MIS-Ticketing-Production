-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 05, 2026 at 08:31 AM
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
  `remarks` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tickets`
--

INSERT INTO `tickets` (`ticket_id`, `ticket_number`, `created_by`, `assigned_to`, `department_id`, `branch_id`, `category_id`, `subject`, `description`, `status_id`, `priority_id`, `closed_at`, `created_at`, `accepted_at`, `updated_at`, `is_accepted`, `is_resolved`, `remarks`) VALUES
(162, 'TKT-0000001', '01-20159-25', '07-19745-22', 1, 1, 6, 'COMPUTER UNABLE TO OPEN ', 'Computer started to hang first then after awhile it was totally block out. already initiated to restart  from AVR but still unable to open. ', 4, 1, '2026-03-31 05:13:48', '2026-03-31 04:01:30', NULL, '2026-03-31 05:13:48', 0, 1, 'fixed'),
(163, 'TKT-0000002', '01-20182-25', '01-20152-25', 5, 1, 1, 'Request Printer Connection', 'Connect the PC to Showroom Printer ', 4, 1, '2026-04-01 02:40:57', '2026-04-01 02:38:46', NULL, '2026-05-05 04:54:30', 0, 1, 'connected ecom pc to showroom printer'),
(164, 'TKT-0000003', '01-11413-02', '01-20152-25', 3, 1, 1, 'sad new printer set up', 'Re installation of new printer at sales admin. dept.', 4, 2, '2026-04-06 01:59:45', '2026-04-06 01:54:59', NULL, '2026-05-05 04:41:26', 0, 1, 'Ticket Resolved'),
(165, 'TKT-0000004', '01-20250-26', '01-20152-25', 3, 1, 6, 'No scanning access', 'Please add my email to the printer to allow me to use the scan function. Thank you', 4, 1, '2026-04-06 03:17:51', '2026-04-06 03:15:10', NULL, '2026-05-05 04:54:53', 0, 1, 'registered device IP address to scanner'),
(166, 'TKT-0000005', '01-20201-25', '01-20152-25', 2, 1, 6, 'Biometrics Enrollment', 'Pa-enroll po si Sir Miki for biometrics:\n\nName: Paul Michael Arnaiz\nPosition: Team Leader - Duck Donuts\nEmployee No.: 04-20292-26\nBiometrics No.: 3032\n\nthank you!', 4, 1, '2026-04-07 03:11:52', '2026-04-07 02:34:41', NULL, '2026-05-05 04:55:09', 0, 1, 'done. enrolled'),
(167, 'TKT-0000006', '01-20284-26', '01-20152-25', 16, 1, 6, 'Adding User in New Printer ', 'Sir Good Morning po need ko additional name sa printer namin both Scanning & Printing here.\n\n\nThank you Sir.', 4, 1, '2026-04-07 03:24:48', '2026-04-07 02:56:49', NULL, '2026-05-05 04:55:34', 0, 1, 'Registered to scanner & printer'),
(168, 'TKT-0000007', '011912717', '01-20152-25', 18, 1, 6, 'Request shared folders for ecom/marketing', 'Please create shared folder for ecom and mktg team for easy access for priting', 4, 1, '2026-04-07 03:51:03', '2026-04-07 03:09:06', NULL, '2026-05-05 04:56:17', 0, 1, 'done. shared folder can be accessed by ecommerce and marketing department'),
(169, 'TKT-0000008', '01-19710-22', '00000003', 16, 1, 2, 'ADJUSTMENT OF DATE & TIME', 'set to the correct time and date. ', 4, 1, '2026-04-07 03:24:08', '2026-04-07 03:18:53', NULL, '2026-04-07 03:24:08', 0, 1, 'synced date and time'),
(170, 'TKT-0000009', '01-18323-11', '07-19745-22', 11, 3, 1, 'MONITOR ', 'POWER INTERRUPTION-MONITOR', 4, 1, '2026-04-07 09:36:19', '2026-04-07 05:15:20', NULL, '2026-04-07 09:36:19', 0, 1, 'done'),
(171, 'TKT-0000010', 'CHARLOTTE', '01-20152-25', 16, 1, 6, 'WEB/INTERNET CONCERN', '\nGood day MIS team,\n\nRequesting assistance re-web/internet concern.\n\"Can\'t reach this page\'\' encounter in my Microsoft edge web.\n\nThank you.', 4, 1, '2026-04-07 06:16:11', '2026-04-07 05:45:55', NULL, '2026-05-05 04:56:39', 0, 1, 'fixed issue by restarting device'),
(172, 'TKT-0000011', '01-30492-14', '01-20152-25', 3, 1, 3, 'cannot print', 'Cannot Print to Printer', 4, 1, '2026-04-07 06:34:35', '2026-04-07 06:06:31', NULL, '2026-05-05 04:56:52', 0, 1, 'wrong TCP port for printer. resolved'),
(173, 'TKT-0000012', '01-19456-19', '01-20152-25', 3, 1, 3, 'CANNOT ACCESS DOCUVU', 'can\'t reach this page ', 4, 1, '2026-04-08 02:31:45', '2026-04-08 01:55:34', NULL, '2026-05-05 04:58:55', 0, 1, 'resolved dns issue'),
(174, 'TKT-0000013', '01-19710-22', '01-20152-25', 16, 1, 5, 'Request for Zoom link for Friday Mass', 'May I request the zoom link for our Thanksgiving Mass this coming Friday April 10, 2026, at 12:15pm. Thank you', 4, 1, '2026-04-08 02:19:37', '2026-04-08 02:18:31', NULL, '2026-05-05 04:58:55', 0, 1, 'done creating zoom link for friday mass'),
(175, 'TKT-0000014', '01-19486-19', '01-20152-25', 3, 1, 1, 'MONITOR POWER', 'Cánt open the monitor', 4, 1, '2026-04-08 05:39:56', '2026-04-08 05:36:01', NULL, '2026-05-05 04:58:55', 0, 1, 'Loose VGA Cable'),
(176, 'TKT-0000015', '01-20265-26', '01-20152-25', 3, 1, 5, 'One Drive Assistance', 'Further assistance in One Drive connection', 4, 1, '2026-04-08 09:27:46', '2026-04-08 09:25:07', NULL, '2026-05-05 04:58:55', 0, 1, 'Logged in onedrive'),
(177, 'TKT-0000016', '01-32602-25', '01-20152-25', 2, 1, 3, 'No internet connection', 'No internet connection', 4, 2, '2026-04-13 07:22:53', '2026-04-13 07:17:16', NULL, '2026-05-05 04:58:55', 0, 1, 'resolved IP address conflict'),
(178, 'TKT-0000017', '01-19104-17', '01-20152-25', 3, 1, 2, 'ADOBE ACROBAT INSTALLATION', 'Requesting for assistance on the installation of Adobe Acrobat to access PDF file.', 4, 1, '2026-04-14 00:49:07', '2026-04-14 00:34:36', NULL, '2026-05-05 04:58:55', 0, 1, 'Installed Adobe Acrobat Rdr'),
(179, 'TKT-0000018', '01-20201-25', '01-20152-25', 2, 1, 1, 'Request of Peripheral Equipment for the New Hire', 'Hello! Can we request for the ff. equipment for my successor (Nicole Jesusa Rafols - Recruitment Assistant):\n- Keyboard\n- Mouse\n- Webcam\n\nShe can have the equipment on or before Monday, April 20 since may gagamitin pa naman kami rito (my personal keyboard & mouse).\n\nThank you!', 4, 1, '2026-04-14 05:29:11', '2026-04-14 00:39:52', NULL, '2026-05-05 04:58:55', 0, 1, 'Deployed desktop accessories '),
(180, 'TKT-0000019', '01-20250-26', '01-20152-25', 3, 1, 6, 'Outgoing Call Issue', 'I’m experiencing an issue and cannot make outgoing calls.', 4, 1, '2026-04-14 05:29:43', '2026-04-14 02:17:01', NULL, '2026-05-05 04:58:55', 0, 1, 'Already reported to telephone provider'),
(181, 'TKT-0000020', '01-32602-25', '01-20152-25', 2, 1, 6, 'Scanning not working', 'Scanning is not working when it is selected under my name, but it works for others.', 4, 1, '2026-04-14 07:07:45', '2026-04-14 06:14:20', NULL, '2026-05-05 04:58:55', 0, 1, 'resolved scanning issue, IP address conflict'),
(182, 'TKT-0000021', '01-20071-24', '01-20152-25', 3, 1, 3, 'No Internet Connection', 'Can\'t access internet', 4, 1, '2026-04-14 08:48:06', '2026-04-14 08:44:49', NULL, '2026-05-05 04:58:55', 0, 1, 'Network switch was turned off'),
(183, 'TKT-0000022', '01-20081-24', '01-20152-25', 3, 1, 2, 'TRANSFER OF EMAIL ACCOUNT TO NEW CSO', 'Change name prior to my existing email for Mr. AARON CAMACHO as the new Customer Service Officer', 4, 1, '2026-04-15 06:22:34', '2026-04-15 03:14:03', NULL, '2026-05-05 04:58:55', 0, 1, 'no on boarding date from HR'),
(184, 'TKT-0000023', 'CHARLOTTE', '01-20152-25', 16, 1, 3, 'CONNECTION PROBLEM ENCOUNTER', 'Hi MIS,\n\nMay I please request for your assistance re connection problem encounter.\n\n\nThanks and regards,\nCharlotte', 4, 1, '2026-04-15 06:42:01', '2026-04-15 06:20:13', NULL, '2026-05-05 04:58:55', 0, 1, 'checked DNS issue'),
(185, 'TKT-0000024', 'CHARLOTTE', '01-20152-25', 16, 1, 3, 'CONNECTION PROBLEM ENCOUNTER', '\nHi Marcus, \n\nThe issue with the internet earlier are not yet resolve. \nFor your checking again. Thank you\n\n', 4, 1, '2026-04-15 08:36:36', '2026-04-15 07:28:15', NULL, '2026-05-05 04:58:55', 0, 1, 'resolved'),
(186, 'TKT-0000025', '011946119', '01-20152-25', 3, 1, 2, 'MS Excel Blank sceen', 'Unable to used MS Excel due to white/blank screen.', 4, 1, '2026-04-16 01:37:08', '2026-04-16 00:58:18', NULL, '2026-05-05 04:58:55', 0, 1, 'browser issue'),
(187, 'TKT-0000026', '01-20056-24', '01-20152-25', 3, 1, 3, 'connection', 'Cant open the website', 4, 1, '2026-04-16 09:07:52', '2026-04-16 09:04:07', NULL, '2026-05-05 04:58:55', 0, 1, 'reslved internet issue'),
(188, 'TKT-0000027', '01-20284-26', '00000003', 3, 1, 4, 'Di makasearch ng SI', 'kapg nagoopen ako nag eerror sya tulad ng sent ko sayo sa teams sir marc', 4, 1, '2026-04-17 01:47:46', '2026-04-16 09:25:06', NULL, '2026-04-17 01:47:46', 0, 1, 'Need to Switch roles in Netsuite to be able to search Sales Invoice'),
(189, 'TKT-0000028', '01-20295-26', '01-20152-25', 2, 1, 2, 'MS Teams Error', 'Nagloloko po yung Teams ayaw magload ng messages thanks po', 4, 1, '2026-04-17 03:52:46', '2026-04-17 03:00:28', NULL, '2026-05-05 04:58:55', 0, 1, 'relogged in MS accunt'),
(190, 'TKT-0000029', '01-19710-22', '01-20152-25', 16, 1, 1, 'REPLACEMENT OF BATTERY', 'Replacement of battery to set automatically the date & time once turn on the PC', 4, 1, '2026-04-17 09:32:23', '2026-04-17 09:30:03', NULL, '2026-05-05 04:58:55', 0, 1, 'replaced cmos battery'),
(191, 'TKT-0000030', '01-19710-22', '01-20152-25', 16, 1, 2, 'Software assistance', 'Assistance for preview details of documents', 4, 1, '2026-04-17 09:36:16', '2026-04-17 09:33:07', NULL, '2026-05-05 04:58:55', 0, 1, 'resolved issue'),
(192, 'TKT-0000031', '01-20152-25', '00000002', 8, 2, 3, 'Test Ticket .5', 'TEst', 4, 4, '2026-04-18 08:00:29', '2026-04-18 07:48:29', NULL, '2026-04-18 08:00:29', 0, 1, 'Resolved gamit ang Ubix HO 5th floor'),
(193, 'TKT-0000032', '02-20233-25', NULL, 4, 1, 6, 'galing 5th floor dapat to', 'dapat sa 5th floor HO wifi to', 4, 4, '2026-04-20 03:11:18', '2026-04-20 00:20:55', NULL, '2026-04-20 03:11:18', 0, 1, 'test ticket'),
(194, 'TKT-0000033', '01-19486-19', '01-20152-25', 3, 1, 2, 'COMPUTER HANG OR LAG', 'CANT OPEN THE DOCUMENTS AND CAN\'T SCAN.', 4, 1, '2026-04-20 07:04:35', '2026-04-20 02:58:35', NULL, '2026-05-05 04:58:55', 0, 1, 'Unblocked scanning from firewall'),
(195, 'TKT-0000034', '01-19677-21', '00000003', 4, 1, 4, 'NS- REPORT ', 'To customize report for VAT ', 4, 2, '2026-04-20 03:40:21', '2026-04-20 03:15:07', NULL, '2026-04-20 03:40:21', 0, 1, 'Edited the Amount (Transaction TAX Total) to Amount (Tax) in the Income Statement for VAT Filing Saved Search'),
(198, 'TKT-0000035', '012014925', '01-20152-25', 4, 1, 4, 'VENDOR CODE CREATION', 'Requesting for vendor code creation of ARCELI AZADA with TIN 747-047-079 ', 4, 1, '2026-04-20 03:40:10', '2026-04-20 03:17:16', NULL, '2026-05-05 04:58:55', 0, 1, 'Vendor Code created. kindly verify'),
(199, 'TKT-0000036', '012014925', '00000003', 4, 1, 4, 'PASSWORD RESET', 'Hello\n\nThe password for NetSuite user shaira.dayo@ubix.com.ph will expire soon in the following account(s):\n\nCompany Id	Company	      Days Before Expiration	   Account Type\n4815401	    U-Bix Corporation	     2	                              PRODUCTION\n\n\n*new password/s created always invalid', 4, 2, '2026-04-20 03:28:04', '2026-04-20 03:19:53', NULL, '2026-04-20 03:37:33', 0, 1, 'The password has been reset please use \n\nUbix@12345! as a temporary password'),
(201, 'TKT-0000038', '01-19473-19', NULL, 3, 1, 2, 'Microsoft app issue', 'Microsoft app issue', 4, 1, '2026-04-20 07:05:18', '2026-04-20 06:11:56', NULL, '2026-04-20 07:05:18', 0, 1, 'Signed in/activated ms account'),
(202, 'TKT-0000039', '07-19745-22', '00000003', 11, 3, 6, 'Request to add Sir Dale Lovely In MR TEAM ', 'Hi team, \n\npwede pa help sana ako ndi ko pa maaus ung Authenticator ko eh di ko mapasok ung admin console ng ms 365 \npasuyo nalang sana palagay si sir Dale lovely sa MR. TEAM request sya ni sir Larry \n\nthen penge nadin ako ng copy ng MR Team \nsalaamt ', 4, 2, '2026-04-20 06:51:19', '2026-04-20 06:47:27', NULL, '2026-04-20 06:51:19', 0, 1, 'Added Sir Dale Lovely on MR Team (mrteam@ubix.com.ph)'),
(203, 'TKT-0000040', '01-11413-02', NULL, 16, 1, 3, 'cannot print & scan due to full memory error', 'with error - cannot print & scan due to full memory error', 4, 1, '2026-04-20 07:06:19', '2026-04-20 07:05:09', NULL, '2026-04-20 07:06:19', 0, 1, 'Excel app crashed, resolved by restarting excel app'),
(204, 'TKT-0000041', '01-30648-20', '01-20152-25', 11, 3, 5, 'update on mr team group email', 'pls update the list of member in mrteam@ubix.com.ph\n pls add dale lovely\nthen remove john roque and dups corro', 4, 1, '2026-04-20 08:16:20', '2026-04-20 07:10:04', NULL, '2026-05-05 04:58:55', 0, 1, 'Added and removed stated members'),
(205, 'TKT-0000042', '01-20279-26', '01-20152-25', 4, 1, 7, 'abss support', 'replace signatory name in abss forms', 4, 1, '2026-04-20 08:13:01', '2026-04-20 07:49:13', NULL, '2026-05-05 04:58:55', 0, 1, 'done'),
(207, 'TKT-0000043', '013259625', NULL, 4, 1, 2, 'Google Chrome Unresponsive', 'Nagcrcrash Google Chrome', 4, 1, '2026-04-20 09:24:29', '2026-04-20 09:22:47', NULL, '2026-04-20 09:24:29', 0, 1, 'Updated the Google Chrome '),
(210, 'TKT-0000044', '01-20131-25', '00000003', 12, 3, 4, 'Request for the Visibility of TO# on Inventory Movement in Netsuite', 'I would like to request to view specific TO# during generation of UBIX INV: INVENTORY MOVEMENT file. Thank you', 4, 1, '2026-04-23 09:11:19', '2026-04-20 09:29:49', NULL, '2026-04-23 09:11:19', 0, 1, 'The Report can\'t display the TO# because of  Report Builder\'s limited options '),
(211, 'TKT-0000045', '01-11413-02', '01-20152-25', 16, 1, 2, 'scanning problem', 'I can\'t scan with error ', 4, 1, '2026-04-21 01:09:45', '2026-04-21 00:21:18', NULL, '2026-05-05 04:58:55', 0, 1, 'Unblocked scanning form firewall'),
(212, 'TKT-0000046', '01-20266-26', '01-20152-25', 4, 1, 4, 'Vendor Code Creation', 'JOHN MARVIN C. DE VERA - TIN: 650-440-047\n\n\nMARK ANGELO R. DE GUZMAN - TIN: 474-227-766\n', 4, 1, '2026-04-21 01:39:37', '2026-04-21 01:13:52', NULL, '2026-05-05 04:58:55', 0, 1, 'Created vendor code, kindly verify'),
(213, 'TKT-0000047', '01-19581-21', '00000003', 4, 1, 5, 'TICKET ISSUE', 'asdfghjkl', 4, 2, '2026-04-21 01:27:04', '2026-04-21 01:23:06', NULL, '2026-04-21 01:27:04', 0, 1, 'Pet Plans Ticketing test done'),
(214, 'TKT-0000048', '04-20193-25', '01-20152-25', 4, 1, 6, 'Request to Delete Previously Sent Email', 'request the deletion of the email I sent to all recipients, as it was incomplete', 4, 1, '2026-04-21 01:42:19', '2026-04-21 01:29:55', NULL, '2026-05-05 04:58:55', 0, 1, 'resolved'),
(215, 'TKT-0000049', '013259625', '01-20152-25', 4, 1, 2, 'Google Chrome Unresponsive', 'Nagcrcrash ', 4, 1, '2026-04-21 03:05:07', '2026-04-21 01:37:39', NULL, '2026-05-05 04:58:55', 0, 1, 're installed chrome'),
(216, 'TKT-0000050', '01-20279-26', '01-20152-25', 4, 1, 7, 'abss support', 'add Ms. Jonabelle Bulaquiño for signatory in abss forms', 4, 1, '2026-04-21 10:53:54', '2026-04-21 01:58:01', NULL, '2026-05-05 04:58:55', 0, 1, 'Done editing ABSS forms'),
(217, 'TKT-0000051', '01-20279-26', '01-20152-25', 4, 1, 4, 'netsuite account', 'pahingi daw access si maam belle sa netsuite', 4, 1, '2026-04-21 08:23:34', '2026-04-21 01:59:00', NULL, '2026-05-05 04:58:55', 0, 1, 'Netsuite Login Credentials:\n\njonabelle.bulaquinos@ubix.com.ph\nUbix@12345!'),
(218, 'TKT-0000052', '01-19456-19', '01-20152-25', 3, 1, 3, 'CAN\'T SCAN FROM MACHINE TO LOPTOP', 'unable to scan from km machine to my laptop using ftp. ', 4, 1, '2026-04-21 03:59:11', '2026-04-21 02:09:54', NULL, '2026-05-05 04:58:55', 0, 1, 'unblocked scanning from control panel firewall'),
(219, 'TKT-0000053', '01-30648-20', '00000003', 11, 3, 4, 'Save search request', 'Pls create a save seach for all customers, need all customers information are available (e.g. email address, revenue segment, ect) in the extraction, thanks.', 4, 1, '2026-04-21 06:12:21', '2026-04-21 03:35:45', NULL, '2026-04-21 06:12:21', 0, 1, 'Added Revenue Segment and emails for Billing, FSD, and Meter Reading'),
(220, 'TKT-0000054', '01-30426-23', '01-20152-25', 6, 1, 1, 'Printer Issue', 'Cannot print', 4, 1, '2026-04-21 03:54:42', '2026-04-21 03:51:42', NULL, '2026-05-05 04:58:55', 0, 1, 'checked network cable'),
(222, 'TKT-0000055', '01-20191-25', '00000003', 4, 1, 4, 'Request to add account on department section', 'Request to add account FINANCE & COMPLIANCE : INVENTORY ACCOUNTING on department section on NetSuite for accurate tagging.', 4, 1, '2026-04-21 06:55:37', '2026-04-21 03:54:03', NULL, '2026-04-21 06:55:37', 0, 1, 'Added the FINANCE & COMPLIANCE : INVENTORY ACCOUNTING in the Departments List'),
(223, 'TKT-0000056', '01-30426-23', '01-20152-25', 6, 1, 1, 'Scanning Issue', 'Document was scanned but nowhere to be found on scanned documents folder', 4, 1, '2026-04-21 07:00:38', '2026-04-21 05:06:57', NULL, '2026-05-05 04:58:55', 0, 1, 'Resolved'),
(224, 'TKT-0000057', '02-11808-14', '01-20152-25', 6, 1, 1, 'scanner issue', 'hindi makapag scan.', 4, 1, '2026-04-21 07:00:16', '2026-04-21 05:18:42', NULL, '2026-05-05 04:58:55', 0, 1, 'FTP Utility not running'),
(225, 'TKT-0000058', '02-19935-24', '01-20152-25', 4, 1, 7, 'abss support', 'request of access on the company file of affiliates .', 4, 1, '2026-04-21 09:15:21', '2026-04-21 06:59:16', NULL, '2026-05-05 04:58:55', 0, 1, 'Done'),
(226, 'TKT-0000059', '04-20193-25', '01-20152-25', 4, 1, 2, 'Outlook Group Email Inquiry', 'can\'t receive verification code using group email', 4, 1, '2026-04-21 07:42:37', '2026-04-21 07:38:27', NULL, '2026-05-05 04:58:55', 0, 1, 'Identified that group email cannot receive OTP code, but individual email can receive OTP code'),
(227, 'TKT-0000060', '01-30492-14', '01-20152-25', 3, 1, 2, 'cannot print', 'Cannot Print', 4, 1, '2026-04-21 09:26:55', '2026-04-21 08:58:12', NULL, '2026-05-05 04:58:55', 0, 1, 'Printing issue fixed'),
(228, 'TKT-0000061', '012023525', '00000003', 4, 1, 5, 'RESET EMAIL PASSWORD (donalyn.mendoza@ubix.com.ph)', 'Ms. Donalyn Mendoza forgot her outlook password', 4, 1, '2026-04-22 01:19:30', '2026-04-22 01:04:05', NULL, '2026-04-22 01:19:30', 0, 1, 'Password has been reset please use the temp password:\nUbix@123456!'),
(229, 'TKT-0000062', '01-19768-22', '00000003', 3, 1, 2, 'reset email password', 'reset email password', 4, 1, '2026-04-22 02:54:23', '2026-04-22 02:27:50', NULL, '2026-04-22 02:54:23', 0, 1, 'The password has been reset for lorie.baltar@ubix.com.ph\n\ntemp password: Ubix@123456!'),
(231, 'TKT-0000064', '01-32602-25', '00000003', 2, 1, 1, 'Scanning not working', 'Scanned documents cannot be found in the designated folder.', 4, 1, '2026-04-22 08:04:08', '2026-04-22 06:59:58', NULL, '2026-04-22 08:04:08', 0, 1, 'Changed the IP Address of User: MC in the Printer/Scanner to 192.168.3.160'),
(232, 'TKT-0000065', '01-20131-25', '07-19745-22', 12, 3, 3, 'Warehouse Custodian\'s PC can\'t connect to local network files', 'Warehouse Custodian\'s PC can\'t connect to local network files. He can\'t open MIP file.', 4, 1, '2026-04-24 01:43:49', '2026-04-22 09:05:29', NULL, '2026-04-24 01:43:49', 0, 1, 'Resolved'),
(233, 'TKT-0000066', '012014925', '01-20152-25', 4, 1, 4, 'NETSUITE ISSUE', 'having trouble logging in', 4, 1, '2026-04-23 00:48:22', '2026-04-23 00:42:30', NULL, '2026-05-05 04:58:55', 0, 1, 'Issue resolved'),
(234, 'TKT-0000067', '01-20191-25', '01-20152-25', 4, 1, 5, 'password reset', 'password reset for Ms. Shanne Causapin', 4, 1, '2026-04-23 00:52:26', '2026-04-23 00:43:50', NULL, '2026-05-05 04:58:55', 0, 1, 'Reset password to Ubix@12345!'),
(235, 'TKT-0000068', '012023525', '01-20152-25', 4, 1, 4, '(NETSUITE) CHANGE OF POSITION IN SIGNATORY', 'Please edit the position under my name from treasury supervisor to treasury assistant', 4, 1, '2026-04-23 02:08:36', '2026-04-23 02:03:25', NULL, '2026-05-05 04:58:55', 0, 1, 'done editing the form, kindly verify'),
(236, 'TKT-0000069', '01-20114-25', '00000003', 4, 1, 4, 'Print Preview in AP Voucher ', 'The lower section in the print preview of the APV--tabular breakdown of the transaction which typically includes line items, reference numbers, and particulars. However, the specific entries in this section are not legible in the print preview. ', 4, 1, '2026-04-23 03:48:57', '2026-04-23 03:43:20', NULL, '2026-04-23 03:48:57', 0, 1, 'Changed the Address format of the Vendor because of overlapping description that\'s why the table data are squished when printing'),
(237, 'TKT-0000070', '01-20250-26', '01-20152-25', 3, 1, 6, 'Cannot access scanner', 'Unable to access the scanner', 4, 1, '2026-04-23 07:55:55', '2026-04-23 06:43:03', NULL, '2026-05-05 04:58:55', 0, 1, 'FTP Utility Application not running'),
(238, 'TKT-0000071', '01-20114-25', '00000003', 4, 1, 4, 'EWT - DIFFERENT DEPARTMENT ', 'The EWT department column is different from the department tagged in the item/PO', 3, 1, NULL, '2026-04-23 07:39:33', NULL, '2026-05-04 03:20:48', 0, NULL, NULL),
(239, 'TKT-0000072', '01-20020-24', '01-20152-25', 4, 1, 1, 'Keyboard keys repair', 'The letter K keys is detached.', 4, 1, '2026-04-24 00:30:31', '2026-04-23 10:03:38', NULL, '2026-05-05 04:58:55', 0, 1, 'Fixed by reattaching the K key on April 23 2026 5:50 PM'),
(240, 'TKT-0000073', '01-19473-19', '01-20152-25', 3, 1, 1, 'Display issue', 'adjust monitor resolution', 4, 1, '2026-04-24 01:44:38', '2026-04-24 01:33:28', NULL, '2026-05-05 04:58:55', 0, 1, 'Changed monitor resolution'),
(241, 'TKT-0000074', '01-20295-26', '00000003', 2, 1, 6, 'Scanning docu sa printer', 'Hello po pwede po ba machange na yung name sa scanning from Bianca to Nicole sa printer di po ako maka scan kasi to my PC thank you', 4, 1, '2026-04-24 07:13:02', '2026-04-24 05:24:36', NULL, '2026-04-24 07:13:02', 0, 1, 'Configured the FTP and Renamed BIANCA into Nicole in the Printer/Scanner'),
(242, 'TKT-0000075', '01-20114-25', '00000003', 4, 1, 4, 'PRINT PREVIEW APV#54168 EWT', 'EWT is seen in the print preview of the APV when it should be zero', 4, 1, '2026-04-27 03:08:59', '2026-04-24 06:01:31', NULL, '2026-04-27 03:08:59', 0, 1, 'PDF template error the Admin fields of withholding tax should not display the PHP69.64 in the pdf print of APV000054168'),
(243, 'TKT-0000076', '04-20193-25', '00000003', 4, 1, 7, 'ABSS error', 'unable to open the ABSS', 4, 1, '2026-04-24 09:20:12', '2026-04-24 08:39:51', NULL, '2026-04-24 09:20:12', 0, 1, 'Restarted and Optimized the Bravo Best Food Company in the ABSS '),
(244, 'TKT-0000077', '012023525', '01-20152-25', 4, 1, 4, 'RESET NETSUITE PASSWORD (lara.cruz@ubix.com.ph)', 'Forgot the security question answer', 4, 1, '2026-04-27 01:03:15', '2026-04-27 00:30:41', NULL, '2026-05-05 04:58:55', 0, 1, 'New Password:\nUbix@12345!'),
(247, 'TKT-0000078', '01-20279-26', '01-20152-25', 4, 1, 7, 'cannot access chart of account in bravo best food abss', 'pahingi po access sa chart of accounts ng bravo best katulad nung ibang affi idodownload para kay maam belle.', 4, 1, '2026-04-27 01:08:32', '2026-04-27 00:34:29', NULL, '2026-05-05 04:58:55', 0, 1, 'Done. Kindly verify'),
(248, 'TKT-0000079', '01-20279-26', '01-20152-25', 4, 1, 7, 'cannot access abss', 'abss not working', 4, 1, '2026-04-27 03:08:13', '2026-04-27 01:34:47', NULL, '2026-05-05 04:58:55', 0, 1, 'Repaired application'),
(249, 'TKT-0000080', '011839111', '01-20152-25', 2, 1, 6, 'Cannot access attendance log', 'Not responding', 4, 1, '2026-04-27 05:00:33', '2026-04-27 03:49:38', NULL, '2026-05-05 04:58:55', 0, 1, 'Resolved'),
(250, 'TKT-0000081', '01-32615-26', '01-20152-25', 4, 1, 2, 'VPN installation', 'VPN installation to access ABSS outside HO', 4, 1, '2026-04-30 00:52:34', '2026-04-27 05:17:16', NULL, '2026-05-05 04:58:55', 0, 1, 'Installed VPN\nBelow are the Login Credentials:\nJonabelle\nUbix@12345!'),
(251, 'TKT-0000082', '01-20284-26', '01-20152-25', 16, 1, 8, 'Access for download in DocuVu', 'can\'t access for download in docuvu', 4, 1, '2026-04-27 07:28:26', '2026-04-27 06:47:30', NULL, '2026-05-05 04:58:55', 0, 1, 'Added permission to download documents'),
(252, 'TKT-0000083', '011965821', '01-20152-25', 8, 2, 6, 'REQUEST TO UNINSTALL WPS OFFICE APP', 'requesting to uninstall wps office app', 4, 1, '2026-04-27 08:20:42', '2026-04-27 08:17:56', NULL, '2026-05-05 04:58:55', 0, 1, 'Uninstalled WPS via anydesk'),
(254, 'TKT-0000085', '01-32615-26', '01-20152-25', 4, 1, 2, 'Cannot access one drive file, MS teams and outlook back up', 'Can\'t access the file created from previous email account', 4, 1, '2026-04-30 01:20:48', '2026-04-27 09:28:02', NULL, '2026-05-05 04:58:55', 0, 1, 'resolved'),
(255, 'TKT-0000086', '01-19710-22', '01-20152-25', 16, 1, 8, 'can\'t open my docuvu', 'Hmmm… can\'t reach this page\n192.168.5.9 took too long to respond\nTry:\n\nSearch the web for 192 168 5 9\nChecking the connection\nChecking the proxy and the firewall\nERR_CONNECTION_TIMED_OUT\n\nThe internet is okay but can\'t open my docuvu.', 4, 1, '2026-04-28 00:31:03', '2026-04-28 00:06:07', NULL, '2026-05-05 04:58:55', 0, 1, 'please temporarily use this link to access DocuVu:\nhttp://126.209.29.226/Docuvu/Default.aspx'),
(256, 'TKT-0000087', '02-19935-24', '01-20152-25', 4, 1, 1, 'PC won\'t turn on', 'Please check if pc is okay', 4, 1, '2026-04-28 02:23:12', '2026-04-28 02:20:13', NULL, '2026-05-05 04:58:55', 0, 1, 'System Unit was not plugged in'),
(257, 'TKT-0000088', '02-19935-24', '01-20152-25', 4, 1, 3, 'internet ', 'Internet of the pc is not working', 4, 1, '2026-04-28 02:23:34', '2026-04-28 02:20:51', NULL, '2026-05-05 04:58:55', 0, 1, 'LAN Cable was not plugged in properly'),
(258, 'TKT-0000089', '01-11561-02', '01-20152-25', 8, 2, 8, 'Docuvu', 'docuvu log in error', 4, 1, '2026-04-28 03:14:29', '2026-04-28 02:56:23', NULL, '2026-05-05 04:58:55', 0, 1, 'Password reset to \"Ubix@12345!\"'),
(259, 'TKT-0000090', '01-20279-26', '01-20152-25', 4, 1, 7, 'cannot access bbf in abss', 'login error in bbf', 4, 1, '2026-04-28 05:12:36', '2026-04-28 04:56:15', NULL, '2026-05-05 04:58:55', 0, 1, 'Resolved'),
(260, 'TKT-0000091', '011839111', '01-20152-25', 2, 1, 6, 'Cannot scan docs', 'cannot connect to the network', 4, 1, '2026-04-28 05:32:29', '2026-04-28 05:25:21', NULL, '2026-05-05 04:58:55', 0, 1, 'Unblocked scanner from firewall'),
(262, 'TKT-0000092', '04-20193-25', '01-20152-25', 4, 1, 1, 'PRINTER ISSUE', 'can\'t print', 4, 1, '2026-04-28 05:51:33', '2026-04-28 05:50:07', NULL, '2026-05-05 04:58:55', 0, 1, 'Resolved. Can print again'),
(263, 'TKT-0000093', '01-20284-26', '00000002', 16, 1, 6, 'REPLACE MS. LAILANIELYN IN OPF', 'Replace ms. lailanielyn in OPF so i can issue my OPF tru my name thanks.', 4, 1, '2026-04-28 08:09:01', '2026-04-28 06:12:42', NULL, '2026-04-28 08:09:01', 0, 1, 'Was able to transfer the name from Ms. Lailanielyn to Ms. Ana, and other approvers. '),
(264, 'TKT-0000094', '01-20159-25', '01-20152-25', 12, 3, 4, 'NO INVOICE NUMBER GENERATED', 'NO GENERATED INVOICE NUMBER FOR SO#53339 KNUTSEN', 4, 1, '2026-04-28 08:10:00', '2026-04-28 08:01:44', NULL, '2026-05-05 04:58:55', 0, 1, 'resolved'),
(265, 'TKT-0000095', '01-19843-23', '01-20152-25', 17, 2, 1, 'SCANNER ISSUE', 'Can\'t scan to printer', 4, 1, '2026-04-29 01:23:52', '2026-04-29 01:13:18', NULL, '2026-05-05 04:58:55', 0, 1, 'Unblocked scanner from pc firewall'),
(266, 'TKT-0000096', '01-11887-04', '01-20152-25', 17, 2, 3, 'Port network issue', 'It\'s always lost connection on network due to switching/change of IP address.', 4, 1, '2026-04-29 02:12:27', '2026-04-29 01:42:11', NULL, '2026-05-05 04:58:55', 0, 1, 'resolved issue'),
(267, 'TKT-0000097', '011839111', '01-20152-25', 2, 1, 3, 'CONNECTING IFPD TO WIFI', 'Help connect IFPD to wifi showroom', 4, 1, '2026-04-29 02:44:18', '2026-04-29 02:25:08', NULL, '2026-05-05 04:58:55', 0, 1, 'CONNECTED IFPD TO WIFI SHOWROOM'),
(268, 'TKT-0000098', '010001111', '00000003', 7, 2, 4, 'Changing of Tax Code to Zaro Rated', 'SI#000020740 - Changing of tax code from VAT Exempt Sales to Zero Rated Sales.', 4, 1, '2026-04-29 06:04:59', '2026-04-29 05:45:13', NULL, '2026-04-29 06:04:59', 0, 1, 'Changed the tax code from Vat Exempt to Zero Rate in the Expenses/Item line of SI#000020740'),
(269, 'TKT-0000099', '01-30450-16', '00000003', 2, 1, 6, 'No Notification on my MS Teams', 'No pop-up notifications are appearing on my Microsoft Teams, even when I receive new messages or activity updates.', 4, 1, '2026-04-29 07:11:45', '2026-04-29 06:30:18', NULL, '2026-04-29 07:11:45', 0, 1, 'The MS tab has frozen, so I created a new tab for a fresh Microsoft Teams session.'),
(270, 'TKT-0000100', '01-20080-24', '07-19745-22', 11, 3, 2, 'Netsuite ERROR ', 'automatic log out ', 4, 1, '2026-04-29 08:12:47', '2026-04-29 06:49:55', NULL, '2026-04-29 08:12:47', 0, 1, 'Refresh browser and clear cache '),
(271, 'TKT-0000101', '01-19710-22', '07-19745-22', 16, 3, 1, 'MOUSE HANG', 'Mouse hang', 4, 1, '2026-04-29 08:57:27', '2026-04-29 08:56:23', NULL, '2026-04-29 08:57:27', 0, 1, 'Unplug and plug mouse '),
(272, 'TKT-0000102', '012024126', '01-20152-25', 4, 1, 4, 'NETSUITE RESET', 'Password reset', 4, 1, '2026-04-30 00:53:07', '2026-04-30 00:42:33', NULL, '2026-05-05 04:58:55', 0, 1, 'Reset netsuite password to:\nUbix@12345!'),
(273, 'TKT-0000103', '01-20093-25', '07-19745-22', 10, 3, 6, 'date and time', 'The date and time in my computer are not updated.', 4, 1, '2026-04-30 00:50:14', '2026-04-30 00:48:13', NULL, '2026-04-30 00:50:14', 0, 1, 'adjust the time and date'),
(274, 'TKT-0000104', '12-29767-21', '00000003', 12, 3, 4, 'NO GENERATED DELIVERY RECEIPT NUMBER', 'Upon creating for dr, there\'s no generating delivery receipt reflected on system as well in printing', 4, 2, '2026-04-30 01:10:36', '2026-04-30 00:55:56', NULL, '2026-04-30 01:10:36', 0, 1, 'Resolved, DR series no. has been generated'),
(275, 'TKT-0000105', '01-18323-11', '07-19745-22', 11, 3, 1, 'KEYBOARD MALFUNCTION', 'Random Characters / Auto‑Typing', 4, 1, '2026-04-30 01:12:21', '2026-04-30 01:05:59', NULL, '2026-04-30 01:12:21', 0, 1, 'replace new keyboard '),
(276, 'TKT-0000106', '013261926', '01-20152-25', 5, 1, 6, 'Cannot access meta business suites', 'Needed help with getting access to meta business suites.', 4, 1, '2026-04-30 01:11:08', '2026-04-30 01:08:45', NULL, '2026-05-05 04:58:55', 0, 1, 'Granted access to meta'),
(277, 'TKT-0000107', '01-32603-25', '01-20152-25', 2, 1, 2, 'Installation of Microsoft Visio', 'I needed support for the installation of my Microsoft Visio. ', 4, 1, '2026-04-30 05:37:59', '2026-04-30 05:36:58', NULL, '2026-05-05 00:23:51', 0, 1, 'Installed Microsoft Visio onto device'),
(278, 'TKT-0000108', '012014925', '00000003', 4, 1, 4, 'VENDOR CODE CREATION', 'NAME: Red Kristofer Caridad, no TIN employee of PhilHealth Regional Office VII', 4, 1, '2026-04-30 06:53:43', '2026-04-30 06:48:29', NULL, '2026-04-30 06:53:43', 0, 1, 'Vendor Code has been Created\n\nVC002638 Red Kristofer Caridad PhilHealth Regional Office VII'),
(279, 'TKT-0000109', '01-20191-25', '00000003', 4, 1, 4, 'Add account title on NetSuite', '700100007 - Gain/loss on sale of property and equipment\n \n700100008 - Gain/loss on sale of investment properties\n \n700100009 - Gain/loss on sales of shares investment\n ', 4, 1, '2026-04-30 09:23:34', '2026-04-30 07:02:42', NULL, '2026-04-30 09:23:34', 0, 1, 'The accounts have been created\n\n700100008\nGain/loss on sale of investment properties\n700100007\nGain/loss on sale of property and equipment\n700100009\nGain/loss on sales of shares investment'),
(280, 'TKT-0000110', '01-20266-26', '00000003', 4, 1, 4, 'Vendor Code Creation', 'BLUEHIVE MDS EVENTS INCORPORATED - TIN:010312-377-00000', 4, 2, '2026-04-30 09:33:06', '2026-04-30 09:27:59', NULL, '2026-04-30 09:33:06', 0, 1, 'Vendor Code has been created\n\nVC002639 BLUEHIVE MDS EVENTS INCORPORATED'),
(281, 'TKT-0000111', '01-20093-25', NULL, 10, 3, 2, 'Outlook login', 'I can\'t login to my outlook account', 4, 1, '2026-05-04 00:27:27', '2026-05-04 00:18:58', NULL, '2026-05-04 00:27:27', 0, 1, 'Correct the time and date of the PC '),
(282, 'TKT-0000112', '01-20114-25', '01-20152-25', 4, 1, 3, 'No Internet Connection', 'connected but no internet connection', 4, 1, '2026-05-04 00:42:40', '2026-05-04 00:41:36', NULL, '2026-05-05 04:58:55', 0, 1, 'Fixed the conflict on IP address'),
(286, 'TKT-0000113', '01-20093-25', NULL, 10, 3, 3, 'MS Teams', 'I can\'t open my MS teams', 4, 1, '2026-05-04 01:09:40', '2026-05-04 01:07:35', NULL, '2026-05-04 01:09:40', 0, 1, 'Done clearing cookies and caches'),
(289, 'TKT-0000114', '01-20057-24', '07-19745-22', 11, 3, 4, 'cant use netsuite', 'Please reset authenticator on my netsuite account ', 4, 1, '2026-05-04 03:55:53', '2026-05-04 01:11:36', NULL, '2026-05-04 03:55:53', 0, 1, 'Reset the Password and authentication of the user '),
(293, 'TKT-0000115', '01-32602-25', '01-20152-25', 2, 1, 6, 'Images in the email do not appear.', 'Images in the email do not appear.', 4, 1, '2026-05-04 01:59:20', '2026-05-04 01:14:29', NULL, '2026-05-05 04:58:55', 0, 1, 'Click trust sender to load image'),
(299, 'TKT-0000116', '01-20278-26', '07-19745-22', 11, 3, 5, 'CANNOT RECEIVE E-INVOICING EMAIL ', 'hindi po ako maka receive ng reply email regarding po sa e-invoicing na email', 4, 1, '2026-05-05 00:38:07', '2026-05-04 01:18:12', NULL, '2026-05-05 00:38:07', 0, 1, 'join her to the email group\n'),
(300, 'TKT-0000117', '01-20229-25', '01-20152-25', 4, 1, 6, 'ebir form update to version 7.9.6', 'ebir form update from version 7.9.5 to version 7.9.6', 4, 1, '2026-05-04 02:49:27', '2026-05-04 01:47:31', NULL, '2026-05-05 04:58:55', 0, 1, 'Updated eBIR'),
(301, 'TKT-0000118', '01-20072-24', '07-19745-22', 11, 3, 8, 'Cant log in to Docuvu ', 'My Account is expired', 4, 1, '2026-05-04 03:15:38', '2026-05-04 03:13:39', NULL, '2026-05-04 07:46:53', 0, 1, 'Adjust the expiration date of the account '),
(310, 'TKT-0000119', '012014925', '00000003', 4, 1, 4, 'VENDOR CODE CREATION', 'AMADEO Q. MOSLARES II, no TIN Istana Overseas Manpower Services Inc employee', 4, 2, '2026-05-05 01:25:02', '2026-05-05 00:40:39', NULL, '2026-05-05 03:48:28', 0, 1, 'VC002641 AMADEO Q MOSLARES II \n\nVendor Code Created');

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
(119, 192, 1, NULL, '5th floor reply ko', '2026-04-18 08:00:02'),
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
(137, 280, 1, NULL, 'VC002639 BLUEHIVE MDS EVENTS INCORPORATED', '2026-04-30 09:32:50');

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
(29, '00000003', 'Nathaniel', 'Talag', 'Programmer', 2, 1, 2, 'itsupport2@ubix.com.ph', '1234', 1, '2026-03-02 08:47:49', '2026-03-17 08:16:57'),
(33, '01-30469-24', 'Bon', 'Bidan', 'MIS Manager', 1, 1, 1, 'demetrio.bidan@ubix.com.ph', 'M1s@dm1n', 1, '2026-03-16 09:17:24', '2026-03-17 00:15:08'),
(34, '01-20152-25', 'Marcus', 'Sausa', 'IT Support', 1, 1, 2, 'marcus.sausa@ubix.com.ph', 'ballIslife_24', 0, '2026-03-16 09:20:48', '2026-05-04 08:08:25'),
(35, '01-20198-25', 'Elijah Luis', 'Mayrina', 'Programmer', 1, 1, 2, 'elijah.mayrina@ubix.com.ph', 'Ubix@12345!', 0, '2026-03-17 05:18:11', '2026-05-04 08:08:43'),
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
(85, '123123123', 'Ako Si', 'Test', 'test', 1, 1, 3, 'test@gmail.com', '1', 1, '2026-04-20 07:53:38', '2026-04-30 02:49:16'),
(90, '013259625', 'John Matthew', 'Hilbero', 'FP&A', 4, 1, 3, 'jm.hilbero@ubix.com.ph', 'delasalleuniversity', 1, '2026-04-20 09:21:45', '2026-04-20 09:21:45'),
(91, '01-20266-26', 'MARLON', 'PEPITO', 'ACCOUNTS PAYABLE', 4, 1, 3, 'marlon.pepito@ubix.com.ph', 'Finance@12345', 1, '2026-04-21 01:12:30', '2026-04-21 01:12:30'),
(92, '01-19581-21', 'Winnalyn', 'Burgos', 'Team Leader', 17, 2, 3, 'winnalyn.burgos@ubix.com.ph', 'Wengmarvin22.', 1, '2026-04-21 01:20:01', '2026-04-21 01:20:01'),
(93, '04-20193-25', 'Psalm', 'Sernat', 'Accounting Assistant', 4, 1, 3, 'psalm.sernat@ubix.com.ph', '1234', 1, '2026-04-21 01:22:46', '2026-04-29 07:22:14'),
(94, '01-20069-24', 'EMANUEL', 'SAEZ', 'ACCOUNT EXECUTIVE', 3, 1, 3, 'emanuel.saez@ubix.com.ph', 'UBIX1905541', 1, '2026-04-21 01:25:36', '2026-04-21 01:25:36'),
(95, '01-20191-25', 'Melody', 'Mendoza', 'Accounting Assistant', 4, 1, 3, 'melody.mendoza@ubix.com.ph', 'Melody9172', 1, '2026-04-21 03:46:38', '2026-04-21 03:46:38'),
(96, '01-30426-23', 'Rachelle', 'Lastimoza', 'EA', 6, 1, 3, 'rachelle.lastimoza@ubix.com.ph', 'Ubix123$$', 1, '2026-04-21 03:50:56', '2026-04-21 03:50:56'),
(97, '02-11808-14', 'JULIE', 'DETOYATO', 'PARALEGAL', 6, 1, 3, 'legaldocs@ubix.com.ph', 'Ewcc_04212026', 1, '2026-04-21 05:17:46', '2026-04-21 05:17:46'),
(99, '012023525', 'LARA JOY', 'CRUZ', 'TREASURY ASSISTANT', 4, 1, 3, 'lara.cruz@ubix.com.ph', 'Quaker77!', 1, '2026-04-22 01:01:59', '2026-04-22 01:01:59'),
(100, '01-19768-22', 'Ma. Lorie Mae', 'Baltar', 'Assistant Analyst / Telemarketer', 3, 1, 3, 'satelemarketing02@ubix.com.ph', 'Sadmin@25', 1, '2026-04-22 02:25:24', '2026-04-22 02:25:24'),
(101, '01-2011325', 'Aaron', 'Camacho', 'CSO ', 3, 1, 3, 'aaron.camacho@ubix.com.ph', 'TheRealWorld69$', 1, '2026-04-22 03:32:18', '2026-04-22 03:32:18'),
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
(115, '01-20093-25', 'Vinz', 'Oliveros', 'Materials Analyst', 10, 3, 3, 'vinz.oliveros@ubix.com.ph', 'MMDepartment_123', 1, '2026-04-30 00:46:05', '2026-04-30 00:46:05'),
(116, '12-29767-21', 'JEAN', 'ALIBAN', 'TRANSPORT ASSISTANT', 12, 3, 3, 'jean.aliban@ubix.com.ph', 'Ubixsucatplant25', 1, '2026-04-30 00:52:59', '2026-04-30 00:52:59'),
(117, '013261926', 'Trevin Zade ', 'Lopez', 'Management Trainee', 5, 1, 3, 'trevin.lopez@ubix.com.ph', 'Tr3v1nl0p3z', 1, '2026-04-30 01:07:36', '2026-04-30 01:07:36'),
(118, '01-20278-26', 'JESZA', 'PACALA', 'BILLING SPECIALIST', 11, 3, 3, 'jesza.pacala@ubix.com', 'Ubix@12345', 1, '2026-05-04 01:13:50', '2026-05-04 01:13:50'),
(119, '01-20229-25', 'Mary Joy', 'Bugarin', 'Tax Assistant', 4, 1, 3, 'maryjoy.bugarin@ubix.com.ph', 'Heisable@19', 1, '2026-05-04 01:40:18', '2026-05-04 01:40:18'),
(120, '01-20072-24', 'Racquel', 'Dasigan', 'Inventory Analyst', 11, 3, 3, 'racquel.dasigan@ubix.com.ph', ' R4cQU3L-1234', 1, '2026-05-04 03:08:35', '2026-05-04 03:08:35'),
(121, '012001424', 'jenina mae', 'jumaquio', 'Inventory Accounting', 11, 3, 3, 'Jeninamae.Jumaquio@ubix.com.ph', 'Jeninamae14*', 1, '2026-05-04 03:30:21', '2026-05-04 03:30:21');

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
  MODIFY `ticket_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=311;

--
-- AUTO_INCREMENT for table `ticket_messages`
--
ALTER TABLE `ticket_messages`
  MODIFY `message_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=138;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=122;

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
