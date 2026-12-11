-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 11, 2026 at 02:01 PM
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
-- Database: `office_attendance`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_users`
--

CREATE TABLE `admin_users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(40) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_users`
--

INSERT INTO `admin_users` (`id`, `username`, `password_hash`, `created_at`) VALUES
(1, 'TESTER', '$2y$10$nxsNtcwKkMjljnA4kidV8ObNOJ/oScGW8ReJh0YYMx6gypJzYT8ou', '2026-12-10 18:23:41');

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `work_date` date NOT NULL,
  `time_in` datetime DEFAULT NULL,
  `time_out` datetime DEFAULT NULL,
  `scheduled_start` datetime DEFAULT NULL,
  `scheduled_end` datetime DEFAULT NULL,
  `late_minutes` smallint(5) UNSIGNED DEFAULT NULL,
  `unpaid_break_seconds` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `actual_worked_seconds` int(10) UNSIGNED DEFAULT NULL,
  `credited_regular_seconds` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `admin_id` bigint(20) UNSIGNED NOT NULL,
  `action` varchar(60) NOT NULL,
  `entity` varchar(40) NOT NULL,
  `entity_id` bigint(20) UNSIGNED NOT NULL,
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`details`)),
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `admin_id`, `action`, `entity`, `entity_id`, `details`, `created_at`) VALUES
(6, 1, 'employee_deleted', 'employee', 1, '{\"attendance_records_deleted\":1,\"prior_audit_records_deleted\":5}', '2026-12-10 20:22:01'),
(8, 1, 'employee_created', 'employee', 3, '{\"employee_number\":\"Senior Recruiter\",\"username\":\"Jessica_Cuaresma\"}', '2026-12-10 20:57:55'),
(9, 1, 'employee_created', 'employee', 4, '{\"employee_number\":\"President & Chief Executive Officer\",\"username\":\"Gilbert_Gamas\"}', '2026-12-10 20:59:38'),
(10, 1, 'employee_created', 'employee', 5, '{\"employee_number\":\"Sourcing Associate\",\"username\":\"Joanne_Javier\"}', '2026-12-10 21:02:04'),
(11, 1, 'employee_deleted', 'employee', 2, '{\"attendance_records_deleted\":1,\"prior_audit_records_deleted\":1}', '2026-12-11 13:18:30'),
(12, 1, 'employee_created', 'employee', 6, '{\"employee_number\":\"Head Recruiter\",\"username\":\"Gerardo_Domingo\"}', '2026-12-11 13:20:03'),
(13, 1, 'employee_created', 'employee', 7, '{\"employee_number\":\"Sales Administrator Manager\",\"username\":\"Teejay_Padua\"}', '2026-12-11 13:28:13'),
(15, 1, 'intern_qualifying_hours_updated', 'intern_settings', 1, '{\"minimum_qualifying_hours\":\"8\"}', '2026-12-11 17:12:11');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `employee_number` varchar(40) NOT NULL,
  `full_name` varchar(120) NOT NULL,
  `username` varchar(40) NOT NULL,
  `pin_hash` varchar(255) NOT NULL,
  `account_status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `photo_path` varchar(255) DEFAULT NULL,
  `failed_attempts` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `locked_until` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`id`, `employee_number`, `full_name`, `username`, `pin_hash`, `account_status`, `photo_path`, `failed_attempts`, `locked_until`, `created_at`, `updated_at`) VALUES
