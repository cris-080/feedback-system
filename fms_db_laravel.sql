-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 06, 2026 at 02:33 PM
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
-- Database: `fms_db_laravel`
--

-- --------------------------------------------------------

--
-- Table structure for table `account`
--

CREATE TABLE `account` (
  `user_id` int(11) NOT NULL,
  `firstname` varchar(100) NOT NULL,
  `lastname` varchar(100) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `role` varchar(50) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'Active',
  `suspension_reason` text DEFAULT NULL,
  `role_id` int(11) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `is_root` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1,
  `last_login` datetime DEFAULT NULL,
  `department_id` int(11) DEFAULT NULL,
  `position` varchar(255) DEFAULT NULL,
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL,
  `two_factor_secret` text DEFAULT NULL,
  `two_factor_recovery_codes` text DEFAULT NULL,
  `two_factor_confirmed_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `account`
--

INSERT INTO `account` (`user_id`, `firstname`, `lastname`, `username`, `password_hash`, `email`, `role`, `status`, `suspension_reason`, `role_id`, `remember_token`, `is_root`, `is_active`, `last_login`, `department_id`, `position`, `updated_at`, `deleted_at`, `two_factor_secret`, `two_factor_recovery_codes`, `two_factor_confirmed_at`) VALUES
(1, 'Super', 'Admin', 'superadmin', '$2y$12$q1p1f2Gxhbb/9x6yG.cWAONdmSbyiqTGdPdukwlVbuLBRz2g96mB2', 'admin@clsu.edu.ph', 'SuperAdmin', 'Active', NULL, 1, 'RYR8eWF7NB0jrIJ7zi8rPkEB6M5JQyx5hFy28gJXaOv15ojYp6wjjum1jtaW', 0, 1, NULL, NULL, NULL, '2026-12-05 23:14:07', NULL, 'eyJpdiI6IjVkV0ZwdXQ4MC9kWlc5N1RjeFBhdXc9PSIsInZhbHVlIjoiRkxIaWR0L3p5MWZKU2t0RmJNSTNQU05VSU9idkd0VlkvdjhYeUt0ZXBWalBodXh1S1FRU1plZktwczFKMWtGbCIsIm1hYyI6ImZkNGFjYjdmZDE4ZTg4ZjRlYmQ2YzhkYjhmOTM2YmRjY2I4MjM2YTdkYWE4YzBiNzkwYWJiMDIxYTVkYWIyZDYiLCJ0YWciOiIifQ==', '[\"$2y$12$YsR8hmL4bFSOdIsCrcLJtuRn0Cu3au3KmsgjvjbGh4n3uFaG83PuC\",\"$2y$12$tvj3wFjvKo.m4rdsTo86yOWhZZvMMBmmP4gOMofRiF\\/SP4Nupqaxa\",\"$2y$12$V1.2H03srEOdS3Po4cc7AuaebDDOIyXbA.k2ZGloOxcx9Ey7c.SdO\",\"$2y$12$rCHNKmxxNP8tDrQeDwcBpezrw8bBxARlkM\\/Z7Qz9RDY\\/lB6W6oqD2\",\"$2y$12$32b8dU9QR8M8QkMFZkXrFuvDO3PaPX\\/5aoLFtOrhFjwFsUXu.\\/L7m\",\"$2y$12$tPAbZijUqiNz9mBtqjYs6OeUC8FsZi1EkmwyALCg9knzwF7OfdV2K\",\"$2y$12$GaR8VeptokOUxKri64VUi.ahJ.I8y1vvTKZjXER.67qrFGsAfzuRW\",\"$2y$12$ZhQq.EkRu1MiO2gHyorPQux4b.Fiwyi1meOPXI1fSrdLQ1yK9sSqS\"]', '2026-12-02 19:40:51'),
(6, 'Alex', 'Sinder', 'alexsinder', '$2y$12$9bWjr38XvRcrmbYwrx51GOoLP5tcBp0c2YCTNc.ww6XRTP1j77uVa', 'alexsinder@gmail.com', 'Feedback Committee', 'Active', NULL, 2, NULL, 0, 1, NULL, NULL, NULL, '2026-12-03 16:24:58', NULL, 'eyJpdiI6InVPK2N2YkRoZzM4NEk5RmdDR05nWWc9PSIsInZhbHVlIjoiOXo1RVpvdEI5ZmJJa0VRVi9wdDZwcllMb0twak9GNG9HVnE4MGtDTUFwRnZJUTBGMW9BYnhzUWYrVnZkR2kyeiIsIm1hYyI6Ijc1YjMwY2MyNGU0MWU1ZjI2MDU2MTU5OWE4MmEwYmIwODI4NzUwMDNkY2EyODM4ZmM2MWY1ZTAzY2VmYzQ0YmUiLCJ0YWciOiIifQ==', '[\"$2y$12$ibsi2v417LzcRRxBYNFNqegZlnFnwO6AnP2uYmp5m\\/dQCflZxkd8m\",\"$2y$12$EVtld7gwyQZbuNhfGpCUqeQdgGxQuTuoQuUSJCmj8kohYDnbi\\/dWC\",\"$2y$12$pvuVzA4lwg4F3JNXGbCYeOSKzl0iKMLRY9HO9CoSsEEqFajo0PFT2\",\"$2y$12$fke29prnxM39HV\\/A5PVtpOl29IiJJ182TYZ1yOs.gSVgAxFFqXr2q\",\"$2y$12$g.Ajm2nAVKXuwy4flOOnXuNszr5uZ0qBm3ulc4H2JJZMyLSDWnD7W\",\"$2y$12$rGJymgSoZRKa5ch52jKQxui16SVil.ocoTJWmQvvbtr4tO4vKXAz6\",\"$2y$12$82OF8jSvkHOTT3sGCN76CO0eiqnZAoeJkiS1bEaORB\\/vKmwWY4Kri\",\"$2y$12$kmFTPrv4Fa8wnU0rhTrj7.cQxXmVNfLD0z6HElW9BI9el6HpUIbbq\"]', '2026-12-03 00:24:54'),
(8, 'Christian', 'Raguindin', 'christian', '$2y$12$sOrzEWO/K6w7VdVXTQs3ReKXaHSZ2vVu/hG/ITf72jIRzYl9hYQLq', 'grandrooster087@gmail.com', 'SuperAdmin', 'Active', NULL, 1, NULL, 0, 1, NULL, NULL, NULL, '2026-12-03 16:38:50', NULL, NULL, NULL, NULL),
(13, 'Jin', 'Kazama', 'jinkazama', '$2y$12$UWMkokJeC.wuCXZx4Zm/q.GlaamaXo6FjqG.iqp22NtsdMkz4KNyS', 'jin@gmail.com', 'Focal Person', 'Active', NULL, 3, NULL, 0, 1, NULL, NULL, NULL, '2026-11-25 18:19:06', '2026-11-25 02:19:06', NULL, NULL, NULL),
(14, 'Rose', 'Smith', 'rosesmith', '$2y$12$yGTz2VWRBt1WyUG6R/nUuuAK5pN9KB1tIeRyvtx3gD3Q6KfNgdwD2', 'smith@gmail.com', 'Focal Person', 'Active', NULL, 3, NULL, 0, 1, NULL, NULL, NULL, '2026-11-25 15:34:27', '2026-09-29 00:28:32', NULL, NULL, NULL),
(15, 'Christian', 'Raguindin', 'christian23', '$2y$12$ylM1u39CxvilpmjAGQjGy.TgottOqlLLmLsixRMkv8ELUlWv5emCK', 'christian.raguindin@clsu2.edu.ph', 'Focal Person', 'Active', NULL, 3, NULL, 0, 1, NULL, 4, NULL, '2026-12-02 13:28:53', NULL, NULL, NULL, NULL),
(16, 'Christian', 'Raguindin', 'christian1234', '$2y$12$2Zl5cug1PLbf0GUWsN8wnO.d7BL8imeJdkG9Wux4YsVQWc2a0a0Sa', 'cris@gmail.com', 'Focal Person', 'Active', NULL, 3, NULL, 0, 1, NULL, 2, NULL, '2026-11-25 19:42:02', '2026-11-25 03:42:02', NULL, NULL, NULL),
(17, 'Jenny', 'Rim', 'jenrim', '$2y$12$OBBlOQ1.eTesZKw2hKHviuMdu98SS2RlWVQdi3FoRl5QvMkvWfHrG', 'jen@gmail.com', 'Focal Person', 'Active', NULL, 3, NULL, 0, 1, NULL, 3, NULL, '2026-11-26 09:03:28', NULL, NULL, NULL, NULL),
(18, 'Jane', 'Smoth', 'janesmoth', '$2y$12$wqz3iIHzvvpbwq8oORZGpuJzQ6zPQ9LwRUFzijp00Dowx7ype0gJ.', 'janes@gmail.com', 'Focal Person', 'Active', NULL, 3, NULL, 0, 1, NULL, 2, NULL, '2026-11-25 19:42:08', NULL, NULL, NULL, NULL),
(19, 'Mark', 'Lim', 'marklim', '$2y$12$.tYWLxrKX0CtKG26rqeC1OkO4ENz8aCciE84eXFlg9hNE7RrJiKRW', 'mark@gmail.com', 'Focal Person', 'Active', NULL, 3, NULL, 0, 1, NULL, 5, NULL, '2026-11-26 13:05:05', NULL, NULL, NULL, NULL),
(20, 'Test', 'Subject', 'testsubject', '$2y$12$LwsI8wJ84PuLPa195cyP9uGVA/M9M0MJaKXfW0AzP07bpyF0p25yC', 'tst@gmail.com', 'Focal Person', 'Active', NULL, 3, NULL, 0, 1, NULL, 6, NULL, '2026-11-26 13:12:35', NULL, NULL, NULL, NULL),
(21, 'John', 'Dungon', 'jonhnd', '$2y$12$D./AROW5Da32TfJO.vLI7.WxKJEb0pFBAw9V0ej0z9mzir.eKDpaW', 'johnn@gmail.com', 'Focal Person', 'Active', NULL, 3, NULL, 0, 1, NULL, 7, NULL, '2026-11-26 14:24:27', NULL, NULL, NULL, NULL),
(22, 'testdept', 'tttt', 'tttt', '$2y$12$LN0mJz1WSHaRjx3zLd6iKuuWR/X.FqBquIJc8IwAQ8GPKqxrqraQu', 'gagfquvfq@gmail.com', 'Focal Person', 'Active', NULL, 3, NULL, 0, 1, NULL, 8, NULL, '2026-11-29 01:23:57', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `admin_requests`
--

CREATE TABLE `admin_requests` (
  `request_id` bigint(20) UNSIGNED NOT NULL,
  `admin_id` int(11) NOT NULL,
  `recipient` varchar(50) NOT NULL DEFAULT 'SuperAdmin',
  `target_department_id` bigint(20) UNSIGNED DEFAULT NULL,
  `request_type` varchar(255) NOT NULL,
  `priority` varchar(20) NOT NULL DEFAULT 'Normal',
  `due_date` date DEFAULT NULL,
  `details` text NOT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'Pending',
  `remarks` text DEFAULT NULL,
  `fp_response` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `is_cleared_by_superadmin` tinyint(1) NOT NULL DEFAULT 0,
  `is_notified_superadmin` tinyint(1) NOT NULL DEFAULT 0,
  `is_cleared_by_committee` tinyint(1) NOT NULL DEFAULT 0,
  `is_cleared_by_focal` tinyint(1) NOT NULL DEFAULT 0,
  `is_notified_committee` tinyint(1) NOT NULL DEFAULT 0,
  `is_notified_focal` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_requests`
--

INSERT INTO `admin_requests` (`request_id`, `admin_id`, `recipient`, `target_department_id`, `request_type`, `priority`, `due_date`, `details`, `status`, `remarks`, `fp_response`, `created_at`, `updated_at`, `is_cleared_by_superadmin`, `is_notified_superadmin`, `is_cleared_by_committee`, `is_cleared_by_focal`, `is_notified_committee`, `is_notified_focal`) VALUES
(1, 17, 'SuperAdmin', NULL, 'Technical Support', 'Normal', NULL, 'testing', 'Approved', NULL, NULL, '2026-11-25 08:37:11', '2026-11-25 08:37:27', 0, 0, 0, 0, 0, 0),
(2, 17, 'SuperAdmin', NULL, 'Technical Support', 'Normal', NULL, 'test', 'Rejected', 'test', NULL, '2026-11-25 08:38:24', '2026-11-25 08:38:32', 0, 0, 0, 0, 0, 0),
(3, 6, 'SuperAdmin', NULL, 'Account Creation', 'Normal', NULL, 'dgfdgd', 'Pending', NULL, NULL, '2026-11-25 17:16:50', '2026-11-25 17:39:31', 0, 1, 0, 0, 0, 0),
(4, 6, 'Focal Person', 3, 'Harassment Follow-up', 'Normal', '2026-11-30', 'test', 'Closed', 'ljlj', 'test', '2026-11-25 17:35:50', '2026-11-29 06:32:56', 0, 0, 0, 0, 0, 0),
(5, 6, 'Focal Person', 3, 'Report Clarification', 'Normal', '2026-11-30', 'jkjhvhgv', 'Closed', 'fwfw', 'jhvjhvhgcvg', '2026-11-29 06:35:23', '2026-12-01 22:03:09', 0, 0, 1, 0, 1, 0),
(6, 17, 'Feedback Committee', NULL, 'Compliance Review', 'Normal', NULL, 'fwfwfw', 'Approved', NULL, NULL, '2026-11-29 06:37:02', '2026-12-02 00:19:49', 0, 0, 1, 0, 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `approved_report_distribution`
--

CREATE TABLE `approved_report_distribution` (
  `distribution_id` int(11) NOT NULL,
  `recipient_type` varchar(100) DEFAULT NULL,
  `distribited_at` datetime DEFAULT NULL,
  `report_id` int(11) DEFAULT NULL,
  `recipient_user_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `log_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `action` varchar(255) NOT NULL,
  `module` varchar(255) NOT NULL,
  `details` text DEFAULT NULL,
  `ip_address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_cleared_by_superadmin` tinyint(1) NOT NULL DEFAULT 0,
  `is_cleared_by_committee` tinyint(1) NOT NULL DEFAULT 0,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`log_id`, `user_id`, `action`, `module`, `details`, `ip_address`, `created_at`, `is_cleared_by_superadmin`, `is_cleared_by_committee`, `deleted_at`) VALUES
(1, 1, 'Created', 'Departments', 'Created new department: ehgwegh.', '127.0.0.1', '2026-11-25 02:17:34', 1, 1, '2026-11-28 07:48:32'),
(2, 1, 'Created', 'Departments', 'Created new department: Management Information Systems Office.', '127.0.0.1', '2026-11-25 02:18:48', 1, 1, '2026-11-28 07:48:32'),
(3, 1, 'Archived', 'Departments', 'Archived department: ehgwegh.', '127.0.0.1', '2026-11-25 02:18:53', 1, 1, '2026-11-28 07:48:32'),
(4, 1, 'Archived', 'Accounts', 'Archived Focal Person account: jin@gmail.com.', '127.0.0.1', '2026-11-25 02:19:06', 1, 1, '2026-11-28 07:48:32'),
(5, 1, 'Updated', 'Accounts', 'Updated Focal Person account for Christian Raguindin (cris@gmail.com).', '127.0.0.1', '2026-11-25 02:19:26', 1, 1, '2026-11-28 07:48:32'),
(6, 1, 'Created', 'Form Builder', 'Created a new Non-CC form blueprint: FEEDBACK FORM.', '127.0.0.1', '2026-11-25 02:19:44', 1, 1, '2026-11-28 07:48:32'),
(7, 1, 'Published', 'Forms', 'Published Non-CC form (ID: 1) and archived the previously active version.', '127.0.0.1', '2026-11-25 02:19:48', 1, 1, '2026-11-28 07:48:32'),
(8, 1, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-25 03:39:51', 1, 1, '2026-11-28 07:48:32'),
(9, 18, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 03:39:55', 1, 1, '2026-11-28 07:48:32'),
(10, 18, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-25 03:40:29', 1, 1, '2026-11-28 07:48:32'),
(11, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 03:40:33', 1, 1, '2026-11-28 07:48:32'),
(12, 8, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 03:41:08', 1, 1, '2026-11-28 07:48:32'),
(13, 8, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-25 03:41:54', 1, 1, '2026-11-28 07:48:32'),
(14, 1, 'Archived', 'Accounts', 'Archived Focal Person account: cris@gmail.com.', '127.0.0.1', '2026-11-25 03:42:02', 1, 1, '2026-11-28 07:48:32'),
(15, 1, 'Updated', 'Accounts', 'Updated Focal Person account for Jane Smoth (janes@gmail.com).', '127.0.0.1', '2026-11-25 03:42:08', 1, 1, '2026-11-28 07:48:32'),
(16, 18, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 03:42:14', 1, 1, '2026-11-28 07:48:32'),
(17, 18, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-25 05:41:19', 1, 1, '2026-11-28 07:48:32'),
(18, 18, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 05:55:40', 1, 1, '2026-11-28 07:48:32'),
(19, 1, 'Created', 'Departments', 'Created new department: Office of Students Affairs.', '127.0.0.1', '2026-11-25 06:05:06', 1, 1, '2026-11-28 07:48:32'),
(20, 1, 'Updated', 'Accounts', 'Updated Focal Person account for Christian Raguindin (grandrooster087@gmail.com).', '127.0.0.1', '2026-11-25 06:05:33', 1, 1, '2026-11-28 07:48:32'),
(21, 1, 'Updated', 'Accounts', 'Updated Focal Person account for Christian Raguindin (grandrooster087@gmail.com).', '127.0.0.1', '2026-11-25 06:05:47', 1, 1, '2026-11-28 07:48:32'),
(22, 8, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 06:08:39', 1, 1, '2026-11-28 07:48:32'),
(23, 1, 'Created', 'Form Builder', 'Created a new Non-CC form blueprint: FEEDBACK FORM.', '127.0.0.1', '2026-11-25 06:09:07', 1, 1, '2026-11-28 07:48:32'),
(24, 1, 'Published', 'Forms', 'Published Non-CC form (ID: 2) and archived the previously active version.', '127.0.0.1', '2026-11-25 06:09:19', 1, 1, '2026-11-28 07:48:32'),
(25, 1, 'Created', 'Departments', 'Created new department: Office of Admission.', '127.0.0.1', '2026-11-25 07:10:56', 1, 1, '2026-11-28 07:48:32'),
(26, 1, 'Updated', 'Accounts', 'Updated Focal Person account for Jenny Rim (jen@gmail.com).', '127.0.0.1', '2026-11-25 07:15:47', 1, 1, '2026-11-28 07:48:32'),
(27, 8, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-25 07:16:13', 1, 1, '2026-11-28 07:48:32'),
(28, 17, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 07:16:24', 1, 1, '2026-11-28 07:48:32'),
(29, 1, 'Updated', 'Accounts', 'Updated SuperAdmin account for Christian Raguindin (grandrooster087@gmail.com).', '127.0.0.1', '2026-11-25 07:17:08', 1, 1, '2026-11-28 07:48:32'),
(30, 17, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-25 08:23:51', 1, 1, '2026-11-28 07:48:32'),
(31, 18, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 08:23:57', 1, 1, '2026-11-28 07:48:32'),
(32, 18, 'Created', 'Local Reports', 'Generated new departmental report: Management Information Systems Office - Nov 01, 2026 - Nov 30, 2026', '127.0.0.1', '2026-11-25 08:24:31', 1, 1, '2026-11-28 07:48:32'),
(33, 1, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-25 08:25:22', 1, 1, '2026-11-28 07:48:32'),
(34, 6, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 08:25:26', 1, 1, '2026-11-28 07:48:32'),
(35, 18, 'Submitted', 'Local Reports', 'Submitted report ID 1 to the Feedback Committee.', '127.0.0.1', '2026-11-25 08:25:51', 1, 1, '2026-11-28 07:48:32'),
(36, 18, 'Recalled', 'Local Reports', 'Recalled report ID 1 from the Feedback Committee.', '127.0.0.1', '2026-11-25 08:27:23', 1, 1, '2026-11-28 07:48:32'),
(37, 6, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-25 08:27:43', 1, 1, '2026-11-28 07:48:32'),
(38, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 08:27:47', 1, 1, '2026-11-28 07:48:32'),
(39, 18, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-25 08:28:03', 1, 1, '2026-11-28 07:48:32'),
(40, 17, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 08:28:12', 1, 1, '2026-11-28 07:48:32'),
(41, 1, 'Updated', 'Accounts', 'Updated Focal Person account for Jane Smoth (janes@gmail.com).', '127.0.0.1', '2026-11-25 08:28:59', 1, 1, '2026-11-28 07:48:32'),
(42, 17, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-25 08:29:27', 1, 1, '2026-11-28 07:48:32'),
(43, 17, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 08:29:35', 1, 1, '2026-11-28 07:48:32'),
(44, 1, 'Updated', 'Accounts', 'Updated Focal Person account for Jenny Rim (jen@gmail.com).', '127.0.0.1', '2026-11-25 08:29:55', 1, 1, '2026-11-28 07:48:32'),
(45, 17, 'Created', 'Admin Requests', 'Submitted a Technical Support request to SuperAdmin (ID: ).', '127.0.0.1', '2026-11-25 08:37:11', 1, 1, '2026-11-28 07:48:32'),
(46, 1, 'Approved', 'Admin Requests', 'Approved Technical Support request (ID: 1).', '127.0.0.1', '2026-11-25 08:37:27', 1, 1, '2026-11-28 07:48:32'),
(47, 17, 'Created', 'Admin Requests', 'Submitted a Technical Support request to SuperAdmin (ID: ).', '127.0.0.1', '2026-11-25 08:38:24', 1, 1, '2026-11-28 07:48:32'),
(48, 1, 'Rejected', 'Admin Requests', 'Rejected Technical Support request (ID: 2). Remarks: test', '127.0.0.1', '2026-11-25 08:38:32', 1, 1, '2026-11-28 07:48:32'),
(49, 1, 'Updated', 'Departments', 'Bulk assigned position \'Clerck in-Charge\' to 2 departments.', '127.0.0.1', '2026-11-25 08:39:10', 1, 1, '2026-11-28 07:48:32'),
(50, 17, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-25 09:55:56', 1, 1, '2026-11-28 07:48:32'),
(51, 8, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 09:56:03', 1, 1, '2026-11-28 07:48:32'),
(52, 8, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-25 09:56:18', 1, 1, '2026-11-28 07:48:32'),
(53, 18, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 09:56:35', 1, 1, '2026-11-28 07:48:32'),
(54, 18, 'Submitted', 'Local Reports', 'Submitted report ID 1 to the Feedback Committee.', '127.0.0.1', '2026-11-25 09:56:42', 1, 1, '2026-11-28 07:48:32'),
(55, 1, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-25 09:56:49', 1, 1, '2026-11-28 07:48:32'),
(56, 6, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 09:56:53', 1, 1, '2026-11-28 07:48:32'),
(57, 18, 'Recalled', 'Local Reports', 'Recalled report ID 1 from the Feedback Committee.', '127.0.0.1', '2026-11-25 09:57:02', 1, 1, '2026-11-28 07:48:32'),
(58, 6, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-25 09:57:31', 1, 1, '2026-11-28 07:48:32'),
(59, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 09:57:43', 1, 1, '2026-11-28 07:48:32'),
(60, 1, 'Archived', 'Departments', 'Archived department: Office of Admission.', '127.0.0.1', '2026-11-25 09:58:42', 1, 1, '2026-11-28 07:48:32'),
(61, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 17:00:23', 1, 1, '2026-11-28 07:48:32'),
(62, 6, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 17:02:44', 1, 1, '2026-11-28 07:48:32'),
(63, 1, 'Suspended', 'Accounts', 'Suspended account access for jen@gmail.com. Reason: dd', '127.0.0.1', '2026-11-25 17:03:19', 1, 1, '2026-11-28 07:48:32'),
(64, 1, 'Restored', 'Accounts', 'Restored account access for jen@gmail.com.', '127.0.0.1', '2026-11-25 17:03:28', 1, 1, '2026-11-28 07:48:32'),
(65, 1, 'Restored', 'Departments', 'Restored archived department: Office of Admission.', '127.0.0.1', '2026-11-25 17:09:44', 1, 1, '2026-11-28 07:48:32'),
(66, 1, 'Restored', 'Accounts', 'Restored archived account: christian.raguindin@clsu2.edu.ph.', '127.0.0.1', '2026-11-25 17:10:34', 1, 1, '2026-11-28 07:48:32'),
(67, 1, 'Updated', 'Accounts', 'Updated Focal Person account for Christian Raguindin (christian.raguindin@clsu2.edu.ph).', '127.0.0.1', '2026-11-25 17:10:56', 1, 1, '2026-11-28 07:48:32'),
(68, 1, 'Created', 'Form Builder', 'Created a new CC form blueprint: CITIZEN\'S CHARTER FEEDBACK FORM.', '127.0.0.1', '2026-11-25 17:11:57', 1, 1, '2026-11-28 07:48:32'),
(69, 1, 'Published', 'Forms', 'Published CC form (ID: 3) and archived the previously active version.', '127.0.0.1', '2026-11-25 17:12:09', 1, 1, '2026-11-28 07:48:32'),
(70, 6, 'Created', 'Admin Requests', 'Submitted a Account Creation ticket to SuperAdmin (ID: ).', '127.0.0.1', '2026-11-25 17:16:50', 1, 1, '2026-11-28 07:48:32'),
(71, 6, 'Created', 'Corrective Actions', 'Issued Normal CAR (Harassment Follow-up) to Office of Students Affairs (ID: 4).', '127.0.0.1', '2026-11-25 17:35:50', 1, 1, '2026-11-28 07:48:32'),
(72, 1, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-25 17:36:30', 1, 1, '2026-11-28 07:48:32'),
(73, 17, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 17:37:07', 1, 1, '2026-11-28 07:48:32'),
(74, 17, 'Updated', 'Corrective Actions', 'Submitted action taken for CAR (ID: 4).', '127.0.0.1', '2026-11-25 17:37:24', 1, 1, '2026-11-28 07:48:32'),
(75, 6, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-25 17:38:21', 1, 1, '2026-11-28 07:48:32'),
(76, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 17:39:02', 1, 1, '2026-11-28 07:48:32'),
(77, 17, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 17:39:14', 1, 1, '2026-11-28 07:48:32'),
(78, 1, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-25 17:39:58', 1, 1, '2026-11-28 07:48:32'),
(79, 17, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-25 17:40:05', 1, 1, '2026-11-28 07:48:32'),
(80, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 17:40:09', 1, 1, '2026-11-28 07:48:32'),
(81, 17, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-25 17:40:18', 1, 1, '2026-11-28 07:48:32'),
(82, 6, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 17:40:27', 1, 1, '2026-11-28 07:48:32'),
(83, 17, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 17:40:37', 1, 1, '2026-11-28 07:48:32'),
(84, 1, 'Created', 'Reports', 'Generated new report: University-Wide Summary (With CC) - Jan 01, 2026 - Dec 31, 2026 (ID: 2).', '127.0.0.1', '2026-11-25 17:45:20', 1, 1, '2026-11-28 07:48:32'),
(85, 1, 'Created', 'Reports', 'Generated new report: University-Wide Summary (Non-CC) - Jan 01, 2026 - Dec 31, 2026 (ID: 3).', '127.0.0.1', '2026-11-25 17:47:04', 1, 1, '2026-11-28 07:48:32'),
(86, 1, 'Deleted', 'Departments', 'Permanently deleted department: ehgwegh and nullified related accounts/forms.', '127.0.0.1', '2026-11-25 20:15:11', 1, 1, '2026-11-28 07:48:32'),
(87, 1, 'Created', 'Departments', 'Created new department: Infirmary.', '127.0.0.1', '2026-11-25 21:04:15', 1, 1, '2026-11-28 07:48:32'),
(88, 1, 'Created', 'Accounts', 'Created new Focal Person account for Mark Lim (mark@gmail.com).', '127.0.0.1', '2026-11-25 21:05:05', 1, 1, '2026-11-28 07:48:32'),
(89, 19, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 21:06:54', 1, 1, '2026-11-28 07:48:32'),
(90, 1, 'Created', 'Form Builder', 'Created a new CC form blueprint: CITIZEN\'S CHARTER FEEDBACK FORM.', '127.0.0.1', '2026-11-25 21:07:25', 1, 1, '2026-11-28 07:48:32'),
(91, 1, 'Published', 'Forms', 'Published CC form (ID: 4) and archived the previously active version.', '127.0.0.1', '2026-11-25 21:07:32', 1, 1, '2026-11-28 07:48:32'),
(92, 1, 'Created', 'Departments', 'Created new department: Test.', '127.0.0.1', '2026-11-25 21:12:17', 1, 1, '2026-11-28 07:48:32'),
(93, 1, 'Created', 'Accounts', 'Created new Focal Person account for Test Subject (tst@gmail.com).', '127.0.0.1', '2026-11-25 21:12:35', 1, 1, '2026-11-28 07:48:32'),
(94, 1, 'Created', 'Form Builder', 'Created a new CC form blueprint: CITIZEN\'S CHARTER FEEDBACK FORM.', '127.0.0.1', '2026-11-25 21:13:01', 1, 1, '2026-11-28 07:48:32'),
(95, 1, 'Published', 'Forms', 'Published CC form (ID: 5) and archived the previously active version.', '127.0.0.1', '2026-11-25 21:13:05', 1, 1, '2026-11-28 07:48:32'),
(96, 17, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 21:40:30', 1, 1, '2026-11-28 07:48:32'),
(97, 1, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-25 21:43:54', 1, 1, '2026-11-28 07:48:32'),
(98, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 22:11:51', 1, 1, '2026-11-28 07:48:32'),
(99, 1, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-25 22:14:58', 1, 1, '2026-11-28 07:48:32'),
(100, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 22:15:14', 1, 1, '2026-11-28 07:48:32'),
(101, 1, 'Created', 'Departments', 'Created new department: Dungon.', '127.0.0.1', '2026-11-25 22:22:37', 1, 1, '2026-11-28 07:48:32'),
(102, 1, 'Created', 'Accounts', 'Created new Focal Person account for John Dungon (johnn@gmail.com).', '127.0.0.1', '2026-11-25 22:23:59', 1, 1, '2026-11-28 07:48:32'),
(103, 1, 'Updated', 'Accounts', 'Updated Focal Person account for John Dungon (johnn@gmail.com).', '127.0.0.1', '2026-11-25 22:24:27', 1, 1, '2026-11-28 07:48:32'),
(104, 1, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-25 22:24:39', 1, 1, '2026-11-28 07:48:32'),
(105, 21, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 22:24:55', 1, 1, '2026-11-28 07:48:32'),
(106, 21, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-25 22:25:30', 1, 1, '2026-11-28 07:48:32'),
(107, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 22:25:39', 1, 1, '2026-11-28 07:48:32'),
(108, 1, 'Created', 'Form Builder', 'Created a new Non-CC form blueprint: FEEDBACK FORM.', '127.0.0.1', '2026-11-25 22:25:54', 1, 1, '2026-11-28 07:48:32'),
(109, 1, 'Published', 'Forms', 'Published Non-CC form (ID: 6) and archived the previously active version.', '127.0.0.1', '2026-11-25 22:26:06', 1, 1, '2026-11-28 07:48:32'),
(110, 1, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-25 22:26:14', 1, 1, '2026-11-28 07:48:32'),
(111, 21, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 22:26:22', 1, 1, '2026-11-28 07:48:32'),
(112, 21, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-25 22:32:42', 1, 1, '2026-11-28 07:48:32'),
(113, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 22:32:48', 1, 1, '2026-11-28 07:48:32'),
(114, 1, 'Updated', 'Form Builder', 'Published a new version for form (ID: 6): FEEDBACK FORM.', '127.0.0.1', '2026-11-25 22:36:16', 1, 1, '2026-11-28 07:48:32'),
(115, 1, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-25 22:37:41', 1, 1, '2026-11-28 07:48:32'),
(116, 17, 'Created', 'Local Reports', 'Generated new departmental report: Office of Students Affairs - Nov 01, 2026 - Nov 30, 2026', '127.0.0.1', '2026-11-25 22:41:35', 1, 1, '2026-11-28 07:48:32'),
(117, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 22:42:39', 1, 1, '2026-11-28 07:48:32'),
(118, 1, 'Created', 'Reports', 'Generated new report: University-Wide Summary (With CC) - Jan 01, 2026 - Dec 31, 2026 (ID: 5).', '127.0.0.1', '2026-11-25 22:43:02', 1, 1, '2026-11-28 07:48:32'),
(119, 1, 'Created', 'Reports', 'Generated new report: University-Wide Summary (Non-CC) - Jan 01, 2026 - Dec 31, 2026 (ID: 6).', '127.0.0.1', '2026-11-25 22:44:48', 1, 1, '2026-11-28 07:48:32'),
(120, 1, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-25 22:46:20', 1, 1, '2026-11-28 07:48:32'),
(121, 17, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 22:46:29', 1, 1, '2026-11-28 07:48:32'),
(122, 17, 'Submitted', 'Local Reports', 'Submitted report ID 4 to the Feedback Committee.', '127.0.0.1', '2026-11-25 22:47:22', 1, 1, '2026-11-28 07:48:32'),
(123, 17, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-25 22:51:07', 1, 1, '2026-11-28 07:48:32'),
(124, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-25 22:51:14', 1, 1, '2026-11-28 07:48:32'),
(125, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-27 06:53:39', 1, 1, '2026-11-28 07:48:32'),
(126, 1, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-27 08:06:20', 1, 1, '2026-11-28 07:48:32'),
(127, 6, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-27 08:06:25', 1, 1, '2026-11-28 07:48:32'),
(128, 6, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-27 08:08:03', 1, 1, '2026-11-28 07:48:32'),
(129, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-27 08:08:07', 1, 1, '2026-11-28 07:48:32'),
(130, 1, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-27 08:16:01', 1, 1, '2026-11-28 07:48:32'),
(131, 6, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-27 08:16:06', 1, 1, '2026-11-28 07:48:32'),
(132, 6, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-27 08:59:03', 1, 1, '2026-11-28 07:48:32'),
(133, 6, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-27 08:59:10', 1, 1, '2026-11-28 07:48:32'),
(134, 6, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-27 08:59:22', 1, 1, '2026-11-28 07:48:32'),
(135, 6, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-27 08:59:25', 1, 1, '2026-11-28 07:48:32'),
(136, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-28 07:27:53', 1, 1, '2026-11-28 07:48:32'),
(137, 6, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-28 07:29:44', 1, 1, '2026-11-28 07:48:32'),
(138, 6, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-28 07:30:04', 1, 1, '2026-11-28 07:48:32'),
(139, 6, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-28 07:30:07', 1, 1, '2026-11-28 07:48:32'),
(140, 6, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-28 07:36:25', 1, 1, '2026-11-28 07:48:32'),
(141, 6, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-28 07:36:33', 1, 1, '2026-11-28 07:48:32'),
(142, 6, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-28 07:36:41', 1, 1, '2026-11-28 07:48:32'),
(143, 6, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-28 07:36:46', 1, 1, '2026-11-28 07:48:32'),
(144, 17, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-28 07:37:03', 1, 1, '2026-11-28 07:48:32'),
(145, 17, 'Recalled', 'Local Reports', 'Recalled report ID 4 from the Feedback Committee.', '127.0.0.1', '2026-11-28 07:37:17', 1, 1, '2026-11-28 07:48:32'),
(146, 17, 'Submitted', 'Local Reports', 'Submitted report ID 4 to the Feedback Committee.', '127.0.0.1', '2026-11-28 07:37:32', 1, 1, '2026-11-28 07:48:32'),
(147, 6, 'Created', 'Reports', 'Generated new report: University-Wide Summary (Non-CC) - Jan 01, 2026 - Dec 31, 2026 (ID: 7).', '127.0.0.1', '2026-11-28 07:40:09', 1, 1, '2026-11-28 07:48:32'),
(148, 6, 'Created', 'Reports', 'Generated new report: University-Wide Summary (With CC) - Nov 01, 2026 - Nov 30, 2026 (ID: 8).', '127.0.0.1', '2026-11-28 07:46:30', 1, 1, '2026-11-28 07:48:32'),
(149, 6, 'Deleted', 'System Administration', 'SuperAdmin cleared all system audit logs from the main dashboard.', '127.0.0.1', '2026-11-28 07:48:32', 0, 1, NULL),
(150, 6, 'Created', 'Reports', 'Generated new report: University-Wide Summary (With CC) - Jan 01, 2026 - Dec 31, 2026 (ID: 9).', '127.0.0.1', '2026-11-28 07:56:50', 0, 1, NULL),
(151, 6, 'Deleted', 'System Administration', 'Feedback Committee cleared all system audit logs from their view.', '127.0.0.1', '2026-11-28 07:57:19', 0, 0, NULL),
(152, 6, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-28 08:19:52', 0, 0, NULL),
(153, 6, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-28 08:21:19', 0, 0, NULL),
(154, 6, 'Deleted', 'Reports', 'Deleted report from archive: University-Wide Summary (With CC) - Jan 01, 2026 - Dec 31, 2026 (ID: 9).', '127.0.0.1', '2026-11-28 08:24:19', 0, 0, NULL),
(155, 6, 'Created', 'Departments', 'Created new department: test dept.', '127.0.0.1', '2026-11-28 09:23:26', 0, 0, NULL),
(156, 6, 'Created', 'Accounts', 'Created new Focal Person account for testdept tttt (gagfquvfq@gmail.com).', '127.0.0.1', '2026-11-28 09:23:57', 0, 0, NULL),
(157, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-28 22:11:04', 0, 0, NULL),
(158, 1, 'Archived', 'Forms', 'Archived form (ID: 7).', '127.0.0.1', '2026-11-28 22:35:01', 0, 0, NULL),
(159, 1, 'Created', 'Form Builder', 'Created a new Non-CC form blueprint: FEEDBACK FORM.', '127.0.0.1', '2026-11-28 22:35:08', 0, 0, NULL),
(160, 1, 'Published', 'Forms', 'Published Non-CC form (ID: 8) and archived the previously active version.', '127.0.0.1', '2026-11-28 22:35:12', 0, 0, NULL),
(161, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-29 06:08:51', 0, 0, NULL),
(162, 1, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-29 06:09:49', 0, 0, NULL),
(163, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-29 06:23:02', 0, 0, NULL),
(164, 1, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-29 06:27:41', 0, 0, NULL),
(165, 6, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-29 06:27:47', 0, 0, NULL),
(166, 6, 'Updated', 'Corrective Actions', 'Verified and closed CAR (ID: 4).', '127.0.0.1', '2026-11-29 06:32:56', 0, 0, NULL),
(167, 17, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-29 06:34:12', 0, 0, NULL),
(168, 6, 'Created', 'Corrective Actions', 'Issued Normal CAR (Report Clarification) to Office of Students Affairs (ID: 5).', '127.0.0.1', '2026-11-29 06:35:23', 0, 0, NULL),
(169, 17, 'Updated', 'Corrective Actions', 'Submitted action taken for CAR (ID: 5).', '127.0.0.1', '2026-11-29 06:35:42', 0, 0, NULL),
(170, 6, 'Updated', 'Corrective Actions', 'Verified and closed CAR (ID: 5).', '127.0.0.1', '2026-11-29 06:36:22', 0, 0, NULL),
(171, 17, 'Created', 'Admin Requests', 'Submitted a Compliance Review request to Feedback Committee (ID: 6).', '127.0.0.1', '2026-11-29 06:37:02', 0, 0, NULL),
(172, 6, 'Approved', 'Admin Requests', 'Approved focal person request (ID: 6).', '127.0.0.1', '2026-11-29 06:37:11', 0, 0, NULL),
(173, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-30 19:09:54', 0, 0, NULL),
(174, 1, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-30 19:18:38', 0, 0, NULL),
(175, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-30 19:18:44', 0, 0, NULL),
(176, 1, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-30 19:23:41', 0, 0, NULL),
(177, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-30 19:23:44', 0, 0, NULL),
(178, 1, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-11-30 19:27:16', 0, 0, NULL),
(179, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-11-30 19:27:22', 0, 0, NULL),
(180, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-12-01 17:08:22', 0, 0, NULL),
(181, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-12-01 21:16:21', 0, 0, NULL),
(182, 1, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-12-01 21:20:00', 0, 0, NULL),
(183, 15, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-12-01 21:34:20', 0, 0, NULL),
(184, 15, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-12-01 22:02:56', 0, 0, NULL),
(185, 6, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-12-01 22:03:02', 0, 0, NULL),
(186, 6, 'Archived', 'Corrective Actions', 'Cleared closed CAR from FC view (ID: 5).', '127.0.0.1', '2026-12-01 22:03:09', 0, 0, NULL),
(187, 6, 'Archived', 'Admin Requests', 'Cleared resolved request from inbox (ID: 6).', '127.0.0.1', '2026-12-02 00:19:49', 0, 0, NULL),
(188, 6, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-12-02 00:37:32', 0, 0, NULL),
(189, 6, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-12-02 00:37:45', 0, 0, NULL),
(190, 6, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-12-02 00:40:32', 0, 0, NULL),
(191, 15, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-12-02 00:40:37', 0, 0, NULL),
(192, 15, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-12-02 00:40:44', 0, 0, NULL),
(193, 15, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-12-02 00:40:49', 0, 0, NULL),
(194, 15, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-12-02 00:40:57', 0, 0, NULL),
(195, 6, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-12-02 00:41:01', 0, 0, NULL),
(196, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-12-02 18:18:53', 0, 0, NULL),
(197, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-12-02 18:19:05', 0, 0, NULL),
(198, 6, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-12-02 18:50:22', 0, 0, NULL),
(199, 1, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-12-02 19:35:11', 0, 0, NULL),
(200, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-12-02 19:41:11', 0, 0, NULL),
(201, 1, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-12-02 19:41:20', 0, 0, NULL),
(202, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-12-02 19:41:37', 0, 0, NULL),
(203, 1, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-12-02 19:49:46', 0, 0, NULL),
(204, 6, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-12-02 19:50:26', 0, 0, NULL),
(205, 6, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-12-02 19:50:37', 0, 0, NULL),
(206, 15, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-12-02 19:50:42', 0, 0, NULL),
(207, 15, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-12-02 19:51:01', 0, 0, NULL),
(208, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-12-02 19:52:50', 0, 0, NULL),
(209, 1, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-12-02 20:50:37', 0, 0, NULL),
(210, 8, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-12-02 20:52:52', 0, 0, NULL),
(211, 8, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-12-02 20:53:19', 0, 0, NULL),
(212, 8, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-12-02 20:57:18', 0, 0, NULL),
(213, 8, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-12-03 00:22:38', 0, 0, NULL),
(214, 8, 'Updated', 'Accounts', 'Reset Two-Factor Authentication (Google Authenticator) for alexsinder@gmail.com.', '127.0.0.1', '2026-12-03 00:23:35', 0, 0, NULL),
(215, 8, 'Logged Out', 'Authentication', 'User securely logged out.', '127.0.0.1', '2026-12-03 00:23:43', 0, 0, NULL),
(216, 6, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-12-03 00:25:09', 0, 0, NULL),
(217, 6, 'Updated', 'Accounts', 'Reset Two-Factor Authentication (Google Authenticator) for grandrooster087@gmail.com.', '127.0.0.1', '2026-12-03 00:38:50', 0, 0, NULL),
(218, 6, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-12-03 06:21:54', 0, 0, NULL),
(219, 1, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-12-05 07:14:53', 0, 0, NULL),
(220, 1, 'Created', 'Reports', 'Generated new report: University-Wide Summary (Non-CC) - Jan 01, 2026 - Dec 31, 2026 (ID: 10).', '127.0.0.1', '2026-12-05 08:17:38', 0, 0, NULL),
(221, 6, 'Logged In', 'Authentication', 'User successfully logged into the system.', '127.0.0.1', '2026-12-05 18:35:40', 0, 0, NULL),
(222, 6, 'Updated', 'Report Signatories', 'Updated University President signatory record.', '127.0.0.1', '2026-12-05 19:47:34', 0, 0, NULL),
(223, 6, 'Created', 'Report Signatories', 'Added Program VP signatory: DR. Jane Doe (VPAA).', '127.0.0.1', '2026-12-05 19:47:37', 0, 0, NULL),
(224, 6, 'Updated', 'Report Signatories', 'Updated report signatories for Dungon.', '127.0.0.1', '2026-12-05 19:47:57', 0, 0, NULL),
(225, 6, 'Created', 'Reports', 'Generated new report: Dungon - Jan 01, 2026 - Dec 31, 2026 (ID: 11).', '127.0.0.1', '2026-12-05 19:48:21', 0, 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `department`
--

CREATE TABLE `department` (
  `department_id` int(11) NOT NULL,
  `department_name` varchar(255) NOT NULL,
  `focal_person_id` int(11) DEFAULT NULL,
  `vp_signatory_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` text DEFAULT NULL,
  `classification` enum('CC','Non-CC') NOT NULL DEFAULT 'CC',
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `department`
--

INSERT INTO `department` (`department_id`, `department_name`, `focal_person_id`, `vp_signatory_id`, `description`, `classification`, `deleted_at`) VALUES
(2, 'Management Information Systems Office', 18, NULL, '', 'Non-CC', NULL),
(3, 'Office of Students Affairs', 17, NULL, '', 'Non-CC', NULL),
(4, 'Office of Admission', 15, NULL, '', 'CC', NULL),
(5, 'Infirmary', 19, NULL, '', 'CC', NULL),
(6, 'Test', 20, NULL, '', 'CC', NULL),
(7, 'Dungon', 21, 2, '', 'Non-CC', NULL),
(8, 'test dept', 22, NULL, '', 'CC', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `department_positions`
--

CREATE TABLE `department_positions` (
  `position_id` bigint(20) UNSIGNED NOT NULL,
  `department_id` bigint(20) UNSIGNED NOT NULL,
  `position_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `department_positions`
--

INSERT INTO `department_positions` (`position_id`, `department_id`, `position_name`, `created_at`, `updated_at`) VALUES
(1, 1, 'gwegw', NULL, NULL),
(2, 2, 'Faculty', NULL, NULL),
(3, 2, 'Job Order', NULL, NULL),
(4, 3, 'Faculty Member', NULL, NULL),
(5, 3, 'Clerk in-Charge', NULL, NULL),
(6, 4, 'Faculty Member', NULL, NULL),
(7, 4, 'Clerck in-Charge', '2026-11-25 08:39:10', '2026-11-25 08:39:10'),
(8, 2, 'Clerck in-Charge', '2026-11-25 08:39:10', '2026-11-25 08:39:10'),
(9, 5, 'Clerck in-Charge', NULL, NULL),
(10, 5, 'Faculty', NULL, NULL),
(11, 5, 'Nurse', NULL, NULL),
(12, 6, 'Dolor', NULL, NULL),
(13, 7, 'Tour Guide', NULL, NULL),
(14, 7, 'Barista', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `department_services`
--

CREATE TABLE `department_services` (
  `service_id` int(11) NOT NULL,
  `department_id` int(11) NOT NULL,
  `service_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `department_services`
--

INSERT INTO `department_services` (`service_id`, `department_id`, `service_name`) VALUES
(2, 2, 'Internet'),
(3, 2, 'Systems Development'),
(4, 3, 'Good Moral'),
(5, 3, 'LOA'),
(6, 4, 'TOR'),
(7, 4, 'Clearance'),
(8, 5, 'Dental Check up'),
(9, 5, 'Med cert'),
(10, 6, 'Lorem'),
(11, 6, 'Ipsum'),
(12, 7, 'Tour'),
(13, 7, 'Coffee');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `response_id` int(11) NOT NULL,
  `control_number` varchar(100) DEFAULT NULL,
  `email_address` varchar(255) DEFAULT NULL,
  `submitted_at` datetime DEFAULT current_timestamp(),
  `qr_id` bigint(20) UNSIGNED DEFAULT NULL,
  `report_id` int(11) DEFAULT NULL,
  `form_id` int(11) DEFAULT 1,
  `transaction_date` date DEFAULT NULL,
  `status` enum('Valid','Spam','Archived') NOT NULL DEFAULT 'Valid',
  `is_notified_superadmin` tinyint(1) NOT NULL DEFAULT 0,
  `is_notified_committee` tinyint(1) NOT NULL DEFAULT 0,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `feedback`
--

INSERT INTO `feedback` (`response_id`, `control_number`, `email_address`, `submitted_at`, `qr_id`, `report_id`, `form_id`, `transaction_date`, `status`, `is_notified_superadmin`, `is_notified_committee`, `deleted_at`) VALUES
(1, 'CTRL-20261125-6D79F', 'christian.raguindin@clsu2.edu.ph', '2026-11-25 11:36:06', 1, NULL, 1, '2026-11-25', 'Valid', 0, 0, NULL),
(2, 'CTRL-20261125-E1AF2', 'cris@gmail.com', '2026-11-25 12:42:39', 1, NULL, 1, '2026-11-25', 'Valid', 0, 0, NULL),
(3, 'CTRL-20261125-99239', 'christian.raguindin@clsu2.edu.ph', '2026-11-25 12:44:17', 1, NULL, 1, '2026-11-25', 'Valid', 0, 0, NULL),
(4, 'CTRL-20261125-E8733', 'christian.raguindin@clsu2.edu.ph', '2026-11-25 12:44:17', 1, NULL, 1, '2026-11-25', 'Valid', 0, 0, NULL),
(5, 'CTRL-20261125-9D617', 'christian.raguindin@clsu2.edu.ph', '2026-11-25 13:06:00', 1, NULL, 1, '2026-11-25', 'Valid', 0, 0, NULL),
(6, 'CTRL-20261125-5CAC8', 'christian.raguindin@clsu2.edu.ph', '2026-11-25 13:42:53', 1, NULL, 1, '2026-11-25', 'Valid', 0, 0, NULL),
(7, 'CTRL-20261125-3A7B1', 'christian.raguindin@clsu2.edu.ph', '2026-11-25 13:55:00', 1, NULL, 1, '2026-11-25', 'Valid', 0, 0, NULL),
(8, 'CTRL-20261125-E64B8', 'christian.raguindin@clsu2.edu.ph', '2026-11-25 13:57:34', 1, NULL, 1, '2026-11-25', 'Valid', 0, 0, NULL),
(9, 'CTRL-20261125-37B51', 'christian.raguindin@clsu2.edu.ph', '2026-11-25 16:16:46', 1, NULL, 1, '2026-11-25', 'Valid', 0, 0, NULL),
(10, 'CTRL-20261125-E5BA2', 'christian.raguindin@clsu2.edu.ph', '2026-11-25 16:20:26', 2, NULL, 2, '2026-11-25', 'Valid', 0, 0, NULL),
(11, 'CTRL-20261125-6C1DF', 'christian.raguindin@clsu2.edu.ph', '2026-11-25 16:21:22', 2, NULL, 2, '2026-11-25', 'Valid', 0, 0, NULL),
(12, 'CTRL-20261125-B2FF6', 'christian.raguindin@clsu2.edu.ph', '2026-11-25 16:21:22', 2, NULL, 2, '2026-11-25', 'Valid', 0, 0, NULL),
(13, 'CTRL-20261125-7D7A6', 'christian.raguindin@clsu2.edu.ph', '2026-11-25 16:22:36', 2, NULL, 2, '2026-11-25', 'Valid', 1, 1, NULL),
(14, 'CTRL-20261125-C29B4', 'christian.raguindin@clsu2.edu.ph', '2026-11-25 16:22:36', 2, NULL, 2, '2026-11-25', 'Valid', 1, 1, NULL),
(15, 'CTRL-20261125-04666', 'grandrooster087@gmail.com', '2026-11-25 16:42:03', 1, NULL, 1, '2026-11-25', 'Valid', 0, 0, NULL),
(16, 'CTRL-20261125-6A790', 'grandrooster087@gmail.com', '2026-11-25 16:43:58', 1, NULL, 1, '2026-11-25', 'Valid', 0, 0, NULL),
(17, 'CTRL-20261125-CD4CA', 'grandrooster087@gmail.com', '2026-11-25 17:24:43', 2, NULL, 2, '2026-11-25', 'Valid', 1, 1, NULL),
(18, 'CTRL-20261125-DA555', 'grandrooster087@gmail.com', '2026-11-25 17:28:43', 2, NULL, 2, '2026-11-25', 'Valid', 1, 1, NULL),
(19, 'CTRL-20261126-9B732', 'grandrooster087@gmail.com', '2026-11-26 01:12:55', 3, NULL, 3, '2026-11-25', 'Valid', 0, 0, NULL),
(20, 'CTRL-20261126-42090', 'grandrooster087@gmail.com', '2026-11-26 01:14:22', 3, NULL, 3, '2026-11-25', 'Valid', 0, 0, NULL),
(21, 'CTRL-20261126-CEF22', 'grandrooster087@gmail.com', '2026-11-26 02:25:35', 1, NULL, 1, '2026-11-25', 'Valid', 0, 0, NULL),
(22, 'CTRL-20261126-890ED', 'grandrooster087@gmail.com', '2026-11-26 02:56:28', 1, NULL, 1, '2026-11-25', 'Valid', 0, 0, NULL),
(23, 'CTRL-20261126-9E798', 'christian.raguindin@clsu2.edu.ph', '2026-11-26 03:02:59', 1, NULL, 1, '2026-11-26', 'Valid', 0, 0, NULL),
(24, 'CTRL-20261126-89E33', 'grandrooster087@gmail.com', '2026-11-26 03:41:27', 3, NULL, 3, '2026-11-25', 'Valid', 0, 0, NULL),
(25, 'CTRL-20261126-BDDAA', 'grandrooster087@gmail.com', '2026-11-26 03:42:12', 3, NULL, 3, '2026-11-25', 'Valid', 0, 0, NULL),
(26, 'CTRL-20261126-B37A4', 'grandrooster087@gmail.com', '2026-11-26 05:42:16', 3, NULL, 3, '2026-11-25', 'Valid', 1, 1, NULL),
(27, 'CTRL-20261126-A8889', 'grandrooster087@gmail.com', '2026-11-26 06:18:17', 3, NULL, 3, '2026-11-25', 'Valid', 1, 1, NULL),
(28, 'CTRL-20261126-F24EE', 'grandrooster087@gmail.com', '2026-11-26 06:18:17', 3, NULL, 3, '2026-11-25', 'Valid', 1, 1, NULL),
(29, 'CTRL-20261126-74C26', 'grandrooster087@gmail.com', '2026-11-26 06:56:50', 6, NULL, 7, '2026-11-25', 'Valid', 1, 1, NULL),
(30, 'CTRL-20261129-0CF0E', 'christian.raguindin@clsu2.edu.ph', '2026-11-29 06:38:42', 6, NULL, 8, '2026-11-29', 'Valid', 0, 0, NULL),
(31, 'CTRL-20261129-8D7AD', 'christian.raguindin@clsu2.edu.ph', '2026-11-29 06:59:57', 6, NULL, 8, '2026-11-29', 'Valid', 1, 1, '2026-12-01 22:08:12'),
(32, 'CTRL-20261203-B4FC5', 'christian.raguindin@clsu2.edu.ph', '2026-12-03 14:22:52', 6, NULL, 8, '2026-12-03', 'Valid', 0, 0, NULL),
(33, 'CTRL-20261205-05345', 'grandrooster087@gmail.com', '2026-12-05 15:23:31', 6, NULL, 8, '2026-12-05', 'Valid', 0, 0, NULL),
(34, 'CTRL-20261205-F106C', 'grandrooster087@gmail.com', '2026-12-05 15:23:31', 6, NULL, 8, '2026-12-05', 'Valid', 1, 1, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `feedback_answers`
--

CREATE TABLE `feedback_answers` (
  `answer_id` int(11) NOT NULL,
  `response_id` int(11) NOT NULL,
  `field_id` int(11) NOT NULL,
  `answer_text` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `feedback_answers`
--

INSERT INTO `feedback_answers` (`answer_id`, `response_id`, `field_id`, `answer_text`) VALUES
(1, 1, 1, 'Citizen'),
(2, 1, 2, 'Internal'),
(3, 1, 3, 'Student'),
(4, 1, 4, 'Male'),
(5, 1, 5, 'Central Luzon'),
(6, 1, 6, '32'),
(7, 1, 7, 'Internet'),
(8, 1, 9, 'John Doe'),
(9, 1, 10, 'Job Order'),
(10, 1, 11, '4'),
(11, 1, 12, '5'),
(12, 1, 13, '5'),
(13, 1, 14, '5'),
(14, 1, 15, '5'),
(15, 1, 16, '5'),
(16, 1, 17, '5'),
(17, 1, 18, '5'),
(18, 1, 19, '5'),
(19, 1, 20, '5'),
(20, 1, 21, 'No'),
(21, 1, 23, 'Yes'),
(22, 1, 24, 'n/a'),
(23, 2, 1, 'Citizen'),
(24, 2, 2, 'Internal'),
(25, 2, 3, 'Student'),
(26, 2, 4, 'Male'),
(27, 2, 5, 'Central Luzon'),
(28, 2, 6, '32'),
(29, 2, 7, 'Systems Development'),
(30, 2, 9, 'I do not know'),
(31, 2, 10, 'I do not know'),
(32, 2, 11, '5'),
(33, 2, 12, '4'),
(34, 2, 13, '5'),
(35, 2, 14, '5'),
(36, 2, 15, '5'),
(37, 2, 16, '5'),
(38, 2, 17, '5'),
(39, 2, 18, '5'),
(40, 2, 19, '5'),
(41, 2, 20, '5'),
(42, 2, 21, 'No'),
(43, 2, 23, 'Yes'),
(44, 2, 24, 'thank you po'),
(45, 3, 1, 'Citizen'),
(46, 3, 2, 'Internal'),
(47, 3, 3, 'Student'),
(48, 3, 4, 'Male'),
(49, 3, 5, 'Central Luzon'),
(50, 3, 6, '23'),
(51, 3, 7, 'Internet'),
(52, 3, 9, 'I do not know'),
(53, 3, 10, 'I do not know'),
(54, 3, 11, '4'),
(55, 3, 12, '4'),
(56, 3, 13, '5'),
(57, 3, 14, '5'),
(58, 3, 15, '4'),
(59, 3, 16, '4'),
(60, 3, 17, '5'),
(61, 3, 18, '5'),
(62, 3, 19, '4'),
(63, 3, 20, '5'),
(64, 3, 21, 'No'),
(65, 3, 23, 'Yes'),
(66, 3, 24, 'n/a'),
(67, 4, 1, 'Citizen'),
(68, 4, 2, 'Internal'),
(69, 4, 3, 'Student'),
(70, 4, 4, 'Male'),
(71, 4, 5, 'Central Luzon'),
(72, 4, 6, '23'),
(73, 4, 7, 'Systems Development'),
(74, 4, 9, 'I do not know'),
(75, 4, 10, 'I do not know'),
(76, 4, 11, '4'),
(77, 4, 12, '4'),
(78, 4, 13, '5'),
(79, 4, 14, '5'),
(80, 4, 15, '4'),
(81, 4, 16, '4'),
(82, 4, 17, '5'),
(83, 4, 18, '5'),
(84, 4, 19, '4'),
(85, 4, 20, '5'),
(86, 4, 21, 'No'),
(87, 4, 23, 'Yes'),
(88, 4, 24, 'n/a'),
(89, 5, 1, 'Citizen'),
(90, 5, 2, 'Internal'),
(91, 5, 3, 'Student'),
(92, 5, 4, 'Male'),
(93, 5, 5, 'Central Luzon'),
(94, 5, 6, '23'),
(95, 5, 7, 'Internet'),
(96, 5, 9, 'I do not know'),
(97, 5, 10, 'I do not know'),
(98, 5, 11, '3'),
(99, 5, 12, '3'),
(100, 5, 13, '3'),
(101, 5, 14, '3'),
(102, 5, 15, '3'),
(103, 5, 16, '3'),
(104, 5, 17, '3'),
(105, 5, 18, '4'),
(106, 5, 19, '2'),
(107, 5, 20, '5'),
(108, 5, 21, 'No'),
(109, 5, 23, 'Yes'),
(110, 6, 1, 'Citizen'),
(111, 6, 2, 'Internal'),
(112, 6, 3, 'Student'),
(113, 6, 4, 'Male'),
(114, 6, 5, 'Central Luzon'),
(115, 6, 6, '21'),
(116, 6, 7, 'Internet'),
(117, 6, 9, 'I do not know'),
(118, 6, 10, 'I do not know'),
(119, 6, 11, '4'),
(120, 6, 12, '4'),
(121, 6, 13, '5'),
(122, 6, 14, '5'),
(123, 6, 15, '5'),
(124, 6, 16, '5'),
(125, 6, 17, '5'),
(126, 6, 18, '5'),
(127, 6, 19, '5'),
(128, 6, 20, '5'),
(129, 6, 21, 'No'),
(130, 6, 23, 'Yes'),
(131, 7, 1, 'Citizen'),
(132, 7, 2, 'Internal'),
(133, 7, 3, 'Student'),
(134, 7, 4, 'Male'),
(135, 7, 5, 'Region III'),
(136, 7, 6, '23'),
(137, 7, 7, 'Internet'),
(138, 7, 9, 'I do not know'),
(139, 7, 10, 'I do not know'),
(140, 7, 11, '5'),
(141, 7, 12, '5'),
(142, 7, 13, '5'),
(143, 7, 14, '5'),
(144, 7, 15, '5'),
(145, 7, 16, '5'),
(146, 7, 17, '5'),
(147, 7, 18, '5'),
(148, 7, 19, '5'),
(149, 7, 20, '5'),
(150, 7, 21, 'No'),
(151, 7, 23, 'Yes'),
(152, 8, 1, 'Citizen'),
(153, 8, 2, 'Internal'),
(154, 8, 3, 'Student'),
(155, 8, 4, 'Male'),
(156, 8, 5, 'Region III'),
(157, 8, 6, '21'),
(158, 8, 7, 'Internet'),
(159, 8, 9, 'I do not know'),
(160, 8, 10, 'I do not know'),
(161, 8, 11, '5'),
(162, 8, 12, '5'),
(163, 8, 13, '5'),
(164, 8, 14, '5'),
(165, 8, 15, '5'),
(166, 8, 16, '5'),
(167, 8, 17, '5'),
(168, 8, 18, '5'),
(169, 8, 19, '5'),
(170, 8, 20, '5'),
(171, 8, 21, 'No'),
(172, 8, 23, 'Yes'),
(173, 8, 24, 'thanks po'),
(174, 9, 1, 'Citizen'),
(175, 9, 2, 'Internal'),
(176, 9, 3, 'Student'),
(177, 9, 4, 'Male'),
(178, 9, 5, 'Region III'),
(179, 9, 6, '23'),
(180, 9, 7, 'Systems Development'),
(181, 9, 9, 'I do not know'),
(182, 9, 10, 'I do not know'),
(183, 9, 11, '4'),
(184, 9, 12, '5'),
(185, 9, 13, '5'),
(186, 9, 14, '5'),
(187, 9, 15, '5'),
(188, 9, 16, '5'),
(189, 9, 17, '5'),
(190, 9, 18, '5'),
(191, 9, 19, '5'),
(192, 9, 20, '5'),
(193, 9, 21, 'No'),
(194, 9, 23, 'Yes'),
(195, 9, 24, 'thanks po'),
(196, 10, 25, 'Citizen'),
(197, 10, 26, 'Internal'),
(198, 10, 27, 'Student'),
(199, 10, 28, 'Female'),
(200, 10, 29, 'Region III'),
(201, 10, 30, '24'),
(202, 10, 31, 'LOA'),
(203, 10, 33, 'John Doe'),
(204, 10, 34, 'Faculty Member'),
(205, 10, 35, '4'),
(206, 10, 36, '5'),
(207, 10, 37, '5'),
(208, 10, 38, '5'),
(209, 10, 39, '5'),
(210, 10, 40, '5'),
(211, 10, 41, '5'),
(212, 10, 42, '5'),
(213, 10, 43, '5'),
(214, 10, 44, '5'),
(215, 10, 45, 'No'),
(216, 10, 47, 'Yes'),
(217, 11, 25, 'Citizen'),
(218, 11, 26, 'Internal'),
(219, 11, 27, 'Student'),
(220, 11, 28, 'Male'),
(221, 11, 29, 'Region III'),
(222, 11, 30, '23'),
(223, 11, 31, 'Good Moral'),
(224, 11, 33, 'I do not know'),
(225, 11, 34, 'I do not know'),
(226, 11, 35, '5'),
(227, 11, 36, '5'),
(228, 11, 37, '5'),
(229, 11, 38, '5'),
(230, 11, 39, '5'),
(231, 11, 40, '5'),
(232, 11, 41, '5'),
(233, 11, 42, '5'),
(234, 11, 43, '5'),
(235, 11, 44, '5'),
(236, 11, 45, 'No'),
(237, 11, 47, 'Yes'),
(238, 12, 25, 'Citizen'),
(239, 12, 26, 'Internal'),
(240, 12, 27, 'Student'),
(241, 12, 28, 'Male'),
(242, 12, 29, 'Region III'),
(243, 12, 30, '23'),
(244, 12, 31, 'LOA'),
(245, 12, 33, 'I do not know'),
(246, 12, 34, 'I do not know'),
(247, 12, 35, '5'),
(248, 12, 36, '5'),
(249, 12, 37, '5'),
(250, 12, 38, '5'),
(251, 12, 39, '5'),
(252, 12, 40, '5'),
(253, 12, 41, '5'),
(254, 12, 42, '5'),
(255, 12, 43, '5'),
(256, 12, 44, '5'),
(257, 12, 45, 'No'),
(258, 12, 47, 'Yes'),
(259, 13, 25, 'Citizen'),
(260, 13, 26, 'Internal'),
(261, 13, 27, 'Student'),
(262, 13, 28, 'Male'),
(263, 13, 29, 'Region III'),
(264, 13, 30, '23'),
(265, 13, 31, 'LOA'),
(266, 13, 33, 'I do not know'),
(267, 13, 34, 'I do not know'),
(268, 13, 35, '5'),
(269, 13, 36, '5'),
(270, 13, 37, '4'),
(271, 13, 38, '3'),
(272, 13, 39, '4'),
(273, 13, 40, '5'),
(274, 13, 41, '4'),
(275, 13, 42, '4'),
(276, 13, 43, '5'),
(277, 13, 44, '5'),
(278, 13, 45, 'Yes'),
(279, 13, 46, 'rude service provider'),
(280, 13, 47, 'Yes'),
(281, 14, 25, 'Citizen'),
(282, 14, 26, 'Internal'),
(283, 14, 27, 'Student'),
(284, 14, 28, 'Male'),
(285, 14, 29, 'Region III'),
(286, 14, 30, '23'),
(287, 14, 31, 'Good Moral'),
(288, 14, 33, 'I do not know'),
(289, 14, 34, 'I do not know'),
(290, 14, 35, '5'),
(291, 14, 36, '5'),
(292, 14, 37, '4'),
(293, 14, 38, '3'),
(294, 14, 39, '4'),
(295, 14, 40, '5'),
(296, 14, 41, '4'),
(297, 14, 42, '4'),
(298, 14, 43, '5'),
(299, 14, 44, '5'),
(300, 14, 45, 'Yes'),
(301, 14, 46, 'rude service provider'),
(302, 14, 47, 'Yes'),
(303, 15, 1, 'Citizen'),
(304, 15, 2, 'External'),
(305, 15, 3, 'Student'),
(306, 15, 4, 'Prefer not to say'),
(307, 15, 5, 'Region IV-A'),
(308, 15, 6, '23'),
(309, 15, 7, 'Systems Development'),
(310, 15, 9, 'I do not know'),
(311, 15, 10, 'I do not know'),
(312, 15, 11, '4'),
(313, 15, 12, '2'),
(314, 15, 13, '4'),
(315, 15, 14, '2'),
(316, 15, 15, '5'),
(317, 15, 16, '1'),
(318, 15, 17, '5'),
(319, 15, 18, '5'),
(320, 15, 19, '5'),
(321, 15, 20, '5'),
(322, 15, 21, 'No'),
(323, 15, 23, 'Yes'),
(324, 15, 24, 'good work and need improvement'),
(325, 16, 1, 'Citizen'),
(326, 16, 2, 'Internal'),
(327, 16, 3, 'Student'),
(328, 16, 4, 'Male'),
(329, 16, 5, 'Region III'),
(330, 16, 6, '23'),
(331, 16, 7, 'Internet'),
(332, 16, 9, 'I do not know'),
(333, 16, 10, 'I do not know'),
(334, 16, 11, '5'),
(335, 16, 12, '5'),
(336, 16, 13, '5'),
(337, 16, 14, '5'),
(338, 16, 15, '5'),
(339, 16, 16, '5'),
(340, 16, 17, '5'),
(341, 16, 18, '5'),
(342, 16, 19, '5'),
(343, 16, 20, '5'),
(344, 16, 21, 'No'),
(345, 16, 23, 'Yes'),
(346, 16, 24, 'good work'),
(347, 17, 25, 'Citizen'),
(348, 17, 26, 'Internal'),
(349, 17, 27, 'Student'),
(350, 17, 28, 'Male'),
(351, 17, 29, 'Region III'),
(352, 17, 30, '23'),
(353, 17, 31, 'LOA'),
(354, 17, 33, 'I do not know'),
(355, 17, 34, 'I do not know'),
(356, 17, 35, '3'),
(357, 17, 36, '3'),
(358, 17, 37, '4'),
(359, 17, 38, '4'),
(360, 17, 39, '4'),
(361, 17, 40, '4'),
(362, 17, 41, '4'),
(363, 17, 42, '5'),
(364, 17, 43, '5'),
(365, 17, 44, '5'),
(366, 17, 45, 'Yes'),
(367, 17, 46, 'rude'),
(368, 17, 47, 'Yes'),
(369, 17, 48, 'thank you'),
(370, 18, 25, 'Citizen'),
(371, 18, 26, 'Internal'),
(372, 18, 27, 'Student'),
(373, 18, 28, 'Male'),
(374, 18, 29, 'Region III'),
(375, 18, 30, '23'),
(376, 18, 31, 'Good Moral'),
(377, 18, 33, 'I do not know'),
(378, 18, 34, 'I do not know'),
(379, 18, 35, '5'),
(380, 18, 36, '5'),
(381, 18, 37, '5'),
(382, 18, 38, '5'),
(383, 18, 39, '5'),
(384, 18, 40, '5'),
(385, 18, 41, '5'),
(386, 18, 42, '5'),
(387, 18, 43, '5'),
(388, 18, 44, '5'),
(389, 18, 45, 'Yes'),
(390, 18, 46, 'I want the service'),
(391, 18, 47, 'Yes'),
(392, 18, 48, 'rude provider'),
(393, 19, 49, 'Citizen'),
(394, 19, 50, 'Internal'),
(395, 19, 51, 'Student'),
(396, 19, 52, 'Male'),
(397, 19, 53, 'Region III'),
(398, 19, 54, '23'),
(399, 19, 55, 'Clearance'),
(400, 19, 57, 'I do not know'),
(401, 19, 58, 'I do not know'),
(402, 19, 59, '4. I do not know what a CC is and I did NOT see one in this office’s CC.'),
(403, 19, 60, '5. N/A'),
(404, 19, 61, 'N/A'),
(405, 19, 62, '5'),
(406, 19, 63, '5'),
(407, 19, 64, '5'),
(408, 19, 65, '5'),
(409, 19, 66, '5'),
(410, 19, 67, '5'),
(411, 19, 68, '5'),
(412, 19, 69, '5'),
(413, 19, 70, '5'),
(414, 19, 71, '5'),
(415, 19, 72, 'No'),
(416, 19, 74, 'Yes'),
(417, 20, 49, 'Citizen'),
(418, 20, 50, 'Internal'),
(419, 20, 51, 'Student'),
(420, 20, 52, 'Male'),
(421, 20, 53, 'Region IV-B'),
(422, 20, 54, '23'),
(423, 20, 55, 'TOR'),
(424, 20, 57, 'I do not know'),
(425, 20, 58, 'I do not know'),
(426, 20, 59, '1. I know what a CC is and I saw this office’s CC.'),
(427, 20, 60, '1. Easy to see'),
(428, 20, 61, 'Helped very much'),
(429, 20, 62, '4'),
(430, 20, 63, '4'),
(431, 20, 64, '5'),
(432, 20, 65, '5'),
(433, 20, 66, '5'),
(434, 20, 67, '5'),
(435, 20, 68, '5'),
(436, 20, 69, '5'),
(437, 20, 70, '5'),
(438, 20, 71, '5'),
(439, 20, 72, 'No'),
(440, 20, 74, 'Yes'),
(441, 21, 1, 'Citizen'),
(442, 21, 2, 'Internal'),
(443, 21, 3, 'Student'),
(444, 21, 4, 'Male'),
(445, 21, 5, 'Region III'),
(446, 21, 6, '23'),
(447, 21, 7, 'Systems Development'),
(448, 21, 9, 'I do not know'),
(449, 21, 10, 'I do not know'),
(450, 21, 11, '5'),
(451, 21, 12, '5'),
(452, 21, 13, '5'),
(453, 21, 14, '5'),
(454, 21, 15, '5'),
(455, 21, 16, '5'),
(456, 21, 17, '5'),
(457, 21, 18, '5'),
(458, 21, 19, '5'),
(459, 21, 20, '5'),
(460, 21, 21, 'No'),
(461, 21, 23, 'Yes'),
(462, 22, 1, 'Citizen'),
(463, 22, 2, 'Internal'),
(464, 22, 3, 'Faculty Member'),
(465, 22, 4, 'Male'),
(466, 22, 5, 'Region III'),
(467, 22, 6, '23'),
(468, 22, 7, 'Systems Development'),
(469, 22, 9, 'John Doe'),
(470, 22, 10, 'Job Order'),
(471, 22, 11, '5'),
(472, 22, 12, '5'),
(473, 22, 13, '5'),
(474, 22, 14, '5'),
(475, 22, 15, '5'),
(476, 22, 16, '5'),
(477, 22, 17, '5'),
(478, 22, 18, '5'),
(479, 22, 19, '5'),
(480, 22, 20, '5'),
(481, 22, 21, 'No'),
(482, 22, 23, 'Yes'),
(483, 23, 1, 'Citizen'),
(484, 23, 2, 'Internal'),
(485, 23, 3, 'Faculty Member'),
(486, 23, 4, 'Female'),
(487, 23, 5, 'Region III'),
(488, 23, 6, '34'),
(489, 23, 7, 'Internet'),
(490, 23, 9, 'John Doe'),
(491, 23, 10, 'Job Order'),
(492, 23, 11, '5'),
(493, 23, 12, '5'),
(494, 23, 13, '5'),
(495, 23, 14, '5'),
(496, 23, 15, '5'),
(497, 23, 16, '5'),
(498, 23, 17, '5'),
(499, 23, 18, '5'),
(500, 23, 19, '5'),
(501, 23, 20, '5'),
(502, 23, 21, 'No'),
(503, 23, 23, 'Yes'),
(504, 24, 49, 'Citizen'),
(505, 24, 50, 'Internal'),
(506, 24, 51, 'Student'),
(507, 24, 52, 'Male'),
(508, 24, 53, 'Region III'),
(509, 24, 54, '23'),
(510, 24, 55, 'TOR'),
(511, 24, 57, 'I do not know'),
(512, 24, 58, 'I do not know'),
(513, 24, 59, '4. I do not know what a CC is and I did NOT see one in this office’s CC.'),
(514, 24, 60, '5. N/A'),
(515, 24, 61, 'N/A'),
(516, 24, 62, '5'),
(517, 24, 63, '5'),
(518, 24, 64, '5'),
(519, 24, 65, '5'),
(520, 24, 66, '5'),
(521, 24, 67, '5'),
(522, 24, 68, '5'),
(523, 24, 69, '5'),
(524, 24, 70, '5'),
(525, 24, 71, '3'),
(526, 24, 72, 'No'),
(527, 24, 74, 'Yes'),
(528, 24, 75, 'slow service'),
(529, 25, 49, 'Citizen'),
(530, 25, 50, 'Internal'),
(531, 25, 51, 'Student'),
(532, 25, 52, 'Female'),
(533, 25, 53, 'Region III'),
(534, 25, 54, '23'),
(535, 25, 55, 'TOR'),
(536, 25, 57, 'I do not know'),
(537, 25, 58, 'I do not know'),
(538, 25, 59, '4. I do not know what a CC is and I did NOT see one in this office’s CC.'),
(539, 25, 60, '5. N/A'),
(540, 25, 61, 'N/A'),
(541, 25, 62, '5'),
(542, 25, 63, '5'),
(543, 25, 64, '5'),
(544, 25, 65, '5'),
(545, 25, 66, '5'),
(546, 25, 67, '5'),
(547, 25, 68, '5'),
(548, 25, 69, '5'),
(549, 25, 70, '5'),
(550, 25, 71, '5'),
(551, 25, 72, 'No'),
(552, 25, 74, 'Yes'),
(553, 25, 75, 'slow service'),
(554, 26, 49, 'Citizen'),
(555, 26, 50, 'Internal'),
(556, 26, 51, 'Student'),
(557, 26, 52, 'Male'),
(558, 26, 53, 'Region III'),
(559, 26, 54, '23'),
(560, 26, 55, 'TOR'),
(561, 26, 57, 'Mark Doe'),
(562, 26, 58, 'Faculty Member'),
(563, 26, 59, '4. I do not know what a CC is and I did NOT see one in this office’s CC.'),
(564, 26, 60, '5. N/A'),
(565, 26, 61, 'N/A'),
(566, 26, 62, '5'),
(567, 26, 63, '5'),
(568, 26, 64, '5'),
(569, 26, 65, '5'),
(570, 26, 66, '5'),
(571, 26, 67, '4'),
(572, 26, 68, '5'),
(573, 26, 69, '5'),
(574, 26, 70, '5'),
(575, 26, 71, '5'),
(576, 26, 72, 'Yes'),
(577, 26, 73, 'Rude'),
(578, 26, 74, 'Yes'),
(579, 27, 49, 'Citizen'),
(580, 27, 50, 'Internal'),
(581, 27, 51, 'Student'),
(582, 27, 52, 'Male'),
(583, 27, 53, 'Region III'),
(584, 27, 54, '23'),
(585, 27, 55, 'TOR'),
(586, 27, 57, 'Mark Doe'),
(587, 27, 58, 'Faculty Member'),
(588, 27, 59, '4. I do not know what a CC is and I did NOT see one in this office’s CC.'),
(589, 27, 60, '5. N/A'),
(590, 27, 61, 'N/A'),
(591, 27, 62, '5'),
(592, 27, 63, '5'),
(593, 27, 64, '5'),
(594, 27, 65, '5'),
(595, 27, 66, '4'),
(596, 27, 67, '5'),
(597, 27, 68, '5'),
(598, 27, 69, '4'),
(599, 27, 70, '5'),
(600, 27, 71, '5'),
(601, 27, 72, 'Yes'),
(602, 27, 73, 'test'),
(603, 27, 74, 'Yes'),
(604, 28, 49, 'Citizen'),
(605, 28, 50, 'Internal'),
(606, 28, 51, 'Student'),
(607, 28, 52, 'Male'),
(608, 28, 53, 'Region III'),
(609, 28, 54, '23'),
(610, 28, 55, 'Clearance'),
(611, 28, 57, 'Mark Doe'),
(612, 28, 58, 'Faculty Member'),
(613, 28, 59, '4. I do not know what a CC is and I did NOT see one in this office’s CC.'),
(614, 28, 60, '5. N/A'),
(615, 28, 61, 'N/A'),
(616, 28, 62, '5'),
(617, 28, 63, '5'),
(618, 28, 64, '5'),
(619, 28, 65, '5'),
(620, 28, 66, '4'),
(621, 28, 67, '5'),
(622, 28, 68, '5'),
(623, 28, 69, '4'),
(624, 28, 70, '5'),
(625, 28, 71, '5'),
(626, 28, 72, 'Yes'),
(627, 28, 73, 'test'),
(628, 28, 74, 'Yes'),
(629, 29, 154, 'Citizen'),
(630, 29, 155, 'Internal'),
(631, 29, 156, 'Student'),
(632, 29, 157, 'Male'),
(633, 29, 158, 'Region III'),
(634, 29, 159, '23'),
(635, 29, 160, 'Coffee'),
(636, 29, 162, 'John'),
(637, 29, 163, 'Barista'),
(638, 29, 164, '3'),
(639, 29, 165, '4'),
(640, 29, 166, '5'),
(641, 29, 167, '5'),
(642, 29, 168, 'N/A'),
(643, 29, 169, '4'),
(644, 29, 170, '4'),
(645, 29, 171, '5'),
(646, 29, 172, '5'),
(647, 29, 173, '5'),
(648, 29, 174, 'No'),
(649, 29, 176, 'Yes'),
(650, 29, 177, 'ang bait ni ate pero si kuya suplado'),
(651, 30, 179, 'Government'),
(652, 30, 180, 'ggg'),
(653, 30, 181, 'External'),
(654, 30, 182, 'Faculty Member'),
(655, 30, 183, 'Male'),
(656, 30, 184, 'Region III'),
(657, 30, 185, '21'),
(658, 30, 186, 'Tour'),
(659, 30, 188, 'I do not know'),
(660, 30, 189, 'I do not know'),
(661, 30, 190, '4'),
(662, 30, 191, '4'),
(663, 30, 192, '5'),
(664, 30, 193, '4'),
(665, 30, 194, '5'),
(666, 30, 195, '4'),
(667, 30, 196, '5'),
(668, 30, 197, '4'),
(669, 30, 198, '5'),
(670, 30, 199, '5'),
(671, 30, 200, 'No'),
(672, 30, 202, 'Yes'),
(673, 31, 179, 'Government'),
(674, 31, 180, 'jjjj'),
(675, 31, 181, 'External'),
(676, 31, 182, 'Student'),
(677, 31, 183, 'Female'),
(678, 31, 184, 'Region III'),
(679, 31, 185, '21'),
(680, 31, 186, 'Coffee'),
(681, 31, 188, 'I do not know'),
(682, 31, 189, 'I do not know'),
(683, 31, 190, '5'),
(684, 31, 191, '5'),
(685, 31, 192, '5'),
(686, 31, 193, '5'),
(687, 31, 194, '5'),
(688, 31, 195, '5'),
(689, 31, 196, '4'),
(690, 31, 197, '4'),
(691, 31, 198, '4'),
(692, 31, 199, '5'),
(693, 31, 200, 'No'),
(694, 31, 202, 'Yes'),
(695, 32, 179, 'Citizen'),
(696, 32, 181, 'Internal'),
(697, 32, 182, 'Student'),
(698, 32, 183, 'Male'),
(699, 32, 184, 'Region III'),
(700, 32, 185, '21'),
(701, 32, 186, 'Tour'),
(702, 32, 188, 'John'),
(703, 32, 189, 'Tour Guide'),
(704, 32, 190, '5'),
(705, 32, 191, '3'),
(706, 32, 192, 'N/A'),
(707, 32, 193, '4'),
(708, 32, 194, '5'),
(709, 32, 195, '4'),
(710, 32, 196, '5'),
(711, 32, 197, '4'),
(712, 32, 198, '5'),
(713, 32, 199, '5'),
(714, 32, 200, 'No'),
(715, 32, 202, 'Yes'),
(716, 33, 179, 'Citizen'),
(717, 33, 181, 'Internal'),
(718, 33, 182, 'Student'),
(719, 33, 183, 'Male'),
(720, 33, 184, 'Region III'),
(721, 33, 185, '21'),
(722, 33, 186, 'Coffee'),
(723, 33, 188, 'John'),
(724, 33, 189, 'Tour Guide'),
(725, 33, 190, '5'),
(726, 33, 191, '4'),
(727, 33, 192, '4'),
(728, 33, 193, '5'),
(729, 33, 194, '4'),
(730, 33, 195, '4'),
(731, 33, 196, '5'),
(732, 33, 197, '4'),
(733, 33, 198, '5'),
(734, 33, 199, '5'),
(735, 33, 200, 'No'),
(736, 33, 202, 'Yes'),
(737, 33, 203, 'Thank you po'),
(738, 34, 179, 'Citizen'),
(739, 34, 181, 'Internal'),
(740, 34, 182, 'Student'),
(741, 34, 183, 'Male'),
(742, 34, 184, 'Region III'),
(743, 34, 185, '21'),
(744, 34, 186, 'Tour'),
(745, 34, 188, 'John'),
(746, 34, 189, 'Tour Guide'),
(747, 34, 190, '5'),
(748, 34, 191, '4'),
(749, 34, 192, '4'),
(750, 34, 193, '5'),
(751, 34, 194, '4'),
(752, 34, 195, '4'),
(753, 34, 196, '5'),
(754, 34, 197, '4'),
(755, 34, 198, '5'),
(756, 34, 199, '5'),
(757, 34, 200, 'No'),
(758, 34, 202, 'Yes'),
(759, 34, 203, 'Thank you po');

-- --------------------------------------------------------

--
-- Table structure for table `field_options`
--

CREATE TABLE `field_options` (
  `option_id` int(11) NOT NULL,
  `field_id` int(11) DEFAULT NULL,
  `option_label` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `field_options`
--

INSERT INTO `field_options` (`option_id`, `field_id`, `option_label`) VALUES
(1, 1, 'Citizen'),
(2, 1, 'Business'),
(3, 1, 'Government'),
(4, 2, 'Internal'),
(5, 2, 'External'),
(6, 3, 'Student'),
(7, 3, 'Faculty Member'),
(8, 3, 'Non-Academic Staff'),
(9, 4, 'Male'),
(10, 4, 'Female'),
(11, 4, 'Prefer not to say'),
(12, 7, 'Internet'),
(13, 7, 'Systems Development'),
(14, 21, 'Yes'),
(15, 21, 'No'),
(16, 23, 'Yes'),
(17, 23, 'No'),
(18, 25, 'Citizen'),
(19, 25, 'Business'),
(20, 25, 'Government'),
(21, 26, 'Internal'),
(22, 26, 'External'),
(23, 27, 'Student'),
(24, 27, 'Faculty Member'),
(25, 27, 'Non-Academic Staff'),
(26, 28, 'Male'),
(27, 28, 'Female'),
(28, 28, 'Prefer not to say'),
(29, 31, 'Good Moral'),
(30, 31, 'LOA'),
(31, 45, 'Yes'),
(32, 45, 'No'),
(33, 47, 'Yes'),
(34, 47, 'No'),
(35, 49, 'Citizen'),
(36, 49, 'Business'),
(37, 49, 'Government'),
(38, 50, 'Internal'),
(39, 50, 'External'),
(40, 51, 'Student'),
(41, 51, 'Faculty Member'),
(42, 51, 'Non-Academic Staff'),
(43, 52, 'Male'),
(44, 52, 'Female'),
(45, 52, 'Prefer not to say'),
(46, 55, 'Clearance'),
(47, 55, 'TOR'),
(48, 59, '1. I know what a CC is and I saw this office’s CC.'),
(49, 59, '2. I know what a CC is but I did NOT see this office’s CC.'),
(50, 59, '3. I learned of the CC only when I saw this office’s CC.'),
(51, 59, '4. I do not know what a CC is and I did NOT see one in this office’s CC.'),
(52, 60, '1. Easy to see'),
(53, 60, '2. Somewhat easy to see'),
(54, 60, '3. Difficult to see'),
(55, 60, '4. Not visible at all'),
(56, 60, '5. N/A'),
(57, 61, 'Helped very much'),
(58, 61, 'Somewhat helped'),
(59, 61, 'Did not help'),
(60, 61, 'N/A'),
(61, 72, 'Yes'),
(62, 72, 'No'),
(63, 74, 'Yes'),
(64, 74, 'No'),
(65, 76, 'Citizen'),
(66, 76, 'Business'),
(67, 76, 'Government'),
(68, 77, 'Internal'),
(69, 77, 'External'),
(70, 78, 'Student'),
(71, 78, 'Faculty Member'),
(72, 78, 'Non-Academic Staff'),
(73, 79, 'Male'),
(74, 79, 'Female'),
(75, 79, 'Prefer not to say'),
(76, 82, 'Dental Check up'),
(77, 82, 'Med cert'),
(78, 86, '1. I know what a CC is and I saw this office’s CC.'),
(79, 86, '2. I know what a CC is but I did NOT see this office’s CC.'),
(80, 86, '3. I learned of the CC only when I saw this office’s CC.'),
(81, 86, '4. I do not know what a CC is and I did NOT see one in this office’s CC.'),
(82, 87, '1. Easy to see'),
(83, 87, '2. Somewhat easy to see'),
(84, 87, '3. Difficult to see'),
(85, 87, '4. Not visible at all'),
(86, 87, '5. N/A'),
(87, 88, 'Helped very much'),
(88, 88, 'Somewhat helped'),
(89, 88, 'Did not help'),
(90, 88, 'N/A'),
(91, 99, 'Yes'),
(92, 99, 'No'),
(93, 101, 'Yes'),
(94, 101, 'No'),
(95, 103, 'Citizen'),
(96, 103, 'Business'),
(97, 103, 'Government'),
(98, 104, 'Internal'),
(99, 104, 'External'),
(100, 105, 'Student'),
(101, 105, 'Faculty Member'),
(102, 105, 'Non-Academic Staff'),
(103, 106, 'Male'),
(104, 106, 'Female'),
(105, 106, 'Prefer not to say'),
(106, 109, 'Ipsum'),
(107, 109, 'Lorem'),
(108, 113, '1. I know what a CC is and I saw this office’s CC.'),
(109, 113, '2. I know what a CC is but I did NOT see this office’s CC.'),
(110, 113, '3. I learned of the CC only when I saw this office’s CC.'),
(111, 113, '4. I do not know what a CC is and I did NOT see one in this office’s CC.'),
(112, 114, '1. Easy to see'),
(113, 114, '2. Somewhat easy to see'),
(114, 114, '3. Difficult to see'),
(115, 114, '4. Not visible at all'),
(116, 114, '5. N/A'),
(117, 115, 'Helped very much'),
(118, 115, 'Somewhat helped'),
(119, 115, 'Did not help'),
(120, 115, 'N/A'),
(121, 126, 'Yes'),
(122, 126, 'No'),
(123, 128, 'Yes'),
(124, 128, 'No'),
(125, 130, 'Citizen'),
(126, 130, 'Business'),
(127, 130, 'Government'),
(128, 131, 'Internal'),
(129, 131, 'External'),
(130, 132, 'Student'),
(131, 132, 'Faculty Member'),
(132, 132, 'Non-Academic Staff'),
(133, 133, 'Male'),
(134, 133, 'Female'),
(135, 133, 'Prefer not to say'),
(136, 136, 'Coffee'),
(137, 136, 'Tour'),
(138, 150, 'Yes'),
(139, 150, 'No'),
(140, 152, 'Yes'),
(141, 152, 'No'),
(142, 154, 'Citizen'),
(143, 154, 'Business'),
(144, 154, 'Government'),
(145, 155, 'Internal'),
(146, 155, 'External'),
(147, 156, 'Student'),
(148, 156, 'Faculty Member'),
(149, 156, 'Non-Academic Staff'),
(150, 157, 'Male'),
(151, 157, 'Female'),
(152, 157, 'Prefer not to say'),
(153, 160, 'Coffee'),
(154, 160, 'Tour'),
(155, 174, 'Yes'),
(156, 174, 'No'),
(157, 176, 'Yes'),
(158, 176, 'No'),
(159, 179, 'Citizen'),
(160, 179, 'Business'),
(161, 179, 'Government'),
(162, 181, 'Internal'),
(163, 181, 'External'),
(164, 182, 'Student'),
(165, 182, 'Faculty Member'),
(166, 182, 'Non-Academic Staff'),
(167, 183, 'Male'),
(168, 183, 'Female'),
(169, 183, 'Prefer not to say'),
(170, 186, 'Coffee'),
(171, 186, 'Tour'),
(172, 200, 'Yes'),
(173, 200, 'No'),
(174, 202, 'Yes'),
(175, 202, 'No');

-- --------------------------------------------------------

--
-- Table structure for table `forms`
--

CREATE TABLE `forms` (
  `form_id` int(11) NOT NULL,
  `form_group_id` varchar(50) DEFAULT NULL,
  `version_number` int(11) NOT NULL DEFAULT 1,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `status` enum('Draft','Active','Archived') DEFAULT 'Draft',
  `department_id` int(11) DEFAULT NULL,
  `form_type` enum('CC','Non-CC') NOT NULL DEFAULT 'CC',
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `header_1` varchar(255) DEFAULT 'Republic of the Philippines',
  `header_2` varchar(255) DEFAULT 'CENTRAL LUZON STATE UNIVERSITY',
  `header_3` varchar(255) DEFAULT 'Science City of Muñoz, Nueva Ecija',
  `tagline` varchar(255) DEFAULT 'HELP US SERVE YOU BETTER!',
  `step_1_instruction` text DEFAULT NULL,
  `step_2_instruction` text DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `forms`
--

INSERT INTO `forms` (`form_id`, `form_group_id`, `version_number`, `title`, `description`, `created_at`, `status`, `department_id`, `form_type`, `updated_at`, `header_1`, `header_2`, `header_3`, `tagline`, `step_1_instruction`, `step_2_instruction`, `deleted_at`) VALUES
(1, 'grp_b959f04f12b59e83', 1, 'MANAGEMENT INFORMATION SYSTEMS OFFICE FEEDBACK FORM', NULL, '2026-11-25 10:19:44', 'Active', 2, 'Non-CC', '2026-12-06 00:23:53', 'Republic of the Philippines', 'CENTRAL LUZON STATE UNIVERSITY', 'Science City of Muñoz, Nueva Ecija', 'HELP US SERVE YOU BETTER!', NULL, NULL, NULL),
(2, 'grp_03cf4cee5a2afa81', 1, 'OFFICE OF STUDENTS AFFAIRS FEEDBACK FORM', NULL, '2026-11-25 14:09:07', 'Active', 3, 'Non-CC', '2026-12-06 00:23:53', 'Republic of the Philippines', 'CENTRAL LUZON STATE UNIVERSITY', 'Science City of Muñoz, Nueva Ecija', 'HELP US SERVE YOU BETTER!', NULL, NULL, NULL),
(3, 'grp_71eceff994387a67', 1, 'OFFICE OF ADMISSION CITIZEN\'S CHARTER FEEDBACK FORM', NULL, '2026-11-26 01:11:57', 'Active', 4, 'CC', '2026-12-06 00:23:53', 'Republic of the Philippines', 'CENTRAL LUZON STATE UNIVERSITY', 'Science City of Muñoz, Nueva Ecija', 'HELP US SERVE YOU BETTER!', NULL, NULL, NULL),
(4, 'grp_92ec3fa258b32fe6', 1, 'INFIRMARY CITIZEN\'S CHARTER FEEDBACK FORM', NULL, '2026-11-26 05:07:25', 'Active', 5, 'CC', '2026-12-06 00:23:53', 'Republic of the Philippines', 'CENTRAL LUZON STATE UNIVERSITY', 'Science City of Muñoz, Nueva Ecija', 'HELP US SERVE YOU BETTER!', NULL, NULL, NULL),
(5, 'grp_f1fbbad61f27ddb0', 1, 'TEST CITIZEN\'S CHARTER FEEDBACK FORM', NULL, '2026-11-26 05:13:01', 'Active', 6, 'CC', '2026-12-06 00:23:53', 'Republic of the Philippines', 'CENTRAL LUZON STATE UNIVERSITY', 'Science City of Muñoz, Nueva Ecija', 'HELP US SERVE YOU BETTER!', NULL, NULL, NULL),
(6, 'grp_0072eec45bb33d39', 1, 'DUNGON FEEDBACK FORM', NULL, '2026-11-26 06:25:54', 'Archived', 7, 'Non-CC', '2026-12-06 00:23:53', 'Republic of the Philippines', 'CENTRAL LUZON STATE UNIVERSITY', 'Science City of Muñoz, Nueva Ecija', 'HELP US SERVE YOU BETTER!', NULL, NULL, NULL),
(7, 'grp_0072eec45bb33d39', 2, 'DUNGON FEEDBACK FORM', NULL, '2026-11-26 06:36:16', 'Archived', 7, 'Non-CC', '2026-12-06 00:23:53', 'Republic of the Philippines', 'CENTRAL LUZON STATE UNIVERSITY', 'Science City of Muñoz, Nueva Ecija', 'HELP US SERVE YOU BETTER!', NULL, NULL, NULL),
(8, 'grp_27da67cd49d07c5f', 1, 'DUNGON FEEDBACK FORM', NULL, '2026-11-29 06:35:08', 'Active', 7, 'Non-CC', '2026-12-06 00:23:53', 'Republic of the Philippines', 'CENTRAL LUZON STATE UNIVERSITY', 'Science City of Muñoz, Nueva Ecija', 'HELP US SERVE YOU BETTER!', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `form_fields`
--

CREATE TABLE `form_fields` (
  `field_id` int(11) NOT NULL,
  `form_id` int(11) NOT NULL,
  `step_number` int(11) NOT NULL DEFAULT 4,
  `field_label` varchar(255) NOT NULL,
  `input_type` varchar(50) NOT NULL,
  `is_required` tinyint(1) DEFAULT 1,
  `display_order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `form_fields`
--

INSERT INTO `form_fields` (`field_id`, `form_id`, `step_number`, `field_label`, `input_type`, `is_required`, `display_order`) VALUES
(1, 1, 1, 'Client Type', 'radio', 1, 1),
(2, 1, 1, 'Transaction Type', 'radio', 1, 2),
(3, 1, 1, 'Client Classification', 'radio', 1, 3),
(4, 1, 1, 'Sex', 'radio', 1, 4),
(5, 1, 1, 'Region of Residence', 'text', 1, 5),
(6, 1, 1, 'Age', 'number', 1, 6),
(7, 1, 1, 'Service Availed', 'dropdown', 1, 7),
(8, 1, 1, 'Name of Office/Department', 'text', 1, 8),
(9, 1, 1, 'Name of Service Provider:', 'text', 1, 9),
(10, 1, 1, 'Position of Service Provider:', 'text', 1, 10),
(11, 1, 3, 'SQD0: I am satisfied with the service that I availed.', 'radio_card', 1, 11),
(12, 1, 3, 'SQD1: I spent a reasonable amount of time for my transaction.', 'radio_card', 1, 12),
(13, 1, 3, 'SQD2: The office followed the transaction’s requirement from the office or its website.', 'radio_card', 1, 13),
(14, 1, 3, 'SQD3: The steps (including payment) I needed to do for my transaction were easy and simple.', 'radio_card', 1, 14),
(15, 1, 3, 'SQD4: I easily found information about my transaction from the office or its website.', 'radio_card', 1, 15),
(16, 1, 3, 'SQD5: I paid a reasonable amount of fees for my transaction.', 'radio_card', 1, 16),
(17, 1, 3, 'SQD6: I feel the office was fair to everyone, or “walang palakasan” during my transaction.', 'radio_card', 1, 17),
(18, 1, 3, 'SQD7: I was treated courteously by the staff, and (I asked for help) the staff was helpful.', 'radio_card', 1, 18),
(19, 1, 3, 'SQD8: I got what I needed from the government office, or (if denied) denial of request was sufficiently explained to me.', 'radio_card', 1, 19),
(20, 1, 3, 'Overall, how would you rate your entire educational experience at CLSU? (1 as the lowest and 5 as the highest)', 'star_rating', 1, 20),
(21, 1, 4, 'Have you experienced any form of harassment during the transaction in this office?', 'radio', 1, 21),
(22, 1, 4, 'If yes, please detail the harassment you experienced:', 'text', 0, 22),
(23, 1, 4, 'Overall, I would recommend CLSU to my peers.', 'radio', 1, 23),
(24, 1, 4, 'Suggestions on how we can further improve our services(optional):', 'text', 0, 24),
(25, 2, 1, 'Client Type', 'radio', 1, 1),
(26, 2, 1, 'Transaction Type', 'radio', 1, 2),
(27, 2, 1, 'Client Classification', 'radio', 1, 3),
(28, 2, 1, 'Sex', 'radio', 1, 4),
(29, 2, 1, 'Region of Residence', 'text', 1, 5),
(30, 2, 1, 'Age', 'number', 1, 6),
(31, 2, 1, 'Service Availed', 'dropdown', 1, 7),
(32, 2, 1, 'Name of Office/Department', 'text', 1, 8),
(33, 2, 1, 'Name of Service Provider:', 'text', 1, 9),
(34, 2, 1, 'Position of Service Provider:', 'text', 1, 10),
(35, 2, 3, 'SQD0: I am satisfied with the service that I availed.', 'radio_card', 1, 11),
(36, 2, 3, 'SQD1: I spent a reasonable amount of time for my transaction.', 'radio_card', 1, 12),
(37, 2, 3, 'SQD2: The office followed the transaction’s requirement from the office or its website.', 'radio_card', 1, 13),
(38, 2, 3, 'SQD3: The steps (including payment) I needed to do for my transaction were easy and simple.', 'radio_card', 1, 14),
(39, 2, 3, 'SQD4: I easily found information about my transaction from the office or its website.', 'radio_card', 1, 15),
(40, 2, 3, 'SQD5: I paid a reasonable amount of fees for my transaction.', 'radio_card', 1, 16),
(41, 2, 3, 'SQD6: I feel the office was fair to everyone, or “walang palakasan” during my transaction.', 'radio_card', 1, 17),
(42, 2, 3, 'SQD7: I was treated courteously by the staff, and (I asked for help) the staff was helpful.', 'radio_card', 1, 18),
(43, 2, 3, 'SQD8: I got what I needed from the government office, or (if denied) denial of request was sufficiently explained to me.', 'radio_card', 1, 19),
(44, 2, 3, 'Overall, how would you rate your entire educational experience at CLSU? (1 as the lowest and 5 as the highest)', 'star_rating', 1, 20),
(45, 2, 4, 'Have you experienced any form of harassment during the transaction in this office?', 'radio', 1, 21),
(46, 2, 4, 'If yes, please detail the harassment you experienced:', 'text', 0, 22),
(47, 2, 4, 'Overall, I would recommend CLSU to my peers.', 'radio', 1, 23),
(48, 2, 4, 'Suggestions on how we can further improve our services(optional):', 'text', 0, 24),
(49, 3, 1, 'Client Type', 'radio', 1, 1),
(50, 3, 1, 'Transaction Type', 'radio', 1, 2),
(51, 3, 1, 'Client Classification', 'radio', 1, 3),
(52, 3, 1, 'Sex', 'radio', 1, 4),
(53, 3, 1, 'Region of Residence', 'text', 1, 5),
(54, 3, 1, 'Age', 'number', 1, 6),
(55, 3, 1, 'Service Availed', 'dropdown', 1, 7),
(56, 3, 1, 'Name of Office/Department', 'text', 1, 8),
(57, 3, 1, 'Name of Service Provider:', 'text', 1, 9),
(58, 3, 1, 'Position of Service Provider:', 'text', 1, 10),
(59, 3, 2, 'CC1: Which of the following best describes your awareness of a CC?', 'radio', 1, 11),
(60, 3, 2, 'CC2: If aware of CC (answered 1-3 in CC1), would you say that the CC on this office was…?', 'radio', 1, 12),
(61, 3, 2, 'CC3: If aware of CC (answered codes 1-3 in CC1), how much did the CC help you in your transaction?', 'radio', 1, 13),
(62, 3, 3, 'SQD0: I am satisfied with the service that I availed.', 'radio_card', 1, 14),
(63, 3, 3, 'SQD1: I spent a reasonable amount of time for my transaction.', 'radio_card', 1, 15),
(64, 3, 3, 'SQD2: The office followed the transaction’s requirement from the office or its website.', 'radio_card', 1, 16),
(65, 3, 3, 'SQD3: The steps (including payment) I needed to do for my transaction were easy and simple.', 'radio_card', 1, 17),
(66, 3, 3, 'SQD4: I easily found information about my transaction from the office or its website.', 'radio_card', 1, 18),
(67, 3, 3, 'SQD5: I paid a reasonable amount of fees for my transaction.', 'radio_card', 1, 19),
(68, 3, 3, 'SQD6: I feel the office was fair to everyone, or “walang palakasan” during my transaction.', 'radio_card', 1, 20),
(69, 3, 3, 'SQD7: I was treated courteously by the staff, and (I asked for help) the staff was helpful.', 'radio_card', 1, 21),
(70, 3, 3, 'SQD8: I got what I needed from the government office, or (if denied) denial of request was sufficiently explained to me.', 'radio_card', 1, 22),
(71, 3, 3, 'Overall, how would you rate your entire educational experience at CLSU? (1 as the lowest and 5 as the highest)', 'star_rating', 1, 23),
(72, 3, 4, 'Have you experienced any form of harassment during the transaction in this office?', 'radio', 1, 24),
(73, 3, 4, 'If yes, please detail the harassment you experienced:', 'text', 0, 25),
(74, 3, 4, 'Overall, I would recommend CLSU to my peers.', 'radio', 1, 26),
(75, 3, 4, 'Suggestions on how we can further improve our services(optional):', 'text', 0, 27),
(76, 4, 1, 'Client Type', 'radio', 1, 1),
(77, 4, 1, 'Transaction Type', 'radio', 1, 2),
(78, 4, 1, 'Client Classification', 'radio', 1, 3),
(79, 4, 1, 'Sex', 'radio', 1, 4),
(80, 4, 1, 'Region of Residence', 'text', 1, 5),
(81, 4, 1, 'Age', 'number', 1, 6),
(82, 4, 1, 'Service Availed', 'dropdown', 1, 7),
(83, 4, 1, 'Name of Office/Department', 'text', 1, 8),
(84, 4, 1, 'Name of Service Provider:', 'text', 1, 9),
(85, 4, 1, 'Position of Service Provider:', 'text', 1, 10),
(86, 4, 2, 'CC1: Which of the following best describes your awareness of a CC?', 'radio', 1, 11),
(87, 4, 2, 'CC2: If aware of CC (answered 1-3 in CC1), would you say that the CC on this office was…?', 'radio', 1, 12),
(88, 4, 2, 'CC3: If aware of CC (answered codes 1-3 in CC1), how much did the CC help you in your transaction?', 'radio', 1, 13),
(89, 4, 3, 'SQD0: I am satisfied with the service that I availed.', 'radio_card', 1, 14),
(90, 4, 3, 'SQD1: I spent a reasonable amount of time for my transaction.', 'radio_card', 1, 15),
(91, 4, 3, 'SQD2: The office followed the transaction’s requirement from the office or its website.', 'radio_card', 1, 16),
(92, 4, 3, 'SQD3: The steps (including payment) I needed to do for my transaction were easy and simple.', 'radio_card', 1, 17),
(93, 4, 3, 'SQD4: I easily found information about my transaction from the office or its website.', 'radio_card', 1, 18),
(94, 4, 3, 'SQD5: I paid a reasonable amount of fees for my transaction.', 'radio_card', 1, 19),
(95, 4, 3, 'SQD6: I feel the office was fair to everyone, or “walang palakasan” during my transaction.', 'radio_card', 1, 20),
(96, 4, 3, 'SQD7: I was treated courteously by the staff, and (I asked for help) the staff was helpful.', 'radio_card', 1, 21),
(97, 4, 3, 'SQD8: I got what I needed from the government office, or (if denied) denial of request was sufficiently explained to me.', 'radio_card', 1, 22),
(98, 4, 3, 'Overall, how would you rate your entire educational experience at CLSU? (1 as the lowest and 5 as the highest)', 'star_rating', 1, 23),
(99, 4, 4, 'Have you experienced any form of harassment during the transaction in this office?', 'radio', 1, 24),
(100, 4, 4, 'If yes, please detail the harassment you experienced:', 'text', 0, 25),
(101, 4, 4, 'Overall, I would recommend CLSU to my peers.', 'radio', 1, 26),
(102, 4, 4, 'Suggestions on how we can further improve our services(optional):', 'text', 0, 27),
(103, 5, 1, 'Client Type', 'radio', 1, 1),
(104, 5, 1, 'Transaction Type', 'radio', 1, 2),
(105, 5, 1, 'Client Classification', 'radio', 1, 3),
(106, 5, 1, 'Sex', 'radio', 1, 4),
(107, 5, 1, 'Region of Residence', 'text', 1, 5),
(108, 5, 1, 'Age', 'number', 1, 6),
(109, 5, 1, 'Service Availed', 'dropdown', 1, 7),
(110, 5, 1, 'Name of Office/Department', 'text', 1, 8),
(111, 5, 1, 'Name of Service Provider:', 'text', 1, 9),
(112, 5, 1, 'Position of Service Provider:', 'text', 1, 10),
(113, 5, 2, 'CC1: Which of the following best describes your awareness of a CC?', 'radio', 1, 11),
(114, 5, 2, 'CC2: If aware of CC (answered 1-3 in CC1), would you say that the CC on this office was…?', 'radio', 1, 12),
(115, 5, 2, 'CC3: If aware of CC (answered codes 1-3 in CC1), how much did the CC help you in your transaction?', 'radio', 1, 13),
(116, 5, 3, 'SQD0: I am satisfied with the service that I availed.', 'radio_card', 1, 14),
(117, 5, 3, 'SQD1: I spent a reasonable amount of time for my transaction.', 'radio_card', 1, 15),
(118, 5, 3, 'SQD2: The office followed the transaction’s requirement from the office or its website.', 'radio_card', 1, 16),
(119, 5, 3, 'SQD3: The steps (including payment) I needed to do for my transaction were easy and simple.', 'radio_card', 1, 17),
(120, 5, 3, 'SQD4: I easily found information about my transaction from the office or its website.', 'radio_card', 1, 18),
(121, 5, 3, 'SQD5: I paid a reasonable amount of fees for my transaction.', 'radio_card', 1, 19),
(122, 5, 3, 'SQD6: I feel the office was fair to everyone, or “walang palakasan” during my transaction.', 'radio_card', 1, 20),
(123, 5, 3, 'SQD7: I was treated courteously by the staff, and (I asked for help) the staff was helpful.', 'radio_card', 1, 21),
(124, 5, 3, 'SQD8: I got what I needed from the government office, or (if denied) denial of request was sufficiently explained to me.', 'radio_card', 1, 22),
(125, 5, 3, 'Overall, how would you rate your entire educational experience at CLSU? (1 as the lowest and 5 as the highest)', 'star_rating', 1, 23),
(126, 5, 4, 'Have you experienced any form of harassment during the transaction in this office?', 'radio', 1, 24),
(127, 5, 4, 'If yes, please detail the harassment you experienced:', 'text', 0, 25),
(128, 5, 4, 'Overall, I would recommend CLSU to my peers.', 'radio', 1, 26),
(129, 5, 4, 'Suggestions on how we can further improve our services(optional):', 'text', 0, 27),
(130, 6, 1, 'Client Type', 'radio', 1, 1),
(131, 6, 1, 'Transaction Type', 'radio', 1, 2),
(132, 6, 1, 'Client Classification', 'radio', 1, 3),
(133, 6, 1, 'Sex', 'radio', 1, 4),
(134, 6, 1, 'Region of Residence', 'text', 1, 5),
(135, 6, 1, 'Age', 'number', 1, 6),
(136, 6, 1, 'Service Availed', 'dropdown', 1, 7),
(137, 6, 1, 'Name of Office/Department', 'text', 1, 8),
(138, 6, 1, 'Name of Service Provider:', 'text', 1, 9),
(139, 6, 1, 'Position of Service Provider:', 'text', 1, 10),
(140, 6, 3, 'SQD0: I am satisfied with the service that I availed.', 'radio_card', 1, 11),
(141, 6, 3, 'SQD1: I spent a reasonable amount of time for my transaction.', 'radio_card', 1, 12),
(142, 6, 3, 'SQD2: The office followed the transaction’s requirement from the office or its website.', 'radio_card', 1, 13),
(143, 6, 3, 'SQD3: The steps (including payment) I needed to do for my transaction were easy and simple.', 'radio_card', 1, 14),
(144, 6, 3, 'SQD4: I easily found information about my transaction from the office or its website.', 'radio_card', 1, 15),
(145, 6, 3, 'SQD5: I paid a reasonable amount of fees for my transaction.', 'radio_card', 1, 16),
(146, 6, 3, 'SQD6: I feel the office was fair to everyone, or “walang palakasan” during my transaction.', 'radio_card', 1, 17),
(147, 6, 3, 'SQD7: I was treated courteously by the staff, and (I asked for help) the staff was helpful.', 'radio_card', 1, 18),
(148, 6, 3, 'SQD8: I got what I needed from the government office, or (if denied) denial of request was sufficiently explained to me.', 'radio_card', 1, 19),
(149, 6, 3, 'Overall, how would you rate your entire educational experience at CLSU? (1 as the lowest and 5 as the highest)', 'star_rating', 1, 20),
(150, 6, 4, 'Have you experienced any form of harassment during the transaction in this office?', 'radio', 1, 21),
(151, 6, 4, 'If yes, please detail the harassment you experienced:', 'text', 0, 22),
(152, 6, 4, 'Overall, I would recommend CLSU to my peers.', 'radio', 1, 23),
(153, 6, 4, 'Suggestions on how we can further improve our services(optional):', 'text', 0, 24),
(154, 7, 1, 'Client Type', 'radio', 1, 1),
(155, 7, 1, 'Transaction Type', 'radio', 1, 2),
(156, 7, 1, 'Client Classification', 'radio', 1, 3),
(157, 7, 1, 'Sex', 'radio', 1, 4),
(158, 7, 1, 'Region of Residence', 'text', 1, 5),
(159, 7, 1, 'Age', 'number', 1, 6),
(160, 7, 1, 'Service Availed', 'dropdown', 1, 7),
(161, 7, 1, 'Name of Office/Department', 'text', 1, 8),
(162, 7, 1, 'Name of Service Provider:', 'text', 1, 9),
(163, 7, 1, 'Position of Service Provider:', 'text', 1, 10),
(164, 7, 3, 'SQD0: I am satisfied with the service that I availed.', 'radio_card', 1, 11),
(165, 7, 3, 'SQD1: I spent a reasonable amount of time for my transaction.', 'radio_card', 1, 12),
(166, 7, 3, 'SQD2: The office followed the transaction’s requirement from the office or its website.', 'radio_card', 1, 13),
(167, 7, 3, 'SQD3: The steps (including payment) I needed to do for my transaction were easy and simple.', 'radio_card', 1, 14),
(168, 7, 3, 'SQD4: I easily found information about my transaction from the office or its website.', 'radio_card', 1, 15),
(169, 7, 3, 'SQD5: I paid a reasonable amount of fees for my transaction.', 'radio_card', 1, 16),
(170, 7, 3, 'SQD6: I feel the office was fair to everyone, or “walang palakasan” during my transaction.', 'radio_card', 1, 17),
(171, 7, 3, 'SQD7: I was treated courteously by the staff, and (I asked for help) the staff was helpful.', 'radio_card', 1, 18),
(172, 7, 3, 'SQD8: I got what I needed from the government office, or (if denied) denial of request was sufficiently explained to me.', 'radio_card', 1, 19),
(173, 7, 3, 'Overall, how would you rate your entire educational experience at CLSU? (1 as the lowest and 5 as the highest)', 'star_rating', 1, 20),
(174, 7, 4, 'Have you experienced any form of harassment during the transaction in this office?', 'radio', 1, 21),
(175, 7, 4, 'If yes, please detail the harassment you experienced:', 'text', 0, 22),
(176, 7, 4, 'Overall, I would recommend CLSU to my peers.', 'radio', 1, 23),
(177, 7, 4, 'Suggestions on how we can further improve our services(optional):', 'text', 0, 24),
(178, 7, 1, 'Agency', 'text', 0, 25),
(179, 8, 1, 'Client Type', 'radio', 1, 1),
(180, 8, 1, 'If Government, please specify agency/office:', 'text', 0, 2),
(181, 8, 1, 'Transaction Type', 'radio', 1, 3),
(182, 8, 1, 'Client Classification', 'radio', 1, 4),
(183, 8, 1, 'Sex', 'radio', 1, 5),
(184, 8, 1, 'Region of Residence', 'text', 1, 6),
(185, 8, 1, 'Age', 'number', 1, 7),
(186, 8, 1, 'Service Availed', 'dropdown', 1, 8),
(187, 8, 1, 'Name of Office/Department', 'text', 1, 9),
(188, 8, 1, 'Name of Service Provider:', 'text', 1, 10),
(189, 8, 1, 'Position of Service Provider:', 'text', 1, 11),
(190, 8, 3, 'SQD0: I am satisfied with the service that I availed.', 'radio_card', 1, 12),
(191, 8, 3, 'SQD1: I spent a reasonable amount of time for my transaction.', 'radio_card', 1, 13),
(192, 8, 3, 'SQD2: The office followed the transaction’s requirement from the office or its website.', 'radio_card', 1, 14),
(193, 8, 3, 'SQD3: The steps (including payment) I needed to do for my transaction were easy and simple.', 'radio_card', 1, 15),
(194, 8, 3, 'SQD4: I easily found information about my transaction from the office or its website.', 'radio_card', 1, 16),
(195, 8, 3, 'SQD5: I paid a reasonable amount of fees for my transaction.', 'radio_card', 1, 17),
(196, 8, 3, 'SQD6: I feel the office was fair to everyone, or “walang palakasan” during my transaction.', 'radio_card', 1, 18),
(197, 8, 3, 'SQD7: I was treated courteously by the staff, and (I asked for help) the staff was helpful.', 'radio_card', 1, 19),
(198, 8, 3, 'SQD8: I got what I needed from the government office, or (if denied) denial of request was sufficiently explained to me.', 'radio_card', 1, 20),
(199, 8, 3, 'Overall, how would you rate your entire educational experience at CLSU? (1 as the lowest and 5 as the highest)', 'star_rating', 1, 21),
(200, 8, 4, 'Have you experienced any form of harassment during the transaction in this office?', 'radio', 1, 22),
(201, 8, 4, 'If yes, please detail the harassment you experienced:', 'text', 0, 23),
(202, 8, 4, 'Overall, I would recommend CLSU to my peers.', 'radio', 1, 24),
(203, 8, 4, 'Suggestions on how we can further improve our services(optional):', 'text', 0, 25);

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_08_07_121940_create_account_table', 1),
(5, '2026_08_07_121940_create_approved_report_distribution_table', 1),
(6, '2026_08_07_121940_create_department_services_table', 1),
(7, '2026_08_07_121940_create_department_table', 1),
(8, '2026_08_07_121940_create_electronic_signature_table', 1),
(9, '2026_08_07_121940_create_feedback_answers_table', 1),
(10, '2026_08_07_121940_create_feedback_table', 1),
(11, '2026_08_07_121940_create_field_options_table', 1),
(12, '2026_08_07_121940_create_form_fields_table', 1),
(13, '2026_08_07_121940_create_forms_table', 1),
(14, '2026_08_07_121940_create_qr_code_table', 1),
(15, '2026_08_07_121940_create_report_table', 1),
(16, '2026_08_07_121940_create_sentiment_analysis_table', 1),
(17, '2026_08_07_121943_add_foreign_keys_to_account_table', 1),
(18, '2026_08_07_121943_add_foreign_keys_to_approved_report_distribution_table', 1),
(19, '2026_08_07_121943_add_foreign_keys_to_department_services_table', 1),
(20, '2026_08_07_121943_add_foreign_keys_to_electronic_signature_table', 1),
(21, '2026_08_07_121943_add_foreign_keys_to_feedback_answers_table', 1),
(22, '2026_08_07_121943_add_foreign_keys_to_feedback_table', 1),
(23, '2026_08_07_121943_add_foreign_keys_to_field_options_table', 1),
(24, '2026_08_07_121943_add_foreign_keys_to_form_fields_table', 1),
(25, '2026_08_07_121943_add_foreign_keys_to_qr_code_table', 1),
(26, '2026_08_07_121943_add_foreign_keys_to_report_table', 1),
(27, '2026_08_07_121943_add_foreign_keys_to_sentiment_analysis_table', 1),
(28, '2026_08_08_060103_create_admin_requests_table', 1),
(29, '2026_08_10_053832_create_personal_access_tokens_table', 1),
(30, '2026_08_12_081532_create_roles_table', 1),
(31, '2026_08_12_081539_create_permissions_table', 1),
(32, '2026_08_12_081545_create_role_permissions_table', 1),
(33, '2026_08_12_081551_add_role_id_to_account_table', 1),
(34, '2026_08_12_151029_add_remember_token_to_account_table', 2),
(35, '2026_08_12_153355_add_is_root_to_account_table', 3),
(36, '2026_08_13_151600_add_header_fields_to_forms_table', 4),
(37, '2026_08_14_041754_add_step_instructions_to_forms_table', 5),
(38, '2026_08_14_081528_create_qr_code_table', 6),
(39, '2026_08_14_081601_make_qr_id_nullable_on_feedback_table', 6),
(40, '2026_08_14_151802_add_focal_person_email_to_department_table', 7),
(41, '2026_08_27_040207_add_deleted_at_to_departments_table', 8),
(42, '2026_08_27_042803_add_sentiment_columns_to_feedback_table', 9),
(44, '2026_08_27_073607_add_deleted_at_to_forms_table', 10),
(45, '2026_08_30_142628_create_department_positions_table', 11),
(48, '2026_08_30_162825_add_position_to_account_table', 12),
(49, '2026_08_31_032039_create_service_providers_table', 13),
(50, '2026_09_12_061342_add_remarks_to_admin_requests_table', 14),
(51, '2026_09_12_123108_add_transaction_date_to_feedbacks_table', 15),
(52, '2026_09_17_041644_add_visibility_flags_to_admin_requests_table', 16),
(53, '2026_09_18_154506_add_notification_flags_to_admin_requests_table', 17),
(54, '2026_09_18_162539_add_notification_flags_to_feedback_table', 18),
(55, '2026_09_19_160839_add_status_to_account_table', 19),
(56, '2026_09_19_162040_add_suspension_reason_to_account_table', 20),
(57, '2026_09_25_094457_add_deleted_at_to_accounts_table', 21),
(58, '2026_09_25_143348_create_reports_table', 22),
(59, '2026_09_25_151751_add_columns_to_reports_table', 23),
(60, '2026_09_28_081636_update_reports_table_for_date_range', 24),
(61, '2026_09_29_011008_add_daily_pin_to_department_table', 25),
(62, '2026_09_29_113132_add_recipient_to_admin_requests_table', 26),
(63, '2026_10_07_072319_add_classification_to_department_table', 27),
(64, '2026_10_12_030849_create_audit_logs_table', 28),
(65, '2026_10_26_150131_add_status_to_reports_table', 29),
(66, '2026_10_29_130451_remove_daily_pin_from_department_table', 30),
(67, '2026_11_16_025355_add_deleted_at_to_audit_logs_table', 31),
(68, '2026_11_25_154725_add_deleted_at_to_feedback_table', 32),
(69, '2026_11_26_012353_add_car_fields_to_admin_requests_table', 33),
(70, '2026_11_28_155352_add_role_clear_flags_to_audit_logs_table', 34),
(71, '2026_12_02_055822_add_is_cleared_by_focal_to_admin_requests_table', 35),
(72, '2026_12_03_030629_add_two_factor_columns_to_account_table', 36),
(73, '2026_12_06_023915_create_signatories_table', 37);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `module` varchar(50) NOT NULL,
  `permission_key` varchar(50) NOT NULL,
  `display_name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`permission_id`, `module`, `permission_key`, `display_name`, `description`) VALUES
(1, 'Forms', 'forms.create', 'Create Forms', 'Build new evaluation blueprints'),
(2, 'Forms', 'forms.edit', 'Edit Forms', 'Modify active or draft form structures'),
(3, 'Forms', 'forms.publish', 'Publish Forms', 'Make forms live on the public portal'),
(4, 'Forms', 'forms.archive', 'Archive Forms', 'Hide forms from public view'),
(5, 'Accounts', 'users.create', 'Add Users', 'Create new department accounts'),
(6, 'Accounts', 'users.edit', 'Edit Users', 'Modify user credentials and assigned roles'),
(7, 'Accounts', 'users.suspend', 'Suspend Access', 'Revoke user login privileges'),
(8, 'Accounts', 'users.delete', 'Delete Users', 'Permanently delete user records'),
(9, 'Departments', 'departments.manage', 'Manage Departments', 'Add or edit university departments'),
(10, 'Reports', 'reports.view', 'View System Analytics', 'Access system-wide sentiment reports'),
(11, 'Reports', 'reports.export', 'Export Reports', 'Download feedback data in PDF/CSV format');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `qr_code`
--

CREATE TABLE `qr_code` (
  `qr_id` bigint(20) UNSIGNED NOT NULL,
  `qr_token` varchar(255) NOT NULL,
  `label` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `department_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `expires_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `qr_code`
--

INSERT INTO `qr_code` (`qr_id`, `qr_token`, `label`, `is_active`, `department_id`, `created_at`, `expires_at`) VALUES
(1, 'poYHPWCCiuDBhq38IhUqcZda0g04WBmjIFM7kPyL', 'Management Information Systems Office Kiosk QR', 1, 2, '2026-11-25 12:33:44', '2026-11-25 22:34:44'),
(2, 'tt1ZrTpuKYDMxqlkWX0lTV0AhuNzWsogWVRpuvb4', 'Office of Students Affairs Kiosk QR', 1, 3, '2026-11-25 14:09:35', '2026-11-25 17:24:07'),
(3, 'OWlqKB8lAK7Y1jTKIxrlqFgQfbcfE4jxypDKriPY', 'Office of Admission Kiosk QR', 1, 4, '2026-11-26 01:12:15', '2026-12-05 08:43:59'),
(4, 'B3NAVhxhIkxcCv7wAVjTfJh9omJYI1Y2wWPD6by6', 'Infirmary Kiosk QR', 1, 5, '2026-11-26 05:07:42', '2026-11-25 21:22:42'),
(5, 'D4oz35ee5XvRwOsRPupJwHRD43u0XsrHr9BXqmEK', 'Test Kiosk QR', 1, 6, '2026-11-26 05:13:08', '2026-12-02 21:23:02'),
(6, 'DDB0A58k06shJzSAbOm8LIGQaVFlRtyz1ZoHIVnl', 'Dungon Kiosk QR', 1, 7, '2026-11-26 06:26:31', '2026-12-05 22:08:49');

-- --------------------------------------------------------

--
-- Table structure for table `report`
--

CREATE TABLE `report` (
  `report_id` int(11) NOT NULL,
  `month` varchar(20) NOT NULL,
  `year` int(11) NOT NULL,
  `summary` text DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `generated_at` datetime DEFAULT current_timestamp(),
  `department_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reports`
--

CREATE TABLE `reports` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `department_id` bigint(20) UNSIGNED DEFAULT NULL,
  `report_type` varchar(255) NOT NULL DEFAULT 'cc',
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `export_format` varchar(255) NOT NULL DEFAULT 'pdf',
  `status` varchar(255) NOT NULL DEFAULT 'Draft',
  `report_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`report_data`)),
  `generated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reports`
--

INSERT INTO `reports` (`id`, `department_id`, `report_type`, `start_date`, `end_date`, `export_format`, `status`, `report_data`, `generated_by`, `created_at`, `updated_at`) VALUES
(1, 2, 'non-cc', '2026-11-01', '2026-11-30', 'pdf', 'Draft', '{\"metadata\":{\"report_name\":\"Management Information Systems Office - Nov 01, 2026 - Nov 30, 2026\",\"department\":\"Management Information Systems Office\",\"period\":\"Nov 01, 2026 - Nov 30, 2026\",\"total_respondents\":9,\"type\":\"non-cc\",\"format\":\"pdf\"},\"demographics\":{\"client_type\":{\"Citizen\":{\"count\":9,\"percent\":100}},\"sex\":{\"Male\":{\"count\":9,\"percent\":100}},\"region\":{\"Central Luzon\":{\"count\":6,\"percent\":66.67},\"Region III\":{\"count\":3,\"percent\":33.33}},\"services\":{\"Internet\":{\"count\":6,\"percent\":66.67},\"Systems Development\":{\"count\":3,\"percent\":33.33}}},\"table2_data\":{\"internal\":{\"Management Information Systems Office\":{\"Internet\":6,\"Systems Development\":3}},\"external\":[]},\"cc_metrics\":{\"cc1\":{\"N\\/A\":{\"count\":\"0\",\"percent\":\"0\"}},\"cc2\":{\"N\\/A\":{\"count\":\"0\",\"percent\":\"0\"}},\"cc3\":{\"N\\/A\":{\"count\":\"0\",\"percent\":\"0\"}}},\"cc_formulas\":{\"cc1_aware\":\"0\",\"cc2_visible\":\"0\",\"cc3_helpful\":\"0\",\"overall\":\"0\"},\"sqd_metrics\":{\"overall\":{\"sqd0\":{\"counts\":{\"5\":3,\"4\":5,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":33.33,\"4\":55.56,\"3\":11.11,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":9,\"percentage\":88.89,\"mean\":\"4.22\",\"adjectival\":\"Excellent\"},\"sqd1\":{\"counts\":{\"5\":4,\"4\":4,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":44.44,\"4\":44.44,\"3\":11.11,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":9,\"percentage\":88.89,\"mean\":\"4.33\",\"adjectival\":\"Excellent\"},\"sqd2\":{\"counts\":{\"5\":8,\"4\":0,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":88.89,\"4\":0,\"3\":11.11,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":9,\"percentage\":88.89,\"mean\":\"4.78\",\"adjectival\":\"Excellent\"},\"sqd3\":{\"counts\":{\"5\":8,\"4\":0,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":88.89,\"4\":0,\"3\":11.11,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":9,\"percentage\":88.89,\"mean\":\"4.78\",\"adjectival\":\"Excellent\"},\"sqd4\":{\"counts\":{\"5\":6,\"4\":2,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":66.67,\"4\":22.22,\"3\":11.11,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":9,\"percentage\":88.89,\"mean\":\"4.56\",\"adjectival\":\"Excellent\"},\"sqd5\":{\"counts\":{\"5\":6,\"4\":2,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":66.67,\"4\":22.22,\"3\":11.11,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":9,\"percentage\":88.89,\"mean\":\"4.56\",\"adjectival\":\"Excellent\"},\"sqd6\":{\"counts\":{\"5\":8,\"4\":0,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":88.89,\"4\":0,\"3\":11.11,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":9,\"percentage\":88.89,\"mean\":\"4.78\",\"adjectival\":\"Excellent\"},\"sqd7\":{\"counts\":{\"5\":8,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":88.89,\"4\":11.11,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":9,\"percentage\":100,\"mean\":\"4.89\",\"adjectival\":\"Excellent\"},\"sqd8\":{\"counts\":{\"5\":6,\"4\":2,\"3\":0,\"2\":1,\"1\":0,\"na\":0},\"percentages\":{\"5\":66.67,\"4\":22.22,\"3\":0,\"2\":11.11,\"1\":0,\"na\":0},\"total_responses\":9,\"percentage\":88.89,\"mean\":\"4.44\",\"adjectival\":\"Excellent\"},\"overall_satisfaction\":{\"counts\":{\"5\":9,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":9,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"}},\"internal\":{\"sqd0\":{\"counts\":{\"5\":3,\"4\":5,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":33.33,\"4\":55.56,\"3\":11.11,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":9,\"percentage\":88.89,\"mean\":\"4.22\",\"adjectival\":\"Excellent\"},\"sqd1\":{\"counts\":{\"5\":4,\"4\":4,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":44.44,\"4\":44.44,\"3\":11.11,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":9,\"percentage\":88.89,\"mean\":\"4.33\",\"adjectival\":\"Excellent\"},\"sqd2\":{\"counts\":{\"5\":8,\"4\":0,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":88.89,\"4\":0,\"3\":11.11,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":9,\"percentage\":88.89,\"mean\":\"4.78\",\"adjectival\":\"Excellent\"},\"sqd3\":{\"counts\":{\"5\":8,\"4\":0,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":88.89,\"4\":0,\"3\":11.11,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":9,\"percentage\":88.89,\"mean\":\"4.78\",\"adjectival\":\"Excellent\"},\"sqd4\":{\"counts\":{\"5\":6,\"4\":2,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":66.67,\"4\":22.22,\"3\":11.11,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":9,\"percentage\":88.89,\"mean\":\"4.56\",\"adjectival\":\"Excellent\"},\"sqd5\":{\"counts\":{\"5\":6,\"4\":2,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":66.67,\"4\":22.22,\"3\":11.11,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":9,\"percentage\":88.89,\"mean\":\"4.56\",\"adjectival\":\"Excellent\"},\"sqd6\":{\"counts\":{\"5\":8,\"4\":0,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":88.89,\"4\":0,\"3\":11.11,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":9,\"percentage\":88.89,\"mean\":\"4.78\",\"adjectival\":\"Excellent\"},\"sqd7\":{\"counts\":{\"5\":8,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":88.89,\"4\":11.11,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":9,\"percentage\":100,\"mean\":\"4.89\",\"adjectival\":\"Excellent\"},\"sqd8\":{\"counts\":{\"5\":6,\"4\":2,\"3\":0,\"2\":1,\"1\":0,\"na\":0},\"percentages\":{\"5\":66.67,\"4\":22.22,\"3\":0,\"2\":11.11,\"1\":0,\"na\":0},\"total_responses\":9,\"percentage\":88.89,\"mean\":\"4.44\",\"adjectival\":\"Excellent\"},\"overall_satisfaction\":{\"counts\":{\"5\":9,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":9,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"}},\"external\":{\"sqd0\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd1\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd2\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd3\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd4\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd5\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd6\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd7\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd8\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"overall_satisfaction\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"}}},\"recommendations\":{\"Yes\":{\"count\":9,\"percent\":100}},\"harassment\":{\"No\":{\"count\":9,\"percent\":100}},\"harassment_details\":[],\"comments\":[\"n\\/a\",\"thank you po\",\"n\\/a\",\"n\\/a\",\"thanks po\",\"thanks po\"]}', 18, '2026-11-25 08:24:19', '2026-11-25 09:57:02'),
(2, NULL, 'cc', '2026-01-01', '2026-12-31', 'docx', 'Draft', '{\"metadata\":{\"report_name\":\"University-Wide Summary (With CC) - Jan 01, 2026 - Dec 31, 2026\",\"department\":\"University-Wide Summary (With CC)\",\"period\":\"Jan 01, 2026 - Dec 31, 2026\",\"total_respondents\":2,\"type\":\"cc\",\"format\":\"docx\"},\"demographics\":{\"client_type\":{\"Citizen\":{\"count\":2,\"percent\":100}},\"sex\":{\"Male\":{\"count\":2,\"percent\":100}},\"region\":{\"Region III\":{\"count\":1,\"percent\":50},\"Region IV-B\":{\"count\":1,\"percent\":50}},\"services\":{\"Clearance\":{\"count\":1,\"percent\":50},\"TOR\":{\"count\":1,\"percent\":50}}},\"table2_data\":{\"internal\":{\"Office of Admission\":{\"Clearance\":1,\"TOR\":1}},\"external\":[]},\"cc_metrics\":{\"cc1\":{\"4. I do not know what a CC is and I did NOT see one in this office\\u2019s CC.\":{\"count\":1,\"percent\":50},\"1. I know what a CC is and I saw this office\\u2019s CC.\":{\"count\":1,\"percent\":50}},\"cc2\":{\"5. N\\/A\":{\"count\":1,\"percent\":50},\"1. Easy to see\":{\"count\":1,\"percent\":50}},\"cc3\":{\"N\\/A\":{\"count\":1,\"percent\":50},\"Helped very much\":{\"count\":1,\"percent\":50}}},\"cc_formulas\":{\"cc1_aware\":50,\"cc2_visible\":100,\"cc3_helpful\":100,\"overall\":83.33},\"sqd_metrics\":{\"overall\":{\"sqd0\":{\"counts\":{\"5\":1,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":50,\"4\":50,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"4.50\",\"adjectival\":\"Excellent\"},\"sqd1\":{\"counts\":{\"5\":1,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":50,\"4\":50,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"4.50\",\"adjectival\":\"Excellent\"},\"sqd2\":{\"counts\":{\"5\":2,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd3\":{\"counts\":{\"5\":2,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd4\":{\"counts\":{\"5\":2,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd5\":{\"counts\":{\"5\":2,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd6\":{\"counts\":{\"5\":2,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd7\":{\"counts\":{\"5\":2,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd8\":{\"counts\":{\"5\":2,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"overall_satisfaction\":{\"counts\":{\"5\":2,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"}},\"internal\":{\"sqd0\":{\"counts\":{\"5\":1,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":50,\"4\":50,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"4.50\",\"adjectival\":\"Excellent\"},\"sqd1\":{\"counts\":{\"5\":1,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":50,\"4\":50,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"4.50\",\"adjectival\":\"Excellent\"},\"sqd2\":{\"counts\":{\"5\":2,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd3\":{\"counts\":{\"5\":2,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd4\":{\"counts\":{\"5\":2,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd5\":{\"counts\":{\"5\":2,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd6\":{\"counts\":{\"5\":2,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd7\":{\"counts\":{\"5\":2,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd8\":{\"counts\":{\"5\":2,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"overall_satisfaction\":{\"counts\":{\"5\":2,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"}},\"external\":{\"sqd0\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd1\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd2\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd3\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd4\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd5\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd6\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd7\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd8\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"overall_satisfaction\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"}}},\"recommendations\":{\"Yes\":{\"count\":2,\"percent\":100}},\"harassment\":{\"No\":{\"count\":2,\"percent\":100}},\"harassment_details\":[],\"comments\":[]}', 1, '2026-11-25 17:45:11', '2026-11-25 17:45:11'),
(3, NULL, 'non-cc', '2026-01-01', '2026-12-31', 'docx', 'Draft', '{\"metadata\":{\"report_name\":\"University-Wide Summary (Non-CC) - Jan 01, 2026 - Dec 31, 2026\",\"department\":\"University-Wide Summary (Non-CC)\",\"period\":\"Jan 01, 2026 - Dec 31, 2026\",\"total_respondents\":18,\"type\":\"non-cc\",\"format\":\"docx\"},\"demographics\":{\"client_type\":{\"Citizen\":{\"count\":18,\"percent\":100}},\"sex\":{\"Male\":{\"count\":16,\"percent\":88.89},\"Female\":{\"count\":1,\"percent\":5.56},\"Prefer not to say\":{\"count\":1,\"percent\":5.56}},\"region\":{\"Central Luzon\":{\"count\":6,\"percent\":33.33},\"Region III\":{\"count\":11,\"percent\":61.11},\"Region IV-A\":{\"count\":1,\"percent\":5.56}},\"services\":{\"Internet\":{\"count\":7,\"percent\":38.89},\"Systems Development\":{\"count\":4,\"percent\":22.22},\"LOA\":{\"count\":4,\"percent\":22.22},\"Good Moral\":{\"count\":3,\"percent\":16.67}}},\"table2_data\":{\"internal\":{\"Management Information Systems Office\":{\"Internet\":7,\"Systems Development\":3},\"Office of Students Affairs\":{\"LOA\":4,\"Good Moral\":3}},\"external\":{\"Management Information Systems Office\":{\"Systems Development\":1}}},\"cc_metrics\":{\"cc1\":{\"N\\/A\":{\"count\":\"0\",\"percent\":\"0\"}},\"cc2\":{\"N\\/A\":{\"count\":\"0\",\"percent\":\"0\"}},\"cc3\":{\"N\\/A\":{\"count\":\"0\",\"percent\":\"0\"}}},\"cc_formulas\":{\"cc1_aware\":\"0\",\"cc2_visible\":\"0\",\"cc3_helpful\":\"0\",\"overall\":\"0\"},\"sqd_metrics\":{\"overall\":{\"sqd0\":{\"counts\":{\"5\":9,\"4\":7,\"3\":2,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":50,\"4\":38.89,\"3\":11.11,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":18,\"percentage\":88.89,\"mean\":\"4.39\",\"adjectival\":\"Excellent\"},\"sqd1\":{\"counts\":{\"5\":11,\"4\":4,\"3\":2,\"2\":1,\"1\":0,\"na\":0},\"percentages\":{\"5\":61.11,\"4\":22.22,\"3\":11.11,\"2\":5.56,\"1\":0,\"na\":0},\"total_responses\":18,\"percentage\":83.33,\"mean\":\"4.39\",\"adjectival\":\"Excellent\"},\"sqd2\":{\"counts\":{\"5\":13,\"4\":4,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":72.22,\"4\":22.22,\"3\":5.56,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":18,\"percentage\":94.44,\"mean\":\"4.67\",\"adjectival\":\"Excellent\"},\"sqd3\":{\"counts\":{\"5\":13,\"4\":1,\"3\":3,\"2\":1,\"1\":0,\"na\":0},\"percentages\":{\"5\":72.22,\"4\":5.56,\"3\":16.67,\"2\":5.56,\"1\":0,\"na\":0},\"total_responses\":18,\"percentage\":77.78,\"mean\":\"4.44\",\"adjectival\":\"Excellent\"},\"sqd4\":{\"counts\":{\"5\":12,\"4\":5,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":66.67,\"4\":27.78,\"3\":5.56,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":18,\"percentage\":94.44,\"mean\":\"4.61\",\"adjectival\":\"Excellent\"},\"sqd5\":{\"counts\":{\"5\":13,\"4\":3,\"3\":1,\"2\":0,\"1\":1,\"na\":0},\"percentages\":{\"5\":72.22,\"4\":16.67,\"3\":5.56,\"2\":0,\"1\":5.56,\"na\":0},\"total_responses\":18,\"percentage\":88.89,\"mean\":\"4.50\",\"adjectival\":\"Excellent\"},\"sqd6\":{\"counts\":{\"5\":14,\"4\":3,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":77.78,\"4\":16.67,\"3\":5.56,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":18,\"percentage\":94.44,\"mean\":\"4.72\",\"adjectival\":\"Excellent\"},\"sqd7\":{\"counts\":{\"5\":15,\"4\":3,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":83.33,\"4\":16.67,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":18,\"percentage\":100,\"mean\":\"4.83\",\"adjectival\":\"Excellent\"},\"sqd8\":{\"counts\":{\"5\":15,\"4\":2,\"3\":0,\"2\":1,\"1\":0,\"na\":0},\"percentages\":{\"5\":83.33,\"4\":11.11,\"3\":0,\"2\":5.56,\"1\":0,\"na\":0},\"total_responses\":18,\"percentage\":94.44,\"mean\":\"4.72\",\"adjectival\":\"Excellent\"},\"overall_satisfaction\":{\"counts\":{\"5\":18,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":18,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"}},\"internal\":{\"sqd0\":{\"counts\":{\"5\":9,\"4\":6,\"3\":2,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":52.94,\"4\":35.29,\"3\":11.76,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":17,\"percentage\":88.24,\"mean\":\"4.41\",\"adjectival\":\"Excellent\"},\"sqd1\":{\"counts\":{\"5\":11,\"4\":4,\"3\":2,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":64.71,\"4\":23.53,\"3\":11.76,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":17,\"percentage\":88.24,\"mean\":\"4.53\",\"adjectival\":\"Excellent\"},\"sqd2\":{\"counts\":{\"5\":13,\"4\":3,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":76.47,\"4\":17.65,\"3\":5.88,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":17,\"percentage\":94.12,\"mean\":\"4.71\",\"adjectival\":\"Excellent\"},\"sqd3\":{\"counts\":{\"5\":13,\"4\":1,\"3\":3,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":76.47,\"4\":5.88,\"3\":17.65,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":17,\"percentage\":82.35,\"mean\":\"4.59\",\"adjectival\":\"Excellent\"},\"sqd4\":{\"counts\":{\"5\":11,\"4\":5,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":64.71,\"4\":29.41,\"3\":5.88,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":17,\"percentage\":94.12,\"mean\":\"4.59\",\"adjectival\":\"Excellent\"},\"sqd5\":{\"counts\":{\"5\":13,\"4\":3,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":76.47,\"4\":17.65,\"3\":5.88,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":17,\"percentage\":94.12,\"mean\":\"4.71\",\"adjectival\":\"Excellent\"},\"sqd6\":{\"counts\":{\"5\":13,\"4\":3,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":76.47,\"4\":17.65,\"3\":5.88,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":17,\"percentage\":94.12,\"mean\":\"4.71\",\"adjectival\":\"Excellent\"},\"sqd7\":{\"counts\":{\"5\":14,\"4\":3,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":82.35,\"4\":17.65,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":17,\"percentage\":100,\"mean\":\"4.82\",\"adjectival\":\"Excellent\"},\"sqd8\":{\"counts\":{\"5\":14,\"4\":2,\"3\":0,\"2\":1,\"1\":0,\"na\":0},\"percentages\":{\"5\":82.35,\"4\":11.76,\"3\":0,\"2\":5.88,\"1\":0,\"na\":0},\"total_responses\":17,\"percentage\":94.12,\"mean\":\"4.71\",\"adjectival\":\"Excellent\"},\"overall_satisfaction\":{\"counts\":{\"5\":17,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":17,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"}},\"external\":{\"sqd0\":{\"counts\":{\"5\":0,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":100,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":1,\"percentage\":100,\"mean\":\"4.00\",\"adjectival\":\"Very Good\"},\"sqd1\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":1,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":100,\"1\":0,\"na\":0},\"total_responses\":1,\"percentage\":0,\"mean\":\"2.00\",\"adjectival\":\"Fair\"},\"sqd2\":{\"counts\":{\"5\":0,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":100,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":1,\"percentage\":100,\"mean\":\"4.00\",\"adjectival\":\"Very Good\"},\"sqd3\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":1,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":100,\"1\":0,\"na\":0},\"total_responses\":1,\"percentage\":0,\"mean\":\"2.00\",\"adjectival\":\"Fair\"},\"sqd4\":{\"counts\":{\"5\":1,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":1,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd5\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":1,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":100,\"na\":0},\"total_responses\":1,\"percentage\":0,\"mean\":\"1.00\",\"adjectival\":\"Needs Improvement\"},\"sqd6\":{\"counts\":{\"5\":1,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":1,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd7\":{\"counts\":{\"5\":1,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":1,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd8\":{\"counts\":{\"5\":1,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":1,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"overall_satisfaction\":{\"counts\":{\"5\":1,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":1,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"}}},\"recommendations\":{\"Yes\":{\"count\":18,\"percent\":100}},\"harassment\":{\"No\":{\"count\":14,\"percent\":77.78},\"Yes\":{\"count\":4,\"percent\":22.22}},\"harassment_details\":[\"rude service provider\",\"rude service provider\",\"rude\",\"I want the service\"],\"comments\":[\"n\\/a\",\"thank you po\",\"n\\/a\",\"n\\/a\",\"thanks po\",\"thanks po\",\"good work and need improvement\",\"good work\",\"thank you\",\"rude provider\"]}', 1, '2026-11-25 17:47:01', '2026-11-25 17:47:01'),
(4, 3, 'non-cc', '2026-11-01', '2026-11-30', 'pdf', 'Submitted', '{\"metadata\":{\"report_name\":\"Office of Students Affairs - Nov 01, 2026 - Nov 30, 2026\",\"department\":\"Office of Students Affairs\",\"period\":\"Nov 01, 2026 - Nov 30, 2026\",\"total_respondents\":7,\"type\":\"non-cc\",\"format\":\"pdf\"},\"demographics\":{\"client_type\":{\"Citizen\":{\"count\":7,\"percent\":100}},\"sex\":{\"Female\":{\"count\":1,\"percent\":14.29},\"Male\":{\"count\":6,\"percent\":85.71}},\"region\":{\"Region III\":{\"count\":7,\"percent\":100}},\"services\":{\"LOA\":{\"count\":4,\"percent\":57.14},\"Good Moral\":{\"count\":3,\"percent\":42.86}}},\"table2_data\":{\"internal\":{\"Office of Students Affairs\":{\"LOA\":4,\"Good Moral\":3}},\"external\":[]},\"cc_metrics\":{\"cc1\":{\"N\\/A\":{\"count\":\"0\",\"percent\":\"0\"}},\"cc2\":{\"N\\/A\":{\"count\":\"0\",\"percent\":\"0\"}},\"cc3\":{\"N\\/A\":{\"count\":\"0\",\"percent\":\"0\"}}},\"cc_formulas\":{\"cc1_aware\":\"0\",\"cc2_visible\":\"0\",\"cc3_helpful\":\"0\",\"overall\":\"0\"},\"sqd_metrics\":{\"overall\":{\"sqd0\":{\"counts\":{\"5\":5,\"4\":1,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":71.43,\"4\":14.29,\"3\":14.29,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":85.71,\"mean\":\"4.57\",\"adjectival\":\"Excellent\"},\"sqd1\":{\"counts\":{\"5\":6,\"4\":0,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":0,\"3\":14.29,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":85.71,\"mean\":\"4.71\",\"adjectival\":\"Excellent\"},\"sqd2\":{\"counts\":{\"5\":4,\"4\":3,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":57.14,\"4\":42.86,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.57\",\"adjectival\":\"Excellent\"},\"sqd3\":{\"counts\":{\"5\":4,\"4\":1,\"3\":2,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":57.14,\"4\":14.29,\"3\":28.57,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":71.43,\"mean\":\"4.29\",\"adjectival\":\"Excellent\"},\"sqd4\":{\"counts\":{\"5\":4,\"4\":3,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":57.14,\"4\":42.86,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.57\",\"adjectival\":\"Excellent\"},\"sqd5\":{\"counts\":{\"5\":6,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":14.29,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.86\",\"adjectival\":\"Excellent\"},\"sqd6\":{\"counts\":{\"5\":4,\"4\":3,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":57.14,\"4\":42.86,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.57\",\"adjectival\":\"Excellent\"},\"sqd7\":{\"counts\":{\"5\":5,\"4\":2,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":71.43,\"4\":28.57,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.71\",\"adjectival\":\"Excellent\"},\"sqd8\":{\"counts\":{\"5\":7,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"overall_satisfaction\":{\"counts\":{\"5\":7,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"}},\"internal\":{\"sqd0\":{\"counts\":{\"5\":5,\"4\":1,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":71.43,\"4\":14.29,\"3\":14.29,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":85.71,\"mean\":\"4.57\",\"adjectival\":\"Excellent\"},\"sqd1\":{\"counts\":{\"5\":6,\"4\":0,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":0,\"3\":14.29,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":85.71,\"mean\":\"4.71\",\"adjectival\":\"Excellent\"},\"sqd2\":{\"counts\":{\"5\":4,\"4\":3,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":57.14,\"4\":42.86,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.57\",\"adjectival\":\"Excellent\"},\"sqd3\":{\"counts\":{\"5\":4,\"4\":1,\"3\":2,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":57.14,\"4\":14.29,\"3\":28.57,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":71.43,\"mean\":\"4.29\",\"adjectival\":\"Excellent\"},\"sqd4\":{\"counts\":{\"5\":4,\"4\":3,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":57.14,\"4\":42.86,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.57\",\"adjectival\":\"Excellent\"},\"sqd5\":{\"counts\":{\"5\":6,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":14.29,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.86\",\"adjectival\":\"Excellent\"},\"sqd6\":{\"counts\":{\"5\":4,\"4\":3,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":57.14,\"4\":42.86,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.57\",\"adjectival\":\"Excellent\"},\"sqd7\":{\"counts\":{\"5\":5,\"4\":2,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":71.43,\"4\":28.57,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.71\",\"adjectival\":\"Excellent\"},\"sqd8\":{\"counts\":{\"5\":7,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"overall_satisfaction\":{\"counts\":{\"5\":7,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"}},\"external\":{\"sqd0\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd1\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd2\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd3\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd4\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd5\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd6\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd7\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd8\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"overall_satisfaction\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"}}},\"recommendations\":{\"Yes\":{\"count\":7,\"percent\":100}},\"harassment\":{\"No\":{\"count\":3,\"percent\":42.86},\"Yes\":{\"count\":4,\"percent\":57.14}},\"harassment_details\":[\"rude service provider\",\"rude service provider\",\"rude\",\"I want the service\"],\"comments\":[\"thank you\",\"rude provider\"]}', 17, '2026-11-25 22:41:20', '2026-11-28 07:37:32'),
(5, NULL, 'cc', '2026-01-01', '2026-12-31', 'docx', 'Draft', '{\"metadata\":{\"report_name\":\"University-Wide Summary (With CC) - Jan 01, 2026 - Dec 31, 2026\",\"department\":\"University-Wide Summary (With CC)\",\"period\":\"Jan 01, 2026 - Dec 31, 2026\",\"total_respondents\":7,\"type\":\"cc\",\"format\":\"docx\"},\"demographics\":{\"client_type\":{\"Citizen\":{\"count\":7,\"percent\":100}},\"sex\":{\"Male\":{\"count\":6,\"percent\":85.71},\"Female\":{\"count\":1,\"percent\":14.29}},\"region\":{\"Region III\":{\"count\":6,\"percent\":85.71},\"Region IV-B\":{\"count\":1,\"percent\":14.29}},\"services\":{\"Clearance\":{\"count\":2,\"percent\":28.57},\"TOR\":{\"count\":5,\"percent\":71.43}}},\"table2_data\":{\"internal\":{\"Office of Admission\":{\"Clearance\":2,\"TOR\":5}},\"external\":[]},\"cc_metrics\":{\"cc1\":{\"4. I do not know what a CC is and I did NOT see one in this office\\u2019s CC.\":{\"count\":6,\"percent\":85.71},\"1. I know what a CC is and I saw this office\\u2019s CC.\":{\"count\":1,\"percent\":14.29}},\"cc2\":{\"5. N\\/A\":{\"count\":6,\"percent\":85.71},\"1. Easy to see\":{\"count\":1,\"percent\":14.29}},\"cc3\":{\"N\\/A\":{\"count\":6,\"percent\":85.71},\"Helped very much\":{\"count\":1,\"percent\":14.29}}},\"cc_formulas\":{\"cc1_aware\":14.29,\"cc2_visible\":100,\"cc3_helpful\":100,\"overall\":71.43},\"sqd_metrics\":{\"overall\":{\"sqd0\":{\"counts\":{\"5\":6,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":14.29,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.86\",\"adjectival\":\"Excellent\"},\"sqd1\":{\"counts\":{\"5\":6,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":14.29,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.86\",\"adjectival\":\"Excellent\"},\"sqd2\":{\"counts\":{\"5\":7,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd3\":{\"counts\":{\"5\":7,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd4\":{\"counts\":{\"5\":5,\"4\":2,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":71.43,\"4\":28.57,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.71\",\"adjectival\":\"Excellent\"},\"sqd5\":{\"counts\":{\"5\":6,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":14.29,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.86\",\"adjectival\":\"Excellent\"},\"sqd6\":{\"counts\":{\"5\":7,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd7\":{\"counts\":{\"5\":5,\"4\":2,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":71.43,\"4\":28.57,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.71\",\"adjectival\":\"Excellent\"},\"sqd8\":{\"counts\":{\"5\":7,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"overall_satisfaction\":{\"counts\":{\"5\":6,\"4\":0,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":0,\"3\":14.29,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":85.71,\"mean\":\"4.71\",\"adjectival\":\"Excellent\"}},\"internal\":{\"sqd0\":{\"counts\":{\"5\":6,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":14.29,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.86\",\"adjectival\":\"Excellent\"},\"sqd1\":{\"counts\":{\"5\":6,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":14.29,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.86\",\"adjectival\":\"Excellent\"},\"sqd2\":{\"counts\":{\"5\":7,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd3\":{\"counts\":{\"5\":7,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd4\":{\"counts\":{\"5\":5,\"4\":2,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":71.43,\"4\":28.57,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.71\",\"adjectival\":\"Excellent\"},\"sqd5\":{\"counts\":{\"5\":6,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":14.29,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.86\",\"adjectival\":\"Excellent\"},\"sqd6\":{\"counts\":{\"5\":7,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd7\":{\"counts\":{\"5\":5,\"4\":2,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":71.43,\"4\":28.57,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.71\",\"adjectival\":\"Excellent\"},\"sqd8\":{\"counts\":{\"5\":7,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"overall_satisfaction\":{\"counts\":{\"5\":6,\"4\":0,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":0,\"3\":14.29,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":85.71,\"mean\":\"4.71\",\"adjectival\":\"Excellent\"}},\"external\":{\"sqd0\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd1\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd2\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd3\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd4\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd5\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd6\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd7\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd8\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"overall_satisfaction\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"}}},\"recommendations\":{\"Yes\":{\"count\":7,\"percent\":100}},\"harassment\":{\"No\":{\"count\":4,\"percent\":57.14},\"Yes\":{\"count\":3,\"percent\":42.86}},\"harassment_details\":[\"Rude\",\"test\",\"test\"],\"comments\":[\"slow service\",\"slow service\"]}', 1, '2026-11-25 22:42:55', '2026-11-25 22:42:55');
INSERT INTO `reports` (`id`, `department_id`, `report_type`, `start_date`, `end_date`, `export_format`, `status`, `report_data`, `generated_by`, `created_at`, `updated_at`) VALUES
(6, NULL, 'non-cc', '2026-01-01', '2026-12-31', 'docx', 'Draft', '{\"metadata\":{\"report_name\":\"University-Wide Summary (Non-CC) - Jan 01, 2026 - Dec 31, 2026\",\"department\":\"University-Wide Summary (Non-CC)\",\"period\":\"Jan 01, 2026 - Dec 31, 2026\",\"total_respondents\":21,\"type\":\"non-cc\",\"format\":\"docx\"},\"demographics\":{\"client_type\":{\"Citizen\":{\"count\":21,\"percent\":100}},\"sex\":{\"Male\":{\"count\":18,\"percent\":85.71},\"Female\":{\"count\":2,\"percent\":9.52},\"Prefer not to say\":{\"count\":1,\"percent\":4.76}},\"region\":{\"Central Luzon\":{\"count\":6,\"percent\":28.57},\"Region III\":{\"count\":14,\"percent\":66.67},\"Region IV-A\":{\"count\":1,\"percent\":4.76}},\"services\":{\"Internet\":{\"count\":8,\"percent\":38.1},\"Systems Development\":{\"count\":6,\"percent\":28.57},\"LOA\":{\"count\":4,\"percent\":19.05},\"Good Moral\":{\"count\":3,\"percent\":14.29}}},\"table2_data\":{\"internal\":{\"Management Information Systems Office\":{\"Internet\":8,\"Systems Development\":5},\"Office of Students Affairs\":{\"LOA\":4,\"Good Moral\":3}},\"external\":{\"Management Information Systems Office\":{\"Systems Development\":1}}},\"cc_metrics\":{\"cc1\":{\"N\\/A\":{\"count\":\"0\",\"percent\":\"0\"}},\"cc2\":{\"N\\/A\":{\"count\":\"0\",\"percent\":\"0\"}},\"cc3\":{\"N\\/A\":{\"count\":\"0\",\"percent\":\"0\"}}},\"cc_formulas\":{\"cc1_aware\":\"0\",\"cc2_visible\":\"0\",\"cc3_helpful\":\"0\",\"overall\":\"0\"},\"sqd_metrics\":{\"overall\":{\"sqd0\":{\"counts\":{\"5\":12,\"4\":7,\"3\":2,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":57.14,\"4\":33.33,\"3\":9.52,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":21,\"percentage\":90.48,\"mean\":\"4.48\",\"adjectival\":\"Excellent\"},\"sqd1\":{\"counts\":{\"5\":14,\"4\":4,\"3\":2,\"2\":1,\"1\":0,\"na\":0},\"percentages\":{\"5\":66.67,\"4\":19.05,\"3\":9.52,\"2\":4.76,\"1\":0,\"na\":0},\"total_responses\":21,\"percentage\":85.71,\"mean\":\"4.48\",\"adjectival\":\"Excellent\"},\"sqd2\":{\"counts\":{\"5\":16,\"4\":4,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":76.19,\"4\":19.05,\"3\":4.76,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":21,\"percentage\":95.24,\"mean\":\"4.71\",\"adjectival\":\"Excellent\"},\"sqd3\":{\"counts\":{\"5\":16,\"4\":1,\"3\":3,\"2\":1,\"1\":0,\"na\":0},\"percentages\":{\"5\":76.19,\"4\":4.76,\"3\":14.29,\"2\":4.76,\"1\":0,\"na\":0},\"total_responses\":21,\"percentage\":80.95,\"mean\":\"4.52\",\"adjectival\":\"Excellent\"},\"sqd4\":{\"counts\":{\"5\":15,\"4\":5,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":71.43,\"4\":23.81,\"3\":4.76,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":21,\"percentage\":95.24,\"mean\":\"4.67\",\"adjectival\":\"Excellent\"},\"sqd5\":{\"counts\":{\"5\":16,\"4\":3,\"3\":1,\"2\":0,\"1\":1,\"na\":0},\"percentages\":{\"5\":76.19,\"4\":14.29,\"3\":4.76,\"2\":0,\"1\":4.76,\"na\":0},\"total_responses\":21,\"percentage\":90.48,\"mean\":\"4.57\",\"adjectival\":\"Excellent\"},\"sqd6\":{\"counts\":{\"5\":17,\"4\":3,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":80.95,\"4\":14.29,\"3\":4.76,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":21,\"percentage\":95.24,\"mean\":\"4.76\",\"adjectival\":\"Excellent\"},\"sqd7\":{\"counts\":{\"5\":18,\"4\":3,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":14.29,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":21,\"percentage\":100,\"mean\":\"4.86\",\"adjectival\":\"Excellent\"},\"sqd8\":{\"counts\":{\"5\":18,\"4\":2,\"3\":0,\"2\":1,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":9.52,\"3\":0,\"2\":4.76,\"1\":0,\"na\":0},\"total_responses\":21,\"percentage\":95.24,\"mean\":\"4.76\",\"adjectival\":\"Excellent\"},\"overall_satisfaction\":{\"counts\":{\"5\":21,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":21,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"}},\"internal\":{\"sqd0\":{\"counts\":{\"5\":12,\"4\":6,\"3\":2,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":60,\"4\":30,\"3\":10,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":20,\"percentage\":90,\"mean\":\"4.50\",\"adjectival\":\"Excellent\"},\"sqd1\":{\"counts\":{\"5\":14,\"4\":4,\"3\":2,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":70,\"4\":20,\"3\":10,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":20,\"percentage\":90,\"mean\":\"4.60\",\"adjectival\":\"Excellent\"},\"sqd2\":{\"counts\":{\"5\":16,\"4\":3,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":80,\"4\":15,\"3\":5,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":20,\"percentage\":95,\"mean\":\"4.75\",\"adjectival\":\"Excellent\"},\"sqd3\":{\"counts\":{\"5\":16,\"4\":1,\"3\":3,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":80,\"4\":5,\"3\":15,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":20,\"percentage\":85,\"mean\":\"4.65\",\"adjectival\":\"Excellent\"},\"sqd4\":{\"counts\":{\"5\":14,\"4\":5,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":70,\"4\":25,\"3\":5,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":20,\"percentage\":95,\"mean\":\"4.65\",\"adjectival\":\"Excellent\"},\"sqd5\":{\"counts\":{\"5\":16,\"4\":3,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":80,\"4\":15,\"3\":5,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":20,\"percentage\":95,\"mean\":\"4.75\",\"adjectival\":\"Excellent\"},\"sqd6\":{\"counts\":{\"5\":16,\"4\":3,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":80,\"4\":15,\"3\":5,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":20,\"percentage\":95,\"mean\":\"4.75\",\"adjectival\":\"Excellent\"},\"sqd7\":{\"counts\":{\"5\":17,\"4\":3,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85,\"4\":15,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":20,\"percentage\":100,\"mean\":\"4.85\",\"adjectival\":\"Excellent\"},\"sqd8\":{\"counts\":{\"5\":17,\"4\":2,\"3\":0,\"2\":1,\"1\":0,\"na\":0},\"percentages\":{\"5\":85,\"4\":10,\"3\":0,\"2\":5,\"1\":0,\"na\":0},\"total_responses\":20,\"percentage\":95,\"mean\":\"4.75\",\"adjectival\":\"Excellent\"},\"overall_satisfaction\":{\"counts\":{\"5\":20,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":20,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"}},\"external\":{\"sqd0\":{\"counts\":{\"5\":0,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":100,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":1,\"percentage\":100,\"mean\":\"4.00\",\"adjectival\":\"Very Good\"},\"sqd1\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":1,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":100,\"1\":0,\"na\":0},\"total_responses\":1,\"percentage\":0,\"mean\":\"2.00\",\"adjectival\":\"Fair\"},\"sqd2\":{\"counts\":{\"5\":0,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":100,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":1,\"percentage\":100,\"mean\":\"4.00\",\"adjectival\":\"Very Good\"},\"sqd3\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":1,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":100,\"1\":0,\"na\":0},\"total_responses\":1,\"percentage\":0,\"mean\":\"2.00\",\"adjectival\":\"Fair\"},\"sqd4\":{\"counts\":{\"5\":1,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":1,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd5\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":1,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":100,\"na\":0},\"total_responses\":1,\"percentage\":0,\"mean\":\"1.00\",\"adjectival\":\"Needs Improvement\"},\"sqd6\":{\"counts\":{\"5\":1,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":1,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd7\":{\"counts\":{\"5\":1,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":1,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd8\":{\"counts\":{\"5\":1,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":1,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"overall_satisfaction\":{\"counts\":{\"5\":1,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":1,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"}}},\"recommendations\":{\"Yes\":{\"count\":21,\"percent\":100}},\"harassment\":{\"No\":{\"count\":17,\"percent\":80.95},\"Yes\":{\"count\":4,\"percent\":19.05}},\"harassment_details\":[\"rude service provider\",\"rude service provider\",\"rude\",\"I want the service\"],\"comments\":[\"n\\/a\",\"thank you po\",\"n\\/a\",\"n\\/a\",\"thanks po\",\"thanks po\",\"good work and need improvement\",\"good work\",\"thank you\",\"rude provider\"]}', 1, '2026-11-25 22:44:44', '2026-11-25 22:44:44'),
(7, NULL, 'non-cc', '2026-01-01', '2026-12-31', 'docx', 'Draft', '{\"metadata\":{\"report_name\":\"University-Wide Summary (Non-CC) - Jan 01, 2026 - Dec 31, 2026\",\"department\":\"University-Wide Summary (Non-CC)\",\"period\":\"Jan 01, 2026 - Dec 31, 2026\",\"total_respondents\":22,\"type\":\"non-cc\",\"format\":\"docx\"},\"demographics\":{\"client_type\":{\"Citizen\":{\"count\":22,\"percent\":100}},\"sex\":{\"Male\":{\"count\":19,\"percent\":86.36},\"Female\":{\"count\":2,\"percent\":9.09},\"Prefer not to say\":{\"count\":1,\"percent\":4.55}},\"region\":{\"Central Luzon\":{\"count\":6,\"percent\":27.27},\"Region III\":{\"count\":15,\"percent\":68.18},\"Region IV-A\":{\"count\":1,\"percent\":4.55}},\"services\":{\"Internet\":{\"count\":8,\"percent\":36.36},\"Systems Development\":{\"count\":6,\"percent\":27.27},\"LOA\":{\"count\":4,\"percent\":18.18},\"Good Moral\":{\"count\":3,\"percent\":13.64},\"Coffee\":{\"count\":1,\"percent\":4.55}}},\"table2_data\":{\"internal\":{\"Management Information Systems Office\":{\"Internet\":8,\"Systems Development\":5},\"Office of Students Affairs\":{\"LOA\":4,\"Good Moral\":3},\"Dungon\":{\"Coffee\":1}},\"external\":{\"Management Information Systems Office\":{\"Systems Development\":1}}},\"cc_metrics\":{\"cc1\":{\"N\\/A\":{\"count\":\"0\",\"percent\":\"0\"}},\"cc2\":{\"N\\/A\":{\"count\":\"0\",\"percent\":\"0\"}},\"cc3\":{\"N\\/A\":{\"count\":\"0\",\"percent\":\"0\"}}},\"cc_formulas\":{\"cc1_aware\":\"0\",\"cc2_visible\":\"0\",\"cc3_helpful\":\"0\",\"overall\":\"0\"},\"sqd_metrics\":{\"overall\":{\"sqd0\":{\"counts\":{\"5\":12,\"4\":7,\"3\":3,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":54.55,\"4\":31.82,\"3\":13.64,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":22,\"percentage\":86.36,\"mean\":\"4.41\",\"adjectival\":\"Excellent\"},\"sqd1\":{\"counts\":{\"5\":14,\"4\":5,\"3\":2,\"2\":1,\"1\":0,\"na\":0},\"percentages\":{\"5\":63.64,\"4\":22.73,\"3\":9.09,\"2\":4.55,\"1\":0,\"na\":0},\"total_responses\":22,\"percentage\":86.36,\"mean\":\"4.45\",\"adjectival\":\"Excellent\"},\"sqd2\":{\"counts\":{\"5\":17,\"4\":4,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":77.27,\"4\":18.18,\"3\":4.55,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":22,\"percentage\":95.45,\"mean\":\"4.73\",\"adjectival\":\"Excellent\"},\"sqd3\":{\"counts\":{\"5\":17,\"4\":1,\"3\":3,\"2\":1,\"1\":0,\"na\":0},\"percentages\":{\"5\":77.27,\"4\":4.55,\"3\":13.64,\"2\":4.55,\"1\":0,\"na\":0},\"total_responses\":22,\"percentage\":81.82,\"mean\":\"4.55\",\"adjectival\":\"Excellent\"},\"sqd4\":{\"counts\":{\"5\":15,\"4\":5,\"3\":1,\"2\":0,\"1\":0,\"na\":1},\"percentages\":{\"5\":68.18,\"4\":22.73,\"3\":4.55,\"2\":0,\"1\":0,\"na\":4.55},\"total_responses\":22,\"percentage\":95.24,\"mean\":\"4.67\",\"adjectival\":\"Excellent\"},\"sqd5\":{\"counts\":{\"5\":16,\"4\":4,\"3\":1,\"2\":0,\"1\":1,\"na\":0},\"percentages\":{\"5\":72.73,\"4\":18.18,\"3\":4.55,\"2\":0,\"1\":4.55,\"na\":0},\"total_responses\":22,\"percentage\":90.91,\"mean\":\"4.55\",\"adjectival\":\"Excellent\"},\"sqd6\":{\"counts\":{\"5\":17,\"4\":4,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":77.27,\"4\":18.18,\"3\":4.55,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":22,\"percentage\":95.45,\"mean\":\"4.73\",\"adjectival\":\"Excellent\"},\"sqd7\":{\"counts\":{\"5\":19,\"4\":3,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":86.36,\"4\":13.64,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":22,\"percentage\":100,\"mean\":\"4.86\",\"adjectival\":\"Excellent\"},\"sqd8\":{\"counts\":{\"5\":19,\"4\":2,\"3\":0,\"2\":1,\"1\":0,\"na\":0},\"percentages\":{\"5\":86.36,\"4\":9.09,\"3\":0,\"2\":4.55,\"1\":0,\"na\":0},\"total_responses\":22,\"percentage\":95.45,\"mean\":\"4.77\",\"adjectival\":\"Excellent\"},\"overall_satisfaction\":{\"counts\":{\"5\":22,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":22,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"}},\"internal\":{\"sqd0\":{\"counts\":{\"5\":12,\"4\":6,\"3\":3,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":57.14,\"4\":28.57,\"3\":14.29,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":21,\"percentage\":85.71,\"mean\":\"4.43\",\"adjectival\":\"Excellent\"},\"sqd1\":{\"counts\":{\"5\":14,\"4\":5,\"3\":2,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":66.67,\"4\":23.81,\"3\":9.52,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":21,\"percentage\":90.48,\"mean\":\"4.57\",\"adjectival\":\"Excellent\"},\"sqd2\":{\"counts\":{\"5\":17,\"4\":3,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":80.95,\"4\":14.29,\"3\":4.76,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":21,\"percentage\":95.24,\"mean\":\"4.76\",\"adjectival\":\"Excellent\"},\"sqd3\":{\"counts\":{\"5\":17,\"4\":1,\"3\":3,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":80.95,\"4\":4.76,\"3\":14.29,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":21,\"percentage\":85.71,\"mean\":\"4.67\",\"adjectival\":\"Excellent\"},\"sqd4\":{\"counts\":{\"5\":14,\"4\":5,\"3\":1,\"2\":0,\"1\":0,\"na\":1},\"percentages\":{\"5\":66.67,\"4\":23.81,\"3\":4.76,\"2\":0,\"1\":0,\"na\":4.76},\"total_responses\":21,\"percentage\":95,\"mean\":\"4.65\",\"adjectival\":\"Excellent\"},\"sqd5\":{\"counts\":{\"5\":16,\"4\":4,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":76.19,\"4\":19.05,\"3\":4.76,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":21,\"percentage\":95.24,\"mean\":\"4.71\",\"adjectival\":\"Excellent\"},\"sqd6\":{\"counts\":{\"5\":16,\"4\":4,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":76.19,\"4\":19.05,\"3\":4.76,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":21,\"percentage\":95.24,\"mean\":\"4.71\",\"adjectival\":\"Excellent\"},\"sqd7\":{\"counts\":{\"5\":18,\"4\":3,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":14.29,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":21,\"percentage\":100,\"mean\":\"4.86\",\"adjectival\":\"Excellent\"},\"sqd8\":{\"counts\":{\"5\":18,\"4\":2,\"3\":0,\"2\":1,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":9.52,\"3\":0,\"2\":4.76,\"1\":0,\"na\":0},\"total_responses\":21,\"percentage\":95.24,\"mean\":\"4.76\",\"adjectival\":\"Excellent\"},\"overall_satisfaction\":{\"counts\":{\"5\":21,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":21,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"}},\"external\":{\"sqd0\":{\"counts\":{\"5\":0,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":100,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":1,\"percentage\":100,\"mean\":\"4.00\",\"adjectival\":\"Very Good\"},\"sqd1\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":1,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":100,\"1\":0,\"na\":0},\"total_responses\":1,\"percentage\":0,\"mean\":\"2.00\",\"adjectival\":\"Fair\"},\"sqd2\":{\"counts\":{\"5\":0,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":100,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":1,\"percentage\":100,\"mean\":\"4.00\",\"adjectival\":\"Very Good\"},\"sqd3\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":1,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":100,\"1\":0,\"na\":0},\"total_responses\":1,\"percentage\":0,\"mean\":\"2.00\",\"adjectival\":\"Fair\"},\"sqd4\":{\"counts\":{\"5\":1,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":1,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd5\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":1,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":100,\"na\":0},\"total_responses\":1,\"percentage\":0,\"mean\":\"1.00\",\"adjectival\":\"Needs Improvement\"},\"sqd6\":{\"counts\":{\"5\":1,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":1,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd7\":{\"counts\":{\"5\":1,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":1,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd8\":{\"counts\":{\"5\":1,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":1,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"overall_satisfaction\":{\"counts\":{\"5\":1,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":1,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"}}},\"recommendations\":{\"Yes\":{\"count\":22,\"percent\":100}},\"harassment\":{\"No\":{\"count\":18,\"percent\":81.82},\"Yes\":{\"count\":4,\"percent\":18.18}},\"harassment_details\":[\"rude service provider\",\"rude service provider\",\"rude\",\"I want the service\"],\"comments\":[\"n\\/a\",\"thank you po\",\"n\\/a\",\"n\\/a\",\"thanks po\",\"thanks po\",\"good work and need improvement\",\"good work\",\"thank you\",\"rude provider\",\"ang bait ni ate pero si kuya suplado\"]}', 6, '2026-11-28 07:39:55', '2026-11-28 07:39:55'),
(8, NULL, 'cc', '2026-11-01', '2026-11-30', 'docx', 'Draft', '{\"metadata\":{\"report_name\":\"University-Wide Summary (With CC) - Nov 01, 2026 - Nov 30, 2026\",\"department\":\"University-Wide Summary (With CC)\",\"period\":\"Nov 01, 2026 - Nov 30, 2026\",\"total_respondents\":7,\"type\":\"cc\",\"format\":\"docx\"},\"demographics\":{\"client_type\":{\"Citizen\":{\"count\":7,\"percent\":100}},\"sex\":{\"Male\":{\"count\":6,\"percent\":85.71},\"Female\":{\"count\":1,\"percent\":14.29}},\"region\":{\"Region III\":{\"count\":6,\"percent\":85.71},\"Region IV-B\":{\"count\":1,\"percent\":14.29}},\"services\":{\"Clearance\":{\"count\":2,\"percent\":28.57},\"TOR\":{\"count\":5,\"percent\":71.43}}},\"table2_data\":{\"internal\":{\"Office of Admission\":{\"Clearance\":2,\"TOR\":5}},\"external\":[]},\"cc_metrics\":{\"cc1\":{\"4. I do not know what a CC is and I did NOT see one in this office\\u2019s CC.\":{\"count\":6,\"percent\":85.71},\"1. I know what a CC is and I saw this office\\u2019s CC.\":{\"count\":1,\"percent\":14.29}},\"cc2\":{\"5. N\\/A\":{\"count\":6,\"percent\":85.71},\"1. Easy to see\":{\"count\":1,\"percent\":14.29}},\"cc3\":{\"N\\/A\":{\"count\":6,\"percent\":85.71},\"Helped very much\":{\"count\":1,\"percent\":14.29}}},\"cc_formulas\":{\"cc1_aware\":14.29,\"cc2_visible\":100,\"cc3_helpful\":100,\"overall\":71.43},\"sqd_metrics\":{\"overall\":{\"sqd0\":{\"counts\":{\"5\":6,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":14.29,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.86\",\"adjectival\":\"Excellent\"},\"sqd1\":{\"counts\":{\"5\":6,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":14.29,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.86\",\"adjectival\":\"Excellent\"},\"sqd2\":{\"counts\":{\"5\":7,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd3\":{\"counts\":{\"5\":7,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd4\":{\"counts\":{\"5\":5,\"4\":2,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":71.43,\"4\":28.57,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.71\",\"adjectival\":\"Excellent\"},\"sqd5\":{\"counts\":{\"5\":6,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":14.29,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.86\",\"adjectival\":\"Excellent\"},\"sqd6\":{\"counts\":{\"5\":7,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd7\":{\"counts\":{\"5\":5,\"4\":2,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":71.43,\"4\":28.57,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.71\",\"adjectival\":\"Excellent\"},\"sqd8\":{\"counts\":{\"5\":7,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"overall_satisfaction\":{\"counts\":{\"5\":6,\"4\":0,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":0,\"3\":14.29,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":85.71,\"mean\":\"4.71\",\"adjectival\":\"Excellent\"}},\"internal\":{\"sqd0\":{\"counts\":{\"5\":6,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":14.29,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.86\",\"adjectival\":\"Excellent\"},\"sqd1\":{\"counts\":{\"5\":6,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":14.29,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.86\",\"adjectival\":\"Excellent\"},\"sqd2\":{\"counts\":{\"5\":7,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd3\":{\"counts\":{\"5\":7,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd4\":{\"counts\":{\"5\":5,\"4\":2,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":71.43,\"4\":28.57,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.71\",\"adjectival\":\"Excellent\"},\"sqd5\":{\"counts\":{\"5\":6,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":14.29,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.86\",\"adjectival\":\"Excellent\"},\"sqd6\":{\"counts\":{\"5\":7,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd7\":{\"counts\":{\"5\":5,\"4\":2,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":71.43,\"4\":28.57,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.71\",\"adjectival\":\"Excellent\"},\"sqd8\":{\"counts\":{\"5\":7,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"overall_satisfaction\":{\"counts\":{\"5\":6,\"4\":0,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":0,\"3\":14.29,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":85.71,\"mean\":\"4.71\",\"adjectival\":\"Excellent\"}},\"external\":{\"sqd0\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd1\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd2\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd3\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd4\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd5\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd6\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd7\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd8\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"overall_satisfaction\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"}}},\"recommendations\":{\"Yes\":{\"count\":7,\"percent\":100}},\"harassment\":{\"No\":{\"count\":4,\"percent\":57.14},\"Yes\":{\"count\":3,\"percent\":42.86}},\"harassment_details\":[\"Rude\",\"test\",\"test\"],\"comments\":[\"slow service\",\"slow service\"]}', 6, '2026-11-28 07:46:24', '2026-11-28 07:46:24'),
(9, NULL, 'cc', '2026-01-01', '2026-12-31', 'docx', 'Draft', '{\"metadata\":{\"report_name\":\"University-Wide Summary (With CC) - Jan 01, 2026 - Dec 31, 2026\",\"department\":\"University-Wide Summary (With CC)\",\"period\":\"Jan 01, 2026 - Dec 31, 2026\",\"total_respondents\":7,\"type\":\"cc\",\"format\":\"docx\",\"is_deleted\":true,\"deleted_at\":\"2026-11-28 16:24:19\"},\"demographics\":{\"client_type\":{\"Citizen\":{\"count\":7,\"percent\":100}},\"sex\":{\"Male\":{\"count\":6,\"percent\":85.71},\"Female\":{\"count\":1,\"percent\":14.29}},\"region\":{\"Region III\":{\"count\":6,\"percent\":85.71},\"Region IV-B\":{\"count\":1,\"percent\":14.29}},\"services\":{\"Clearance\":{\"count\":2,\"percent\":28.57},\"TOR\":{\"count\":5,\"percent\":71.43}}},\"table2_data\":{\"internal\":{\"Office of Admission\":{\"Clearance\":2,\"TOR\":5}},\"external\":[]},\"cc_metrics\":{\"cc1\":{\"4. I do not know what a CC is and I did NOT see one in this office\\u2019s CC.\":{\"count\":6,\"percent\":85.71},\"1. I know what a CC is and I saw this office\\u2019s CC.\":{\"count\":1,\"percent\":14.29}},\"cc2\":{\"5. N\\/A\":{\"count\":6,\"percent\":85.71},\"1. Easy to see\":{\"count\":1,\"percent\":14.29}},\"cc3\":{\"N\\/A\":{\"count\":6,\"percent\":85.71},\"Helped very much\":{\"count\":1,\"percent\":14.29}}},\"cc_formulas\":{\"cc1_aware\":14.29,\"cc2_visible\":100,\"cc3_helpful\":100,\"overall\":71.43},\"sqd_metrics\":{\"overall\":{\"sqd0\":{\"counts\":{\"5\":6,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":14.29,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.86\",\"adjectival\":\"Excellent\"},\"sqd1\":{\"counts\":{\"5\":6,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":14.29,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.86\",\"adjectival\":\"Excellent\"},\"sqd2\":{\"counts\":{\"5\":7,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd3\":{\"counts\":{\"5\":7,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd4\":{\"counts\":{\"5\":5,\"4\":2,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":71.43,\"4\":28.57,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.71\",\"adjectival\":\"Excellent\"},\"sqd5\":{\"counts\":{\"5\":6,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":14.29,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.86\",\"adjectival\":\"Excellent\"},\"sqd6\":{\"counts\":{\"5\":7,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd7\":{\"counts\":{\"5\":5,\"4\":2,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":71.43,\"4\":28.57,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.71\",\"adjectival\":\"Excellent\"},\"sqd8\":{\"counts\":{\"5\":7,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"overall_satisfaction\":{\"counts\":{\"5\":6,\"4\":0,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":0,\"3\":14.29,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":85.71,\"mean\":\"4.71\",\"adjectival\":\"Excellent\"}},\"internal\":{\"sqd0\":{\"counts\":{\"5\":6,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":14.29,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.86\",\"adjectival\":\"Excellent\"},\"sqd1\":{\"counts\":{\"5\":6,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":14.29,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.86\",\"adjectival\":\"Excellent\"},\"sqd2\":{\"counts\":{\"5\":7,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd3\":{\"counts\":{\"5\":7,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd4\":{\"counts\":{\"5\":5,\"4\":2,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":71.43,\"4\":28.57,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.71\",\"adjectival\":\"Excellent\"},\"sqd5\":{\"counts\":{\"5\":6,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":14.29,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.86\",\"adjectival\":\"Excellent\"},\"sqd6\":{\"counts\":{\"5\":7,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd7\":{\"counts\":{\"5\":5,\"4\":2,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":71.43,\"4\":28.57,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"4.71\",\"adjectival\":\"Excellent\"},\"sqd8\":{\"counts\":{\"5\":7,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"overall_satisfaction\":{\"counts\":{\"5\":6,\"4\":0,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.71,\"4\":0,\"3\":14.29,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":7,\"percentage\":85.71,\"mean\":\"4.71\",\"adjectival\":\"Excellent\"}},\"external\":{\"sqd0\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd1\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd2\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd3\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd4\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd5\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd6\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd7\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"sqd8\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"},\"overall_satisfaction\":{\"counts\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":0,\"percentage\":0,\"mean\":\"\",\"adjectival\":\"\"}}},\"recommendations\":{\"Yes\":{\"count\":7,\"percent\":100}},\"harassment\":{\"No\":{\"count\":4,\"percent\":57.14},\"Yes\":{\"count\":3,\"percent\":42.86}},\"harassment_details\":[\"Rude\",\"test\",\"test\"],\"comments\":[\"slow service\",\"slow service\"]}', 6, '2026-11-28 07:56:47', '2026-11-28 08:24:19'),
(10, NULL, 'non-cc', '2026-01-01', '2026-12-31', 'docx', 'Draft', '{\"metadata\":{\"report_name\":\"University-Wide Summary (Non-CC) - Jan 01, 2026 - Dec 31, 2026\",\"department\":\"University-Wide Summary (Non-CC)\",\"period\":\"Jan 01, 2026 - Dec 31, 2026\",\"total_respondents\":27,\"type\":\"non-cc\",\"format\":\"docx\"},\"demographics\":{\"client_type\":{\"Citizen\":{\"count\":25,\"percent\":92.59},\"Government\":{\"count\":2,\"percent\":7.41}},\"sex\":{\"Male\":{\"count\":23,\"percent\":85.19},\"Female\":{\"count\":3,\"percent\":11.11},\"Prefer not to say\":{\"count\":1,\"percent\":3.7}},\"region\":{\"Central Luzon\":{\"count\":6,\"percent\":22.22},\"Region III\":{\"count\":20,\"percent\":74.07},\"Region IV-A\":{\"count\":1,\"percent\":3.7}},\"services\":{\"Internet\":{\"count\":8,\"percent\":29.63},\"Systems Development\":{\"count\":6,\"percent\":22.22},\"LOA\":{\"count\":4,\"percent\":14.81},\"Good Moral\":{\"count\":3,\"percent\":11.11},\"Coffee\":{\"count\":3,\"percent\":11.11},\"Tour\":{\"count\":3,\"percent\":11.11}}},\"table2_data\":{\"internal\":{\"Management Information Systems Office\":{\"Internet\":8,\"Systems Development\":5},\"Office of Students Affairs\":{\"LOA\":4,\"Good Moral\":3},\"Dungon\":{\"Coffee\":2,\"Tour\":2}},\"external\":{\"Management Information Systems Office\":{\"Systems Development\":1},\"Dungon\":{\"Tour\":1,\"Coffee\":1}}},\"cc_metrics\":{\"cc1\":{\"N\\/A\":{\"count\":\"0\",\"percent\":\"0\"}},\"cc2\":{\"N\\/A\":{\"count\":\"0\",\"percent\":\"0\"}},\"cc3\":{\"N\\/A\":{\"count\":\"0\",\"percent\":\"0\"}}},\"cc_formulas\":{\"cc1_aware\":\"0\",\"cc2_visible\":\"0\",\"cc3_helpful\":\"0\",\"overall\":\"0\"},\"sqd_metrics\":{\"overall\":{\"sqd0\":{\"counts\":{\"5\":16,\"4\":8,\"3\":3,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":59.26,\"4\":29.63,\"3\":11.11,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":27,\"percentage\":88.89,\"mean\":\"4.48\",\"adjectival\":\"Excellent\"},\"sqd1\":{\"counts\":{\"5\":15,\"4\":8,\"3\":3,\"2\":1,\"1\":0,\"na\":0},\"percentages\":{\"5\":55.56,\"4\":29.63,\"3\":11.11,\"2\":3.7,\"1\":0,\"na\":0},\"total_responses\":27,\"percentage\":85.19,\"mean\":\"4.37\",\"adjectival\":\"Excellent\"},\"sqd2\":{\"counts\":{\"5\":19,\"4\":6,\"3\":1,\"2\":0,\"1\":0,\"na\":1},\"percentages\":{\"5\":70.37,\"4\":22.22,\"3\":3.7,\"2\":0,\"1\":0,\"na\":3.7},\"total_responses\":27,\"percentage\":96.15,\"mean\":\"4.69\",\"adjectival\":\"Excellent\"},\"sqd3\":{\"counts\":{\"5\":20,\"4\":3,\"3\":3,\"2\":1,\"1\":0,\"na\":0},\"percentages\":{\"5\":74.07,\"4\":11.11,\"3\":11.11,\"2\":3.7,\"1\":0,\"na\":0},\"total_responses\":27,\"percentage\":85.19,\"mean\":\"4.56\",\"adjectival\":\"Excellent\"},\"sqd4\":{\"counts\":{\"5\":18,\"4\":7,\"3\":1,\"2\":0,\"1\":0,\"na\":1},\"percentages\":{\"5\":66.67,\"4\":25.93,\"3\":3.7,\"2\":0,\"1\":0,\"na\":3.7},\"total_responses\":27,\"percentage\":96.15,\"mean\":\"4.65\",\"adjectival\":\"Excellent\"},\"sqd5\":{\"counts\":{\"5\":17,\"4\":8,\"3\":1,\"2\":0,\"1\":1,\"na\":0},\"percentages\":{\"5\":62.96,\"4\":29.63,\"3\":3.7,\"2\":0,\"1\":3.7,\"na\":0},\"total_responses\":27,\"percentage\":92.59,\"mean\":\"4.48\",\"adjectival\":\"Excellent\"},\"sqd6\":{\"counts\":{\"5\":21,\"4\":5,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":77.78,\"4\":18.52,\"3\":3.7,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":27,\"percentage\":96.3,\"mean\":\"4.74\",\"adjectival\":\"Excellent\"},\"sqd7\":{\"counts\":{\"5\":19,\"4\":8,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":70.37,\"4\":29.63,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":27,\"percentage\":100,\"mean\":\"4.70\",\"adjectival\":\"Excellent\"},\"sqd8\":{\"counts\":{\"5\":23,\"4\":3,\"3\":0,\"2\":1,\"1\":0,\"na\":0},\"percentages\":{\"5\":85.19,\"4\":11.11,\"3\":0,\"2\":3.7,\"1\":0,\"na\":0},\"total_responses\":27,\"percentage\":96.3,\"mean\":\"4.78\",\"adjectival\":\"Excellent\"},\"overall_satisfaction\":{\"counts\":{\"5\":27,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":27,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"}},\"internal\":{\"sqd0\":{\"counts\":{\"5\":15,\"4\":6,\"3\":3,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":62.5,\"4\":25,\"3\":12.5,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":24,\"percentage\":87.5,\"mean\":\"4.50\",\"adjectival\":\"Excellent\"},\"sqd1\":{\"counts\":{\"5\":14,\"4\":7,\"3\":3,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":58.33,\"4\":29.17,\"3\":12.5,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":24,\"percentage\":87.5,\"mean\":\"4.46\",\"adjectival\":\"Excellent\"},\"sqd2\":{\"counts\":{\"5\":17,\"4\":5,\"3\":1,\"2\":0,\"1\":0,\"na\":1},\"percentages\":{\"5\":70.83,\"4\":20.83,\"3\":4.17,\"2\":0,\"1\":0,\"na\":4.17},\"total_responses\":24,\"percentage\":95.65,\"mean\":\"4.70\",\"adjectival\":\"Excellent\"},\"sqd3\":{\"counts\":{\"5\":19,\"4\":2,\"3\":3,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":79.17,\"4\":8.33,\"3\":12.5,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":24,\"percentage\":87.5,\"mean\":\"4.67\",\"adjectival\":\"Excellent\"},\"sqd4\":{\"counts\":{\"5\":15,\"4\":7,\"3\":1,\"2\":0,\"1\":0,\"na\":1},\"percentages\":{\"5\":62.5,\"4\":29.17,\"3\":4.17,\"2\":0,\"1\":0,\"na\":4.17},\"total_responses\":24,\"percentage\":95.65,\"mean\":\"4.61\",\"adjectival\":\"Excellent\"},\"sqd5\":{\"counts\":{\"5\":16,\"4\":7,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":66.67,\"4\":29.17,\"3\":4.17,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":24,\"percentage\":95.83,\"mean\":\"4.63\",\"adjectival\":\"Excellent\"},\"sqd6\":{\"counts\":{\"5\":19,\"4\":4,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":79.17,\"4\":16.67,\"3\":4.17,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":24,\"percentage\":95.83,\"mean\":\"4.75\",\"adjectival\":\"Excellent\"},\"sqd7\":{\"counts\":{\"5\":18,\"4\":6,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":75,\"4\":25,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":24,\"percentage\":100,\"mean\":\"4.75\",\"adjectival\":\"Excellent\"},\"sqd8\":{\"counts\":{\"5\":21,\"4\":2,\"3\":0,\"2\":1,\"1\":0,\"na\":0},\"percentages\":{\"5\":87.5,\"4\":8.33,\"3\":0,\"2\":4.17,\"1\":0,\"na\":0},\"total_responses\":24,\"percentage\":95.83,\"mean\":\"4.79\",\"adjectival\":\"Excellent\"},\"overall_satisfaction\":{\"counts\":{\"5\":24,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":24,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"}},\"external\":{\"sqd0\":{\"counts\":{\"5\":1,\"4\":2,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":33.33,\"4\":66.67,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":3,\"percentage\":100,\"mean\":\"4.33\",\"adjectival\":\"Excellent\"},\"sqd1\":{\"counts\":{\"5\":1,\"4\":1,\"3\":0,\"2\":1,\"1\":0,\"na\":0},\"percentages\":{\"5\":33.33,\"4\":33.33,\"3\":0,\"2\":33.33,\"1\":0,\"na\":0},\"total_responses\":3,\"percentage\":66.67,\"mean\":\"3.67\",\"adjectival\":\"Very Good\"},\"sqd2\":{\"counts\":{\"5\":2,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":66.67,\"4\":33.33,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":3,\"percentage\":100,\"mean\":\"4.67\",\"adjectival\":\"Excellent\"},\"sqd3\":{\"counts\":{\"5\":1,\"4\":1,\"3\":0,\"2\":1,\"1\":0,\"na\":0},\"percentages\":{\"5\":33.33,\"4\":33.33,\"3\":0,\"2\":33.33,\"1\":0,\"na\":0},\"total_responses\":3,\"percentage\":66.67,\"mean\":\"3.67\",\"adjectival\":\"Very Good\"},\"sqd4\":{\"counts\":{\"5\":3,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":3,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd5\":{\"counts\":{\"5\":1,\"4\":1,\"3\":0,\"2\":0,\"1\":1,\"na\":0},\"percentages\":{\"5\":33.33,\"4\":33.33,\"3\":0,\"2\":0,\"1\":33.33,\"na\":0},\"total_responses\":3,\"percentage\":66.67,\"mean\":\"3.33\",\"adjectival\":\"Good\"},\"sqd6\":{\"counts\":{\"5\":2,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":66.67,\"4\":33.33,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":3,\"percentage\":100,\"mean\":\"4.67\",\"adjectival\":\"Excellent\"},\"sqd7\":{\"counts\":{\"5\":1,\"4\":2,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":33.33,\"4\":66.67,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":3,\"percentage\":100,\"mean\":\"4.33\",\"adjectival\":\"Excellent\"},\"sqd8\":{\"counts\":{\"5\":2,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":66.67,\"4\":33.33,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":3,\"percentage\":100,\"mean\":\"4.67\",\"adjectival\":\"Excellent\"},\"overall_satisfaction\":{\"counts\":{\"5\":3,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":3,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"}}},\"recommendations\":{\"Yes\":{\"count\":27,\"percent\":100}},\"harassment\":{\"No\":{\"count\":23,\"percent\":85.19},\"Yes\":{\"count\":4,\"percent\":14.81}},\"harassment_details\":[\"rude service provider\",\"rude service provider\",\"rude\",\"I want the service\"],\"comments\":[\"n\\/a\",\"thank you po\",\"n\\/a\",\"n\\/a\",\"thanks po\",\"thanks po\",\"good work and need improvement\",\"good work\",\"thank you\",\"rude provider\",\"ang bait ni ate pero si kuya suplado\",\"Thank you po\",\"Thank you po\"]}', 1, '2026-12-05 08:17:29', '2026-12-05 08:17:29');
INSERT INTO `reports` (`id`, `department_id`, `report_type`, `start_date`, `end_date`, `export_format`, `status`, `report_data`, `generated_by`, `created_at`, `updated_at`) VALUES
(11, 7, 'non-cc', '2026-01-01', '2026-12-31', 'docx', 'Draft', '{\"metadata\":{\"report_name\":\"Dungon - Jan 01, 2026 - Dec 31, 2026\",\"department\":\"Dungon\",\"period\":\"Jan 01, 2026 - Dec 31, 2026\",\"total_respondents\":6,\"type\":\"non-cc\",\"format\":\"docx\"},\"signatories\":{\"prepared_by\":{\"full_name\":\"Jane smith\",\"designation\":\"(Unit Head)\"},\"reviewed_by\":{\"full_name\":\"Jane Lim\",\"designation\":\"(Dean\\/Director)\"},\"attested_by\":{\"full_name\":\"DR. Jane Doe\",\"designation\":\"VPAA\"},\"president\":{\"full_name\":\"DR. Evaristo Abella\",\"designation\":\"President\"}},\"demographics\":{\"client_type\":{\"Citizen\":{\"count\":4,\"percent\":66.67},\"Government\":{\"count\":2,\"percent\":33.33}},\"sex\":{\"Male\":{\"count\":5,\"percent\":83.33},\"Female\":{\"count\":1,\"percent\":16.67}},\"region\":{\"Region III\":{\"count\":6,\"percent\":100}},\"services\":{\"Coffee\":{\"count\":3,\"percent\":50},\"Tour\":{\"count\":3,\"percent\":50}}},\"table2_data\":{\"internal\":{\"Dungon\":{\"Coffee\":2,\"Tour\":2}},\"external\":{\"Dungon\":{\"Tour\":1,\"Coffee\":1}}},\"cc_metrics\":{\"cc1\":{\"N\\/A\":{\"count\":\"0\",\"percent\":\"0\"}},\"cc2\":{\"N\\/A\":{\"count\":\"0\",\"percent\":\"0\"}},\"cc3\":{\"N\\/A\":{\"count\":\"0\",\"percent\":\"0\"}}},\"cc_formulas\":{\"cc1_aware\":\"0\",\"cc2_visible\":\"0\",\"cc3_helpful\":\"0\",\"overall\":\"0\"},\"sqd_metrics\":{\"overall\":{\"sqd0\":{\"counts\":{\"5\":4,\"4\":1,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":66.67,\"4\":16.67,\"3\":16.67,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":6,\"percentage\":83.33,\"mean\":\"4.50\",\"adjectival\":\"Excellent\"},\"sqd1\":{\"counts\":{\"5\":1,\"4\":4,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":16.67,\"4\":66.67,\"3\":16.67,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":6,\"percentage\":83.33,\"mean\":\"4.00\",\"adjectival\":\"Very Good\"},\"sqd2\":{\"counts\":{\"5\":3,\"4\":2,\"3\":0,\"2\":0,\"1\":0,\"na\":1},\"percentages\":{\"5\":50,\"4\":33.33,\"3\":0,\"2\":0,\"1\":0,\"na\":16.67},\"total_responses\":6,\"percentage\":100,\"mean\":\"4.60\",\"adjectival\":\"Excellent\"},\"sqd3\":{\"counts\":{\"5\":4,\"4\":2,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":66.67,\"4\":33.33,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":6,\"percentage\":100,\"mean\":\"4.67\",\"adjectival\":\"Excellent\"},\"sqd4\":{\"counts\":{\"5\":3,\"4\":2,\"3\":0,\"2\":0,\"1\":0,\"na\":1},\"percentages\":{\"5\":50,\"4\":33.33,\"3\":0,\"2\":0,\"1\":0,\"na\":16.67},\"total_responses\":6,\"percentage\":100,\"mean\":\"4.60\",\"adjectival\":\"Excellent\"},\"sqd5\":{\"counts\":{\"5\":1,\"4\":5,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":16.67,\"4\":83.33,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":6,\"percentage\":100,\"mean\":\"4.17\",\"adjectival\":\"Very Good\"},\"sqd6\":{\"counts\":{\"5\":4,\"4\":2,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":66.67,\"4\":33.33,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":6,\"percentage\":100,\"mean\":\"4.67\",\"adjectival\":\"Excellent\"},\"sqd7\":{\"counts\":{\"5\":1,\"4\":5,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":16.67,\"4\":83.33,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":6,\"percentage\":100,\"mean\":\"4.17\",\"adjectival\":\"Very Good\"},\"sqd8\":{\"counts\":{\"5\":5,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":83.33,\"4\":16.67,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":6,\"percentage\":100,\"mean\":\"4.83\",\"adjectival\":\"Excellent\"},\"overall_satisfaction\":{\"counts\":{\"5\":6,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":6,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"}},\"internal\":{\"sqd0\":{\"counts\":{\"5\":3,\"4\":0,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":75,\"4\":0,\"3\":25,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":4,\"percentage\":75,\"mean\":\"4.50\",\"adjectival\":\"Excellent\"},\"sqd1\":{\"counts\":{\"5\":0,\"4\":3,\"3\":1,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":75,\"3\":25,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":4,\"percentage\":75,\"mean\":\"3.75\",\"adjectival\":\"Very Good\"},\"sqd2\":{\"counts\":{\"5\":1,\"4\":2,\"3\":0,\"2\":0,\"1\":0,\"na\":1},\"percentages\":{\"5\":25,\"4\":50,\"3\":0,\"2\":0,\"1\":0,\"na\":25},\"total_responses\":4,\"percentage\":100,\"mean\":\"4.33\",\"adjectival\":\"Excellent\"},\"sqd3\":{\"counts\":{\"5\":3,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":75,\"4\":25,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":4,\"percentage\":100,\"mean\":\"4.75\",\"adjectival\":\"Excellent\"},\"sqd4\":{\"counts\":{\"5\":1,\"4\":2,\"3\":0,\"2\":0,\"1\":0,\"na\":1},\"percentages\":{\"5\":25,\"4\":50,\"3\":0,\"2\":0,\"1\":0,\"na\":25},\"total_responses\":4,\"percentage\":100,\"mean\":\"4.33\",\"adjectival\":\"Excellent\"},\"sqd5\":{\"counts\":{\"5\":0,\"4\":4,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":100,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":4,\"percentage\":100,\"mean\":\"4.00\",\"adjectival\":\"Very Good\"},\"sqd6\":{\"counts\":{\"5\":3,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":75,\"4\":25,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":4,\"percentage\":100,\"mean\":\"4.75\",\"adjectival\":\"Excellent\"},\"sqd7\":{\"counts\":{\"5\":1,\"4\":3,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":25,\"4\":75,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":4,\"percentage\":100,\"mean\":\"4.25\",\"adjectival\":\"Excellent\"},\"sqd8\":{\"counts\":{\"5\":4,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":4,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"overall_satisfaction\":{\"counts\":{\"5\":4,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":4,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"}},\"external\":{\"sqd0\":{\"counts\":{\"5\":1,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":50,\"4\":50,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"4.50\",\"adjectival\":\"Excellent\"},\"sqd1\":{\"counts\":{\"5\":1,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":50,\"4\":50,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"4.50\",\"adjectival\":\"Excellent\"},\"sqd2\":{\"counts\":{\"5\":2,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd3\":{\"counts\":{\"5\":1,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":50,\"4\":50,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"4.50\",\"adjectival\":\"Excellent\"},\"sqd4\":{\"counts\":{\"5\":2,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"},\"sqd5\":{\"counts\":{\"5\":1,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":50,\"4\":50,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"4.50\",\"adjectival\":\"Excellent\"},\"sqd6\":{\"counts\":{\"5\":1,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":50,\"4\":50,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"4.50\",\"adjectival\":\"Excellent\"},\"sqd7\":{\"counts\":{\"5\":0,\"4\":2,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":0,\"4\":100,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"4.00\",\"adjectival\":\"Very Good\"},\"sqd8\":{\"counts\":{\"5\":1,\"4\":1,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":50,\"4\":50,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"4.50\",\"adjectival\":\"Excellent\"},\"overall_satisfaction\":{\"counts\":{\"5\":2,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"percentages\":{\"5\":100,\"4\":0,\"3\":0,\"2\":0,\"1\":0,\"na\":0},\"total_responses\":2,\"percentage\":100,\"mean\":\"5.00\",\"adjectival\":\"Excellent\"}}},\"recommendations\":{\"Yes\":{\"count\":6,\"percent\":100}},\"harassment\":{\"No\":{\"count\":6,\"percent\":100}},\"harassment_details\":[],\"comments\":[\"ang bait ni ate pero si kuya suplado\",\"Thank you po\",\"Thank you po\"]}', 6, '2026-12-05 19:48:18', '2026-12-05 19:48:18');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `role_id` int(11) NOT NULL,
  `role_name` varchar(50) NOT NULL,
  `role_key` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `is_system` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`role_id`, `role_name`, `role_key`, `description`, `is_system`) VALUES
(1, 'SuperAdmin', 'superadmin', 'System Administrator with full access to all modules, configurations, and user management.', 1),
(2, 'Feedback Committee', 'feedback_committee', 'Generates system-wide analytics, reviews performance reports, and submits admin requests.', 1),
(3, 'Focal Person', 'focal_person', 'Department-level manager responsible for viewing department ratings and managing service lists.', 1);

-- --------------------------------------------------------

--
-- Table structure for table `role_permissions`
--

CREATE TABLE `role_permissions` (
  `role_id` int(11) NOT NULL,
  `permission_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sentiment_analysis`
--

CREATE TABLE `sentiment_analysis` (
  `sentiment_id` int(11) NOT NULL,
  `sentiment` varchar(50) NOT NULL,
  `confidence_score` int(11) DEFAULT NULL,
  `analyzed_at` datetime DEFAULT current_timestamp(),
  `response_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sentiment_analysis`
--

INSERT INTO `sentiment_analysis` (`sentiment_id`, `sentiment`, `confidence_score`, `analyzed_at`, `response_id`) VALUES
(1, 'Neutral', 100, '2026-11-25 11:36:06', 1),
(2, 'Positive', 98, '2026-11-25 12:42:39', 2),
(3, 'Neutral', 100, '2026-11-25 12:44:17', 3),
(4, 'Neutral', 100, '2026-11-25 12:44:17', 4),
(5, 'Neutral', 100, '2026-11-25 13:06:00', 5),
(6, 'Neutral', 100, '2026-11-25 13:42:53', 6),
(7, 'Neutral', 100, '2026-11-25 13:55:00', 7),
(8, 'Neutral', 0, '2026-11-25 13:57:34', 8),
(9, 'Positive', 95, '2026-11-25 16:16:46', 9),
(10, 'Neutral', 100, '2026-11-25 16:20:26', 10),
(11, 'Neutral', 100, '2026-11-25 16:21:22', 11),
(12, 'Neutral', 100, '2026-11-25 16:21:22', 12),
(13, 'Negative', 98, '2026-11-25 16:22:36', 13),
(14, 'Negative', 98, '2026-11-25 16:22:36', 14),
(15, 'Mixed', 90, '2026-11-25 16:42:03', 15),
(16, 'Positive', 98, '2026-11-25 16:43:58', 16),
(17, 'Mixed', 85, '2026-11-25 17:24:43', 17),
(18, 'Negative', 95, '2026-11-25 17:28:43', 18),
(19, 'Neutral', 100, '2026-11-26 01:12:55', 19),
(20, 'Neutral', 100, '2026-11-26 01:14:22', 20),
(21, 'Neutral', 100, '2026-11-26 02:25:35', 21),
(22, 'Neutral', 100, '2026-11-26 02:56:28', 22),
(23, 'Neutral', 100, '2026-11-26 03:02:59', 23),
(24, 'Negative', 95, '2026-11-26 03:41:27', 24),
(25, 'Negative', 95, '2026-11-26 03:42:12', 25),
(26, 'Negative', 95, '2026-11-26 05:42:16', 26),
(27, 'Neutral', 0, '2026-11-26 06:18:17', 27),
(28, 'Neutral', 0, '2026-11-26 06:18:17', 28),
(29, 'Neutral', 0, '2026-11-26 06:56:50', 29),
(30, 'Neutral', 100, '2026-11-29 06:38:42', 30),
(31, 'Neutral', 100, '2026-11-29 06:59:57', 31),
(32, 'Neutral', 100, '2026-12-03 14:22:52', 32),
(33, 'Positive', 98, '2026-12-05 15:23:31', 33),
(34, 'Positive', 98, '2026-12-05 15:23:31', 34);

-- --------------------------------------------------------

--
-- Table structure for table `service_providers`
--

CREATE TABLE `service_providers` (
  `provider_id` bigint(20) UNSIGNED NOT NULL,
  `department_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `position` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `service_providers`
--

INSERT INTO `service_providers` (`provider_id`, `department_id`, `name`, `position`, `created_at`, `updated_at`) VALUES
(2, 2, 'John Doe', 'Job Order', NULL, NULL),
(3, 3, 'John Doe', 'Faculty Member', NULL, NULL),
(4, 3, 'Jane Smith', 'Clerk in-Charge', NULL, NULL),
(5, 4, 'Mark Doe', 'Faculty Member', NULL, NULL),
(6, 5, 'John Mark', 'Clerck in-Charge', NULL, NULL),
(7, 6, 'Jana', 'Dolor', NULL, NULL),
(8, 7, 'John', 'Tour Guide', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `signatories`
--

CREATE TABLE `signatories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `department_id` int(11) DEFAULT NULL,
  `role_key` enum('prepared_by','reviewed_by','attested_by','president') NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `designation` varchar(255) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `signatories`
--

INSERT INTO `signatories` (`id`, `department_id`, `role_key`, `full_name`, `designation`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, NULL, 'president', 'DR. Evaristo Abella', 'President', 6, '2026-12-05 19:47:34', '2026-12-05 19:47:34'),
(2, NULL, 'attested_by', 'DR. Jane Doe', 'VPAA', 6, '2026-12-05 19:47:37', '2026-12-05 19:47:37'),
(3, 7, 'prepared_by', 'Jane smith', '(Unit Head)', 6, '2026-12-05 19:47:57', '2026-12-05 19:47:57'),
(4, 7, 'reviewed_by', 'Jane Lim', '(Dean/Director)', 6, '2026-12-05 19:47:57', '2026-12-05 19:47:57');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `account`
--
ALTER TABLE `account`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `department_id` (`department_id`),
  ADD KEY `account_role_id_foreign` (`role_id`);

--
-- Indexes for table `admin_requests`
--
ALTER TABLE `admin_requests`
  ADD PRIMARY KEY (`request_id`),
  ADD KEY `admin_requests_admin_id_foreign` (`admin_id`);

--
-- Indexes for table `approved_report_distribution`
--
ALTER TABLE `approved_report_distribution`
  ADD PRIMARY KEY (`distribution_id`),
  ADD KEY `report_id` (`report_id`),
  ADD KEY `recipient_user_id` (`recipient_user_id`);

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`log_id`),
  ADD KEY `audit_logs_is_cleared_by_superadmin_index` (`is_cleared_by_superadmin`),
  ADD KEY `audit_logs_is_cleared_by_committee_index` (`is_cleared_by_committee`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `department`
--
ALTER TABLE `department`
  ADD PRIMARY KEY (`department_id`),
  ADD KEY `fk_department_focal_person` (`focal_person_id`),
  ADD KEY `department_vp_signatory_id_foreign` (`vp_signatory_id`);

--
-- Indexes for table `department_positions`
--
ALTER TABLE `department_positions`
  ADD PRIMARY KEY (`position_id`);

--
-- Indexes for table `department_services`
--
ALTER TABLE `department_services`
  ADD PRIMARY KEY (`service_id`),
  ADD KEY `department_id` (`department_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`response_id`),
  ADD UNIQUE KEY `control_number` (`control_number`),
  ADD KEY `qr_id` (`qr_id`),
  ADD KEY `fk_feedback_report` (`report_id`),
  ADD KEY `idx_feedback_status` (`status`);

--
-- Indexes for table `feedback_answers`
--
ALTER TABLE `feedback_answers`
  ADD PRIMARY KEY (`answer_id`),
  ADD KEY `response_id` (`response_id`),
  ADD KEY `field_id` (`field_id`);

--
-- Indexes for table `field_options`
--
ALTER TABLE `field_options`
  ADD PRIMARY KEY (`option_id`),
  ADD KEY `field_id` (`field_id`);

--
-- Indexes for table `forms`
--
ALTER TABLE `forms`
  ADD PRIMARY KEY (`form_id`),
  ADD KEY `idx_forms_status` (`status`);

--
-- Indexes for table `form_fields`
--
ALTER TABLE `form_fields`
  ADD PRIMARY KEY (`field_id`),
  ADD KEY `form_id` (`form_id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`permission_id`),
  ADD UNIQUE KEY `permissions_permission_key_unique` (`permission_key`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `qr_code`
--
ALTER TABLE `qr_code`
  ADD PRIMARY KEY (`qr_id`),
  ADD UNIQUE KEY `qr_code_qr_token_unique` (`qr_token`),
  ADD KEY `qr_code_department_id_foreign` (`department_id`);

--
-- Indexes for table `report`
--
ALTER TABLE `report`
  ADD PRIMARY KEY (`report_id`),
  ADD KEY `department_id` (`department_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`role_id`),
  ADD UNIQUE KEY `roles_role_name_unique` (`role_name`),
  ADD UNIQUE KEY `roles_role_key_unique` (`role_key`);

--
-- Indexes for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD PRIMARY KEY (`role_id`,`permission_id`),
  ADD KEY `role_permissions_permission_id_foreign` (`permission_id`);

--
-- Indexes for table `sentiment_analysis`
--
ALTER TABLE `sentiment_analysis`
  ADD PRIMARY KEY (`sentiment_id`),
  ADD KEY `response_id` (`response_id`);

--
-- Indexes for table `service_providers`
--
ALTER TABLE `service_providers`
  ADD PRIMARY KEY (`provider_id`),
  ADD KEY `service_providers_department_id_foreign` (`department_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `signatories`
--
ALTER TABLE `signatories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `signatories_dept_role_unique` (`department_id`,`role_key`),
  ADD KEY `signatories_role_dept_idx` (`role_key`,`department_id`),
  ADD KEY `signatories_updated_by_index` (`updated_by`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `account`
--
ALTER TABLE `account`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `admin_requests`
--
ALTER TABLE `admin_requests`
  MODIFY `request_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `approved_report_distribution`
--
ALTER TABLE `approved_report_distribution`
  MODIFY `distribution_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `log_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=226;

--
-- AUTO_INCREMENT for table `department`
--
ALTER TABLE `department`
  MODIFY `department_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `department_positions`
--
ALTER TABLE `department_positions`
  MODIFY `position_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `department_services`
--
ALTER TABLE `department_services`
  MODIFY `service_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `response_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `feedback_answers`
--
ALTER TABLE `feedback_answers`
  MODIFY `answer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=760;

--
-- AUTO_INCREMENT for table `field_options`
--
ALTER TABLE `field_options`
  MODIFY `option_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=176;

--
-- AUTO_INCREMENT for table `forms`
--
ALTER TABLE `forms`
  MODIFY `form_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `form_fields`
--
ALTER TABLE `form_fields`
  MODIFY `field_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=204;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=74;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `permission_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `qr_code`
--
ALTER TABLE `qr_code`
  MODIFY `qr_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `report`
--
ALTER TABLE `report`
  MODIFY `report_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reports`
--
ALTER TABLE `reports`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `role_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `sentiment_analysis`
--
ALTER TABLE `sentiment_analysis`
  MODIFY `sentiment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `service_providers`
--
ALTER TABLE `service_providers`
  MODIFY `provider_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `signatories`
--
ALTER TABLE `signatories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `account`
--
ALTER TABLE `account`
  ADD CONSTRAINT `account_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `department` (`department_id`),
  ADD CONSTRAINT `account_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`) ON DELETE SET NULL;

--
-- Constraints for table `admin_requests`
--
ALTER TABLE `admin_requests`
  ADD CONSTRAINT `admin_requests_admin_id_foreign` FOREIGN KEY (`admin_id`) REFERENCES `account` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `approved_report_distribution`
--
ALTER TABLE `approved_report_distribution`
  ADD CONSTRAINT `approved_report_distribution_ibfk_1` FOREIGN KEY (`report_id`) REFERENCES `report` (`report_id`),
  ADD CONSTRAINT `approved_report_distribution_ibfk_2` FOREIGN KEY (`recipient_user_id`) REFERENCES `account` (`user_id`);

--
-- Constraints for table `department`
--
ALTER TABLE `department`
  ADD CONSTRAINT `department_vp_signatory_id_foreign` FOREIGN KEY (`vp_signatory_id`) REFERENCES `signatories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_department_focal_person` FOREIGN KEY (`focal_person_id`) REFERENCES `account` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `department_services`
--
ALTER TABLE `department_services`
  ADD CONSTRAINT `department_services_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `department` (`department_id`) ON DELETE CASCADE;

--
-- Constraints for table `feedback`
--
ALTER TABLE `feedback`
  ADD CONSTRAINT `fk_feedback_report` FOREIGN KEY (`report_id`) REFERENCES `report` (`report_id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `feedback_answers`
--
ALTER TABLE `feedback_answers`
  ADD CONSTRAINT `feedback_answers_ibfk_1` FOREIGN KEY (`response_id`) REFERENCES `feedback` (`response_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `feedback_answers_ibfk_2` FOREIGN KEY (`field_id`) REFERENCES `form_fields` (`field_id`) ON DELETE CASCADE;

--
-- Constraints for table `field_options`
--
ALTER TABLE `field_options`
  ADD CONSTRAINT `field_options_ibfk_1` FOREIGN KEY (`field_id`) REFERENCES `form_fields` (`field_id`) ON DELETE CASCADE;

--
-- Constraints for table `form_fields`
--
ALTER TABLE `form_fields`
  ADD CONSTRAINT `form_fields_ibfk_1` FOREIGN KEY (`form_id`) REFERENCES `forms` (`form_id`) ON DELETE CASCADE;

--
-- Constraints for table `qr_code`
--
ALTER TABLE `qr_code`
  ADD CONSTRAINT `qr_code_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `department` (`department_id`) ON DELETE CASCADE;

--
-- Constraints for table `report`
--
ALTER TABLE `report`
  ADD CONSTRAINT `report_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `department` (`department_id`),
  ADD CONSTRAINT `report_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `account` (`user_id`);

--
-- Constraints for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD CONSTRAINT `role_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`permission_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`) ON DELETE CASCADE;

--
-- Constraints for table `sentiment_analysis`
--
ALTER TABLE `sentiment_analysis`
  ADD CONSTRAINT `sentiment_analysis_ibfk_1` FOREIGN KEY (`response_id`) REFERENCES `feedback` (`response_id`) ON DELETE CASCADE;

--
-- Constraints for table `service_providers`
--
ALTER TABLE `service_providers`
  ADD CONSTRAINT `service_providers_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `department` (`department_id`) ON DELETE CASCADE;

--
-- Constraints for table `signatories`
--
ALTER TABLE `signatories`
  ADD CONSTRAINT `signatories_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `department` (`department_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