(3, 'Senior Recruiter', 'JESSICA CUARESMA', 'Jessica_Cuaresma', '$2y$10$ZJs8JqowozTsOwUJrrnO7.1QuhPiCZpn2wmlTaFEKfCfDgqOMNwy2', 'active', 'public/uploads/164c059160f01dbdb48bf68b03e77adf15d0392d.jpg', 0, NULL, '2026-12-10 20:57:54', '2026-12-10 20:57:54'),
(4, 'President & Chief Executive Officer', 'GILBERT GAMAS', 'Gilbert_Gamas', '$2y$10$f7MkZm39osHA7SpgB65u3.OmkNcl6wExmEYTVuYKqa.kPsRsT02sC', 'active', 'public/uploads/137a9b657a6af7d73201beb188a2781b490dcdbd.jpg', 0, NULL, '2026-12-10 20:59:38', '2026-12-10 20:59:38'),
(5, 'Sourcing Associate', 'JOANNE JAVIER', 'Joanne_Javier', '$2y$10$oIOVm4d.K.1yFWIt9HV7HOZPCNF1EZ3bThghQ7QMbCaoZ/TVo/Umm', 'active', 'public/uploads/20d1faebf507f4d59d0ff8e410d197a1795b0e17.jpg', 0, NULL, '2026-12-10 21:02:04', '2026-12-10 21:02:04'),
(6, 'Head Recruiter', 'GERARDO DOMINGO JR.', 'Gerardo_Domingo', '$2y$10$Zg.H67D/crdzZJaLhZDqCuvzdrEjPK3NDy2kMj.KTBGhAQUmcYghC', 'active', 'public/uploads/a1918ec3087b116aa8d78de55e95d9735f43e613.jpg', 0, NULL, '2026-12-11 13:20:02', '2026-12-11 13:20:02'),
(7, 'Sales Administrator Manager', 'REYNANTE M. PADUA JR.', 'Teejay_Padua', '$2y$10$.FNIDosg3wFFUk0PFF3VP.YC.IJh0r7.nYlcbM04nYo71TMXOxhbG', 'active', 'public/uploads/734f1ad2712af26257505f30d966e75175205fee.jpg', 0, NULL, '2026-12-11 13:28:12', '2026-12-11 13:28:12');

-- --------------------------------------------------------

--
-- Table structure for table `employee_salary`
--

CREATE TABLE `employee_salary` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `department` varchar(120) DEFAULT NULL,
  `salary_type` enum('monthly','daily','hourly') NOT NULL,
  `payroll_frequency` enum('semi_monthly','monthly') NOT NULL,
  `salary_amount` decimal(12,2) NOT NULL,
  `employment_status` varchar(40) NOT NULL,
  `effective_from` date NOT NULL,
  `effective_to` date DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employee_weekly_schedules`
--

CREATE TABLE `employee_weekly_schedules` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `day_of_week` tinyint(3) UNSIGNED NOT NULL,
  `effective_from` date NOT NULL,
  `effective_to` date DEFAULT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `unpaid_break_minutes` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `installation_guard`
--

CREATE TABLE `installation_guard` (
  `id` tinyint(3) UNSIGNED NOT NULL,
  `initialized` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `installation_guard`
--

INSERT INTO `installation_guard` (`id`, `initialized`) VALUES
(1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `interns`
--

CREATE TABLE `interns` (
  `intern_id` bigint(20) UNSIGNED NOT NULL,
  `intern_number` varchar(40) NOT NULL,
  `intern_name` varchar(120) NOT NULL,
  `department` varchar(120) NOT NULL,
  `school_or_university` varchar(180) NOT NULL,
  `internship_start_date` date NOT NULL,
  `internship_end_date` date NOT NULL,
  `required_hours` decimal(8,2) NOT NULL,
  `pin_hash` varchar(255) NOT NULL,
  `internship_status` enum('ongoing','completed','inactive') NOT NULL DEFAULT 'ongoing',
  `failed_attempts` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `locked_until` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `intern_attendance`
--

CREATE TABLE `intern_attendance` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `intern_id` bigint(20) UNSIGNED NOT NULL,
  `work_date` date NOT NULL,
  `time_in` datetime NOT NULL,
  `time_out` datetime DEFAULT NULL,
  `worked_seconds` int(10) UNSIGNED DEFAULT NULL,
  `day_completion_approved` tinyint(1) NOT NULL DEFAULT 0,
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_at` datetime DEFAULT NULL,
  `approval_reason` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `intern_settings`
--

CREATE TABLE `intern_settings` (
  `id` tinyint(3) UNSIGNED NOT NULL,
  `minimum_qualifying_seconds` int(10) UNSIGNED NOT NULL DEFAULT 14400,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `intern_settings`
--

INSERT INTO `intern_settings` (`id`, `minimum_qualifying_seconds`, `updated_by`, `updated_at`) VALUES
(1, 28800, 1, '2026-12-11 17:12:11');

-- --------------------------------------------------------

--
-- Table structure for table `login_attempts`
--

CREATE TABLE `login_attempts` (
  `attempt_key` char(64) NOT NULL,
  `failed_attempts` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `locked_until` datetime DEFAULT NULL,
  `last_attempt_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `login_attempts`
--

INSERT INTO `login_attempts` (`attempt_key`, `failed_attempts`, `locked_until`, `last_attempt_at`) VALUES
('9d198617939d9ec144e65adcb73036974047cca0da25e152b3b9ea82f15e5b89', 0, NULL, '2026-12-11 17:10:06'),
('b4aa71fdc8f2708dbc64b5162bd6f4d5594c541cd028a5bac449ff05de211865', 0, NULL, '2026-12-10 21:27:40'),
('bbba71738a057b5f1bfff2bbaa6780df727d5bddbb34691d8bd8d01bb1b88626', 0, NULL, '2026-12-10 20:07:58'),
('d693d3a0651b1c24d8d6de7325fe38763618b7ba3b3dfd05e6c79a3093199f49', 0, NULL, '2026-12-11 17:03:04'),
('ff17f08ccb2eb1fbd28e2b93954c92310169e1ff47caa73f4ba48976263d45de', 1, NULL, '2026-12-10 18:14:08');

-- --------------------------------------------------------

--
-- Table structure for table `payroll_adjustments`
--

CREATE TABLE `payroll_adjustments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `period_id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED DEFAULT NULL,
  `employee_number` varchar(40) NOT NULL,
  `employee_name` varchar(120) NOT NULL,
  `adjustment_type` enum('earning','attendance_deduction','other_deduction') NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `reason` varchar(255) NOT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `approved_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payroll_attendance_approvals`
--

CREATE TABLE `payroll_attendance_approvals` (
  `attendance_id` bigint(20) UNSIGNED NOT NULL,
  `admin_id` bigint(20) UNSIGNED NOT NULL,
  `approved_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payroll_periods`
--

CREATE TABLE `payroll_periods` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `period_type` enum('semi_monthly','monthly') NOT NULL,
  `period_start` date NOT NULL,
  `period_end` date NOT NULL,
  `status` enum('draft','finalized') NOT NULL DEFAULT 'draft',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `finalized_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `finalized_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payroll_records`
--

CREATE TABLE `payroll_records` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `period_id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED DEFAULT NULL,
  `employee_number` varchar(40) NOT NULL,
  `employee_name` varchar(120) NOT NULL,
  `department` varchar(120) DEFAULT NULL,
  `employment_status` varchar(40) NOT NULL,
  `salary_type` enum('monthly','daily','hourly') NOT NULL,
  `payroll_frequency` enum('semi_monthly','monthly') NOT NULL,
  `salary_amount` decimal(12,2) NOT NULL,
  `attendance_days` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `late_minutes` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `actual_worked_seconds` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `credited_regular_seconds` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `basic_salary` decimal(12,2) NOT NULL,
  `approved_earnings` decimal(12,2) NOT NULL DEFAULT 0.00,
  `attendance_deductions` decimal(12,2) NOT NULL DEFAULT 0.00,
  `other_deductions` decimal(12,2) NOT NULL DEFAULT 0.00,
  `estimated_total` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payroll_record_attendance`
--

CREATE TABLE `payroll_record_attendance` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `payroll_record_id` bigint(20) UNSIGNED NOT NULL,
  `source_attendance_id` bigint(20) UNSIGNED NOT NULL,
  `work_date` date NOT NULL,
  `time_in` datetime NOT NULL,
  `time_out` datetime NOT NULL,
  `scheduled_start` datetime DEFAULT NULL,
  `scheduled_end` datetime DEFAULT NULL,
  `late_minutes` smallint(5) UNSIGNED DEFAULT NULL,
  `unpaid_break_seconds` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `actual_worked_seconds` int(10) UNSIGNED NOT NULL,
  `credited_regular_seconds` int(10) UNSIGNED NOT NULL,
  `approved_by` bigint(20) UNSIGNED NOT NULL,
  `approved_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_users`
--
ALTER TABLE `admin_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_admin_username` (`username`);

--
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_attendance_employee_day` (`employee_id`,`work_date`);

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_audit_entity` (`entity`,`entity_id`),
  ADD KEY `idx_audit_created_at` (`created_at`),
  ADD KEY `fk_audit_admin` (`admin_id`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_employee_number` (`employee_number`),
  ADD UNIQUE KEY `uq_employee_username` (`username`),
  ADD KEY `idx_employee_status` (`account_status`),
  ADD KEY `idx_employee_lock` (`locked_until`);

--
-- Indexes for table `employee_salary`
--
ALTER TABLE `employee_salary`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_employee_salary_effective` (`employee_id`,`effective_from`),
  ADD KEY `idx_employee_salary_period` (`employee_id`,`effective_from`,`effective_to`,`payroll_frequency`),
  ADD KEY `fk_employee_salary_admin` (`created_by`);

--
-- Indexes for table `employee_weekly_schedules`
--
ALTER TABLE `employee_weekly_schedules`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_employee_schedule_day_start` (`employee_id`,`day_of_week`,`effective_from`),
  ADD KEY `idx_employee_schedule_effective` (`employee_id`,`effective_from`,`effective_to`);

--
-- Indexes for table `installation_guard`
--
ALTER TABLE `installation_guard`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `interns`
--
ALTER TABLE `interns`
  ADD PRIMARY KEY (`intern_id`),
  ADD UNIQUE KEY `uq_intern_number` (`intern_number`),
  ADD KEY `idx_intern_status_department` (`internship_status`,`department`),
  ADD KEY `idx_intern_dates` (`internship_start_date`,`internship_end_date`);

--
-- Indexes for table `intern_attendance`
--
ALTER TABLE `intern_attendance`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_intern_attendance_day` (`intern_id`,`work_date`),
  ADD KEY `idx_intern_attendance_date` (`work_date`,`intern_id`),
  ADD KEY `idx_intern_attendance_open` (`intern_id`,`time_out`),
  ADD KEY `fk_intern_attendance_admin` (`approved_by`);

--
-- Indexes for table `intern_settings`
--
ALTER TABLE `intern_settings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_intern_settings_admin` (`updated_by`);

--
-- Indexes for table `login_attempts`
--
ALTER TABLE `login_attempts`
  ADD PRIMARY KEY (`attempt_key`),
  ADD KEY `idx_login_attempt_lock` (`locked_until`),
  ADD KEY `idx_login_attempt_recent` (`last_attempt_at`);

--
-- Indexes for table `payroll_adjustments`
--
ALTER TABLE `payroll_adjustments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_payroll_adjustment_period` (`period_id`,`status`,`employee_id`),
  ADD KEY `fk_payroll_adjustment_employee` (`employee_id`),
  ADD KEY `fk_payroll_adjustment_creator` (`created_by`),
  ADD KEY `fk_payroll_adjustment_approver` (`approved_by`);

--
-- Indexes for table `payroll_attendance_approvals`
--
ALTER TABLE `payroll_attendance_approvals`
  ADD PRIMARY KEY (`attendance_id`),
  ADD KEY `idx_payroll_approval_admin` (`admin_id`,`approved_at`);

--
-- Indexes for table `payroll_periods`
--
ALTER TABLE `payroll_periods`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_payroll_period_range` (`period_start`,`period_end`),
  ADD KEY `idx_payroll_period_status` (`status`,`period_start`,`period_end`),
  ADD KEY `fk_payroll_period_creator` (`created_by`),
  ADD KEY `fk_payroll_period_finalizer` (`finalized_by`);

--
-- Indexes for table `payroll_records`
--
ALTER TABLE `payroll_records`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_payroll_record_employee` (`period_id`,`employee_id`),
  ADD KEY `idx_payroll_record_department` (`period_id`,`department`),
  ADD KEY `idx_payroll_record_employee` (`employee_id`,`period_id`);

--
-- Indexes for table `payroll_record_attendance`
--
ALTER TABLE `payroll_record_attendance`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_payroll_source_attendance` (`source_attendance_id`),
  ADD KEY `idx_payroll_record_attendance_date` (`payroll_record_id`,`work_date`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_users`
--
ALTER TABLE `admin_users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `attendance`
--
ALTER TABLE `attendance`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `employee_salary`
--
ALTER TABLE `employee_salary`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `employee_weekly_schedules`
--
ALTER TABLE `employee_weekly_schedules`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `interns`
--
ALTER TABLE `interns`
  MODIFY `intern_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `intern_attendance`
--
ALTER TABLE `intern_attendance`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payroll_adjustments`
--
ALTER TABLE `payroll_adjustments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `payroll_periods`
--
ALTER TABLE `payroll_periods`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `payroll_records`
--
ALTER TABLE `payroll_records`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `payroll_record_attendance`
--
ALTER TABLE `payroll_record_attendance`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `attendance`
--
ALTER TABLE `attendance`
  ADD CONSTRAINT `fk_attendance_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `fk_audit_admin` FOREIGN KEY (`admin_id`) REFERENCES `admin_users` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `employee_salary`
--
ALTER TABLE `employee_salary`
  ADD CONSTRAINT `fk_employee_salary_admin` FOREIGN KEY (`created_by`) REFERENCES `admin_users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_employee_salary_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `employee_weekly_schedules`
--
ALTER TABLE `employee_weekly_schedules`
  ADD CONSTRAINT `fk_employee_schedule_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `intern_attendance`
--
ALTER TABLE `intern_attendance`
  ADD CONSTRAINT `fk_intern_attendance_admin` FOREIGN KEY (`approved_by`) REFERENCES `admin_users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_intern_attendance_intern` FOREIGN KEY (`intern_id`) REFERENCES `interns` (`intern_id`) ON UPDATE CASCADE;

--
-- Constraints for table `intern_settings`
--
ALTER TABLE `intern_settings`
  ADD CONSTRAINT `fk_intern_settings_admin` FOREIGN KEY (`updated_by`) REFERENCES `admin_users` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `payroll_adjustments`
--
ALTER TABLE `payroll_adjustments`
  ADD CONSTRAINT `fk_payroll_adjustment_approver` FOREIGN KEY (`approved_by`) REFERENCES `admin_users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_payroll_adjustment_creator` FOREIGN KEY (`created_by`) REFERENCES `admin_users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_payroll_adjustment_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_payroll_adjustment_period` FOREIGN KEY (`period_id`) REFERENCES `payroll_periods` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `payroll_attendance_approvals`
--
ALTER TABLE `payroll_attendance_approvals`
  ADD CONSTRAINT `fk_payroll_approval_admin` FOREIGN KEY (`admin_id`) REFERENCES `admin_users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_payroll_approval_attendance` FOREIGN KEY (`attendance_id`) REFERENCES `attendance` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `payroll_periods`
--
ALTER TABLE `payroll_periods`
  ADD CONSTRAINT `fk_payroll_period_creator` FOREIGN KEY (`created_by`) REFERENCES `admin_users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_payroll_period_finalizer` FOREIGN KEY (`finalized_by`) REFERENCES `admin_users` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `payroll_records`
--
ALTER TABLE `payroll_records`
  ADD CONSTRAINT `fk_payroll_record_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_payroll_record_period` FOREIGN KEY (`period_id`) REFERENCES `payroll_periods` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `payroll_record_attendance`
--
ALTER TABLE `payroll_record_attendance`
  ADD CONSTRAINT `fk_payroll_attendance_record` FOREIGN KEY (`payroll_record_id`) REFERENCES `payroll_records` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
