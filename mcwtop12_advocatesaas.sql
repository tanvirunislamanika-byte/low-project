-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Mar 13, 2026 at 01:46 AM
-- Server version: 10.11.16-MariaDB-log
-- PHP Version: 8.4.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `mcwtop12_advocatesaas`
--

-- --------------------------------------------------------

--
-- Table structure for table `audit_types`
--

CREATE TABLE `audit_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `color` varchar(7) NOT NULL DEFAULT '#3B82F6',
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `billing_rates`
--

CREATE TABLE `billing_rates` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `client_id` bigint(20) UNSIGNED DEFAULT NULL,
  `rate_type` enum('hourly','fixed','contingency') NOT NULL DEFAULT 'hourly',
  `hourly_rate` decimal(10,2) DEFAULT NULL,
  `fixed_amount` decimal(10,2) DEFAULT NULL,
  `contingency_percentage` decimal(5,2) DEFAULT NULL,
  `effective_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `notes` text DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('advocate_saas_cache_global_storage_config', 'a:5:{s:4:\"disk\";s:6:\"public\";s:18:\"allowed_file_types\";s:37:\"jpg,png,webp,gif,pdf,doc,docx,txt,csv\";s:16:\"max_file_size_mb\";i:2048;s:2:\"s3\";a:6:{s:3:\"key\";s:0:\"\";s:6:\"secret\";s:0:\"\";s:6:\"bucket\";s:0:\"\";s:6:\"region\";s:9:\"us-east-1\";s:3:\"url\";s:0:\"\";s:8:\"endpoint\";s:0:\"\";}s:6:\"wasabi\";a:6:{s:3:\"key\";s:0:\"\";s:6:\"secret\";s:0:\"\";s:6:\"bucket\";s:0:\"\";s:6:\"region\";s:9:\"us-east-1\";s:3:\"url\";s:0:\"\";s:4:\"root\";s:0:\"\";}}', 1773366518);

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
-- Table structure for table `cases`
--

CREATE TABLE `cases` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `case_id` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `client_id` bigint(20) UNSIGNED NOT NULL,
  `case_type_id` bigint(20) UNSIGNED NOT NULL,
  `case_status_id` bigint(20) UNSIGNED NOT NULL,
  `court_id` bigint(20) UNSIGNED DEFAULT NULL,
  `priority` enum('low','medium','high') NOT NULL DEFAULT 'medium',
  `filing_date` date DEFAULT NULL,
  `expected_completion_date` date DEFAULT NULL,
  `estimated_value` decimal(15,2) DEFAULT NULL,
  `opposing_party` text DEFAULT NULL,
  `court_details` text DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `google_calendar_event_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `case_documents`
--

CREATE TABLE `case_documents` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `document_id` varchar(255) NOT NULL,
  `case_id` bigint(20) UNSIGNED DEFAULT NULL,
  `document_name` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `document_type_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` text DEFAULT NULL,
  `confidentiality` enum('public','confidential','privileged') NOT NULL DEFAULT 'confidential',
  `document_date` date DEFAULT NULL,
  `status` enum('active','archived') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `case_notes`
--

CREATE TABLE `case_notes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `note_id` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `note_type` enum('general','meeting','research','strategy','client_communication','court_appearance') NOT NULL DEFAULT 'general',
  `priority` enum('low','medium','high','urgent') NOT NULL DEFAULT 'medium',
  `is_private` tinyint(1) NOT NULL DEFAULT 0,
  `note_date` date DEFAULT NULL,
  `tags` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`tags`)),
  `case_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`case_ids`)),
  `status` enum('active','archived') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `case_statuses`
--

CREATE TABLE `case_statuses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `color` varchar(7) NOT NULL DEFAULT '#10b77f',
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `is_closed` tinyint(1) NOT NULL DEFAULT 0,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `case_team_members`
--

CREATE TABLE `case_team_members` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `case_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `assigned_date` date NOT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `google_calendar_event_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `case_timelines`
--

CREATE TABLE `case_timelines` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `case_id` bigint(20) UNSIGNED NOT NULL,
  `event_type` varchar(255) NOT NULL DEFAULT 'milestone',
  `event_type_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `event_date` datetime NOT NULL,
  `is_completed` tinyint(1) NOT NULL DEFAULT 0,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `google_calendar_event_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `case_types`
--

CREATE TABLE `case_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `color` varchar(7) NOT NULL DEFAULT '#3B82F6',
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cle_tracking`
--

CREATE TABLE `cle_tracking` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `course_name` varchar(255) NOT NULL,
  `provider` varchar(255) NOT NULL,
  `credits_earned` decimal(5,2) NOT NULL,
  `credits_required` decimal(5,2) DEFAULT NULL,
  `completion_date` date NOT NULL,
  `expiry_date` date DEFAULT NULL,
  `certificate_number` varchar(255) DEFAULT NULL,
  `certificate_file` varchar(255) DEFAULT NULL,
  `status` enum('completed','in_progress','expired') NOT NULL DEFAULT 'completed',
  `description` text DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `clients`
--

CREATE TABLE `clients` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `client_id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `tax_rate` decimal(5,2) NOT NULL DEFAULT 0.00,
  `phone` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `client_type_id` bigint(20) UNSIGNED NOT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `company_name` varchar(255) DEFAULT NULL,
  `tax_id` varchar(255) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `referral_source` varchar(255) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `client_billing_currencies`
--

CREATE TABLE `client_billing_currencies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `code` varchar(10) NOT NULL,
  `symbol` varchar(10) NOT NULL,
  `description` text DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `client_billing_infos`
--

CREATE TABLE `client_billing_infos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `client_id` bigint(20) UNSIGNED NOT NULL,
  `billing_address` text DEFAULT NULL,
  `billing_contact_name` varchar(255) DEFAULT NULL,
  `billing_contact_email` varchar(255) DEFAULT NULL,
  `billing_contact_phone` varchar(255) DEFAULT NULL,
  `payment_terms` enum('net_15','net_30','net_45','net_60','due_on_receipt','custom') NOT NULL DEFAULT 'net_30',
  `custom_payment_terms` varchar(255) DEFAULT NULL,
  `currency` varchar(255) NOT NULL DEFAULT 'USD',
  `billing_notes` text DEFAULT NULL,
  `status` enum('active','suspended','closed') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `client_documents`
--

CREATE TABLE `client_documents` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `client_id` bigint(20) UNSIGNED NOT NULL,
  `document_name` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `document_type_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` text DEFAULT NULL,
  `status` enum('active','archived') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `client_types`
--

CREATE TABLE `client_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `company_profiles`
--

CREATE TABLE `company_profiles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `advocate_name` varchar(255) DEFAULT NULL,
  `bar_registration_number` varchar(255) DEFAULT NULL,
  `years_of_experience` int(11) DEFAULT NULL,
  `law_degree` varchar(255) DEFAULT NULL,
  `university` varchar(255) DEFAULT NULL,
  `specialization` text DEFAULT NULL,
  `court_jurisdictions` text DEFAULT NULL,
  `languages_spoken` varchar(255) DEFAULT NULL,
  `consultation_fees` decimal(10,2) DEFAULT NULL,
  `office_hours` varchar(255) DEFAULT NULL,
  `success_rate` int(11) DEFAULT NULL,
  `services_offered` text DEFAULT NULL,
  `notable_cases` text DEFAULT NULL,
  `registration_number` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `establishment_date` date DEFAULT NULL,
  `company_size` enum('solo','small','medium','large') NOT NULL DEFAULT 'small',
  `business_type` enum('law_firm','corporate_legal','government','other') NOT NULL DEFAULT 'law_firm',
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `description` text DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `company_settings`
--

CREATE TABLE `company_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `setting_key` varchar(255) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `setting_type` enum('text','number','boolean','json','file') NOT NULL DEFAULT 'text',
  `category` varchar(255) NOT NULL DEFAULT 'general',
  `description` text DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `compliance_audits`
--

CREATE TABLE `compliance_audits` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `audit_title` varchar(255) NOT NULL,
  `audit_type_id` bigint(20) UNSIGNED NOT NULL,
  `description` text NOT NULL,
  `audit_date` date NOT NULL,
  `completion_date` date DEFAULT NULL,
  `status` enum('planned','in_progress','completed','cancelled') NOT NULL DEFAULT 'planned',
  `scope` text DEFAULT NULL,
  `findings` text DEFAULT NULL,
  `recommendations` text DEFAULT NULL,
  `risk_level` enum('low','medium','high','critical') NOT NULL DEFAULT 'medium',
  `auditor_name` varchar(255) DEFAULT NULL,
  `auditor_organization` varchar(255) DEFAULT NULL,
  `corrective_actions` text DEFAULT NULL,
  `follow_up_date` date DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `compliance_categories`
--

CREATE TABLE `compliance_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `color` varchar(7) NOT NULL DEFAULT '#3b82f6',
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `compliance_frequencies`
--

CREATE TABLE `compliance_frequencies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `days` int(11) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `compliance_requirements`
--

CREATE TABLE `compliance_requirements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `compliance_id` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `regulatory_body` varchar(255) NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `jurisdiction` varchar(255) DEFAULT NULL,
  `scope` text DEFAULT NULL,
  `effective_date` date DEFAULT NULL,
  `deadline` date DEFAULT NULL,
  `frequency_id` bigint(20) UNSIGNED NOT NULL,
  `responsible_party` varchar(255) DEFAULT NULL,
  `evidence_requirements` text DEFAULT NULL,
  `penalty_implications` text DEFAULT NULL,
  `monitoring_procedures` text DEFAULT NULL,
  `status` enum('pending','in_progress','compliant','non_compliant','overdue') NOT NULL DEFAULT 'pending',
  `priority` enum('low','medium','high','critical') NOT NULL DEFAULT 'medium',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `conversations`
--

CREATE TABLE `conversations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `type` enum('direct','group','case') NOT NULL DEFAULT 'direct',
  `participants` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`participants`)),
  `case_id` bigint(20) UNSIGNED DEFAULT NULL,
  `last_message_at` timestamp NULL DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `coupons`
--

CREATE TABLE `coupons` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `type` enum('percentage','flat') NOT NULL,
  `minimum_spend` decimal(10,2) DEFAULT NULL,
  `maximum_spend` decimal(10,2) DEFAULT NULL,
  `discount_amount` decimal(10,2) NOT NULL,
  `use_limit_per_coupon` int(11) DEFAULT NULL,
  `use_limit_per_user` int(11) DEFAULT NULL,
  `expiry_date` date DEFAULT NULL,
  `code` varchar(255) NOT NULL,
  `code_type` enum('manual','auto') NOT NULL DEFAULT 'manual',
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `courts`
--

CREATE TABLE `courts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `court_id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `address` text DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `jurisdiction` varchar(255) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `facilities` text DEFAULT NULL,
  `filing_requirements` text DEFAULT NULL,
  `local_rules` text DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `court_type_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `court_types`
--

CREATE TABLE `court_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `color` varchar(7) NOT NULL DEFAULT '#3B82F6',
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `currencies`
--

CREATE TABLE `currencies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `code` varchar(10) NOT NULL,
  `symbol` varchar(10) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `currencies`
--

INSERT INTO `currencies` (`id`, `name`, `code`, `symbol`, `description`, `is_default`, `created_at`, `updated_at`) VALUES
(1, 'US Dollar', 'USD', '$', 'United States Dollar', 1, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(2, 'Euro', 'EUR', '€', 'Euro', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(3, 'British Pound', 'GBP', '£', 'British Pound Sterling', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(4, 'Japanese Yen', 'JPY', '¥', 'Japanese Yen', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(5, 'Canadian Dollar', 'CAD', 'C$', 'Canadian Dollar', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(6, 'Australian Dollar', 'AUD', 'A$', 'Australian Dollar', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(7, 'Swiss Franc', 'CHF', 'CHF', 'Swiss Franc', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(8, 'Chinese Yuan', 'CNY', '¥', 'Chinese Yuan', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(9, 'Swedish Krona', 'SEK', 'kr', 'Swedish Krona', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(10, 'New Zealand Dollar', 'NZD', 'NZ$', 'New Zealand Dollar', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(11, 'Mexican Peso', 'MXN', '$', 'Mexican Peso', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(12, 'Singapore Dollar', 'SGD', 'S$', 'Singapore Dollar', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(13, 'Hong Kong Dollar', 'HKD', 'HK$', 'Hong Kong Dollar', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(14, 'Norwegian Krone', 'NOK', 'kr', 'Norwegian Krone', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(15, 'South Korean Won', 'KRW', '₩', 'South Korean Won', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(16, 'Turkish Lira', 'TRY', '₺', 'Turkish Lira', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(17, 'Russian Ruble', 'RUB', '₽', 'Russian Ruble', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(18, 'Indian Rupee', 'INR', '₹', 'Indian Rupee', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(19, 'Brazilian Real', 'BRL', 'R$', 'Brazilian Real', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(20, 'South African Rand', 'ZAR', 'R', 'South African Rand', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(21, 'Polish Zloty', 'PLN', 'zł', 'Polish Zloty', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(22, 'Israeli Shekel', 'ILS', '₪', 'Israeli Shekel', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(23, 'Danish Krone', 'DKK', 'kr', 'Danish Krone', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(24, 'Czech Koruna', 'CZK', 'Kč', 'Czech Koruna', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(25, 'Hungarian Forint', 'HUF', 'Ft', 'Hungarian Forint', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(26, 'Romanian Leu', 'RON', 'lei', 'Romanian Leu', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(27, 'Croatian Kuna', 'HRK', 'kn', 'Croatian Kuna', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(28, 'Bulgarian Lev', 'BGN', 'лв', 'Bulgarian Lev', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(29, 'Thai Baht', 'THB', '฿', 'Thai Baht', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(30, 'Malaysian Ringgit', 'MYR', 'RM', 'Malaysian Ringgit', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(31, 'Indonesian Rupiah', 'IDR', 'Rp', 'Indonesian Rupiah', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(32, 'Philippine Peso', 'PHP', '₱', 'Philippine Peso', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(33, 'Vietnamese Dong', 'VND', '₫', 'Vietnamese Dong', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(34, 'Argentine Peso', 'ARS', '$', 'Argentine Peso', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(35, 'Chilean Peso', 'CLP', '$', 'Chilean Peso', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(36, 'Colombian Peso', 'COP', '$', 'Colombian Peso', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(37, 'Peruvian Sol', 'PEN', 'S/', 'Peruvian Sol', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(38, 'Uruguayan Peso', 'UYU', '$U', 'Uruguayan Peso', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(39, 'Egyptian Pound', 'EGP', '£', 'Egyptian Pound', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(40, 'Nigerian Naira', 'NGN', '₦', 'Nigerian Naira', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(41, 'Kenyan Shilling', 'KES', 'KSh', 'Kenyan Shilling', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(42, 'Moroccan Dirham', 'MAD', 'DH', 'Moroccan Dirham', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(43, 'Tunisian Dinar', 'TND', 'د.ت', 'Tunisian Dinar', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(44, 'UAE Dirham', 'AED', 'د.إ', 'UAE Dirham', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(45, 'Saudi Riyal', 'SAR', '﷼', 'Saudi Riyal', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(46, 'Qatari Riyal', 'QAR', '﷼', 'Qatari Riyal', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(47, 'Kuwaiti Dinar', 'KWD', 'د.ك', 'Kuwaiti Dinar', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(48, 'Bahraini Dinar', 'BHD', '.د.ب', 'Bahraini Dinar', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(49, 'Omani Rial', 'OMR', '﷼', 'Omani Rial', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(50, 'Jordanian Dinar', 'JOD', 'د.ا', 'Jordanian Dinar', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(51, 'Lebanese Pound', 'LBP', '£', 'Lebanese Pound', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(52, 'Pakistani Rupee', 'PKR', '₨', 'Pakistani Rupee', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(53, 'Bangladeshi Taka', 'BDT', '৳', 'Bangladeshi Taka', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(54, 'Sri Lankan Rupee', 'LKR', '₨', 'Sri Lankan Rupee', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(55, 'Nepalese Rupee', 'NPR', '₨', 'Nepalese Rupee', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(56, 'Myanmar Kyat', 'MMK', 'K', 'Myanmar Kyat', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(57, 'Cambodian Riel', 'KHR', '៛', 'Cambodian Riel', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(58, 'Laotian Kip', 'LAK', '₭', 'Laotian Kip', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(59, 'Mongolian Tugrik', 'MNT', '₮', 'Mongolian Tugrik', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(60, 'Kazakhstani Tenge', 'KZT', '₸', 'Kazakhstani Tenge', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(61, 'Uzbekistani Som', 'UZS', 'лв', 'Uzbekistani Som', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(62, 'Ukrainian Hryvnia', 'UAH', '₴', 'Ukrainian Hryvnia', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(63, 'Belarusian Ruble', 'BYN', 'Br', 'Belarusian Ruble', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(64, 'Moldovan Leu', 'MDL', 'L', 'Moldovan Leu', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(65, 'Georgian Lari', 'GEL', '₾', 'Georgian Lari', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(66, 'Armenian Dram', 'AMD', '֏', 'Armenian Dram', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(67, 'Azerbaijani Manat', 'AZN', '₼', 'Azerbaijani Manat', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(68, 'Icelandic Krona', 'ISK', 'kr', 'Icelandic Krona', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(69, 'Albanian Lek', 'ALL', 'L', 'Albanian Lek', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(70, 'Serbian Dinar', 'RSD', 'дин', 'Serbian Dinar', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(71, 'Bosnian Mark', 'BAM', 'KM', 'Bosnian Mark', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(72, 'North Macedonian Denar', 'MKD', 'ден', 'North Macedonian Denar', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(73, 'Ethiopian Birr', 'ETB', 'Br', 'Ethiopian Birr', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(74, 'Ghanaian Cedi', 'GHS', '₵', 'Ghanaian Cedi', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(75, 'Tanzanian Shilling', 'TZS', 'TSh', 'Tanzanian Shilling', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(76, 'Ugandan Shilling', 'UGX', 'USh', 'Ugandan Shilling', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(77, 'Zambian Kwacha', 'ZMW', 'ZK', 'Zambian Kwacha', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(78, 'Botswana Pula', 'BWP', 'P', 'Botswana Pula', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(79, 'Namibian Dollar', 'NAD', 'N$', 'Namibian Dollar', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(80, 'Mauritian Rupee', 'MUR', '₨', 'Mauritian Rupee', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(81, 'Seychellois Rupee', 'SCR', '₨', 'Seychellois Rupee', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(82, 'Maldivian Rufiyaa', 'MVR', '.ރ', 'Maldivian Rufiyaa', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(83, 'Fijian Dollar', 'FJD', 'FJ$', 'Fijian Dollar', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(84, 'Papua New Guinean Kina', 'PGK', 'K', 'Papua New Guinean Kina', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(85, 'Tongan Paʻanga', 'TOP', 'T$', 'Tongan Paʻanga', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(86, 'Samoan Tala', 'WST', 'T', 'Samoan Tala', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(87, 'Vanuatu Vatu', 'VUV', 'VT', 'Vanuatu Vatu', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(88, 'Solomon Islands Dollar', 'SBD', 'SI$', 'Solomon Islands Dollar', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(89, 'Brunei Dollar', 'BND', 'B$', 'Brunei Dollar', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(90, 'East Caribbean Dollar', 'XCD', 'EC$', 'East Caribbean Dollar', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(91, 'Barbadian Dollar', 'BBD', 'Bds$', 'Barbadian Dollar', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(92, 'Jamaican Dollar', 'JMD', 'J$', 'Jamaican Dollar', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(93, 'Trinidad and Tobago Dollar', 'TTD', 'TT$', 'Trinidad and Tobago Dollar', 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(94, 'Bahamian Dollar', 'BSD', 'B$', 'Bahamian Dollar', 0, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(95, 'Belize Dollar', 'BZD', 'BZ$', 'Belize Dollar', 0, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(96, 'Costa Rican Colon', 'CRC', '₡', 'Costa Rican Colon', 0, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(97, 'Guatemalan Quetzal', 'GTQ', 'Q', 'Guatemalan Quetzal', 0, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(98, 'Honduran Lempira', 'HNL', 'L', 'Honduran Lempira', 0, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(99, 'Nicaraguan Cordoba', 'NIO', 'C$', 'Nicaraguan Cordoba', 0, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(100, 'Panamanian Balboa', 'PAB', 'B/.', 'Panamanian Balboa', 0, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(101, 'Dominican Peso', 'DOP', 'RD$', 'Dominican Peso', 0, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(102, 'Haitian Gourde', 'HTG', 'G', 'Haitian Gourde', 0, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(103, 'Cuban Peso', 'CUP', '₱', 'Cuban Peso', 0, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(104, 'Bolivian Boliviano', 'BOB', '$b', 'Bolivian Boliviano', 0, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(105, 'Paraguayan Guarani', 'PYG', 'Gs', 'Paraguayan Guarani', 0, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(106, 'Guyanese Dollar', 'GYD', 'G$', 'Guyanese Dollar', 0, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(107, 'Surinamese Dollar', 'SRD', 'Sr$', 'Surinamese Dollar', 0, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(108, 'Venezuelan Bolivar', 'VES', 'Bs.S', 'Venezuelan Bolivar', 0, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(109, 'Ecuadorian Sucre', 'ECS', 'S/.', 'Ecuadorian Sucre', 0, '2026-03-13 01:40:41', '2026-03-13 01:40:41');

-- --------------------------------------------------------

--
-- Table structure for table `dashboards`
--

CREATE TABLE `dashboards` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `dashboard_id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `layout_config` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`layout_config`)),
  `dashboard_type` enum('executive','financial','operational','custom') NOT NULL DEFAULT 'custom',
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `is_public` tinyint(1) NOT NULL DEFAULT 0,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `documents`
--

CREATE TABLE `documents` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `status` enum('draft','review','final','archived') NOT NULL DEFAULT 'draft',
  `confidentiality` enum('public','internal','confidential','restricted') NOT NULL DEFAULT 'internal',
  `tags` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`tags`)),
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `document_categories`
--

CREATE TABLE `document_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `color` varchar(7) NOT NULL DEFAULT '#3b82f6',
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `document_comments`
--

CREATE TABLE `document_comments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `document_id` bigint(20) UNSIGNED NOT NULL,
  `comment_text` text NOT NULL,
  `is_resolved` tinyint(1) NOT NULL DEFAULT 0,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `document_permissions`
--

CREATE TABLE `document_permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `document_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `permission_type` enum('view','edit','download','comment') NOT NULL DEFAULT 'view',
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `document_types`
--

CREATE TABLE `document_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `color` varchar(7) NOT NULL DEFAULT '#3B82F6',
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `document_versions`
--

CREATE TABLE `document_versions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `document_id` bigint(20) UNSIGNED NOT NULL,
  `version_number` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `changes_description` text DEFAULT NULL,
  `is_current` tinyint(1) NOT NULL DEFAULT 0,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `email_templates`
--

CREATE TABLE `email_templates` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `from` varchar(255) DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `email_templates`
--

INSERT INTO `email_templates` (`id`, `name`, `from`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 'New Invoice', 'Advocate SaaS', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(2, 'Invoice Sent', 'Advocate SaaS', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(3, 'New Team Member', 'Advocate SaaS', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(4, 'New Client', 'Advocate SaaS', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(5, 'New Case', 'Advocate SaaS', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(6, 'New Hearing', 'Advocate SaaS', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(7, 'New Judge', 'Advocate SaaS', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(8, 'New Court', 'Advocate SaaS', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(9, 'New Task', 'Advocate SaaS', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(10, 'New License', 'Advocate SaaS', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(11, 'New CLE Record', 'Advocate SaaS', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(12, 'New Regulatory Body', 'Advocate SaaS', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41');

-- --------------------------------------------------------

--
-- Table structure for table `email_template_langs`
--

CREATE TABLE `email_template_langs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `parent_id` bigint(20) UNSIGNED NOT NULL,
  `lang` varchar(255) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `content` longtext NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `email_template_langs`
--

INSERT INTO `email_template_langs` (`id`, `parent_id`, `lang`, `subject`, `content`, `created_at`, `updated_at`) VALUES
(1, 1, 'en', 'Your Invoice Created: {client}', '<p>Hello {client},</p>\n            <p>Your invoice has been created in the system.</p>\n            <h3>Details</h3>\n            <p><strong>Client:</strong> {client}</p>\n            <p><strong>Case:</strong> {case}</p>\n            <p><strong>Invoice Date:</strong> {invoice_date}</p>\n            <p><strong>Due Date:</strong> {due_date}</p>\n            <p><strong>Total Amount:</strong> {total_amount}</p>\n            <p>Please review and confirm your invoice in the system.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Best regards,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(2, 1, 'es', 'Tu factura creada: {client}', '<p>Hola {client},</p>\n            <p>Tu factura ha sido creada en el sistema.</p>\n            <h3>Detalles</h3>\n            <p><strong>Cliente:</strong> {client}</p>\n            <p><strong>Caso:</strong> {case}</p>\n            <p><strong>Fecha de factura:</strong> {invoice_date}</p>\n            <p><strong>Fecha de vencimiento:</strong> {due_date}</p>\n            <p><strong>Monto total:</strong> {total_amount}</p>\n            <p>Por favor, revisa y confirma tu factura en el sistema.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atentamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(3, 1, 'ar', 'تم إنشاء فاتورتك: {client}', '<p style=\"direction: rtl; text-align: right;\">مرحبًا {client}،</p>\n            <p style=\"direction: rtl; text-align: right;\">تم إنشاء فاتورتك في النظام.</p>\n            <h3 style=\"direction: rtl; text-align: right;\">التفاصيل</h3>\n            <p style=\"direction: rtl; text-align: right;\"><strong>العميل:</strong> {client}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>القضية:</strong> {case}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>تاريخ الفاتورة:</strong> {invoice_date}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>تاريخ الاستحقاق:</strong> {due_date}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>المبلغ الإجمالي:</strong> {total_amount}</p>\n            <p style=\"direction: rtl; text-align: right;\">يرجى مراجعة وتأكيد فاتورتك في النظام.</p>\n            <div style=\"text-align: left; margin-top: 30px;\">\n                مع أطيب التحيات،<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(4, 1, 'da', 'Din faktura oprettet: {client}', '<p>Hej {client},</p>\n            <p>Din faktura er blevet oprettet i systemet.</p>\n            <h3>Detaljer</h3>\n            <p><strong>Klient:</strong> {client}</p>\n            <p><strong>Sag:</strong> {case}</p>\n            <p><strong>Fakturadato:</strong> {invoice_date}</p>\n            <p><strong>Forfaldsdato:</strong> {due_date}</p>\n            <p><strong>Samlede beløb:</strong> {total_amount}</p>\n            <p>Venligst gennemgå og bekræft din faktura i systemet.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Med venlig hilsen,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(5, 1, 'de', 'Deine Rechnung erstellt: {client}', '<p>Hallo {client},</p>\n            <p>Deine Rechnung wurde im System erstellt.</p>\n            <h3>Details</h3>\n            <p><strong>Kunde:</strong> {client}</p>\n            <p><strong>Fall:</strong> {case}</p>\n            <p><strong>Rechnungsdatum:</strong> {invoice_date}</p>\n            <p><strong>Fälligkeitsdatum:</strong> {due_date}</p>\n            <p><strong>Gesamtbetrag:</strong> {total_amount}</p>\n            <p>Bitte überprüfe und bestätige deine Rechnung im System.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Mit freundlichen Grüßen,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(6, 1, 'fr', 'Votre facture créée : {client}', '<p>Bonjour {client},</p>\n            <p>Votre facture a été créée dans le système.</p>\n            <h3>Détails</h3>\n            <p><strong>Client :</strong> {client}</p>\n            <p><strong>Cas :</strong> {case}</p>\n            <p><strong>Date de facture :</strong> {invoice_date}</p>\n            <p><strong>Date d’échéance :</strong> {due_date}</p>\n            <p><strong>Montant total :</strong> {total_amount}</p>\n            <p>Veuillez vérifier et confirmer votre facture dans le système.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Cordialement,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(7, 1, 'he', 'חשבונית שלך נוצרה: {client}', '<p style=\"direction: rtl; text-align: right;\">שלום {client},</p>\n            <p style=\"direction: rtl; text-align: right;\">חשבונית שלך נוצרה במערכת.</p>\n            <h3 style=\"direction: rtl; text-align: right;\">פרטים</h3>\n            <p style=\"direction: rtl; text-align: right;\"><strong>לקוח:</strong> {client}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>תיק:</strong> {case}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>תאריך חשבונית:</strong> {invoice_date}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>תאריך תשלום:</strong> {due_date}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>סכום כולל:</strong> {total_amount}</p>\n            <p style=\"direction: rtl; text-align: right;\">אנא בדוק ואשר את חשבוניתך במערכת.</p>\n            <div style=\"text-align: left; margin-top: 30px;\">\n                בברכה,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(8, 1, 'it', 'La tua fattura creata: {client}', '<p>Ciao {client},</p>\n            <p>La tua fattura è stata creata nel sistema.</p>\n            <h3>Dettagli</h3>\n            <p><strong>Cliente:</strong> {client}</p>\n            <p><strong>Caso:</strong> {case}</p>\n            <p><strong>Data fattura:</strong> {invoice_date}</p>\n            <p><strong>Scadenza:</strong> {due_date}</p>\n            <p><strong>Importo totale:</strong> {total_amount}</p>\n            <p>Si prega di rivedere e confermare la tua fattura nel sistema.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Cordiali saluti,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(9, 1, 'ja', 'あなたの請求書が作成されました: {client}', '<p>こんにちは {client} 様、</p>\n            <p>あなたの請求書がシステムに作成されました。</p>\n            <h3>詳細</h3>\n            <p><strong>クライアント:</strong> {client}</p>\n            <p><strong>案件:</strong> {case}</p>\n            <p><strong>請求日:</strong> {invoice_date}</p>\n            <p><strong>期日:</strong> {due_date}</p>\n            <p><strong>合計金額:</strong> {total_amount}</p>\n            <p>システムであなたの請求書を確認してください。</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                よろしくお願いいたします、<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(10, 1, 'nl', 'Jouw factuur aangemaakt: {client}', '<p>Hallo {client},</p>\n            <p>Jouw factuur is aangemaakt in het systeem.</p>\n            <h3>Details</h3>\n            <p><strong>Klant:</strong> {client}</p>\n            <p><strong>Zaak:</strong> {case}</p>\n            <p><strong>Factuurdatum:</strong> {invoice_date}</p>\n            <p><strong>Vervaldatum:</strong> {due_date}</p>\n            <p><strong>Totaalbedrag:</strong> {total_amount}</p>\n            <p>Controleer en bevestig je factuur in het systeem.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Met vriendelijke groet,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(11, 1, 'pl', 'Twoja faktura utworzona: {client}', '<p>Witaj {client},</p>\n            <p>Twoja faktura została utworzona w systemie.</p>\n            <h3>Szczegóły</h3>\n            <p><strong>Klient:</strong> {client}</p>\n            <p><strong>Sprawa:</strong> {case}</p>\n            <p><strong>Data faktury:</strong> {invoice_date}</p>\n            <p><strong>Termin płatności:</strong> {due_date}</p>\n            <p><strong>Kwota całkowita:</strong> {total_amount}</p>\n            <p>Proszę przejrzyj i potwierdź swoją fakturę w systemie.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Z poważaniem,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(12, 1, 'pt', 'Sua fatura criada: {client}', '<p>Olá {client},</p>\n            <p>Sua fatura foi criada no sistema.</p>\n            <h3>Detalhes</h3>\n            <p><strong>Cliente:</strong> {client}</p>\n            <p><strong>Caso:</strong> {case}</p>\n            <p><strong>Data da fatura:</strong> {invoice_date}</p>\n            <p><strong>Data de vencimento:</strong> {due_date}</p>\n            <p><strong>Valor total:</strong> {total_amount}</p>\n            <p>Por favor, revise e confirme sua fatura no sistema.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atenciosamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(13, 1, 'pt-BR', 'Sua fatura criada: {client}', '<p>Olá {client},</p>\n            <p>Sua fatura foi criada no sistema.</p>\n            <h3>Detalhes</h3>\n            <p><strong>Cliente:</strong> {client}</p>\n            <p><strong>Caso:</strong> {case}</p>\n            <p><strong>Data da fatura:</strong> {invoice_date}</p>\n            <p><strong>Data de vencimento:</strong> {due_date}</p>\n            <p><strong>Valor total:</strong> {total_amount}</p>\n            <p>Por favor, revise e confirme sua fatura no sistema.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atenciosamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(14, 1, 'ru', 'Ваш счет создан: {client}', '<p>Здравствуйте, {client},</p>\n            <p>Ваш счет создан в системе.</p>\n            <h3>Детали</h3>\n            <p><strong>Клиент:</strong> {client}</p>\n            <p><strong>Дело:</strong> {case}</p>\n            <p><strong>Дата счета:</strong> {invoice_date}</p>\n            <p><strong>Дата платежа:</strong> {due_date}</p>\n            <p><strong>Общая сумма:</strong> {total_amount}</p>\n            <p>Пожалуйста, проверьте и подтвердите ваш счет в системе.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                С наилучшими пожеланиями,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(15, 1, 'tr', 'Faturanız oluşturuldu: {client}', '<p>Merhaba {client},</p>\n            <p>Faturanız sistemde oluşturuldu.</p>\n            <h3>Ayrıntılar</h3>\n            <p><strong>Müşteri:</strong> {client}</p>\n            <p><strong>Dava:</strong> {case}</p>\n            <p><strong>Fatura tarihi:</strong> {invoice_date}</p>\n            <p><strong>Vade tarihi:</strong> {due_date}</p>\n            <p><strong>Toplam tutar:</strong> {total_amount}</p>\n            <p>Lütfen faturanızı sistemde gözden geçirip onaylayın.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Saygılarımla,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(16, 1, 'zh', '您的发票已创建：{client}', '<p>您好 {client}，</p>\n            <p>您的发票已在系统中创建。</p>\n            <h3>详情</h3>\n            <p><strong>客户：</strong> {client}</p>\n            <p><strong>案件：</strong> {case}</p>\n            <p><strong>发票日期：</strong> {invoice_date}</p>\n            <p><strong>到期日期：</strong> {due_date}</p>\n            <p><strong>总金额：</strong> {total_amount}</p>\n            <p>请审查并确认您的发票于系统中。</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                此致敬礼，<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(17, 2, 'en', 'Your Invoice Sent: {client}', '<p>Hello {client},</p>\n            <p>Your invoice has been sent to you.</p>\n            <h3>Details</h3>\n            <p><strong>Client:</strong> {client}</p>\n            <p><strong>Case:</strong> {case}</p>\n            <p><strong>Invoice Date:</strong> {invoice_date}</p>\n            <p><strong>Due Date:</strong> {due_date}</p>\n            <p><strong>Total Amount:</strong> {total_amount}</p>\n            <p>Please review and process the payment by the due date.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Best regards,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(18, 2, 'es', 'Tu factura enviada: {client}', '<p>Hola {client},</p>\n            <p>Tu factura ha sido enviada a ti.</p>\n            <h3>Detalles</h3>\n            <p><strong>Cliente:</strong> {client}</p>\n            <p><strong>Caso:</strong> {case}</p>\n            <p><strong>Fecha de factura:</strong> {invoice_date}</p>\n            <p><strong>Fecha de vencimiento:</strong> {due_date}</p>\n            <p><strong>Monto total:</strong> {total_amount}</p>\n            <p>Por favor, revisa y procesa el pago antes de la fecha de vencimiento.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atentamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(19, 2, 'ar', 'تم إرسال فاتورتك: {client}', '<p style=\"direction: rtl; text-align: right;\">مرحبًا {client}،</p>\n            <p style=\"direction: rtl; text-align: right;\">تم إرسال فاتورتك إليك.</p>\n            <h3 style=\"direction: rtl; text-align: right;\">التفاصيل</h3>\n            <p style=\"direction: rtl; text-align: right;\"><strong>العميل:</strong> {client}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>القضية:</strong> {case}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>تاريخ الفاتورة:</strong> {invoice_date}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>تاريخ الاستحقاق:</strong> {due_date}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>المبلغ الإجمالي:</strong> {total_amount}</p>\n            <p style=\"direction: rtl; text-align: right;\">يرجى المراجعة ومعالجة الدفع قبل تاريخ الاستحقاق.</p>\n            <div style=\"text-align: left; margin-top: 30px;\">\n                مع أطيب التحيات،<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(20, 2, 'da', 'Din faktura sendt: {client}', '<p>Hej {client},</p>\n            <p>Din faktura er blevet sendt til dig.</p>\n            <h3>Detaljer</h3>\n            <p><strong>Klient:</strong> {client}</p>\n            <p><strong>Sag:</strong> {case}</p>\n            <p><strong>Fakturadato:</strong> {invoice_date}</p>\n            <p><strong>Forfaldsdato:</strong> {due_date}</p>\n            <p><strong>Samlede beløb:</strong> {total_amount}</p>\n            <p>Venligst gennemgå og udfør betalingen før forfaldsdatoen.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Med venlig hilsen,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(21, 2, 'de', 'Deine Rechnung gesendet: {client}', '<p>Hallo {client},</p>\n            <p>Deine Rechnung wurde an dich gesendet.</p>\n            <h3>Details</h3>\n            <p><strong>Kunde:</strong> {client}</p>\n            <p><strong>Fall:</strong> {case}</p>\n            <p><strong>Rechnungsdatum:</strong> {invoice_date}</p>\n            <p><strong>Fälligkeitsdatum:</strong> {due_date}</p>\n            <p><strong>Gesamtbetrag:</strong> {total_amount}</p>\n            <p>Bitte überprüfe und bearbeite die Zahlung bis zum Fälligkeitsdatum.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Mit freundlichen Grüßen,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(22, 2, 'fr', 'Votre facture envoyée : {client}', '<p>Bonjour {client},</p>\n            <p>Votre facture a été envoyée à vous.</p>\n            <h3>Détails</h3>\n            <p><strong>Client :</strong> {client}</p>\n            <p><strong>Cas :</strong> {case}</p>\n            <p><strong>Date de facture :</strong> {invoice_date}</p>\n            <p><strong>Date d’échéance :</strong> {due_date}</p>\n            <p><strong>Montant total :</strong> {total_amount}</p>\n            <p>Veuillez vérifier et traiter le paiement avant la date d’échéance.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Cordialement,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(23, 2, 'he', 'חשבונית שלך נשלחה: {client}', '<p style=\"direction: rtl; text-align: right;\">שלום {client},</p>\n            <p style=\"direction: rtl; text-align: right;\">חשבונית שלך נשלחה אליך.</p>\n            <h3 style=\"direction: rtl; text-align: right;\">פרטים</h3>\n            <p style=\"direction: rtl; text-align: right;\"><strong>לקוח:</strong> {client}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>תיק:</strong> {case}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>תאריך חשבונית:</strong> {invoice_date}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>תאריך תשלום:</strong> {due_date}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>סכום כולל:</strong> {total_amount}</p>\n            <p style=\"direction: rtl; text-align: right;\">אנא בדוק וטפל בתשלום עד לתאריך התשלום.</p>\n            <div style=\"text-align: left; margin-top: 30px;\">\n                בברכה,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(24, 2, 'it', 'La tua fattura inviata: {client}', '<p>Ciao {client},</p>\n            <p>La tua fattura è stata inviata a te.</p>\n            <h3>Dettagli</h3>\n            <p><strong>Cliente:</strong> {client}</p>\n            <p><strong>Caso:</strong> {case}</p>\n            <p><strong>Data fattura:</strong> {invoice_date}</p>\n            <p><strong>Scadenza:</strong> {due_date}</p>\n            <p><strong>Importo totale:</strong> {total_amount}</p>\n            <p>Si prega di rivedere e processare il pagamento entro la data di scadenza.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Cordiali saluti,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(25, 2, 'ja', 'あなたの請求書が送信されました: {client}', '<p>こんにちは {client} 様、</p>\n            <p>あなたの請求書があなたに送信されました。</p>\n            <h3>詳細</h3>\n            <p><strong>クライアント:</strong> {client}</p>\n            <p><strong>案件:</strong> {case}</p>\n            <p><strong>請求日:</strong> {invoice_date}</p>\n            <p><strong>期日:</strong> {due_date}</p>\n            <p><strong>合計金額:</strong> {total_amount}</p>\n            <p>期日までにお支払いを確認してください。</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                よろしくお願いいたします、<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(26, 2, 'nl', 'Jouw factuur verzonden: {client}', '<p>Hallo {client},</p>\n            <p>Jouw factuur is naar je verzonden.</p>\n            <h3>Details</h3>\n            <p><strong>Klant:</strong> {client}</p>\n            <p><strong>Zaak:</strong> {case}</p>\n            <p><strong>Factuurdatum:</strong> {invoice_date}</p>\n            <p><strong>Vervaldatum:</strong> {due_date}</p>\n            <p><strong>Totaalbedrag:</strong> {total_amount}</p>\n            <p>Controleer en verwerk de betaling vóór de vervaldatum.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Met vriendelijke groet,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(27, 2, 'pl', 'Twoja faktura wysłana: {client}', '<p>Witaj {client},</p>\n            <p>Twoja faktura została wysłana do Ciebie.</p>\n            <h3>Szczegóły</h3>\n            <p><strong>Klient:</strong> {client}</p>\n            <p><strong>Sprawa:</strong> {case}</p>\n            <p><strong>Data faktury:</strong> {invoice_date}</p>\n            <p><strong>Termin płatności:</strong> {due_date}</p>\n            <p><strong>Kwota całkowita:</strong> {total_amount}</p>\n            <p>Proszę przejrzyj i dokonaj płatności przed terminem.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Z poważaniem,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(28, 2, 'pt', 'Sua fatura enviada: {client}', '<p>Olá {client},</p>\n            <p>Sua fatura foi enviada para você.</p>\n            <h3>Detalhes</h3>\n            <p><strong>Cliente:</strong> {client}</p>\n            <p><strong>Caso:</strong> {case}</p>\n            <p><strong>Data da fatura:</strong> {invoice_date}</p>\n            <p><strong>Data de vencimento:</strong> {due_date}</p>\n            <p><strong>Valor total:</strong> {total_amount}</p>\n            <p>Por favor, revise e processe o pagamento até a data de vencimento.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atenciosamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(29, 2, 'pt-BR', 'Sua fatura enviada: {client}', '<p>Olá {client},</p>\n            <p>Sua fatura foi enviada para você.</p>\n            <h3>Detalhes</h3>\n            <p><strong>Cliente:</strong> {client}</p>\n            <p><strong>Caso:</strong> {case}</p>\n            <p><strong>Data da fatura:</strong> {invoice_date}</p>\n            <p><strong>Data de vencimento:</strong> {due_date}</p>\n            <p><strong>Valor total:</strong> {total_amount}</p>\n            <p>Por favor, revise e processe o pagamento até a data de vencimento.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atenciosamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(30, 2, 'ru', 'Ваш счет отправлен: {client}', '<p>Здравствуйте, {client},</p>\n            <p>Ваш счет был отправлен вам.</p>\n            <h3>Детали</h3>\n            <p><strong>Клиент:</strong> {client}</p>\n            <p><strong>Дело:</strong> {case}</p>\n            <p><strong>Дата счета:</strong> {invoice_date}</p>\n            <p><strong>Дата платежа:</strong> {due_date}</p>\n            <p><strong>Общая сумма:</strong> {total_amount}</p>\n            <p>Пожалуйста, проверьте и оплатите счет до указанной даты.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                С наилучшими пожеланиями,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(31, 2, 'tr', 'Faturanız gönderildi: {client}', '<p>Merhaba {client},</p>\n            <p>Faturanız size gönderildi.</p>\n            <h3>Ayrıntılar</h3>\n            <p><strong>Müşteri:</strong> {client}</p>\n            <p><strong>Dava:</strong> {case}</p>\n            <p><strong>Fatura tarihi:</strong> {invoice_date}</p>\n            <p><strong>Vade tarihi:</strong> {due_date}</p>\n            <p><strong>Toplam tutar:</strong> {total_amount}</p>\n            <p>Lütfen faturanızı gözden geçirip vade tarihine kadar ödeme yapın.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Saygılarımla,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(32, 2, 'zh', '您的发票已发送：{client}', '<p>您好 {client}，</p>\n            <p>您的发票已发送给您。</p>\n            <h3>详情</h3>\n            <p><strong>客户：</strong> {client}</p>\n            <p><strong>案件：</strong> {case}</p>\n            <p><strong>发票日期：</strong> {invoice_date}</p>\n            <p><strong>到期日期：</strong> {due_date}</p>\n            <p><strong>总金额：</strong> {total_amount}</p>\n            <p>请审查并在到期日期前处理付款。</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                此致敬礼，<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(33, 3, 'en', 'New Team Member Profile Created: {name}', '<p>Hello {name},</p>\n            <p>Your new team member profile has been created in the system.</p>\n            <h3>Details</h3>\n            <p><strong>Name:</strong> {name}</p>\n            <p><strong>Email:</strong> {email}</p>\n            <p><strong>Password:</strong> {password}</p>\n            <p><strong>Role:</strong> {role}</p>\n            <p>Please review and confirm your team member profile in the system.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Best regards,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(34, 3, 'es', 'Nuevo Perfil de Miembro del Equipo Creado: {name}', '<p>Hola {name},</p>\n            <p>Tu nuevo perfil de miembro del equipo ha sido creado en el sistema.</p>\n            <h3>Detalles</h3>\n            <p><strong>Nombre:</strong> {name}</p>\n            <p><strong>Correo electrónico:</strong> {email}</p>\n            <p><strong>Contraseña:</strong> {password}</p>\n            <p><strong>Rol:</strong> {role}</p>\n            <p>Por favor, revisa y confirma tu perfil de miembro del equipo en el sistema.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atentamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(35, 3, 'ar', 'تم إنشاء ملف تعريف عضو فريق جديد: {name}', '<p style=\"direction: rtl; text-align: right;\">مرحبًا {name}،</p>\n            <p style=\"direction: rtl; text-align: right;\">تم إنشاء ملف تعريف عضو فريق جديد لك في النظام.</p>\n            <h3 style=\"direction: rtl; text-align: right;\">التفاصيل</h3>\n            <p style=\"direction: rtl; text-align: right;\"><strong>الاسم:</strong> {name}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>البريد الإلكتروني:</strong> {email}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>كلمة المرور:</strong> {password}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>الدور:</strong> {role}</p>\n            <p style=\"direction: rtl; text-align: right;\">يرجى مراجعة وتأكيد ملف تعريف عضو الفريق الخاص بك في النظام.</p>\n            <div style=\"text-align: left; margin-top: 30px;\">\n                مع أطيب التحيات،<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(36, 3, 'da', 'Ny Teammedlemsprofil Oprettet: {name}', '<p>Hej {name},</p>\n            <p>Din nye teammedlemsprofil er blevet oprettet i systemet.</p>\n            <h3>Detaljer</h3>\n            <p><strong>Navn:</strong> {name}</p>\n            <p><strong>E-mail:</strong> {email}</p>\n            <p><strong>Adgangskode:</strong> {password}</p>\n            <p><strong> Rolle:</strong> {role}</p>\n            <p>Venligst gennemgå og bekræft din teammedlemsprofil i systemet.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Med venlig hilsen,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(37, 3, 'de', 'Neues Teammitgliedsprofil Erstellt: {name}', '<p>Hallo {name},</p>\n            <p>Dein neues Teammitgliedsprofil wurde im System erstellt.</p>\n            <h3>Details</h3>\n            <p><strong>Name:</strong> {name}</p>\n            <p><strong>E-Mail:</strong> {email}</p>\n            <p><strong>Passwort:</strong> {password}</p>\n            <p><strong>Rolle:</strong> {role}</p>\n            <p>Bitte überprüfe und bestätige dein Teammitgliedsprofil im System.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Mit freundlichen Grüßen,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(38, 3, 'fr', 'Nouveau Profil de Membre d\'Équipe Créé: {name}', '<p>Bonjour {name},</p>\n            <p>Votre nouveau profil de membre d\'équipe a été créé dans le système.</p>\n            <h3>Détails</h3>\n            <p><strong>Nom:</strong> {name}</p>\n            <p><strong>E-mail:</strong> {email}</p>\n            <p><strong>Mot de passe:</strong> {password}</p>\n            <p><strong>Rôle:</strong> {role}</p>\n            <p>Veuillez vérifier et confirmer votre profil de membre d\'équipe dans le système.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Cordialement,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(39, 3, 'he', 'פרופיל חבר צוות חדש נוצר: {name}', '<p style=\"direction: rtl; text-align: right;\">שלום {name},</p>\n            <p style=\"direction: rtl; text-align: right;\">פרופיל חבר צוות חדש נוצר עבורך במערכת.</p>\n            <h3 style=\"direction: rtl; text-align: right;\">פרטים</h3>\n            <p style=\"direction: rtl; text-align: right;\"><strong>שם:</strong> {name}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>דוא\"ל:</strong> {email}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>סיסמה:</strong> {password}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>תפקיד:</strong> {role}</p>\n            <p style=\"direction: rtl; text-align: right;\">אנא בדוק ואשר את פרופיל חבר הצוות שלך במערכת.</p>\n            <div style=\"text-align: left; margin-top: 30px;\">\n                בברכה,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(40, 3, 'it', 'Nuovo Profilo Membro del Team Creato: {name}', '<p>Ciao {name},</p>\n            <p>Il tuo nuovo profilo membro del team è stato creato nel sistema.</p>\n            <h3>Dettagli</h3>\n            <p><strong>Nome:</strong> {name}</p>\n            <p><strong>Email:</strong> {email}</p>\n            <p><strong>Password:</strong> {password}</p>\n            <p><strong>Ruolo:</strong> {role}</p>\n            <p>Per favore, rivedi e conferma il tuo profilo membro del team nel sistema.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Cordiali saluti,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(41, 3, 'ja', '新しいチームメンバープロファイル作成: {name}', '<p>こんにちは {name} 様,</p>\n            <p>新しいチームメンバープロファイルがシステムに作成されました。</p>\n            <h3>詳細</h3>\n            <p><strong>名前:</strong> {name}</p>\n            <p><strong>メール:</strong> {email}</p>\n            <p><strong>パスワード:</strong> {password}</p>\n            <p><strong>役割:</strong> {role}</p>\n            <p>システムでチームメンバープロファイルを確認してください。</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                よろしくお願いいたします,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(42, 3, 'nl', 'Nieuw Teamlid Profiel Aangemaakt: {name}', '<p>Hallo {name},</p>\n            <p>Je nieuwe teamlid profiel is aangemaakt in het systeem.</p>\n            <h3>Details</h3>\n            <p><strong>Naam:</strong> {name}</p>\n            <p><strong>E-mail:</strong> {email}</p>\n            <p><strong>Wachtwoord:</strong> {password}</p>\n            <p><strong>Rol:</strong> {role}</p>\n            <p>Controleer en bevestig je teamlid profiel in het systeem.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Met vriendelijke groet,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(43, 3, 'pl', 'Nowy Profil Członka Zespołu Utworzony: {name}', '<p>Witaj {name},</p>\n            <p>Twój nowy profil członka zespołu został utworzony w systemie.</p>\n            <h3>Szczegóły</h3>\n            <p><strong>Imię:</strong> {name}</p>\n            <p><strong>E-mail:</strong> {email}</p>\n            <p><strong>Hasło:</strong> {password}</p>\n            <p><strong>Rola:</strong> {role}</p>\n            <p>Proszę przejrzyj i potwierdź swój profil członka zespołu w systemie.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Z poważaniem,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(44, 3, 'pt', 'Novo Perfil de Membro da Equipe Criado: {name}', '<p>Olá {name},</p>\n            <p>Seu novo perfil de membro da equipe foi criado no sistema.</p>\n            <h3>Detalhes</h3>\n            <p><strong>Nome:</strong> {name}</p>\n            <p><strong>E-mail:</strong> {email}</p>\n            <p><strong>Senha:</strong> {password}</p>\n            <p><strong>Função:</strong> {role}</p>\n            <p>Por favor, revise e confirme seu perfil de membro da equipe no sistema.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atenciosamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(45, 3, 'pt-BR', 'Novo Perfil de Membro da Equipe Criado: {name}', '<p>Olá {name},</p>\n            <p>Seu novo perfil de membro da equipe foi criado no sistema.</p>\n            <h3>Detalhes</h3>\n            <p><strong>Nome:</strong> {name}</p>\n            <p><strong>E-mail:</strong> {email}</p>\n            <p><strong>Senha:</strong> {password}</p>\n            <p><strong>Função:</strong> {role}</p>\n            <p>Por favor, revise e confirme seu perfil de membro da equipe no sistema.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atenciosamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(46, 3, 'ru', 'Новый Профиль Члена Команды Создан: {name}', '<p>Здравствуйте {name},</p>\n            <p>Ваш новый профиль члена команды создан в системе.</p>\n            <h3>Детали</h3>\n            <p><strong>Имя:</strong> {name}</p>\n            <p><strong>Электронная почта:</strong> {email}</p>\n            <p><strong>Пароль:</strong> {password}</p>\n            <p><strong>Роль:</strong> {role}</p>\n            <p>Пожалуйста, проверьте и подтвердите свой профиль члена команды в системе.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                С наилучшими пожеланиями,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(47, 3, 'tr', 'Yeni Takım Üyesi Profili Oluşturuldu: {name}', '<p>Merhaba {name},</p>\n            <p>Yeni takım üyesi profiliniz sistemde oluşturuldu.</p>\n            <h3>Ayrıntılar</h3>\n            <p><strong>İsim:</strong> {name}</p>\n            <p><strong>E-posta:</strong> {email}</p>\n            <p><strong>Şifre:</strong> {password}</p>\n            <p><strong>Rol:</strong> {role}</p>\n            <p>Lütfen takım üyesi profilinizi sistemde gözden geçirip onaylayın.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Saygılarımla,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(48, 3, 'zh', '新团队成员配置文件创建: {name}', '<p>您好 {name}，</p>\n            <p>您的新的团队成员配置文件已在系统中创建。</p>\n            <h3>详情</h3>\n            <p><strong>名称:</strong> {name}</p>\n            <p><strong>电子邮件:</strong> {email}</p>\n            <p><strong>密码:</strong> {password}</p>\n            <p><strong>角色:</strong> {role}</p>\n            <p>请审查并确认您的团队成员配置文件于系统中。</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                此致敬礼,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(49, 4, 'en', 'Your Profile Created: {name}', '<p>Hello {name},</p>\n            <p>Your profile has been created in the system.</p>\n            <h3>Details</h3>\n            <p><strong>Name:</strong> {name}</p>\n            <p><strong>Email:</strong> {email}</p>\n            <p><strong>Password:</strong> {password}</p>\n            <p><strong>Phone Number:</strong> {phone_no}</p>\n            <p><strong>Date of Birth:</strong> {dob}</p>\n            <p><strong>Client Type:</strong> {client_type}</p>\n            <p><strong>Tax ID:</strong> {tax_id}</p>\n            <p><strong>Tax Rate:</strong> {tax_rate}</p>\n            <p>Please review and confirm your profile in the system.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Best regards,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(50, 4, 'es', 'Tu perfil creado: {name}', '<p>Hola {name},</p>\n            <p>Tu perfil ha sido creado en el sistema.</p>\n            <h3>Detalles</h3>\n            <p><strong>Nombre:</strong> {name}</p>\n            <p><strong>Correo electrónico:</strong> {email}</p>\n            <p><strong>Contraseña:</strong> {password}</p>\n            <p><strong>Número de teléfono:</strong> {phone_no}</p>\n            <p><strong>Fecha de nacimiento:</strong> {dob}</p>\n            <p><strong>Tipo de cliente:</strong> {client_type}</p>\n            <p><strong>ID fiscal:</strong> {tax_id}</p>\n            <p><strong>Tasa fiscal:</strong> {tax_rate}</p>\n            <p>Por favor, revisa y confirma tu perfil en el sistema.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atentamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(51, 4, 'ar', 'تم إنشاء ملفك الشخصي: {name}', '<p style=\"direction: rtl; text-align: right;\">مرحبًا {name}،</p>\n            <p style=\"direction: rtl; text-align: right;\">تم إنشاء ملفك الشخصي في النظام.</p>\n            <h3 style=\"direction: rtl; text-align: right;\">التفاصيل</h3>\n            <p style=\"direction: rtl; text-align: right;\"><strong>الاسم:</strong> {name}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>البريد الإلكتروني:</strong> {email}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>كلمة المرور:</strong> {password}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>رقم الهاتف:</strong> {phone_no}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>تاريخ الميلاد:</strong> {dob}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>نوع العميل:</strong> {client_type}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>المعرف الضريبي:</strong> {tax_id}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>معدل الضريبة:</strong> {tax_rate}</p>\n            <p style=\"direction: rtl; text-align: right;\">يرجى مراجعة وتأكيد ملفك الشخصي في النظام.</p>\n            <div style=\"text-align: left; margin-top: 30px;\">\n                مع أطيب التحيات،<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(52, 4, 'da', 'Din profil oprettet: {name}', '<p>Hej {name},</p>\n            <p>Din profil er blevet oprettet i systemet.</p>\n            <h3>Detaljer</h3>\n            <p><strong>Navn:</strong> {name}</p>\n            <p><strong>E-mail:</strong> {email}</p>\n            <p><strong>Adgangskode:</strong> {password}</p>\n            <p><strong>Telefonnummer:</strong> {phone_no}</p>\n            <p><strong>Fødselsdato:</strong> {dob}</p>\n            <p><strong>Klienttype:</strong> {client_type}</p>\n            <p><strong>Skatte-ID:</strong> {tax_id}</p>\n            <p><strong>Skatteprocent:</strong> {tax_rate}</p>\n            <p>Venligst gennemgå og bekræft din profil i systemet.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Med venlig hilsen,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(53, 4, 'de', 'Dein Profil erstellt: {name}', '<p>Hallo {name},</p>\n            <p>Dein Profil wurde im System erstellt.</p>\n            <h3>Details</h3>\n            <p><strong>Name:</strong> {name}</p>\n            <p><strong>E-Mail:</strong> {email}</p>\n            <p><strong>Passwort:</strong> {password}</p>\n            <p><strong>Telefonnummer:</strong> {phone_no}</p>\n            <p><strong>Geburtsdatum:</strong> {dob}</p>\n            <p><strong>Kliententyp:</strong> {client_type}</p>\n            <p><strong>Steuer-ID:</strong> {tax_id}</p>\n            <p><strong>Steuersatz:</strong> {tax_rate}</p>\n            <p>Bitte überprüfe und bestätige dein Profil im System.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Mit freundlichen Grüßen,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(54, 4, 'fr', 'Votre profil créé : {name}', '<p>Bonjour {name},</p>\n            <p>Votre profil a été créé dans le système.</p>\n            <h3>Détails</h3>\n            <p><strong>Nom :</strong> {name}</p>\n            <p><strong>Courriel :</strong> {email}</p>\n            <p><strong>Mot de passe :</strong> {password}</p>\n            <p><strong>Numéro de téléphone :</strong> {phone_no}</p>\n            <p><strong>Date de naissance :</strong> {dob}</p>\n            <p><strong>Type de client :</strong> {client_type}</p>\n            <p><strong>ID fiscal :</strong> {tax_id}</p>\n            <p><strong>Taux fiscal :</strong> {tax_rate}</p>\n            <p>Veuillez vérifier et confirmer votre profil dans le système.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Cordialement,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(55, 4, 'he', 'הפרופיל שלך נוצר: {name}', '<p style=\"direction: rtl; text-align: right;\">שלום {name},</p>\n            <p style=\"direction: rtl; text-align: right;\">הפרופיל שלך נוצר במערכת.</p>\n            <h3 style=\"direction: rtl; text-align: right;\">פרטים</h3>\n            <p style=\"direction: rtl; text-align: right;\"><strong>שם:</strong> {name}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>דוא\"ל:</strong> {email}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>סיסמה:</strong> {password}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>מספר טלפון:</strong> {phone_no}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>תאריך לידה:</strong> {dob}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>סוג לקוח:</strong> {client_type}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>מספר זהות מס:</strong> {tax_id}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>שיעור מס:</strong> {tax_rate}</p>\n            <p style=\"direction: rtl; text-align: right;\">אנא בדוק ואשר את הפרופיל שלך במערכת.</p>\n            <div style=\"text-align: left; margin-top: 30px;\">\n                בברכה,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(56, 4, 'it', 'Il tuo profilo creato: {name}', '<p>Ciao {name},</p>\n            <p>Il tuo profilo è stato creato nel sistema.</p>\n            <h3>Dettagli</h3>\n            <p><strong>Nome:</strong> {name}</p>\n            <p><strong>Email:</strong> {email}</p>\n            <p><strong>Password:</strong> {password}</p>\n            <p><strong>Numero di telefono:</strong> {phone_no}</p>\n            <p><strong>Data di nascita:</strong> {dob}</p>\n            <p><strong>Tipo di cliente:</strong> {client_type}</p>\n            <p><strong>Codice fiscale:</strong> {tax_id}</p>\n            <p><strong>Tasso fiscale:</strong> {tax_rate}</p>\n            <p>Si prega di rivedere e confermare il tuo profilo nel sistema.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Cordiali saluti,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(57, 4, 'ja', 'あなたのプロフィールが作成されました: {name}', '<p>こんにちは {name} 様、</p>\n            <p>あなたのプロフィールがシステムに作成されました。</p>\n            <h3>詳細</h3>\n            <p><strong>名前:</strong> {name}</p>\n            <p><strong>メール:</strong> {email}</p>\n            <p><strong>パスワード:</strong> {password}</p>\n            <p><strong>電話番号:</strong> {phone_no}</p>\n            <p><strong>生年月日:</strong> {dob}</p>\n            <p><strong>クライアントタイプ:</strong> {client_type}</p>\n            <p><strong>税務ID:</strong> {tax_id}</p>\n            <p><strong>税率:</strong> {tax_rate}</p>\n            <p>システムであなたのプロフィールを確認してください。</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                よろしくお願いいたします、<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(58, 4, 'nl', 'Je profiel aangemaakt: {name}', '<p>Hallo {name},</p>\n            <p>Je profiel is aangemaakt in het systeem.</p>\n            <h3>Details</h3>\n            <p><strong>Naam:</strong> {name}</p>\n            <p><strong>E-mail:</strong> {email}</p>\n            <p><strong>Wachtwoord:</strong> {password}</p>\n            <p><strong>Telefoonnummer:</strong> {phone_no}</p>\n            <p><strong>Geboortedatum:</strong> {dob}</p>\n            <p><strong>Clienttype:</strong> {client_type}</p>\n            <p><strong>Belasting-ID:</strong> {tax_id}</p>\n            <p><strong>Belastingtarief:</strong> {tax_rate}</p>\n            <p>Controleer en bevestig je profiel in het systeem.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Met vriendelijke groet,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(59, 4, 'pl', 'Twój profil utworzony: {name}', '<p>Witaj {name},</p>\n            <p>Twój profil został utworzony w systemie.</p>\n            <h3>Szczegóły</h3>\n            <p><strong>Imię:</strong> {name}</p>\n            <p><strong>E-mail:</strong> {email}</p>\n            <p><strong>Hasło:</strong> {password}</p>\n            <p><strong>Numer telefonu:</strong> {phone_no}</p>\n            <p><strong>Data urodzenia:</strong> {dob}</p>\n            <p><strong>Typ klienta:</strong> {client_type}</p>\n            <p><strong>ID podatkowe:</strong> {tax_id}</p>\n            <p><strong>Stawka podatkowa:</strong> {tax_rate}</p>\n            <p>Proszę przejrzyj i potwierdź swój profil w systemie.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Z poważaniem,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(60, 4, 'pt', 'Seu perfil criado: {name}', '<p>Olá {name},</p>\n            <p>Seu perfil foi criado no sistema.</p>\n            <h3>Detalhes</h3>\n            <p><strong>Nome:</strong> {name}</p>\n            <p><strong>E-mail:</strong> {email}</p>\n            <p><strong>Senha:</strong> {password}</p>\n            <p><strong>Número de telefone:</strong> {phone_no}</p>\n            <p><strong>Data de nascimento:</strong> {dob}</p>\n            <p><strong>Tipo de cliente:</strong> {client_type}</p>\n            <p><strong>ID fiscal:</strong> {tax_id}</p>\n            <p><strong>Taxa fiscal:</strong> {tax_rate}</p>\n            <p>Por favor, revise e confirme seu perfil no sistema.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atenciosamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(61, 4, 'pt-BR', 'Seu perfil criado: {name}', '<p>Olá {name},</p>\n            <p>Seu perfil foi criado no sistema.</p>\n            <h3>Detalhes</h3>\n            <p><strong>Nome:</strong> {name}</p>\n            <p><strong>E-mail:</strong> {email}</p>\n            <p><strong>Senha:</strong> {password}</p>\n            <p><strong>Número de telefone:</strong> {phone_no}</p>\n            <p><strong>Data de nascimento:</strong> {dob}</p>\n            <p><strong>Tipo de cliente:</strong> {client_type}</p>\n            <p><strong>ID fiscal:</strong> {tax_id}</p>\n            <p><strong>Taxa fiscal:</strong> {tax_rate}</p>\n            <p>Por favor, revise e confirme seu perfil no sistema.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atenciosamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(62, 4, 'ru', 'Ваш профиль создан: {name}', '<p>Здравствуйте, {name},</p>\n            <p>Ваш профиль создан в системе.</p>\n            <h3>Детали</h3>\n            <p><strong>Имя:</strong> {name}</p>\n            <p><strong>Электронная почта:</strong> {email}</p>\n            <p><strong>Пароль:</strong> {password}</p>\n            <p><strong>Номер телефона:</strong> {phone_no}</p>\n            <p><strong>Дата рождения:</strong> {dob}</p>\n            <p><strong>Тип клиента:</strong> {client_type}</p>\n            <p><strong>Налоговый ID:</strong> {tax_id}</p>\n            <p><strong>Налоговая ставка:</strong> {tax_rate}</p>\n            <p>Пожалуйста, проверьте и подтвердите ваш профиль в системе.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                С наилучшими пожеланиями,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41');
INSERT INTO `email_template_langs` (`id`, `parent_id`, `lang`, `subject`, `content`, `created_at`, `updated_at`) VALUES
(63, 4, 'tr', 'Profiliniz oluşturuldu: {name}', '<p>Merhaba {name},</p>\n            <p>Profiliniz sistemde oluşturuldu.</p>\n            <h3>Ayrıntılar</h3>\n            <p><strong>İsim:</strong> {name}</p>\n            <p><strong>E-posta:</strong> {email}</p>\n            <p><strong>Şifre:</strong> {password}</p>\n            <p><strong>Telefon Numarası:</strong> {phone_no}</p>\n            <p><strong>Doğum Tarihi:</strong> {dob}</p>\n            <p><strong>Müşteri Türü:</strong> {client_type}</p>\n            <p><strong>Vergi Kimlik Numarası:</strong> {tax_id}</p>\n            <p><strong>Vergi Oranı:</strong> {tax_rate}</p>\n            <p>Lütfen profilinizi sistemde gözden geçirip onaylayın.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Saygılarımla,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(64, 4, 'zh', '您的个人资料已创建：{name}', '<p>您好 {name}，</p>\n            <p>您的个人资料已在系统中创建。</p>\n            <h3>详情</h3>\n            <p><strong>名称：</strong> {name}</p>\n            <p><strong>电子邮件：</strong> {email}</p>\n            <p><strong>密码：</strong> {password}</p>\n            <p><strong>电话号码：</strong> {phone_no}</p>\n            <p><strong>出生日期：</strong> {dob}</p>\n            <p><strong>客户类型：</strong> {client_type}</p>\n            <p><strong>税务ID：</strong> {tax_id}</p>\n            <p><strong>税率：</strong> {tax_rate}</p>\n            <p>请审查并确认您的个人资料于系统中。</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                此致敬礼，<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(65, 5, 'en', 'New Case Created: {case_id}', '<p>Dear {client},</p>\n                        <p>We are pleased to inform you that a new case has been created in our system on your behalf.</p>\n                        <h3>Case Details</h3>\n                        <p><strong>Case ID:</strong> {case_id}</p>\n                        <p><strong>Title:</strong> {title}</p>\n                        <p><strong>Client:</strong> {client}</p>\n                        <p><strong>Type:</strong> {type}</p>\n                        <p><strong>Filing Date:</strong> {filling_date}</p>\n                        <p><strong>Expected Completion Date:</strong> {expected_complete_date}</p>\n                        <p>You can view the full details and upload any relevant documents by logging into your {app_name} account. Our team will contact you with updates as the case progresses.</p>\n                        <div style=\"text-align: right; margin-top: 30px;\">\n                            Best regards,<br>\n                            {user_name}\n                        </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(66, 5, 'es', 'Nuevo Caso Creado: {case_id}', '<p>Estimado/a {client},</p>\n                        <p>Nos complace informarle que se ha creado un nuevo caso en nuestro sistema en su nombre.</p>\n                        <h3>Detalles del Caso</h3>\n                        <p><strong>ID del Caso:</strong> {case_id}</p>\n                        <p><strong>Título:</strong> {title}</p>\n                        <p><strong>Cliente:</strong> {client}</p>\n                        <p><strong>Tipo:</strong> {type}</p>\n                        <p><strong>Fecha de Presentación:</strong> {filling_date}</p>\n                        <p><strong>Fecha de Completación Esperada:</strong> {expected_complete_date}</p>\n                        <p>Puede ver los detalles completos y cargar cualquier documento relevante iniciando sesión en su cuenta de {app_name}. Nuestro equipo se pondrá en contacto con usted con actualizaciones a medida que el caso avance.</p>\n                        <div style=\"text-align: right; margin-top: 30px;\">\n                            Saludos cordiales,<br>\n                            {user_name}\n                        </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(67, 5, 'ar', 'تم إنشاء قضية جديدة: {case_id}', '<p>عزيزي/عزيزتي {client}،</p>\n                        <p>يسعدنا إبلاغك بأنه تم إنشاء قضية جديدة في نظامنا نيابة عنك.</p>\n                        <h3>تفاصيل القضية</h3>\n                        <p><strong>رقم القضية:</strong> {case_id}</p>\n                        <p><strong>العنوان:</strong> {title}</p>\n                        <p><strong>العميل:</strong> {client}</p>\n                        <p><strong>النوع:</strong> {type}</p>\n                        <p><strong>تاريخ التقديم:</strong> {filling_date}</p>\n                        <p><strong>تاريخ الإكمال المتوقع:</strong> {expected_complete_date}</p>\n                        <p>يمكنك عرض التفاصيل الكاملة ورفع أي وثائق ذات صلة بالدخول إلى حسابك على {app_name}. سيتواصل فريقنا معك لتقديم التحديثات مع تقدم القضية.</p>\n                        <div style=\"text-align: left; margin-top: 30px;\">\n                            مع أطيب التحيات،<br>\n                            {user_name}\n                        </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(68, 5, 'da', 'Ny Sag Oprettet: {case_id}', '<p>Kære {client},</p>\n                        <p>Vi er glade for at informere dig om, at en ny sag er blevet oprettet i vores system på dine vegne.</p>\n                        <h3>Sagsdetaljer</h3>\n                        <p><strong>Sags-ID:</strong> {case_id}</p>\n                        <p><strong>Titel:</strong> {title}</p>\n                        <p><strong>Klient:</strong> {client}</p>\n                        <p><strong>Type:</strong> {type}</p>\n                        <p><strong>Indgivelsesdato:</strong> {filling_date}</p>\n                        <p><strong>Forventet Færdiggørelsesdato:</strong> {expected_complete_date}</p>\n                        <p>Du kan se de fulde detaljer og uploade relevante dokumenter ved at logge ind på din {app_name}-konto. Vores team vil kontakte dig med opdateringer, efterhånden som sagen skrider frem.</p>\n                        <div style=\"text-align: right; margin-top: 30px;\">\n                            Med venlig hilsen,<br>\n                            {user_name}\n                        </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(69, 5, 'de', 'Neuer Fall Erstellt: {case_id}', '<p>Liebe/r {client},</p>\n                        <p>Wir freuen uns, Ihnen mitzuteilen, dass ein neuer Fall in unserem System in Ihrem Namen erstellt wurde.</p>\n                        <h3>Falldetails</h3>\n                        <p><strong>Fall-ID:</strong> {case_id}</p>\n                        <p><strong>Titel:</strong> {title}</p>\n                        <p><strong>Kunde:</strong> {client}</p>\n                        <p><strong>Typ:</strong> {type}</p>\n                        <p><strong>Eingabedatum:</strong> {filling_date}</p>\n                        <p><strong>Erwartetes Abschlussdatum:</strong> {expected_complete_date}</p>\n                        <p>Sie können die vollständigen Details einsehen und relevante Dokumente hochladen, indem Sie sich in Ihr {app_name}-Konto einloggen. Unser Team wird Sie mit Updates kontaktieren, während der Fall voranschreitet.</p>\n                        <div style=\"text-align: right; margin-top: 30px;\">\n                            Mit freundlichen Grüßen,<br>\n                            {user_name}\n                        </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(70, 5, 'fr', 'Nouveau Dossier Créé : {case_id}', '<p>Cher(e) {client},</p>\n                        <p>Nous sommes ravis de vous informer qu’un nouveau dossier a été créé dans notre système en votre nom.</p>\n                        <h3>Détails du Dossier</h3>\n                        <p><strong>ID du Dossier :</strong> {case_id}</p>\n                        <p><strong>Titre :</strong> {title}</p>\n                        <p><strong>Client :</strong> {client}</p>\n                        <p><strong>Type :</strong> {type}</p>\n                        <p><strong>Date de Dépôt :</strong> {filling_date}</p>\n                        <p><strong>Date de Complétion Prévue :</strong> {expected_complete_date}</p>\n                        <p>Vous pouvez consulter les détails complets et télécharger des documents pertinents en vous connectant à votre compte {app_name}. Notre équipe vous contactera avec des mises à jour à mesure que le dossier progresse.</p>\n                        <div style=\"text-align: right; margin-top: 30px;\">\n                            Cordialement,<br>\n                            {user_name}\n                        </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(71, 5, 'he', 'תיק חדש נוצר: {case_id}', '<p>לקוח/ה יקר/ה {client},</p>\n                        <p>אנו שמחים לבשר לך כי תיק חדש נוצר במערכת שלנו בשמך.</p>\n                        <h3>פרטי התיק</h3>\n                        <p><strong>מספר התיק:</strong> {case_id}</p>\n                        <p><strong>כותרת:</strong> {title}</p>\n                        <p><strong>לקוח:</strong> {client}</p>\n                        <p><strong>סוג:</strong> {type}</p>\n                        <p><strong>תאריך הגשה:</strong> {filling_date}</p>\n                        <p><strong>תאריך השלמה משוער:</strong> {expected_complete_date}</p>\n                        <p>תוכל/י לצפות בפרטים המלאים ולהעלות מסמכים רלוונטיים על ידי התחברות לחשבונך ב-{app_name}. צוותנו יצור איתך קשר עם עדכונים ככל שהתיק מתקדם.</p>\n                        <div style=\"text-align: left; margin-top: 30px;\">\n                            בברכה,<br>\n                            {user_name}\n                        </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(72, 5, 'it', 'Nuovo Caso Creato: {case_id}', '<p>Gentile {client},</p>\n                        <p>Siamo lieti di informarti che un nuovo caso è stato creato nel nostro sistema per tuo conto.</p>\n                        <h3>Dettagli del Caso</h3>\n                        <p><strong>ID del Caso:</strong> {case_id}</p>\n                        <p><strong>Titolo:</strong> {title}</p>\n                        <p><strong>Cliente:</strong> {client}</p>\n                        <p><strong>Tipo:</strong> {type}</p>\n                        <p><strong>Data di Presentazione:</strong> {filling_date}</p>\n                        <p><strong>Data di Completamento Previsto:</strong> {expected_complete_date}</p>\n                        <p>Puoi visualizzare i dettagli completi e caricare documenti pertinenti accedendo al tuo account {app_name}. Il nostro team ti contatterà con aggiornamenti man mano che il caso procede.</p>\n                        <div style=\"text-align: right; margin-top: 30px;\">\n                            Cordiali saluti,<br>\n                            {user_name}\n                        </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(73, 5, 'ja', '新しいケースが作成されました: {case_id}', '<p>{client} 様、</p>\n                        <p>新しいケースがあなたの代わりに当社のシステムで作成されたことをお知らせいたします。</p>\n                        <h3>ケースの詳細</h3>\n                        <p><strong>ケースID:</strong> {case_id}</p>\n                        <p><strong>タイトル:</strong> {title}</p>\n                        <p><strong>クライアント:</strong> {client}</p>\n                        <p><strong>タイプ:</strong> {type}</p>\n                        <p><strong>提出日:</strong> {filling_date}</p>\n                        <p><strong>予想完了日:</strong> {expected_complete_date}</p>\n                        <p>{app_name}アカウントにログインして、詳細を確認し、関連するドキュメントをアップロードできます。ケースが進むにつれて当チームから更新のご連絡をいたします。</p>\n                        <div style=\"text-align: right; margin-top: 30px;\">\n                            敬具、<br>\n                            {user_name}\n                        </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(74, 5, 'nl', 'Nieuwe Zaak Aangemaakt: {case_id}', '<p>Geachte {client},</p>\n                        <p>Wij zijn verheugd u te informeren dat er een nieuwe zaak is aangemaakt in ons systeem namens u.</p>\n                        <h3>Zaakdetails</h3>\n                        <p><strong>Zaak-ID:</strong> {case_id}</p>\n                        <p><strong>Titel:</strong> {title}</p>\n                        <p><strong>Klant:</strong> {client}</p>\n                        <p><strong>Type:</strong> {type}</p>\n                        <p><strong>Indiendatum:</strong> {filling_date}</p>\n                        <p><strong>Verwachte Afrondingsdatum:</strong> {expected_complete_date}</p>\n                        <p>U kunt de volledige details bekijken en relevante documenten uploaden door in te loggen op uw {app_name}-account. Ons team zal u contacteren met updates naarmate de zaak vordert.</p>\n                        <div style=\"text-align: right; margin-top: 30px;\">\n                            Met vriendelijke groet,<br>\n                            {user_name}\n                        </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(75, 5, 'pl', 'Nowa Sprawa Została Utworzona: {case_id}', '<p>Szanowny/a {client},</p>\n                        <p>Miło nam poinformować, że nowa sprawa została utworzona w naszym systemie w Twoim imieniu.</p>\n                        <h3>Szczegóły Sprawy</h3>\n                        <p><strong>ID Sprawy:</strong> {case_id}</p>\n                        <p><strong>Tytuł:</strong> {title}</p>\n                        <p><strong>Klient:</strong> {client}</p>\n                        <p><strong>Typ:</strong> {type}</p>\n                        <p><strong>Data Złożenia:</strong> {filling_date}</p>\n                        <p><strong>Przewidywana Data Zakończenia:</strong> {expected_complete_date}</p>\n                        <p>Możesz zobaczyć pełne szczegóły i przesłać odpowiednie dokumenty, logując się na swoje konto {app_name}. Nasz zespół skontaktuje się z Tobą z aktualizacjami w miarę postępów sprawy.</p>\n                        <div style=\"text-align: right; margin-top: 30px;\">\n                            Z pozdrowieniami,<br>\n                            {user_name}\n                        </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(76, 5, 'pt', 'Novo Caso Criado: {case_id}', '<p>Prezado(a) {client},</p>\n                        <p>Temos o prazer de informá-lo(a) que um novo caso foi criado em nosso sistema em seu nome.</p>\n                        <h3>Detalhes do Caso</h3>\n                        <p><strong>ID do Caso:</strong> {case_id}</p>\n                        <p><strong>Título:</strong> {title}</p>\n                        <p><strong>Cliente:</strong> {client}</p>\n                        <p><strong>Tipo:</strong> {type}</p>\n                        <p><strong>Data de Apresentação:</strong> {filling_date}</p>\n                        <p><strong>Data Prevista de Conclusão:</strong> {expected_complete_date}</p>\n                        <p>Você pode visualizar os detalhes completos e carregar documentos relevantes ao fazer login na sua conta {app_name}. Nossa equipe entrará em contato com atualizações à medida que o caso progredir.</p>\n                        <div style=\"text-align: right; margin-top: 30px;\">\n                            Atenciosamente,<br>\n                            {user_name}\n                        </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(77, 5, 'pt-BR', 'Novo Caso Criado: {case_id}', '<p>Prezado(a) {client},</p>\n                        <p>Temos o prazer de informá-lo(a) que um novo caso foi criado em nosso sistema em seu nome.</p>\n                        <h3>Detalhes do Caso</h3>\n                        <p><strong>ID do Caso:</strong> {case_id}</p>\n                        <p><strong>Título:</strong> {title}</p>\n                        <p><strong>Cliente:</strong> {client}</p>\n                        <p><strong>Tipo:</strong> {type}</p>\n                        <p><strong>Data de Apresentação:</strong> {filling_date}</p>\n                        <p><strong>Data Prevista de Conclusão:</strong> {expected_complete_date}</p>\n                        <p>Você pode visualizar os detalhes completos e carregar documentos relevantes ao fazer login na sua conta {app_name}. Nossa equipe entrará em contato com atualizações à medida que o caso progredir.</p>\n                        <div style=\"text-align: right; margin-top: 30px;\">\n                            Atenciosamente,<br>\n                            {user_name}\n                        </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(78, 5, 'ru', 'Новое Дело Создано: {case_id}', '<p>Уважаемый/ая {client},</p>\n                        <p>Мы рады сообщить вам, что новое дело было создано в нашей системе от вашего имени.</p>\n                        <h3>Детали Дела</h3>\n                        <p><strong>ID Дела:</strong> {case_id}</p>\n                        <p><strong>Название:</strong> {title}</p>\n                        <p><strong>Клиент:</strong> {client}</p>\n                        <p><strong>Тип:</strong> {type}</p>\n                        <p><strong>Дата Подачи:</strong> {filling_date}</p>\n                        <p><strong>Ожидаемая Дата Завершения:</strong> {expected_complete_date}</p>\n                        <p>Вы можете просмотреть полные детали и загрузить соответствующие документы, войдя в свой аккаунт {app_name}. Наша команда свяжется с вами с обновлениями по мере продвижения дела.</p>\n                        <div style=\"text-align: right; margin-top: 30px;\">\n                            С наилучшими пожеланиями,<br>\n                            {user_name}\n                        </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(79, 5, 'tr', 'Yeni Dava Oluşturuldu: {case_id}', '<p>Sayın {client},</p>\n                        <p>Sizin adınıza sistemimizde yeni bir dava oluşturulduğunu bildirmekten mutluluk duyuyoruz.</p>\n                        <h3>Dava Detayları</h3>\n                        <p><strong>Dava ID:</strong> {case_id}</p>\n                        <p><strong>Başlık:</strong> {title}</p>\n                        <p><strong>Müşteri:</strong> {client}</p>\n                        <p><strong>Tür:</strong> {type}</p>\n                        <p><strong>Dosyalama Tarihi:</strong> {filling_date}</p>\n                        <p><strong>Tahmini Tamamlanma Tarihi:</strong> {expected_complete_date}</p>\n                        <p>Detayları görüntülemek ve ilgili belgeleri yüklemek için {app_name} hesabınıza giriş yapabilirsiniz. Takımımız dava ilerledikçe sizi güncellemelerle bilgilendirecektir.</p>\n                        <div style=\"text-align: right; margin-top: 30px;\">\n                            Saygılarımla,<br>\n                            {user_name}\n                        </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(80, 5, 'zh', '新案件已创建: {case_id}', '<p>{client} 您好，</p>\n                        <p>我们很高兴地通知您，代表您在我们的系统中创建了一个新案件。</p>\n                        <h3>案件详情</h3>\n                        <p><strong>案件ID:</strong> {case_id}</p>\n                        <p><strong>标题:</strong> {title}</p>\n                        <p><strong>客户:</strong> {client}</p>\n                        <p><strong>类型:</strong> {type}</p>\n                        <p><strong>提交日期:</strong> {filling_date}</p>\n                        <p><strong>预计完成日期:</strong> {expected_complete_date}</p>\n                        <p>您可以通过登录 {app_name} 账户查看完整详情并上传相关文件。我们的团队将随着案件进展与您联系。</p>\n                        <div style=\"text-align: right; margin-top: 30px;\">\n                            此致敬礼，<br>\n                            {user_name}\n                        </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(81, 6, 'en', 'New Hearing Scheduled for Case {case_number}', '<p>Hello {client_name},</p>\n            <p><strong>Opportunity Name:</strong> {hearing_number}</p>\n            <p><strong>Hearing Type:</strong> {type}</p>\n            <p><strong>Time:</strong> {hearing_time}</p>\n            <p><strong>Date:</strong> {hearing_date}</p>\n            <p><strong>Court Name:</strong> {court_name}</p>\n            <p><strong>Duration:</strong> {duration}</p>\n            <p>Please log into the system to view full {type} details and begin working on this {type}.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Best regards,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(82, 6, 'es', 'Nueva audiencia programada para el caso {case_number}', '<p>Hola {client_name},</p>\n            <p><strong>Nombre de la oportunidad:</strong> {hearing_number}</p>\n            <p><strong>Tipo de audiencia:</strong> {type}</p>\n            <p><strong>Hora:</strong> {hearing_time}</p>\n            <p><strong>Fecha:</strong> {hearing_date}</p>\n            <p><strong>Nombre del tribunal:</strong> {court_name}</p>\n            <p><strong>Duración:</strong> {duration}</p>\n            <p>Por favor, inicia sesión en el sistema para ver los detalles completos de {type} y comenzar a trabajar en este {type}.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atentamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(83, 6, 'ar', 'جلسة استماع جديدة مجدولة للقضية {case_number}', '<p style=\"direction: rtl; text-align: right;\">مرحبًا {client_name}،</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>اسم الفرصة:</strong> {hearing_number}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>نوع الجلسة:</strong> {type}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>الوقت:</strong> {hearing_time}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>التاريخ:</strong> {hearing_date}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>اسم المحكمة:</strong> {court_name}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>المدة:</strong> {duration}</p>\n            <p style=\"direction: rtl; text-align: right;\">يرجى تسجيل الدخول إلى النظام لعرض تفاصيل {type} الكاملة والبدء في العمل على هذا {type}.</p>\n            <div style=\"text-align: left; margin-top: 30px;\">\n                مع أطيب التحيات،<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(84, 6, 'da', 'Ny høring planlagt for sag {case_number}', '<p>Hej {client_name},</p>\n            <p><strong>Mulighedsnavn:</strong> {hearing_number}</p>\n            <p><strong>Høringstype:</strong> {type}</p>\n            <p><strong>Tidspunkt:</strong> {hearing_time}</p>\n            <p><strong>Dato:</strong> {hearing_date}</p>\n            <p><strong>Retsnavn:</strong> {court_name}</p>\n            <p><strong>Varighed:</strong> {duration}</p>\n            <p>Log venligst ind i systemet for at se fulde {type} detaljer og begynde at arbejde på denne {type}.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Med venlig hilsen,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(85, 6, 'de', 'Neue Anhörung für Fall {case_number} geplant', '<p>Hallo {client_name},</p>\n            <p><strong>Name der Gelegenheit:</strong> {hearing_number}</p>\n            <p><strong>Anhörungstyp:</strong> {type}</p>\n            <p><strong>Zeit:</strong> {hearing_time}</p>\n            <p><strong>Datum:</strong> {hearing_date}</p>\n            <p><strong>Gerichtsname:</strong> {court_name}</p>\n            <p><strong>Dauer:</strong> {duration}</p>\n            <p>Bitte melde dich im System an, um alle {type} Details einzusehen und mit dieser {type} zu beginnen.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Mit freundlichen Grüßen,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(86, 6, 'fr', 'Nouvelle audience prévue pour l’affaire {case_number}', '<p>Bonjour {client_name},</p>\n            <p><strong>Nom de l’opportunité :</strong> {hearing_number}</p>\n            <p><strong>Type d’audience :</strong> {type}</p>\n            <p><strong>Heure :</strong> {hearing_time}</p>\n            <p><strong>Date :</strong> {hearing_date}</p>\n            <p><strong>Nom du tribunal :</strong> {court_name}</p>\n            <p><strong>Durée :</strong> {duration}</p>\n            <p>Veuillez vous connecter au système pour consulter les détails complets de {type} et commencer à travailler sur ce {type}.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Cordialement,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(87, 6, 'he', 'דיון חדש נקבע למקרה {case_number}', '<p style=\"direction: rtl; text-align: right;\">שלום {client_name},</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>שם ההזדמנות:</strong> {hearing_number}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>סוג הדיון:</strong> {type}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>זמן:</strong> {hearing_time}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>תאריך:</strong> {hearing_date}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>שם בית המשפט:</strong> {court_name}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>משך:</strong> {duration}</p>\n            <p style=\"direction: rtl; text-align: right;\">אנא התחבר למערכת כדי לצפות בפרטי {type} המלאים ולהתחיל לעבוד על {type} זה.</p>\n            <div style=\"text-align: left; margin-top: 30px;\">\n                בברכה,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(88, 6, 'it', 'Nuova udienza programmata per il caso {case_number}', '<p>Ciao {client_name},</p>\n            <p><strong>Nome dell’opportunità:</strong> {hearing_number}</p>\n            <p><strong>Tipo di udienza:</strong> {type}</p>\n            <p><strong>Orario:</strong> {hearing_time}</p>\n            <p><strong>Data:</strong> {hearing_date}</p>\n            <p><strong>Nome del tribunale:</strong> {court_name}</p>\n            <p><strong>Durata:</strong> {duration}</p>\n            <p>Accedi al sistema per visualizzare i dettagli completi di {type} e iniziare a lavorare su questo {type}.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Cordiali saluti,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(89, 6, 'ja', '事件 {case_number} の新しい公聴会が予定されています', '<p>こんにちは、{client_name} 様、</p>\n            <p><strong>機会名:</strong> {hearing_number}</p>\n            <p><strong>公聴会の種類:</strong> {type}</p>\n            <p><strong>時間:</strong> {hearing_time}</p>\n            <p><strong>日付:</strong> {hearing_date}</p>\n            <p><strong>裁判所名:</strong> {court_name}</p>\n            <p><strong>期間:</strong> {duration}</p>\n            <p>システムにログインして、{type} の詳細を確認し、この {type} に取り組み始めてください。</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                よろしくお願いいたします、<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(90, 6, 'nl', 'Nieuwe hoorzitting gepland voor zaak {case_number}', '<p>Hallo {client_name},</p>\n            <p><strong>Naam van de kans:</strong> {hearing_number}</p>\n            <p><strong>Type hoorzitting:</strong> {type}</p>\n            <p><strong>Tijd:</strong> {hearing_time}</p>\n            <p><strong>Datum:</strong> {hearing_date}</p>\n            <p><strong>Naam van de rechtbank:</strong> {court_name}</p>\n            <p><strong>Duur:</strong> {duration}</p>\n            <p>Log in op het systeem om de volledige {type} details te bekijken en te beginnen met deze {type}.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Met vriendelijke groet,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(91, 6, 'pl', 'Nowa rozprawa zaplanowana dla sprawy {case_number}', '<p>Witaj {client_name},</p>\n            <p><strong>Nazwa możliwości:</strong> {hearing_number}</p>\n            <p><strong>Typ rozprawy:</strong> {type}</p>\n            <p><strong>Godzina:</strong> {hearing_time}</p>\n            <p><strong>Data:</strong> {hearing_date}</p>\n            <p><strong>Nazwa sądu:</strong> {court_name}</p>\n            <p><strong>Czas trwania:</strong> {duration}</p>\n            <p>Zaloguj się do systemu, aby zobaczyć pełne szczegóły {type} i rozpocząć pracę nad tym {type}.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Z poważaniem,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(92, 6, 'pt', 'Nova audiência agendada para o caso {case_number}', '<p>Olá {client_name},</p>\n            <p><strong>Nome da oportunidade:</strong> {hearing_number}</p>\n            <p><strong>Tipo de audiência:</strong> {type}</p>\n            <p><strong>Horário:</strong> {hearing_time}</p>\n            <p><strong>Data:</strong> {hearing_date}</p>\n            <p><strong>Nome do tribunal:</strong> {court_name}</p>\n            <p><strong>Duração:</strong> {duration}</p>\n            <p>Por favor, faça login no sistema para visualizar os detalhes completos de {type} e começar a trabalhar neste {type}.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atenciosamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(93, 6, 'pt-BR', 'Nova audiência agendada para o caso {case_number}', '<p>Olá {client_name},</p>\n            <p><strong>Nome da oportunidade:</strong> {hearing_number}</p>\n            <p><strong>Tipo de audiência:</strong> {type}</p>\n            <p><strong>Horário:</strong> {hearing_time}</p>\n            <p><strong>Data:</strong> {hearing_date}</p>\n            <p><strong>Nome do tribunal:</strong> {court_name}</p>\n            <p><strong>Duração:</strong> {duration}</p>\n            <p>Por favor, faça login no sistema para visualizar os detalhes completos de {type} e começar a trabalhar neste {type}.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atenciosamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(94, 6, 'ru', 'Назначено новое слушание по делу {case_number}', '<p>Здравствуйте, {client_name},</p>\n            <p><strong>Название возможности:</strong> {hearing_number}</p>\n            <p><strong>Тип слушания:</strong> {type}</p>\n            <p><strong>Время:</strong> {hearing_time}</p>\n            <p><strong>Дата:</strong> {hearing_date}</p>\n            <p><strong>Название суда:</strong> {court_name}</p>\n            <p><strong>Продолжительность:</strong> {duration}</p>\n            <p>Пожалуйста, войдите в систему, чтобы просмотреть полные детали {type} и начать работу над этим {type}.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                С наилучшими пожеланиями,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(95, 6, 'tr', '{case_number} davası için yeni duruşma planlandı', '<p>Merhaba {client_name},</p>\n            <p><strong>Fırsat Adı:</strong> {hearing_number}</p>\n            <p><strong>Duruşma Türü:</strong> {type}</p>\n            <p><strong>Saat:</strong> {hearing_time}</p>\n            <p><strong>Tarih:</strong> {hearing_date}</p>\n            <p><strong>Mahkeme Adı:</strong> {court_name}</p>\n            <p><strong>Süre:</strong> {duration}</p>\n            <p>Lütfen sisteme giriş yaparak {type} detaylarını görüntüleyin ve bu {type} üzerinde çalışmaya başlayın.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Saygılarımla,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(96, 6, 'zh', '为案件 {case_number} 安排了新的听证会', '<p>您好 {client_name}，</p>\n            <p><strong>机会名称：</strong> {hearing_number}</p>\n            <p><strong>听证会类型：</strong> {type}</p>\n            <p><strong>时间：</strong> {hearing_time}</p>\n            <p><strong>日期：</strong> {hearing_date}</p>\n            <p><strong>法院名称：</strong> {court_name}</p>\n            <p><strong>持续时间：</strong> {duration}</p>\n            <p>请登录系统查看 {type} 的完整详情并开始处理此 {type}。</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                此致敬礼，<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(97, 7, 'en', 'New Judge Appointed: {judge_name}', '<p>Hello {judge_name},</p>\n            <p><strong>Judge Name:</strong> {judge_name}</p>\n            <p><strong>Email:</strong> {email}</p>\n            <p><strong>Court Name:</strong> {court_name}</p>\n            <p><strong>Contact Number:</strong> {contact_no}</p>\n            <p>Please log into the system to view full details about your appointment and related case information.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Best regards,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(98, 7, 'es', 'Nuevo juez nombrado: {judge_name}', '<p>Hola {judge_name},</p>\n            <p><strong>Nombre del juez:</strong> {judge_name}</p>\n            <p><strong>Correo electrónico:</strong> {email}</p>\n            <p><strong>Nombre del tribunal:</strong> {court_name}</p>\n            <p><strong>Número de contacto:</strong> {contact_no}</p>\n            <p>Por favor, inicia sesión en el sistema para ver los detalles completos sobre tu nombramiento y la información relacionada con el caso.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atentamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(99, 7, 'ar', 'تعيين قاضٍ جديد: {judge_name}', '<p style=\"direction: rtl; text-align: right;\">مرحبًا {judge_name}،</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>اسم القاضي:</strong> {judge_name}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>البريد الإلكتروني:</strong> {email}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>اسم المحكمة:</strong> {court_name}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>رقم الاتصال:</strong> {contact_no}</p>\n            <p style=\"direction: rtl; text-align: right;\">يرجى تسجيل الدخول إلى النظام لعرض التفاصيل الكاملة حول تعيينك ومعلومات القضية ذات الصلة.</p>\n            <div style=\"text-align: left; margin-top: 30px;\">\n                مع أطيب التحيات،<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(100, 7, 'da', 'Ny dommer udnævnt: {judge_name}', '<p>Hej {judge_name},</p>\n            <p><strong>Dommernavn:</strong> {judge_name}</p>\n            <p><strong>E-mail:</strong> {email}</p>\n            <p><strong>Retsnavn:</strong> {court_name}</p>\n            <p><strong>Kontaktnummer:</strong> {contact_no}</p>\n            <p>Log venligst ind i systemet for at se fulde detaljer om din udnævnelse og relaterede sagsoplysninger.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Med venlig hilsen,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(101, 7, 'de', 'Neuer Richter ernannt: {judge_name}', '<p>Hallo {judge_name},</p>\n            <p><strong>Name des Richters:</strong> {judge_name}</p>\n            <p><strong>E-Mail:</strong> {email}</p>\n            <p><strong>Gerichtsname:</strong> {court_name}</p>\n            <p><strong>Kontaktnummer:</strong> {contact_no}</p>\n            <p>Bitte melde dich im System an, um alle Details über deine Ernennung und zugehörige Fallinformationen einzusehen.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Mit freundlichen Grüßen,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(102, 7, 'fr', 'Nouveau juge nommé : {judge_name}', '<p>Bonjour {judge_name},</p>\n            <p><strong>Nom du juge :</strong> {judge_name}</p>\n            <p><strong>E-mail :</strong> {email}</p>\n            <p><strong>Nom du tribunal :</strong> {court_name}</p>\n            <p><strong>Numéro de contact :</strong> {contact_no}</p>\n            <p>Veuillez vous connecter au système pour consulter les détails complets sur votre nomination et les informations relatives à l’affaire.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Cordialement,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(103, 7, 'he', 'שופט חדש מונה: {judge_name}', '<p style=\"direction: rtl; text-align: right;\">שלום {judge_name},</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>שם השופט:</strong> {judge_name}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>דוא\"ל:</strong> {email}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>שם בית המשפט:</strong> {court_name}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>מספר טלפון:</strong> {contact_no}</p>\n            <p style=\"direction: rtl; text-align: right;\">אנא התחבר למערכת כדי לצפות בפרטים המלאים על המינוי שלך ומידע הקשור לתיק.</p>\n            <div style=\"text-align: left; margin-top: 30px;\">\n                בברכה,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(104, 7, 'it', 'Nuovo giudice nominato: {judge_name}', '<p>Ciao {judge_name},</p>\n            <p><strong>Nome del giudice:</strong> {judge_name}</p>\n            <p><strong>Email:</strong> {email}</p>\n            <p><strong>Nome del tribunale:</strong> {court_name}</p>\n            <p><strong>Numero di contatto:</strong> {contact_no}</p>\n            <p>Accedi al sistema per visualizzare i dettagli completi sulla tua nomina e le informazioni relative al caso.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Cordiali saluti,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(105, 7, 'ja', '新しい裁判官が任命されました: {judge_name}', '<p>こんにちは、{judge_name} 様、</p>\n            <p><strong>裁判官の名前:</strong> {judge_name}</p>\n            <p><strong>メールアドレス:</strong> {email}</p>\n            <p><strong>裁判所の名前:</strong> {court_name}</p>\n            <p><strong>連絡先番号:</strong> {contact_no}</p>\n            <p>システムにログインして、任命に関する詳細および関連する事件情報を確認してください。</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                よろしくお願いいたします、<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(106, 7, 'nl', 'Nieuwe rechter benoemd: {judge_name}', '<p>Hallo {judge_name},</p>\n            <p><strong>Naam van de rechter:</strong> {judge_name}</p>\n            <p><strong>E-mail:</strong> {email}</p>\n            <p><strong>Naam van de rechtbank:</strong> {court_name}</p>\n            <p><strong>Contactnummer:</strong> {contact_no}</p>\n            <p>Log in op het systeem om de volledige details over jouw benoeming en gerelateerde zaakinformatie te bekijken.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Met vriendelijke groet,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(107, 7, 'pl', 'Nowy sędzia mianowany: {judge_name}', '<p>Witaj {judge_name},</p>\n            <p><strong>Nazwisko sędziego:</strong> {judge_name}</p>\n            <p><strong>E-mail:</strong> {email}</p>\n            <p><strong>Nazwa sądu:</strong> {court_name}</p>\n            <p><strong>Numer kontaktowy:</strong> {contact_no}</p>\n            <p>Zaloguj się do systemu, aby zobaczyć pełne szczegóły dotyczące twojego mianowania oraz informacje związane ze sprawą.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Z poważaniem,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(108, 7, 'pt', 'Novo juiz nomeado: {judge_name}', '<p>Olá {judge_name},</p>\n            <p><strong>Nome do juiz:</strong> {judge_name}</p>\n            <p><strong>E-mail:</strong> {email}</p>\n            <p><strong>Nome do tribunal:</strong> {court_name}</p>\n            <p><strong>Número de contato:</strong> {contact_no}</p>\n            <p>Por favor, faça login no sistema para visualizar os detalhes completos sobre sua nomeação e informações relacionadas ao caso.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atenciosamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(109, 7, 'pt-BR', 'Novo juiz nomeado: {judge_name}', '<p>Olá {judge_name},</p>\n            <p><strong>Nome do juiz:</strong> {judge_name}</p>\n            <p><strong>E-mail:</strong> {email}</p>\n            <p><strong>Nome do tribunal:</strong> {court_name}</p>\n            <p><strong>Número de contato:</strong> {contact_no}</p>\n            <p>Por favor, faça login no sistema para visualizar os detalhes completos sobre sua nomeação e informações relacionadas ao caso.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atenciosamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(110, 7, 'ru', 'Назначен новый судья: {judge_name}', '<p>Здравствуйте, {judge_name},</p>\n            <p><strong>Имя судьи:</strong> {judge_name}</p>\n            <p><strong>Электронная почта:</strong> {email}</p>\n            <p><strong>Название суда:</strong> {court_name}</p>\n            <p><strong>Контактный номер:</strong> {contact_no}</p>\n            <p>Пожалуйста, войдите в систему, чтобы просмотреть полные детали о вашем назначении и связанную информацию по делу.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                С наилучшими пожеланиями,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(111, 7, 'tr', 'Yeni hakim atandı: {judge_name}', '<p>Merhaba {judge_name},</p>\n            <p><strong>Hakim adı:</strong> {judge_name}</p>\n            <p><strong>E-posta:</strong> {email}</p>\n            <p><strong>Mahkeme adı:</strong> {court_name}</p>\n            <p><strong>İletişim numarası:</strong> {contact_no}</p>\n            <p>Lütfen sisteme giriş yaparak atamanız hakkındaki tüm detayları ve ilgili dava bilgilerini görüntüleyin.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Saygılarımla,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(112, 7, 'zh', '新法官任命：{judge_name}', '<p>您好 {judge_name}，</p>\n            <p><strong>法官姓名：</strong> {judge_name}</p>\n            <p><strong>电子邮件：</strong> {email}</p>\n            <p><strong>法院名称：</strong> {court_name}</p>\n            <p><strong>联系电话：</strong> {contact_no}</p>\n            <p>请登录系统查看关于您的任命的完整详情及相关案件信息。</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                此致敬礼，<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(113, 8, 'en', 'New Court Established: {name}', '<p>Hello,</p>\n            <p><strong>Court Name:</strong> {name}</p>\n            <p><strong>Type:</strong> {type}</p>\n            <p><strong>Phone Number:</strong> {phoneno}</p>\n            <p><strong>Email:</strong> {email}</p>\n            <p><strong>Jurisdiction:</strong> {jurisdiction}</p>\n            <p><strong>Address:</strong> {address}</p>\n            <p>Please log into the system to view full details about the new court and related case information.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Best regards,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(114, 8, 'es', 'Nuevo tribunal establecido: {name}', '<p>Hola,</p>\n            <p><strong>Nombre del tribunal:</strong> {name}</p>\n            <p><strong>Tipo:</strong> {type}</p>\n            <p><strong>Número de teléfono:</strong> {phoneno}</p>\n            <p><strong>Correo electrónico:</strong> {email}</p>\n            <p><strong>Jurisdicción:</strong> {jurisdiction}</p>\n            <p><strong>Dirección:</strong> {address}</p>\n            <p>Por favor, inicia sesión en el sistema para ver los detalles completos sobre el nuevo tribunal y la información relacionada con el caso.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atentamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(115, 8, 'ar', 'إنشاء محكمة جديدة: {name}', '<p style=\"direction: rtl; text-align: right;\">مرحبًا،</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>اسم المحكمة:</strong> {name}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>النوع:</strong> {type}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>رقم الهاتف:</strong> {phoneno}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>البريد الإلكتروني:</strong> {email}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>الاختصاص:</strong> {jurisdiction}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>العنوان:</strong> {address}</p>\n            <p style=\"direction: rtl; text-align: right;\">يرجى تسجيل الدخول إلى النظام لعرض التفاصيل الكاملة حول المحكمة الجديدة ومعلومات القضية ذات الصلة.</p>\n            <div style=\"text-align: left; margin-top: 30px;\">\n                مع أطيب التحيات،<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(116, 8, 'da', 'Ny ret etableret: {name}', '<p>Hej,</p>\n            <p><strong>Retsnavn:</strong> {name}</p>\n            <p><strong>Type:</strong> {type}</p>\n            <p><strong>Telefonnummer:</strong> {phoneno}</p>\n            <p><strong>E-mail:</strong> {email}</p>\n            <p><strong>Jurisdiktion:</strong> {jurisdiction}</p>\n            <p><strong>Adresse:</strong> {address}</p>\n            <p>Log venligst ind i systemet for at se fulde detaljer om den nye ret og relaterede sagsoplysninger.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Med venlig hilsen,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(117, 8, 'de', 'Neues Gericht eingerichtet: {name}', '<p>Hallo,</p>\n            <p><strong>Gerichtsname:</strong> {name}</p>\n            <p><strong>Typ:</strong> {type}</p>\n            <p><strong>Telefonnummer:</strong> {phoneno}</p>\n            <p><strong>E-Mail:</strong> {email}</p>\n            <p><strong>Zuständigkeitsbereich:</strong> {jurisdiction}</p>\n            <p><strong>Adresse:</strong> {address}</p>\n            <p>Bitte melde dich im System an, um alle Details über das neue Gericht und zugehörige Fallinformationen einzusehen.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Mit freundlichen Grüßen,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(118, 8, 'fr', 'Nouveau tribunal établi : {name}', '<p>Bonjour,</p>\n            <p><strong>Nom du tribunal :</strong> {name}</p>\n            <p><strong>Type :</strong> {type}</p>\n            <p><strong>Numéro de téléphone :</strong> {phoneno}</p>\n            <p><strong>E-mail :</strong> {email}</p>\n            <p><strong>Juridiction :</strong> {jurisdiction}</p>\n            <p><strong>Adresse :</strong> {address}</p>\n            <p>Veuillez vous connecter au système pour consulter les détails complets sur le nouveau tribunal et les informations relatives à l’affaire.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Cordialement,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(119, 8, 'he', 'בית משפט חדש הוקם: {name}', '<p style=\"direction: rtl; text-align: right;\">שלום,</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>שם בית המשפט:</strong> {name}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>סוג:</strong> {type}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>מספר טלפון:</strong> {phoneno}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>דוא\"ל:</strong> {email}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>תחום שיפוט:</strong> {jurisdiction}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>כתובת:</strong> {address}</p>\n            <p style=\"direction: rtl; text-align: right;\">אנא התחבר למערכת כדי לצפות בפרטים המלאים על בית המשפט החדש ומידע הקשור לתיק.</p>\n            <div style=\"text-align: left; margin-top: 30px;\">\n                בברכה,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41');
INSERT INTO `email_template_langs` (`id`, `parent_id`, `lang`, `subject`, `content`, `created_at`, `updated_at`) VALUES
(120, 8, 'it', 'Nuovo tribunale istituito: {name}', '<p>Ciao,</p>\n            <p><strong>Nome del tribunale:</strong> {name}</p>\n            <p><strong>Tipo:</strong> {type}</p>\n            <p><strong>Numero di telefono:</strong> {phoneno}</p>\n            <p><strong>Email:</strong> {email}</p>\n            <p><strong>Giurisdizione:</strong> {jurisdiction}</p>\n            <p><strong>Indirizzo:</strong> {address}</p>\n            <p>Accedi al sistema per visualizzare i dettagli completi sul nuovo tribunale e le informazioni relative al caso.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Cordiali saluti,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(121, 8, 'ja', '新しい裁判所が設立されました: {name}', '<p>こんにちは、</p>\n            <p><strong>裁判所の名前:</strong> {name}</p>\n            <p><strong>種類:</strong> {type}</p>\n            <p><strong>電話番号:</strong> {phoneno}</p>\n            <p><strong>メールアドレス:</strong> {email}</p>\n            <p><strong>管轄:</strong> {jurisdiction}</p>\n            <p><strong>住所:</strong> {address}</p>\n            <p>システムにログインして、新しい裁判所に関する詳細および関連する事件情報を確認してください。</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                よろしくお願いいたします、<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(122, 8, 'nl', 'Nieuwe rechtbank opgericht: {name}', '<p>Hallo,</p>\n            <p><strong>Naam van de rechtbank:</strong> {name}</p>\n            <p><strong>Type:</strong> {type}</p>\n            <p><strong>Telefoonnummer:</strong> {phoneno}</p>\n            <p><strong>E-mail:</strong> {email}</p>\n            <p><strong>Jurisdictie:</strong> {jurisdiction}</p>\n            <p><strong>Adres:</strong> {address}</p>\n            <p>Log in op het systeem om de volledige details over de nieuwe rechtbank en gerelateerde zaakinformatie te bekijken.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Met vriendelijke groet,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(123, 8, 'pl', 'Nowy sąd ustanowiony: {name}', '<p>Witaj,</p>\n            <p><strong>Nazwa sądu:</strong> {name}</p>\n            <p><strong>Typ:</strong> {type}</p>\n            <p><strong>Numer telefonu:</strong> {phoneno}</p>\n            <p><strong>E-mail:</strong> {email}</p>\n            <p><strong>Jurysdykcja:</strong> {jurisdiction}</p>\n            <p><strong>Adres:</strong> {address}</p>\n            <p>Zaloguj się do systemu, aby zobaczyć pełne szczegóły dotyczące nowego sądu oraz informacje związane ze sprawą.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Z poważaniem,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(124, 8, 'pt', 'Novo tribunal estabelecido: {name}', '<p>Olá,</p>\n            <p><strong>Nome do tribunal:</strong> {name}</p>\n            <p><strong>Tipo:</strong> {type}</p>\n            <p><strong>Número de telefone:</strong> {phoneno}</p>\n            <p><strong>E-mail:</strong> {email}</p>\n            <p><strong>Jurisdição:</strong> {jurisdiction}</p>\n            <p><strong>Endereço:</strong> {address}</p>\n            <p>Por favor, faça login no sistema para visualizar os detalhes completos sobre o novo tribunal e informações relacionadas ao caso.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atenciosamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(125, 8, 'pt-BR', 'Novo tribunal estabelecido: {name}', '<p>Olá,</p>\n            <p><strong>Nome do tribunal:</strong> {name}</p>\n            <p><strong>Tipo:</strong> {type}</p>\n            <p><strong>Número de telefone:</strong> {phoneno}</p>\n            <p><strong>E-mail:</strong> {email}</p>\n            <p><strong>Jurisdição:</strong> {jurisdiction}</p>\n            <p><strong>Endereço:</strong> {address}</p>\n            <p>Por favor, faça login no sistema para visualizar os detalhes completos sobre o novo tribunal e informações relacionadas ao caso.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atenciosamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(126, 8, 'ru', 'Новый суд учреждён: {name}', '<p>Здравствуйте,</p>\n            <p><strong>Название суда:</strong> {name}</p>\n            <p><strong>Тип:</strong> {type}</p>\n            <p><strong>Номер телефона:</strong> {phoneno}</p>\n            <p><strong>Электронная почта:</strong> {email}</p>\n            <p><strong>Юрисдикция:</strong> {jurisdiction}</p>\n            <p><strong>Адрес:</strong> {address}</p>\n            <p>Пожалуйста, войдите в систему, чтобы просмотреть полные детали о новом суде и связанную информацию по делу.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                С наилучшими пожеланиями,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(127, 8, 'tr', 'Yeni mahkeme kuruldu: {name}', '<p>Merhaba,</p>\n            <p><strong>Mahkeme adı:</strong> {name}</p>\n            <p><strong>Tür:</strong> {type}</p>\n            <p><strong>Telefon numarası:</strong> {phoneno}</p>\n            <p><strong>E-posta:</strong> {email}</p>\n            <p><strong>Yargı alanı:</strong> {jurisdiction}</p>\n            <p><strong>Adres:</strong> {address}</p>\n            <p>Lütfen sisteme giriş yaparak yeni mahkeme hakkındaki tüm detayları ve ilgili dava bilgilerini görüntüleyin.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Saygılarımla,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(128, 8, 'zh', '新法院设立：{name}', '<p>您好，</p>\n            <p><strong>法院名称：</strong> {name}</p>\n            <p><strong>类型：</strong> {type}</p>\n            <p><strong>电话号码：</strong> {phoneno}</p>\n            <p><strong>电子邮件：</strong> {email}</p>\n            <p><strong>司法管辖区：</strong> {jurisdiction}</p>\n            <p><strong>地址：</strong> {address}</p>\n            <p>请登录系统查看关于新法院的完整详情及相关案件信息。</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                此致敬礼，<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(129, 9, 'en', 'New Task Assigned: {title}', '<p>Hello {assigned_to},</p>\n            <p>A new task has been assigned to you.</p>\n            <h3>Details</h3>\n            <p><strong>Task Title:</strong> {title}</p>\n            <p><strong>Priority:</strong> {priority}</p>\n            <p><strong>Due Date:</strong> {due_date}</p>\n            <p><strong>Case:</strong> {case}</p>\n            <p><strong>Assigned To:</strong> {assigned_to}</p>\n            <p><strong>Task Type:</strong> {task_type}</p>\n            <p>Please confirm receipt of this task in the system.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Best regards,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(130, 9, 'es', 'Nueva tarea asignada: {title}', '<p>Hola {assigned_to},</p>\n            <p>Se te ha asignado una nueva tarea.</p>\n            <h3>Detalles</h3>\n            <p><strong>Título de la tarea:</strong> {title}</p>\n            <p><strong>Prioridad:</strong> {priority}</p>\n            <p><strong>Fecha de vencimiento:</strong> {due_date}</p>\n            <p><strong>Caso:</strong> {case}</p>\n            <p><strong>Asignado a:</strong> {assigned_to}</p>\n            <p><strong>Tipo de tarea:</strong> {task_type}</p>\n            <p>Por favor, confirma la recepción de esta tarea en el sistema.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atentamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(131, 9, 'ar', 'مهمة جديدة تم تعيينها: {title}', '<p style=\"direction: rtl; text-align: right;\">مرحبًا {assigned_to}،</p>\n            <p style=\"direction: rtl; text-align: right;\">تم تعيين مهمة جديدة لك.</p>\n            <h3 style=\"direction: rtl; text-align: right;\">التفاصيل</h3>\n            <p style=\"direction: rtl; text-align: right;\"><strong>عنوان المهمة:</strong> {title}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>الأولوية:</strong> {priority}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>تاريخ الاستحقاق:</strong> {due_date}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>القضية:</strong> {case}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>تم التعيين لـ:</strong> {assigned_to}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>نوع المهمة:</strong> {task_type}</p>\n            <p style=\"direction: rtl; text-align: right;\">يرجى تأكيد استلام هذه المهمة في النظام.</p>\n            <div style=\"text-align: left; margin-top: 30px;\">\n                مع أطيب التحيات،<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(132, 9, 'da', 'Ny opgave tildelt: {title}', '<p>Hej {assigned_to},</p>\n            <p>En ny opgave er blevet tildelt dig.</p>\n            <h3>Detaljer</h3>\n            <p><strong>Opgavetitel:</strong> {title}</p>\n            <p><strong>Prioritet:</strong> {priority}</p>\n            <p><strong>Forfaldsdato:</strong> {due_date}</p>\n            <p><strong>Sag:</strong> {case}</p>\n            <p><strong>Tildelt til:</strong> {assigned_to}</p>\n            <p><strong>Opgavetype:</strong> {task_type}</p>\n            <p>Bekræft venligst modtagelse af denne opgave i systemet.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Med venlig hilsen,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(133, 9, 'de', 'Neue Aufgabe zugewiesen: {title}', '<p>Hallo {assigned_to},</p>\n            <p>Eine neue Aufgabe wurde dir zugewiesen.</p>\n            <h3>Details</h3>\n            <p><strong>Aufgabentitel:</strong> {title}</p>\n            <p><strong>Priorität:</strong> {priority}</p>\n            <p><strong>Fälligkeitsdatum:</strong> {due_date}</p>\n            <p><strong>Fall:</strong> {case}</p>\n            <p><strong>Zugewiesen an:</strong> {assigned_to}</p>\n            <p><strong>Aufgabentyp:</strong> {task_type}</p>\n            <p>Bitte bestätige den Erhalt dieser Aufgabe im System.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Mit freundlichen Grüßen,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(134, 9, 'fr', 'Nouvelle tâche assignée : {title}', '<p>Bonjour {assigned_to},</p>\n            <p>Une nouvelle tâche vous a été assignée.</p>\n            <h3>Détails</h3>\n            <p><strong>Titre de la tâche :</strong> {title}</p>\n            <p><strong>Priorité :</strong> {priority}</p>\n            <p><strong>Date d’échéance :</strong> {due_date}</p>\n            <p><strong>Cas :</strong> {case}</p>\n            <p><strong>Assigné à :</strong> {assigned_to}</p>\n            <p><strong>Type de tâche :</strong> {task_type}</p>\n            <p>Veuillez confirmer la réception de cette tâche dans le système.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Cordialement,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(135, 9, 'he', 'משימה חדשה הוקצתה: {title}', '<p style=\"direction: rtl; text-align: right;\">שלום {assigned_to},</p>\n            <p style=\"direction: rtl; text-align: right;\">משימה חדשה הוקצתה לך.</p>\n            <h3 style=\"direction: rtl; text-align: right;\">פרטים</h3>\n            <p style=\"direction: rtl; text-align: right;\"><strong>כותרת המשימה:</strong> {title}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>עדיפות:</strong> {priority}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>תאריך יעד:</strong> {due_date}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>תיק:</strong> {case}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>מוקצה ל:</strong> {assigned_to}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>סוג משימה:</strong> {task_type}</p>\n            <p style=\"direction: rtl; text-align: right;\">אנא אשר את קבלת המשימה הזו במערכת.</p>\n            <div style=\"text-align: left; margin-top: 30px;\">\n                בברכה,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(136, 9, 'it', 'Nuovo compito assegnato: {title}', '<p>Ciao {assigned_to},</p>\n            <p>Ti è stato assegnato un nuovo compito.</p>\n            <h3>Dettagli</h3>\n            <p><strong>Titolo del compito:</strong> {title}</p>\n            <p><strong>Priorità:</strong> {priority}</p>\n            <p><strong>Data di scadenza:</strong> {due_date}</p>\n            <p><strong>Caso:</strong> {case}</p>\n            <p><strong>Assegnato a:</strong> {assigned_to}</p>\n            <p><strong>Tipo di compito:</strong> {task_type}</p>\n            <p>Per favore, conferma la ricezione di questo compito nel sistema.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Cordiali saluti,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(137, 9, 'ja', '新しいタスクが割り当てられました: {title}', '<p>こんにちは、{assigned_to} 様、</p>\n            <p>新しいタスクがあなたに割り当てられました。</p>\n            <h3>詳細</h3>\n            <p><strong>タスクのタイトル:</strong> {title}</p>\n            <p><strong>優先度:</strong> {priority}</p>\n            <p><strong>期限:</strong> {due_date}</p>\n            <p><strong>案件:</strong> {case}</p>\n            <p><strong>割り当て先:</strong> {assigned_to}</p>\n            <p><strong>タスクの種類:</strong> {task_type}</p>\n            <p>このタスクの受領をシステムで確認してください。</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                よろしくお願いいたします、<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(138, 9, 'nl', 'Nieuwe taak toegewezen: {title}', '<p>Hallo {assigned_to},</p>\n            <p>Er is een nieuwe taak aan jou toegewezen.</p>\n            <h3>Details</h3>\n            <p><strong>Taaktitel:</strong> {title}</p>\n            <p><strong>Prioriteit:</strong> {priority}</p>\n            <p><strong>Vervaldatum:</strong> {due_date}</p>\n            <p><strong>Zaak:</strong> {case}</p>\n            <p><strong>Toegewezen aan:</strong> {assigned_to}</p>\n            <p><strong>Taaktype:</strong> {task_type}</p>\n            <p>Bevestig a.u.b. de ontvangst van deze taak in het systeem.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Met vriendelijke groet,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(139, 9, 'pl', 'Nowe zadanie przypisane: {title}', '<p>Witaj {assigned_to},</p>\n            <p>Przypisano Ci nowe zadanie.</p>\n            <h3>Szczegóły</h3>\n            <p><strong>Tytuł zadania:</strong> {title}</p>\n            <p><strong>Priorytet:</strong> {priority}</p>\n            <p><strong>Termin realizacji:</strong> {due_date}</p>\n            <p><strong>Sprawa:</strong> {case}</p>\n            <p><strong>Przypisane do:</strong> {assigned_to}</p>\n            <p><strong>Typ zadania:</strong> {task_type}</p>\n            <p>Proszę potwierdź odbiór tego zadania w systemie.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Z poważaniem,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(140, 9, 'pt', 'Nova tarefa atribuída: {title}', '<p>Olá {assigned_to},</p>\n            <p>Uma nova tarefa foi atribuída a você.</p>\n            <h3>Detalhes</h3>\n            <p><strong>Título da tarefa:</strong> {title}</p>\n            <p><strong>Prioridade:</strong> {priority}</p>\n            <p><strong>Data de vencimento:</strong> {due_date}</p>\n            <p><strong>Caso:</strong> {case}</p>\n            <p><strong>Atribuído a:</strong> {assigned_to}</p>\n            <p><strong>Tipo de tarefa:</strong> {task_type}</p>\n            <p>Por favor, confirme o recebimento desta tarefa no sistema.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atenciosamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(141, 9, 'pt-BR', 'Nova tarefa atribuída: {title}', '<p>Olá {assigned_to},</p>\n            <p>Uma nova tarefa foi atribuída a você.</p>\n            <h3>Detalhes</h3>\n            <p><strong>Título da tarefa:</strong> {title}</p>\n            <p><strong>Prioridade:</strong> {priority}</p>\n            <p><strong>Data de vencimento:</strong> {due_date}</p>\n            <p><strong>Caso:</strong> {case}</p>\n            <p><strong>Atribuído a:</strong> {assigned_to}</p>\n            <p><strong>Tipo de tarefa:</strong> {task_type}</p>\n            <p>Por favor, confirme o recebimento desta tarefa no sistema.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atenciosamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(142, 9, 'ru', 'Назначена новая задача: {title}', '<p>Здравствуйте, {assigned_to},</p>\n            <p>Вам назначена новая задача.</p>\n            <h3>Детали</h3>\n            <p><strong>Название задачи:</strong> {title}</p>\n            <p><strong>Приоритет:</strong> {priority}</p>\n            <p><strong>Срок выполнения:</strong> {due_date}</p>\n            <p><strong>Дело:</strong> {case}</p>\n            <p><strong>Назначено:</strong> {assigned_to}</p>\n            <p><strong>Тип задачи:</strong> {task_type}</p>\n            <p>Пожалуйста, подтвердите получение этой задачи в системе.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                С наилучшими пожеланиями,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(143, 9, 'tr', 'Yeni görev atandı: {title}', '<p>Merhaba {assigned_to},</p>\n            <p>Size yeni bir görev atandı.</p>\n            <h3>Ayrıntılar</h3>\n            <p><strong>Görev başlığı:</strong> {title}</p>\n            <p><strong>Öncelik:</strong> {priority}</p>\n            <p><strong>Son teslim tarihi:</strong> {due_date}</p>\n            <p><strong>Dava:</strong> {case}</p>\n            <p><strong>Atanan kişi:</strong> {assigned_to}</p>\n            <p><strong>Görev tipi:</strong> {task_type}</p>\n            <p>Lütfen bu görevin alındığını sistemde onaylayın.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Saygılarımla,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(144, 9, 'zh', '新任务分配：{title}', '<p>您好 {assigned_to}，</p>\n            <p>为您分配了一项新任务。</p>\n            <h3>详情</h3>\n            <p><strong>任务标题：</strong> {title}</p>\n            <p><strong>优先级：</strong> {priority}</p>\n            <p><strong>截止日期：</strong> {due_date}</p>\n            <p><strong>案件：</strong> {case}</p>\n            <p><strong>分配给：</strong> {assigned_to}</p>\n            <p><strong>任务类型：</strong> {task_type}</p>\n            <p>请在系统中确认接收此任务。</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                此致敬礼，<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(145, 10, 'en', 'New License Issued: {license_number}', '<p>Hello,</p>\n            <p><strong>Team Member:</strong> {team_member}</p>\n            <p><strong>License Type:</strong> {license_type}</p>\n            <p><strong>License Number:</strong> {license_number}</p>\n            <p><strong>Issuing Authority:</strong> {issuing_authority}</p>\n            <p><strong>Jurisdiction:</strong> {jurisdiction}</p>\n            <p><strong>Issue Date:</strong> {issue_date}</p>\n            <p><strong>Expiry Date:</strong> {expiry_date}</p>\n            <p>Please log into the system to view full {license_type} details and manage this license.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Best regards,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(146, 10, 'es', 'Nueva licencia emitida: {license_number}', '<p>Hola,</p>\n            <p><strong>Miembro del equipo:</strong> {team_member}</p>\n            <p><strong>Tipo de licencia:</strong> {license_type}</p>\n            <p><strong>Número de licencia:</strong> {license_number}</p>\n            <p><strong>Autoridad emisora:</strong> {issuing_authority}</p>\n            <p><strong>Jurisdicción:</strong> {jurisdiction}</p>\n            <p><strong>Fecha de emisión:</strong> {issue_date}</p>\n            <p><strong>Fecha de caducidad:</strong> {expiry_date}</p>\n            <p>Por favor, inicia sesión en el sistema para ver los detalles completos de {license_type} y gestionar esta licencia.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atentamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(147, 10, 'ar', 'رخصة جديدة صادرة: {license_number}', '<p style=\"direction: rtl; text-align: right;\">مرحبًا،</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>عضو الفريق:</strong> {team_member}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>نوع الرخصة:</strong> {license_type}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>رقم الرخصة:</strong> {license_number}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>الجهة المصدرة:</strong> {issuing_authority}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>الاختصاص:</strong> {jurisdiction}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>تاريخ الإصدار:</strong> {issue_date}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>تاريخ الانتهاء:</strong> {expiry_date}</p>\n            <p style=\"direction: rtl; text-align: right;\">يرجى تسجيل الدخول إلى النظام لعرض تفاصيل {license_type} الكاملة وإدارة هذه الرخصة.</p>\n            <div style=\"text-align: left; margin-top: 30px;\">\n                مع أطيب التحيات،<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(148, 10, 'da', 'Ny licens udstedt: {license_number}', '<p>Hej,</p>\n            <p><strong>Holdmedlem:</strong> {team_member}</p>\n            <p><strong>Licenstype:</strong> {license_type}</p>\n            <p><strong>Licensnummer:</strong> {license_number}</p>\n            <p><strong>Udstedende myndighed:</strong> {issuing_authority}</p>\n            <p><strong>Jurisdiktion:</strong> {jurisdiction}</p>\n            <p><strong>Udstedelsesdato:</strong> {issue_date}</p>\n            <p><strong>Udløbsdato:</strong> {expiry_date}</p>\n            <p>Log venligst ind i systemet for at se fulde {license_type} detaljer og administrere denne licens.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Med venlig hilsen,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(149, 10, 'de', 'Neue Lizenz ausgestellt: {license_number}', '<p>Hallo,</p>\n            <p><strong>Teammitglied:</strong> {team_member}</p>\n            <p><strong>Lizenztyp:</strong> {license_type}</p>\n            <p><strong>Lizenznummer:</strong> {license_number}</p>\n            <p><strong>Ausstellende Behörde:</strong> {issuing_authority}</p>\n            <p><strong>Jurisdiktion:</strong> {jurisdiction}</p>\n            <p><strong>Ausstellungsdatum:</strong> {issue_date}</p>\n            <p><strong>Ablaufdatum:</strong> {expiry_date}</p>\n            <p>Bitte melde dich im System an, um alle {license_type} Details einzusehen und diese Lizenz zu verwalten.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Mit freundlichen Grüßen,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(150, 10, 'fr', 'Nouvelle licence émise : {license_number}', '<p>Bonjour,</p>\n            <p><strong>Membre de l\'équipe :</strong> {team_member}</p>\n            <p><strong>Type de licence :</strong> {license_type}</p>\n            <p><strong>Numéro de licence :</strong> {license_number}</p>\n            <p><strong>Autorité émettrice :</strong> {issuing_authority}</p>\n            <p><strong>Juridiction :</strong> {jurisdiction}</p>\n            <p><strong>Date d\'émission :</strong> {issue_date}</p>\n            <p><strong>Date d\'expiration :</strong> {expiry_date}</p>\n            <p>Veuillez vous connecter au système pour consulter les détails complets de {license_type} et gérer cette licence.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Cordialement,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(151, 10, 'he', 'רישיון חדש הונפק: {license_number}', '<p style=\"direction: rtl; text-align: right;\">שלום,</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>חבר צוות:</strong> {team_member}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>סוג רישיון:</strong> {license_type}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>מספר רישיון:</strong> {license_number}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>רשות מנפיקה:</strong> {issuing_authority}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>תחום שיפוט:</strong> {jurisdiction}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>תאריך הנפקה:</strong> {issue_date}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>תאריך תפוגה:</strong> {expiry_date}</p>\n            <p style=\"direction: rtl; text-align: right;\">אנא התחבר למערכת כדי לצפות בפרטי {license_type} המלאים ולנהל רישיון זה.</p>\n            <div style=\"text-align: left; margin-top: 30px;\">\n                בברכה,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(152, 10, 'it', 'Nuova licenza emessa: {license_number}', '<p>Ciao,</p>\n            <p><strong>Membro del team:</strong> {team_member}</p>\n            <p><strong>Tipo di licenza:</strong> {license_type}</p>\n            <p><strong>Numero di licenza:</strong> {license_number}</p>\n            <p><strong>Autorità emittente:</strong> {issuing_authority}</p>\n            <p><strong>Giurisdizione:</strong> {jurisdiction}</p>\n            <p><strong>Data di emissione:</strong> {issue_date}</p>\n            <p><strong>Data di scadenza:</strong> {expiry_date}</p>\n            <p>Accedi al sistema per visualizzare i dettagli completi di {license_type} e gestire questa licenza.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Cordiali saluti,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(153, 10, 'ja', '新しいライセンス発行: {license_number}', '<p>こんにちは、</p>\n            <p><strong>チームメンバー:</strong> {team_member}</p>\n            <p><strong>ライセンスの種類:</strong> {license_type}</p>\n            <p><strong>ライセンス番号:</strong> {license_number}</p>\n            <p><strong>発行機関:</strong> {issuing_authority}</p>\n            <p><strong>管轄:</strong> {jurisdiction}</p>\n            <p><strong>発行日:</strong> {issue_date}</p>\n            <p><strong>有効期限:</strong> {expiry_date}</p>\n            <p>システムにログインして、{license_type} の詳細を確認し、このライセンスを管理してください。</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                よろしくお願いいたします、<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(154, 10, 'nl', 'Nieuwe licentie uitgegeven: {license_number}', '<p>Hallo,</p>\n            <p><strong>Teamlid:</strong> {team_member}</p>\n            <p><strong>Licentie type:</strong> {license_type}</p>\n            <p><strong>Licentienummer:</strong> {license_number}</p>\n            <p><strong>Uitgevende autoriteit:</strong> {issuing_authority}</p>\n            <p><strong>Jurisdictie:</strong> {jurisdiction}</p>\n            <p><strong>Utgiftedatum:</strong> {issue_date}</p>\n            <p><strong>Vervaldatum:</strong> {expiry_date}</p>\n            <p>Log in op het systeem om de volledige {license_type} details te bekijken en deze licentie te beheren.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Met vriendelijke groet,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(155, 10, 'pl', 'Nowa licencja wydana: {license_number}', '<p>Witaj,</p>\n            <p><strong>Członek zespołu:</strong> {team_member}</p>\n            <p><strong>Typ licencji:</strong> {license_type}</p>\n            <p><strong>Numer licencji:</strong> {license_number}</p>\n            <p><strong>Organ wydający:</strong> {issuing_authority}</p>\n            <p><strong>Jurysdykcja:</strong> {jurisdiction}</p>\n            <p><strong>Data wydania:</strong> {issue_date}</p>\n            <p><strong>Data wygaśnięcia:</strong> {expiry_date}</p>\n            <p>Zaloguj się do systemu, aby zobaczyć pełne szczegóły {license_type} i zarządzać tą licencją.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Z poważaniem,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(156, 10, 'pt', 'Nova licença emitida: {license_number}', '<p>Olá,</p>\n            <p><strong>Membro da equipe:</strong> {team_member}</p>\n            <p><strong>Tipo de licença:</strong> {license_type}</p>\n            <p><strong>Número da licença:</strong> {license_number}</p>\n            <p><strong>Autoridade emissora:</strong> {issuing_authority}</p>\n            <p><strong>Jurisdição:</strong> {jurisdiction}</p>\n            <p><strong>Data de emissão:</strong> {issue_date}</p>\n            <p><strong>Data de expiração:</strong> {expiry_date}</p>\n            <p>Por favor, faça login no sistema para visualizar os detalhes completos de {license_type} e gerenciar esta licença.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atenciosamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(157, 10, 'pt-BR', 'Nova licença emitida: {license_number}', '<p>Olá,</p>\n            <p><strong>Membro da equipe:</strong> {team_member}</p>\n            <p><strong>Tipo de licença:</strong> {license_type}</p>\n            <p><strong>Número da licença:</strong> {license_number}</p>\n            <p><strong>Autoridade emissora:</strong> {issuing_authority}</p>\n            <p><strong>Jurisdição:</strong> {jurisdiction}</p>\n            <p><strong>Data de emissão:</strong> {issue_date}</p>\n            <p><strong>Data de expiração:</strong> {expiry_date}</p>\n            <p>Por favor, faça login no sistema para visualizar os detalhes completos de {license_type} e gerenciar esta licença.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atenciosamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(158, 10, 'ru', 'Новая лицензия выдана: {license_number}', '<p>Здравствуйте,</p>\n            <p><strong>Член команды:</strong> {team_member}</p>\n            <p><strong>Тип лицензии:</strong> {license_type}</p>\n            <p><strong>Номер лицензии:</strong> {license_number}</p>\n            <p><strong>Орган, выдавший лицензию:</strong> {issuing_authority}</p>\n            <p><strong>Юрисдикция:</strong> {jurisdiction}</p>\n            <p><strong>Дата выдачи:</strong> {issue_date}</p>\n            <p><strong>Дата истечения:</strong> {expiry_date}</p>\n            <p>Пожалуйста, войдите в систему, чтобы просмотреть полные детали {license_type} и управлять этой лицензией.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                С наилучшими пожеланиями,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(159, 10, 'tr', 'Yeni lisans verildi: {license_number}', '<p>Merhaba,</p>\n            <p><strong>Takım Üyesi:</strong> {team_member}</p>\n            <p><strong>Lisans Türü:</strong> {license_type}</p>\n            <p><strong>Lisans Numarası:</strong> {license_number}</p>\n            <p><strong>Veren Yetkili:</strong> {issuing_authority}</p>\n            <p><strong>Yargı Yetkisi:</strong> {jurisdiction}</p>\n            <p><strong>Veriliş Tarihi:</strong> {issue_date}</p>\n            <p><strong>Son Kullanma Tarihi:</strong> {expiry_date}</p>\n            <p>Lütfen sisteme giriş yaparak {license_type} detaylarını görüntüleyin ve bu lisansı yönetin.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Saygılarımla,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(160, 10, 'zh', '新许可证颁发：{license_number}', '<p>您好，</p>\n            <p><strong>团队成员：</strong> {team_member}</p>\n            <p><strong>许可证类型：</strong> {license_type}</p>\n            <p><strong>许可证编号：</strong> {license_number}</p>\n            <p><strong>颁发机构：</strong> {issuing_authority}</p>\n            <p><strong>管辖权：</strong> {jurisdiction}</p>\n            <p><strong>颁发日期：</strong> {issue_date}</p>\n            <p><strong>到期日期：</strong> {expiry_date}</p>\n            <p>请登录系统查看 {license_type} 的完整详情并管理此许可证。</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                此致敬礼，<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(161, 11, 'en', 'Training Update for {team_member}', '<p>Hello {team_member},</p>\n            <p>A new training record has been updated for you.</p>\n            <h3>Details</h3>\n            <p><strong>Team Member:</strong> {team_member}</p>\n            <p><strong>Course Name:</strong> {course_name}</p>\n            <p><strong>Provider:</strong> {provider}</p>\n            <p><strong>Credit Earned:</strong> {credit_earned}</p>\n            <p><strong>Credit Required:</strong> {credit_required}</p>\n            <p><strong>Certificate Number:</strong> {certificate_num}</p>\n            <p>Please review and confirm this training record in the system.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Best regards,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(162, 11, 'es', 'Actualización de capacitación para {team_member}', '<p>Hola {team_member},</p>\n            <p>Se ha actualizado un nuevo registro de capacitación para ti.</p>\n            <h3>Detalles</h3>\n            <p><strong>Miembro del equipo:</strong> {team_member}</p>\n            <p><strong>Nombre del curso:</strong> {course_name}</p>\n            <p><strong>Proveedor:</strong> {provider}</p>\n            <p><strong>Créditos obtenidos:</strong> {credit_earned}</p>\n            <p><strong>Créditos requeridos:</strong> {credit_required}</p>\n            <p><strong>Número de certificado:</strong> {certificate_num}</p>\n            <p>Por favor, revisa y confirma este registro de capacitación en el sistema.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atentamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(163, 11, 'ar', 'تحديث تدريب لـ {team_member}', '<p style=\"direction: rtl; text-align: right;\">مرحبًا {team_member}،</p>\n            <p style=\"direction: rtl; text-align: right;\">تم تحديث سجل تدريب جديد لك.</p>\n            <h3 style=\"direction: rtl; text-align: right;\">التفاصيل</h3>\n            <p style=\"direction: rtl; text-align: right;\"><strong>عضو الفريق:</strong> {team_member}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>اسم الكورس:</strong> {course_name}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>المزود:</strong> {provider}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>الاعتمادات المكتسبة:</strong> {credit_earned}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>الاعتمادات المطلوبة:</strong> {credit_required}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>رقم الشهادة:</strong> {certificate_num}</p>\n            <p style=\"direction: rtl; text-align: right;\">يرجى مراجعة وتأكيد هذا السجل التدريبي في النظام.</p>\n            <div style=\"text-align: left; margin-top: 30px;\">\n                مع أطيب التحيات،<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(164, 11, 'da', 'Træningsopdatering for {team_member}', '<p>Hej Team Medlem,</p>\n            <p>En ny træningsoptegnelse er blevet opdateret for dig.</p>\n            <h3>Detaljer</h3>\n            <p><strong>Teammedlem:</strong> {team_member}</p>\n            <p><strong>Kursusnavn:</strong> {course_name}</p>\n            <p><strong>Leverandør:</strong> {provider}</p>\n            <p><strong>Tjent kredit:</strong> {credit_earned}</p>\n            <p><strong>Krævet kredit:</strong> {credit_required}</p>\n            <p><strong>Certifikatnummer:</strong> {certificate_num}</p>\n            <p>Venligst gennemgå og bekræft denne træningsoptegnelse i systemet.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Med venlig hilsen,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(165, 11, 'de', 'Trainingsupdate für {team_member}', '<p>Hallo Teammitglied,</p>\n            <p>Ein neuer Trainingsdatensatz wurde für dich aktualisiert.</p>\n            <h3>Details</h3>\n            <p><strong>Teammitglied:</strong> {team_member}</p>\n            <p><strong>Kursname:</strong> {course_name}</p>\n            <p><strong>Anbieter:</strong> {provider}</p>\n            <p><strong>Gewonnene Credits:</strong> {credit_earned}</p>\n            <p><strong>Erforderliche Credits:</strong> {credit_required}</p>\n            <p><strong>Zertifikatsnummer:</strong> {certificate_num}</p>\n            <p>Bitte überprüfe und bestätige diesen Trainingsdatensatz im System.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Mit freundlichen Grüßen,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(166, 11, 'fr', 'Mise à jour de la formation pour {team_member}', '<p>Bonjour Membre de l\'équipe,</p>\n            <p>Un nouveau dossier de formation a été mis à jour pour vous.</p>\n            <h3>Détails</h3>\n            <p><strong>Membre de l\'équipe:</strong> {team_member}</p>\n            <p><strong>Nom du cours:</strong> {course_name}</p>\n            <p><strong>Fournisseur:</strong> {provider}</p>\n            <p><strong>Crédits gagnés:</strong> {credit_earned}</p>\n            <p><strong>Crédits requis:</strong> {credit_required}</p>\n            <p><strong>Numéro de certificat:</strong> {certificate_num}</p>\n            <p>Veuillez vérifier et confirmer ce dossier de formation dans le système.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Cordialement,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(167, 11, 'he', 'עדכון אימון עבור {team_member}', '<p style=\"direction: rtl; text-align: right;\">שלום חבר צוות,</p>\n            <p style=\"direction: rtl; text-align: right;\">רשומת אימון חדשה עודכנה עבורך.</p>\n            <h3 style=\"direction: rtl; text-align: right;\">פרטים</h3>\n            <p style=\"direction: rtl; text-align: right;\"><strong>חבר צוות:</strong> {team_member}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>שם הקורס:</strong> {course_name}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>ספק:</strong> {provider}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>נקודות זכות שנצברו:</strong> {credit_earned}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>נקודות זכות נדרשות:</strong> {credit_required}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>מספר תעודה:</strong> {certificate_num}</p>\n            <p style=\"direction: rtl; text-align: right;\">אנא בדוק ואשר את רשומת האימון הזו במערכת.</p>\n            <div style=\"text-align: left; margin-top: 30px;\">\n                בברכה,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(168, 11, 'it', 'Aggiornamento formazione per {team_member}', '<p>Ciao Membro del Team,</p>\n            <p>Un nuovo record di formazione è stato aggiornato per te.</p>\n            <h3>Dettagli</h3>\n            <p><strong>Membro del team:</strong> {team_member}</p>\n            <p><strong>Nome del corso:</strong> {course_name}</p>\n            <p><strong>Fornitore:</strong> {provider}</p>\n            <p><strong>Crediti guadagnati:</strong> {credit_earned}</p>\n            <p><strong>Crediti richiesti:</strong> {credit_required}</p>\n            <p><strong>Numero del certificato:</strong> {certificate_num}</p>\n            <p>Si prega di rivedere e confermare questo record di formazione nel sistema.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Cordiali saluti,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(169, 11, 'ja', '{team_member} 向けのトレーニング更新', '<p>こんにちは、チームメンバー様、</p>\n            <p>新しいトレーニング記録があなたのために更新されました。</p>\n            <h3>詳細</h3>\n            <p><strong>チームメンバー:</strong> {team_member}</p>\n            <p><strong>コース名:</strong> {course_name}</p>\n            <p><strong>提供者:</strong> {provider}</p>\n            <p><strong>獲得クレジット:</strong> {credit_earned}</p>\n            <p><strong>必要なクレジット:</strong> {credit_required}</p>\n            <p><strong>証明書番号:</strong> {certificate_num}</p>\n            <p>このトレーニング記録をシステムで確認してください。</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                よろしくお願いいたします、<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(170, 11, 'nl', 'Trainingsupdate voor {team_member}', '<p>Hallo Teamlid,</p>\n            <p>Een nieuw trainingsrecord is voor jou bijgewerkt.</p>\n            <h3>Details</h3>\n            <p><strong>Teamlid:</strong> {team_member}</p>\n            <p><strong>Cursusnaam:</strong> {course_name}</p>\n            <p><strong>Leverancier:</strong> {provider}</p>\n            <p><strong>Verdiende credits:</strong> {credit_earned}</p>\n            <p><strong>Vereiste credits:</strong> {credit_required}</p>\n            <p><strong>Certificaatnummer:</strong> {certificate_num}</p>\n            <p>Controleer en bevestig dit trainingsrecord in het systeem.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Met vriendelijke groet,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(171, 11, 'pl', 'Aktualizacja szkolenia dla {team_member}', '<p>Witaj Członku Zespołu,</p>\n            <p>Nowy rekord szkolenia został zaktualizowany dla Ciebie.</p>\n            <h3>Szczegóły</h3>\n            <p><strong>Członek zespołu:</strong> {team_member}</p>\n            <p><strong>Nazwa kursu:</strong> {course_name}</p>\n            <p><strong>Dostawca:</strong> {provider}</p>\n            <p><strong>Zdobyte kredyty:</strong> {credit_earned}</p>\n            <p><strong>Wymagane kredyty:</strong> {credit_required}</p>\n            <p><strong>Numer certyfikatu:</strong> {certificate_num}</p>\n            <p>Proszę przejrzyj i potwierdź ten rekord szkolenia w systemie.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Z poważaniem,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(172, 11, 'pt', 'Atualização de treinamento para {team_member}', '<p>Olá Membro da Equipe,</p>\n            <p>Um novo registro de treinamento foi atualizado para você.</p>\n            <h3>Detalhes</h3>\n            <p><strong>Membro da equipe:</strong> {team_member}</p>\n            <p><strong>Nome do curso:</strong> {course_name}</p>\n            <p><strong>Fornecedor:</strong> {provider}</p>\n            <p><strong>Créditos ganhos:</strong> {credit_earned}</p>\n            <p><strong>Créditos requeridos:</strong> {credit_required}</p>\n            <p><strong>Número do certificado:</strong> {certificate_num}</p>\n            <p>Por favor, revise e confirme este registro de treinamento no sistema.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atenciosamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(173, 11, 'pt-BR', 'Atualização de treinamento para {team_member}', '<p>Olá Membro da Equipe,</p>\n            <p>Um novo registro de treinamento foi atualizado para você.</p>\n            <h3>Detalhes</h3>\n            <p><strong>Membro da equipe:</strong> {team_member}</p>\n            <p><strong>Nome do curso:</strong> {course_name}</p>\n            <p><strong>Fornecedor:</strong> {provider}</p>\n            <p><strong>Créditos ganhos:</strong> {credit_earned}</p>\n            <p><strong>Créditos requeridos:</strong> {credit_required}</p>\n            <p><strong>Número do certificado:</strong> {certificate_num}</p>\n            <p>Por favor, revise e confirme este registro de treinamento no sistema.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atenciosamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(174, 11, 'ru', 'Обновление тренинга для {team_member}', '<p>Здравствуйте, Член команды,</p>\n            <p>Новый тренировочный рекорд был обновлен для вас.</p>\n            <h3>Детали</h3>\n            <p><strong>Член команды:</strong> {team_member}</p>\n            <p><strong>Название курса:</strong> {course_name}</p>\n            <p><strong>Поставщик:</strong> {provider}</p>\n            <p><strong>Заработанные кредиты:</strong> {credit_earned}</p>\n            <p><strong>Требуемые кредиты:</strong> {credit_required}</p>\n            <p><strong>Номер сертификата:</strong> {certificate_num}</p>\n            <p>Пожалуйста, проверьте и подтвердите этот тренировочный рекорд в системе.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                С наилучшими пожеланиями,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(175, 11, 'tr', '{team_member} için eğitim güncellemesi', '<p>Merhaba Takım Üyesi,</p>\n            <p>Senin için yeni bir eğitim kaydı güncellendi.</p>\n            <h3>Ayrıntılar</h3>\n            <p><strong>Takım üyesi:</strong> {team_member}</p>\n            <p><strong>Kurs adı:</strong> {course_name}</p>\n            <p><strong>Sağlayıcı:</strong> {provider}</p>\n            <p><strong>Kazanılan kredi:</strong> {credit_earned}</p>\n            <p><strong>Gereken kredi:</strong> {credit_required}</p>\n            <p><strong>Sertifika numarası:</strong> {certificate_num}</p>\n            <p>Lütfen bu eğitim kaydını sistemde gözden geçirip onaylayın.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Saygılarımla,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(176, 11, 'zh', '{team_member} 的培训更新', '<p>您好，团队成员，</p>\n            <p>您的培训记录已更新。</p>\n            <h3>详情</h3>\n            <p><strong>团队成员：</strong> {team_member}</p>\n            <p><strong>课程名称：</strong> {course_name}</p>\n            <p><strong>提供者：</strong> {provider}</p>\n            <p><strong>获得的学分：</strong> {credit_earned}</p>\n            <p><strong>所需的学分：</strong> {credit_required}</p>\n            <p><strong>证书编号：</strong> {certificate_num}</p>\n            <p>请查看并确认此培训记录于系统中。</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                此致敬礼，<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41');
INSERT INTO `email_template_langs` (`id`, `parent_id`, `lang`, `subject`, `content`, `created_at`, `updated_at`) VALUES
(177, 12, 'en', 'New Regulatory Body Added: {name}', '<p>Hello {name},</p>\n            <p>A new regulatory body has been added to the system.</p>\n            <h3>Details</h3>\n            <p><strong>Name:</strong> {name}</p>\n            <p><strong>Jurisdiction:</strong> {jurisdiction}</p>\n            <p><strong>Email:</strong> {email}</p>\n            <p><strong>Phone Number:</strong> {phoneno}</p>\n            <p><strong>Address:</strong> {address}</p>\n            <p><strong>Website:</strong> <a href=\"{website}\" target=\"_blank\">{website}</a></p>\n            <p>Please review and confirm this regulatory body in the system.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Best regards,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(178, 12, 'es', 'Nuevo organismo regulador añadido: {name}', '<p>Hola {name},</p>\n            <p>Se ha añadido un nuevo organismo regulador al sistema.</p>\n            <h3>Detalles</h3>\n            <p><strong>Nombre:</strong> {name}</p>\n            <p><strong>Jurisdicción:</strong> {jurisdiction}</p>\n            <p><strong>Correo electrónico:</strong> {email}</p>\n            <p><strong>Número de teléfono:</strong> {phoneno}</p>\n            <p><strong>Dirección:</strong> {address}</p>\n            <p><strong>Sitio web:</strong> <a href=\"{website}\" target=\"_blank\">{website}</a></p>\n            <p>Por favor, revisa y confirma este organismo regulador en el sistema.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atentamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(179, 12, 'ar', 'تم إضافة هيئة تنظيمية جديدة: {name}', '<p style=\"direction: rtl; text-align: right;\">مرحبًا {name}،</p>\n            <p style=\"direction: rtl; text-align: right;\">تم إضافة هيئة تنظيمية جديدة إلى النظام.</p>\n            <h3 style=\"direction: rtl; text-align: right;\">التفاصيل</h3>\n            <p style=\"direction: rtl; text-align: right;\"><strong>الاسم:</strong> {name}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>الاختصاص:</strong> {jurisdiction}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>البريد الإلكتروني:</strong> {email}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>رقم الهاتف:</strong> {phoneno}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>العنوان:</strong> {address}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>الموقع الإلكتروني:</strong> <a href=\"{website}\" target=\"_blank\">{website}</a></p>\n            <p style=\"direction: rtl; text-align: right;\">يرجى مراجعة وتأكيد هذه الهيئة التنظيمية في النظام.</p>\n            <div style=\"text-align: left; margin-top: 30px;\">\n                مع أطيب التحيات،<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(180, 12, 'da', 'Ny regulerende myndighed tilføjet: {name}', '<p>Hej {name},</p>\n            <p>En ny regulerende myndighed er blevet tilføjet til systemet.</p>\n            <h3>Detaljer</h3>\n            <p><strong>Navn:</strong> {name}</p>\n            <p><strong>Jurisdiktion:</strong> {jurisdiction}</p>\n            <p><strong>E-mail:</strong> {email}</p>\n            <p><strong>Telefonnummer:</strong> {phoneno}</p>\n            <p><strong>Adresse:</strong> {address}</p>\n            <p><strong>Hjemmeside:</strong> <a href=\"{website}\" target=\"_blank\">{website}</a></p>\n            <p>Venligst gennemgå og bekræft denne regulerende myndighed i systemet.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Med venlig hilsen,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(181, 12, 'de', 'Neue Regulierungsbehörde hinzugefügt: {name}', '<p>Hallo {name},</p>\n            <p>Eine neue Regulierungsbehörde wurde dem System hinzugefügt.</p>\n            <h3>Details</h3>\n            <p><strong>Name:</strong> {name}</p>\n            <p><strong>Jurisdiktion:</strong> {jurisdiction}</p>\n            <p><strong>E-Mail:</strong> {email}</p>\n            <p><strong>Telefonnummer:</strong> {phoneno}</p>\n            <p><strong>Adresse:</strong> {address}</p>\n            <p><strong>Website:</strong> <a href=\"{website}\" target=\"_blank\">{website}</a></p>\n            <p>Bitte überprüfe und bestätige diese Regulierungsbehörde im System.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Mit freundlichen Grüßen,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(182, 12, 'fr', 'Nouvel organisme de régulation ajouté : {name}', '<p>Bonjour {name},</p>\n            <p>Un nouvel organisme de régulation a été ajouté au système.</p>\n            <h3>Détails</h3>\n            <p><strong>Nom :</strong> {name}</p>\n            <p><strong>Juridiction :</strong> {jurisdiction}</p>\n            <p><strong>Courriel :</strong> {email}</p>\n            <p><strong>Numéro de téléphone :</strong> {phoneno}</p>\n            <p><strong>Adresse :</strong> {address}</p>\n            <p><strong>Site web :</strong> <a href=\"{website}\" target=\"_blank\">{website}</a></p>\n            <p>Veuillez vérifier et confirmer cet organisme de régulation dans le système.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Cordialement,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(183, 12, 'he', 'התווספה רשות רגולטורית חדשה: {name}', '<p style=\"direction: rtl; text-align: right;\">שלום {name},</p>\n            <p style=\"direction: rtl; text-align: right;\">רשות רגולטורית חדשה התווספה למערכת.</p>\n            <h3 style=\"direction: rtl; text-align: right;\">פרטים</h3>\n            <p style=\"direction: rtl; text-align: right;\"><strong>שם:</strong> {name}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>סמכות שיפוט:</strong> {jurisdiction}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>דוא\"ל:</strong> {email}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>מספר טלפון:</strong> {phoneno}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>כתובת:</strong> {address}</p>\n            <p style=\"direction: rtl; text-align: right;\"><strong>אתר אינטרנט:</strong> <a href=\"{website}\" target=\"_blank\">{website}</a></p>\n            <p style=\"direction: rtl; text-align: right;\">אנא בדוק ואשר את רשות זו במערכת.</p>\n            <div style=\"text-align: left; margin-top: 30px;\">\n                בברכה,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(184, 12, 'it', 'Nuovo organismo di regolamentazione aggiunto: {name}', '<p>Ciao {name},</p>\n            <p>Un nuovo organismo di regolamentazione è stato aggiunto al sistema.</p>\n            <h3>Dettagli</h3>\n            <p><strong>Nome:</strong> {name}</p>\n            <p><strong>Giurisdizione:</strong> {jurisdiction}</p>\n            <p><strong>Email:</strong> {email}</p>\n            <p><strong>Numero di telefono:</strong> {phoneno}</p>\n            <p><strong>Indirizzo:</strong> {address}</p>\n            <p><strong>Sito web:</strong> <a href=\"{website}\" target=\"_blank\">{website}</a></p>\n            <p>Si prega di rivedere e confermare questo organismo di regolamentazione nel sistema.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Cordiali saluti,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(185, 12, 'ja', '新しい規制機関が追加されました: {name}', '<p>こんにちは {name} 様、</p>\n            <p>新しい規制機関がシステムに追加されました。</p>\n            <h3>詳細</h3>\n            <p><strong>名前:</strong> {name}</p>\n            <p><strong>管轄区域:</strong> {jurisdiction}</p>\n            <p><strong>メール:</strong> {email}</p>\n            <p><strong>電話番号:</strong> {phoneno}</p>\n            <p><strong>住所:</strong> {address}</p>\n            <p><strong>ウェブサイト:</strong> <a href=\"{website}\" target=\"_blank\">{website}</a></p>\n            <p>この規制機関をシステムで確認してください。</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                よろしくお願いいたします、<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(186, 12, 'nl', 'Nieuwe regelgevende instantie toegevoegd: {name}', '<p>Hallo {name},</p>\n            <p>Een nieuwe regelgevende instantie is toegevoegd aan het systeem.</p>\n            <h3>Details</h3>\n            <p><strong>Naam:</strong> {name}</p>\n            <p><strong>Jurisdictie:</strong> {jurisdiction}</p>\n            <p><strong>E-mail:</strong> {email}</p>\n            <p><strong>Telefoonnummer:</strong> {phoneno}</p>\n            <p><strong>Adres:</strong> {address}</p>\n            <p><strong>Website:</strong> <a href=\"{website}\" target=\"_blank\">{website}</a></p>\n            <p>Controleer en bevestig deze regelgevende instantie in het systeem.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Met vriendelijke groet,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(187, 12, 'pl', 'Dodano nowy organ regulacyjny: {name}', '<p>Witaj {name},</p>\n            <p>Do systemu dodano nowy organ regulacyjny.</p>\n            <h3>Szczegóły</h3>\n            <p><strong>Nazwa:</strong> {name}</p>\n            <p><strong>Jurysdykcja:</strong> {jurisdiction}</p>\n            <p><strong>E-mail:</strong> {email}</p>\n            <p><strong>Numer telefonu:</strong> {phoneno}</p>\n            <p><strong>Adres:</strong> {address}</p>\n            <p><strong>Strona internetowa:</strong> <a href=\"{website}\" target=\"_blank\">{website}</a></p>\n            <p>Proszę przejrzyj i potwierdź ten organ regulacyjny w systemie.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Z poważaniem,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(188, 12, 'pt', 'Novo órgão regulador adicionado: {name}', '<p>Olá {name},</p>\n            <p>Um novo órgão regulador foi adicionado ao sistema.</p>\n            <h3>Detalhes</h3>\n            <p><strong>Nome:</strong> {name}</p>\n            <p><strong>Jurisdição:</strong> {jurisdiction}</p>\n            <p><strong>E-mail:</strong> {email}</p>\n            <p><strong>Número de telefone:</strong> {phoneno}</p>\n            <p><strong>Endereço:</strong> {address}</p>\n            <p><strong>Site:</strong> <a href=\"{website}\" target=\"_blank\">{website}</a></p>\n            <p>Por favor, revise e confirme este órgão regulador no sistema.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atenciosamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(189, 12, 'pt-BR', 'Novo órgão regulador adicionado: {name}', '<p>Olá {name},</p>\n            <p>Um novo órgão regulador foi adicionado ao sistema.</p>\n            <h3>Detalhes</h3>\n            <p><strong>Nome:</strong> {name}</p>\n            <p><strong>Jurisdição:</strong> {jurisdiction}</p>\n            <p><strong>E-mail:</strong> {email}</p>\n            <p><strong>Número de telefone:</strong> {phoneno}</p>\n            <p><strong>Endereço:</strong> {address}</p>\n            <p><strong>Site:</strong> <a href=\"{website}\" target=\"_blank\">{website}</a></p>\n            <p>Por favor, revise e confirme este órgão regulador no sistema.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Atenciosamente,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(190, 12, 'ru', 'Добавлен новый регулирующий орган: {name}', '<p>Здравствуйте, {name},</p>\n            <p>В систему добавлен новый регулирующий орган.</p>\n            <h3>Детали</h3>\n            <p><strong>Название:</strong> {name}</p>\n            <p><strong>Юрисдикция:</strong> {jurisdiction}</p>\n            <p><strong>Электронная почта:</strong> {email}</p>\n            <p><strong>Номер телефона:</strong> {phoneno}</p>\n            <p><strong>Адрес:</strong> {address}</p>\n            <p><strong>Веб-сайт:</strong> <a href=\"{website}\" target=\"_blank\">{website}</a></p>\n            <p>Пожалуйста, проверьте и подтвердите этот регулирующий орган в системе.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                С наилучшими пожеланиями,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(191, 12, 'tr', 'Yeni düzenleyici kurum eklendi: {name}', '<p>Merhaba {name},</p>\n            <p>Sisteme yeni bir düzenleyici kurum eklendi.</p>\n            <h3>Ayrıntılar</h3>\n            <p><strong>İsim:</strong> {name}</p>\n            <p><strong>Yargı Yetkisi:</strong> {jurisdiction}</p>\n            <p><strong>E-posta:</strong> {email}</p>\n            <p><strong>Telefon Numarası:</strong> {phoneno}</p>\n            <p><strong>Adres:</strong> {address}</p>\n            <p><strong>Web Sitesi:</strong> <a href=\"{website}\" target=\"_blank\">{website}</a></p>\n            <p>Lütfen bu düzenleyici kurumu sistemde gözden geçirip onaylayın.</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                Saygılarımla,<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(192, 12, 'zh', '新增监管机构：{name}', '<p>您好 {name}，</p>\n            <p>系统中新增了一个监管机构。</p>\n            <h3>详情</h3>\n            <p><strong>名称：</strong> {name}</p>\n            <p><strong>管辖范围：</strong> {jurisdiction}</p>\n            <p><strong>电子邮件：</strong> {email}</p>\n            <p><strong>电话号码：</strong> {phoneno}</p>\n            <p><strong>地址：</strong> {address}</p>\n            <p><strong>网站：</strong> <a href=\"{website}\" target=\"_blank\">{website}</a></p>\n            <p>请审查并确认此监管机构于系统中。</p>\n            <div style=\"text-align: right; margin-top: 30px;\">\n                此致敬礼，<br>\n                {user_name}\n            </div>', '2026-03-13 01:40:41', '2026-03-13 01:40:41');

-- --------------------------------------------------------

--
-- Table structure for table `event_types`
--

CREATE TABLE `event_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `color` varchar(7) NOT NULL DEFAULT '#3B82F6',
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `expenses`
--

CREATE TABLE `expenses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `case_id` bigint(20) UNSIGNED DEFAULT NULL,
  `invoice_id` bigint(20) UNSIGNED DEFAULT NULL,
  `expense_category_id` bigint(20) UNSIGNED NOT NULL,
  `description` varchar(255) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `expense_date` date NOT NULL,
  `is_billable` tinyint(1) NOT NULL DEFAULT 1,
  `is_approved` tinyint(1) NOT NULL DEFAULT 0,
  `receipt_file` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `expense_categories`
--

CREATE TABLE `expense_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
-- Table structure for table `fee_structures`
--

CREATE TABLE `fee_structures` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `client_id` bigint(20) UNSIGNED DEFAULT NULL,
  `case_id` bigint(20) UNSIGNED DEFAULT NULL,
  `fee_type_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `percentage` decimal(5,2) DEFAULT NULL,
  `hourly_rate` decimal(8,2) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `effective_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `fee_types`
--

CREATE TABLE `fee_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hearings`
--

CREATE TABLE `hearings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `hearing_id` varchar(255) NOT NULL,
  `case_id` bigint(20) UNSIGNED NOT NULL,
  `court_id` bigint(20) UNSIGNED NOT NULL,
  `judge_id` bigint(20) UNSIGNED DEFAULT NULL,
  `hearing_type_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `hearing_date` date NOT NULL,
  `hearing_time` time NOT NULL,
  `duration_minutes` int(11) NOT NULL DEFAULT 60,
  `status` enum('scheduled','in_progress','completed','postponed','cancelled') NOT NULL DEFAULT 'scheduled',
  `notes` text DEFAULT NULL,
  `outcome` text DEFAULT NULL,
  `attendees` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`attendees`)),
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `google_calendar_event_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hearing_notifications`
--

CREATE TABLE `hearing_notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `hearing_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `type` enum('email','sms','system') NOT NULL DEFAULT 'system',
  `minutes_before` int(11) NOT NULL,
  `status` enum('pending','sent','failed') NOT NULL DEFAULT 'pending',
  `scheduled_at` timestamp NOT NULL,
  `sent_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hearing_types`
--

CREATE TABLE `hearing_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type_id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `duration_estimate` int(11) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `requirements` text DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoices`
--

CREATE TABLE `invoices` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `client_id` bigint(20) UNSIGNED NOT NULL,
  `case_id` bigint(20) UNSIGNED DEFAULT NULL,
  `currency_id` bigint(20) UNSIGNED DEFAULT NULL,
  `invoice_number` varchar(255) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL DEFAULT 0.00,
  `tax_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total_amount` decimal(10,2) NOT NULL,
  `invoice_date` date NOT NULL,
  `due_date` date NOT NULL,
  `notes` text DEFAULT NULL,
  `payment_token` varchar(32) DEFAULT NULL,
  `line_items` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`line_items`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `status` enum('draft','sent','paid','partial_paid','overdue','cancelled') NOT NULL DEFAULT 'draft'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
-- Table structure for table `judges`
--

CREATE TABLE `judges` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `judge_id` varchar(255) NOT NULL,
  `court_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `preferences` text DEFAULT NULL,
  `contact_info` text DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `notes` text DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `knowledge_articles`
--

CREATE TABLE `knowledge_articles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` longtext NOT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `tags` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`tags`)),
  `is_public` tinyint(1) NOT NULL DEFAULT 0,
  `status` enum('draft','published','archived') NOT NULL DEFAULT 'draft',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `landing_page_custom_pages`
--

CREATE TABLE `landing_page_custom_pages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `content` longtext NOT NULL,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_description` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `landing_page_custom_pages`
--

INSERT INTO `landing_page_custom_pages` (`id`, `title`, `slug`, `content`, `meta_title`, `meta_description`, `is_active`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 'About Us', 'about-us', 'About Advocate SaaS Revolutionizing legal practice management with innovative legal solutions Empowering Legal Professionals Since 2020 Advocate SaaS is a leading legal practice management platform trusted by over 500 law firms worldwide. Our comprehensive suite includes case management, client portals, document automation, time tracking, and billing solutions designed specifically for legal professionals. Founded by former attorneys and legal technology experts, we understand the unique challenges facing modern law firms. Our mission is to streamline legal workflows, enhance client communication, and ensure regulatory compliance while maximizing profitability. - 500+ Law Firms - 50K+ Cases Managed - 99.9% Uptime SLA Our Core Values Security First: Bank-level encryption and compliance with legal industry standards Client-Centric: Enhancing attorney-client relationships through better communication', 'About Us - Advocate SaaS Legal Practice Management', 'Learn about Advocate SaaS, the leading platform trusted by 500+ law firms for comprehensive legal practice management solutions.', 1, 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(2, 'Privacy Policy', 'privacy-policy', 'Privacy Policy Your privacy and client confidentiality are paramount. This policy explains how we protect your legal data with industry-leading security measures. Legal Data Protection We collect and protect the following information with bank-level encryption: - Case information and legal documents (AES-256 encrypted) - Client contact and billing information (PCI DSS compliant) - Attorney-client privileged communications (End-to-end encrypted) - Time tracking and billing records (SOC 2 Type II certified) Compliance & Security Our security measures include: - HIPAA and GDPR compliance for sensitive data - Multi-factor authentication and role-based access - Regular security audits and penetration testing - 24/7 security monitoring and incident response', 'Privacy Policy - Advocate SaaS Legal Data Protection', 'Read our comprehensive privacy policy detailing how Advocate SaaS protects legal data with bank-level encryption and industry compliance.', 1, 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(3, 'Terms of Service', 'terms-of-service', 'Terms of Service Please read these terms carefully before using our comprehensive legal practice management services. Service Description Advocate SaaS provides comprehensive legal practice management services, including: - Case management and workflow automation - Secure client portal and communication tools - Document management with version control - Time tracking, billing, and payment processing - Court calendar integration and deadline management Professional Responsibilities As legal professionals, you are responsible for: - Maintaining attorney-client privilege and confidentiality - Ensuring compliance with local bar association rules - Proper case documentation and record keeping', 'Terms of Service - Advocate SaaS Legal Platform', 'Read our terms of service for Advocate SaaS legal practice management platform with 99.9% uptime guarantee.', 1, 3, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(4, 'Contact Us', 'contact-us', 'Contact Our Legal Technology Experts Need help transforming your legal practice? Get in touch with our specialized support team Get Expert Consultation Email Support: support@advocatesaas.com 24/7 legal practice support with 2-hour response time Phone Consultation: +1 234 567 890 Speak with legal technology specialists Schedule a Demo See how Advocate SaaS can transform your legal practice with a personalized demonstration. - 30 min Demo Duration - Free, No Cost', 'Contact Us - Advocate SaaS Legal Technology Support', 'Contact Advocate SaaS legal technology experts for 24/7 support, consultation, and personalized demos. Transform your practice today.', 1, 4, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(5, 'FAQ', 'faq', 'Frequently Asked Questions Find answers to common questions about legal practice management and our platform Security & Compliance Is client data secure and compliant with legal standards? Yes, we maintain the highest security standards with AES-256 encryption, SOC 2 Type II certification, and compliance with HIPAA, GDPR, and state bar association requirements. How do you protect attorney-client privilege? Our platform is designed with legal privilege in mind. All communications are end-to-end encrypted, access is role-based, and we maintain detailed audit logs. Billing & Time Tracking Can I track billable hours and generate invoices? Absolutely! Our AI-powered time tracking captures billable hours automatically, categorizes activities, and generates professional invoices. Does it integrate with accounting software? Yes, Advocate SaaS integrates with QuickBooks, Xero, and other major accounting platforms.', 'FAQ - Advocate SaaS Legal Practice Management Help', 'Find comprehensive answers about security, billing, case management, and legal compliance for Advocate SaaS platform.', 1, 5, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(6, 'Refund Policy', 'refund-policy', 'Refund Policy We stand behind our legal practice management platform with a comprehensive satisfaction guarantee and transparent refund policy. 30-Day Money Back Guarantee We offer a 30-day money back guarantee for all legal practice management plans. If Advocate SaaS doesn\'t meet your firm\'s needs, we\'ll refund your payment in full with no questions asked. Eligible Refunds Full refunds are available for: - Monthly and annual subscription plans (within 30 days) - Premium features and add-on modules - Setup and onboarding services Simple Refund Process 1. Contact Support: Email support@advocatesaas.com within 30 days 2. Quick Processing: We process refund requests within 24 hours 3. Receive Refund: Funds returned within 3-5 business days', 'Refund Policy - Advocate SaaS 30-Day Guarantee', 'Learn about our 30-day money-back guarantee and refund policy for Advocate SaaS legal practice management services.', 1, 6, '2026-03-13 01:40:42', '2026-03-13 01:40:42');

-- --------------------------------------------------------

--
-- Table structure for table `landing_page_settings`
--

CREATE TABLE `landing_page_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_name` varchar(255) DEFAULT 'Advocate',
  `contact_email` varchar(255) DEFAULT 'support@advocate.com',
  `contact_phone` varchar(255) DEFAULT '+1 (555) 123-4567',
  `contact_address` varchar(255) DEFAULT 'San Francisco, CA',
  `config_sections` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`config_sections`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `landing_page_settings`
--

INSERT INTO `landing_page_settings` (`id`, `company_name`, `contact_email`, `contact_phone`, `contact_address`, `config_sections`, `created_at`, `updated_at`) VALUES
(1, 'Advocate SaaS', 'support@advocate.com', '+1 234 567 890', '123 Main Street, New York, USA', '{\"sections\":[{\"key\":\"header\",\"transparent\":false,\"background_color\":\"#ffffff\",\"text_color\":\"#1f2937\",\"button_style\":\"gradient\"},{\"key\":\"hero\",\"title\":\"Complete Legal Case Management Solution\",\"subtitle\":\"Streamline your law firm operations with comprehensive case, client, and document management.\",\"announcement_text\":\"\\u2696\\ufe0f New: Advanced Court Calendar Integration\",\"primary_button_text\":\"Start Free Trial\",\"secondary_button_text\":\"Login\",\"image\":\"\\/public\\/screenshots\\/a-advocate-saas-pic.png\",\"background_color\":\"#f1f5f9\",\"text_color\":\"#1f2937\",\"layout\":\"image-right\",\"height\":600,\"stats\":[{\"value\":\"500+\",\"label\":\"Law Firms\"},{\"value\":\"25+\",\"label\":\"Countries\"},{\"value\":\"98%\",\"label\":\"Client Satisfaction\"}],\"card\":{\"name\":\"Sarah Mitchell\",\"title\":\"Senior Partner\",\"company\":\"Mitchell & Associates\",\"initials\":\"SM\"}},{\"key\":\"features\",\"title\":\"Comprehensive Legal Practice Management\",\"description\":\"Everything you need to manage cases, clients, and legal operations efficiently.\",\"background_color\":\"#ffffff\",\"layout\":\"grid\",\"columns\":3,\"image\":\"\",\"show_icons\":true,\"features_list\":[{\"title\":\"Case Management\",\"description\":\"Organize and track all your legal cases in one place.\",\"icon\":\"briefcase\"},{\"title\":\"Client Portal\",\"description\":\"Secure client communication and document sharing.\",\"icon\":\"users\"},{\"title\":\"Time Tracking & Billing\",\"description\":\"Automated time tracking with integrated billing system.\",\"icon\":\"clock\"}]},{\"key\":\"screenshots\",\"title\":\"See Advocate SaaS in Action\",\"subtitle\":\"Explore our intuitive interface designed to streamline your legal practice operations.\",\"screenshots_list\":[{\"src\":\"\\/public\\/screenshots\\/a-advocate-saas-pic.png\",\"alt\":\"Advocate SaaS Dashboard Overview\",\"title\":\"Dashboard Overview\",\"description\":\"Complete legal practice management dashboard with case overview and analytics\"},{\"src\":\"\\/public\\/screenshots\\/client-advocate-saas-pic.png\",\"alt\":\"Advocate SaaS Client Management\",\"title\":\"Client Management\",\"description\":\"Comprehensive client database with contact information and case history\"},{\"src\":\"\\/public\\/screenshots\\/b-advocate-saas-pic.png\",\"alt\":\"Advocate SaaS Superadmin Plan Management Interface\",\"title\":\"Plan Management\",\"description\":\"Comprehensive subscription plan management from superadmin dashboard\"},{\"src\":\"\\/public\\/screenshots\\/c-advocate-saas-pic.png\",\"alt\":\"Advocate SaaS Multi-Language Management Interface\",\"title\":\"Language Management\",\"description\":\"Comprehensive multi-language support and localization settings\"},{\"src\":\"\\/public\\/screenshots\\/j-advocate-saas-pic.png\",\"alt\":\"Advocate SaaS Company Settings Interface\",\"title\":\"Company Settings\",\"description\":\"Comprehensive company configuration and system settings management\"},{\"src\":\"\\/public\\/screenshots\\/g-advocate-saas-pic.png\",\"alt\":\"Advocate SaaS Invoice Management System\",\"title\":\"Invoice Management\",\"description\":\"Professional invoice generation and billing management system\"}]},{\"key\":\"why_choose_us\",\"title\":\"Why Choose Advocate SaaS?\",\"subtitle\":\"We\'re the trusted legal practice management solution.\",\"reasons\":[{\"title\":\"Quick Implementation\",\"description\":\"Get your law firm up and running in under 24 hours.\",\"icon\":\"clock\"},{\"title\":\"Legal Expertise\",\"description\":\"Built by legal professionals for legal professionals.\",\"icon\":\"users\"}],\"stats\":[{\"value\":\"500+\",\"label\":\"Law Firms\",\"color\":\"blue\"},{\"value\":\"98%\",\"label\":\"Client Satisfaction\",\"color\":\"green\"}]},{\"key\":\"about\",\"title\":\"About Advocate SaaS\",\"description\":\"We are passionate about transforming legal practice management.\",\"story_title\":\"Empowering Legal Professionals Since 2020\",\"story_content\":\"Founded by legal professionals and technology experts, Advocate SaaS was born from the need for efficient legal practice management.\",\"image\":\"\",\"background_color\":\"#f1f5f9\",\"layout\":\"image-right\",\"stats\":[{\"value\":\"4+ Years\",\"label\":\"Experience\",\"color\":\"blue\"},{\"value\":\"500+\",\"label\":\"Law Firms\",\"color\":\"green\"},{\"value\":\"25+\",\"label\":\"Countries\",\"color\":\"purple\"}]},{\"key\":\"team\",\"title\":\"Meet Our Team\",\"subtitle\":\"We\'re a diverse team of innovators and problem-solvers.\",\"cta_title\":\"Want to Join Our Team?\",\"cta_description\":\"We\'re always looking for talented individuals.\",\"cta_button_text\":\"View Open Positions\",\"members\":[{\"name\":\"Sarah Johnson\",\"role\":\"CEO & Founder\",\"bio\":\"Former legal tech executive with 15+ years experience.\",\"image\":\"\",\"linkedin\":\"#\",\"email\":\"sarah@advocatesaas.com\"},{\"name\":\"Michael Rodriguez\",\"role\":\"CTO & Co-Founder\",\"bio\":\"Full-stack developer specializing in legal software architecture and SaaS platforms.\",\"image\":\"\",\"linkedin\":\"#\",\"email\":\"michael@advocatesaas.com\"},{\"name\":\"Emily Chen\",\"role\":\"Head of Legal Operations\",\"bio\":\"Licensed attorney with expertise in case management and legal workflow optimization.\",\"image\":\"\",\"linkedin\":\"#\",\"email\":\"emily@advocatesaas.com\"},{\"name\":\"David Thompson\",\"role\":\"Lead Product Manager\",\"bio\":\"Product strategist focused on legal practice management and client experience design.\",\"image\":\"\",\"linkedin\":\"#\",\"email\":\"david@advocatesaas.com\"}]},{\"key\":\"testimonials\",\"title\":\"What Our Clients Say\",\"subtitle\":\"Don\'t just take our word for it.\",\"trust_title\":\"Trusted by Law Firms Worldwide\",\"trust_stats\":[{\"value\":\"4.9\\/5\",\"label\":\"Average Rating\",\"color\":\"blue\"},{\"value\":\"500+\",\"label\":\"Law Firms\",\"color\":\"green\"}],\"testimonials\":[{\"name\":\"Michael Rodriguez\",\"role\":\"Managing Partner\",\"company\":\"Rodriguez Law Group\",\"content\":\"Advocate SaaS has transformed our legal practice operations completely.\",\"rating\":5}]},{\"key\":\"plans\",\"title\":\"Choose Your Plan\",\"subtitle\":\"Start with our free plan and upgrade as you grow.\",\"faq_text\":\"Have questions about our plans? Contact our sales team\"},{\"key\":\"faq\",\"title\":\"Frequently Asked Questions\",\"subtitle\":\"Got questions? We\'ve got answers.\",\"cta_text\":\"Still have questions?\",\"button_text\":\"Contact Support\",\"faqs\":[{\"question\":\"How does Advocate SaaS help law firms?\",\"answer\":\"Advocate SaaS provides comprehensive case management, client billing, document management, and legal research tools in one platform.\"}]},{\"key\":\"newsletter\",\"title\":\"Stay Updated with Advocate SaaS\",\"subtitle\":\"Get the latest legal tech updates and practice management tips.\",\"privacy_text\":\"No spam, unsubscribe at any time.\",\"benefits\":[{\"icon\":\"\\u2696\\ufe0f\",\"title\":\"Legal Tech Updates\",\"description\":\"Latest legal technology features and improvements\"}]},{\"key\":\"contact\",\"title\":\"Get in Touch\",\"subtitle\":\"Have questions about Advocate SaaS? We\'d love to hear from you.\",\"form_title\":\"Send us a Message\",\"info_title\":\"Contact Information\",\"info_description\":\"We\'re here to help and answer any question you might have.\",\"layout\":\"split\",\"background_color\":\"#f1f5f9\"},{\"key\":\"footer\",\"description\":\"Transforming legal practice management with innovative technology solutions.\",\"newsletter_title\":\"Stay Updated\",\"newsletter_subtitle\":\"Join our newsletter for updates\",\"links\":{\"product\":[{\"name\":\"Features\",\"href\":\"#features\"},{\"name\":\"Pricing\",\"href\":\"#pricing\"}],\"company\":[{\"name\":\"About Us\",\"href\":\"#about\"},{\"name\":\"Contact\",\"href\":\"#contact\"}],\"support\":[{\"name\":\"Help Center\",\"href\":\"#help\"},{\"name\":\"Documentation\",\"href\":\"#docs\"},{\"name\":\"Contact Support\",\"href\":\"#support\"}],\"legal\":[{\"name\":\"Privacy Policy\",\"href\":\"#privacy\"},{\"name\":\"Terms of Service\",\"href\":\"#terms\"}]},\"social_links\":[{\"name\":\"Facebook\",\"icon\":\"Facebook\",\"href\":\"#\"},{\"name\":\"Twitter\",\"icon\":\"Twitter\",\"href\":\"#\"}],\"section_titles\":{\"product\":\"Product\",\"company\":\"Company\",\"support\":\"Support\",\"legal\":\"Legal\"}}],\"theme\":{\"primary_color\":\"#10b77f\",\"secondary_color\":\"#ffffff\",\"accent_color\":\"#f8fafc\",\"logo_light\":\"\",\"logo_dark\":\"\",\"favicon\":\"\"},\"seo\":{\"meta_title\":\"Legal Case Management System - Complete Law Firm Solution\",\"meta_description\":\"Comprehensive legal case management software for law firms. Manage cases, clients, documents, billing, and court schedules in one platform.\",\"meta_keywords\":\"legal case management, law firm software, case management system, legal billing, court calendar, document management\"},\"custom_css\":\"\",\"custom_js\":\"\",\"section_order\":[\"header\",\"hero\",\"features\",\"screenshots\",\"why_choose_us\",\"about\",\"team\",\"testimonials\",\"plans\",\"faq\",\"newsletter\",\"contact\",\"footer\"],\"section_visibility\":{\"header\":true,\"hero\":true,\"features\":true,\"screenshots\":true,\"why_choose_us\":true,\"about\":true,\"team\":true,\"testimonials\":true,\"plans\":true,\"faq\":true,\"newsletter\":true,\"contact\":true,\"footer\":true}}', '2026-03-13 01:41:10', '2026-03-13 01:41:10');

-- --------------------------------------------------------

--
-- Table structure for table `legal_precedents`
--

CREATE TABLE `legal_precedents` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `case_name` varchar(255) NOT NULL,
  `citation` varchar(255) NOT NULL,
  `jurisdiction` varchar(255) NOT NULL,
  `summary` text NOT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `relevance_score` int(11) NOT NULL DEFAULT 5,
  `decision_date` date DEFAULT NULL,
  `court_level` varchar(255) DEFAULT NULL,
  `key_points` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`key_points`)),
  `status` enum('active','overruled','questioned','archived') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `login_histories`
--

CREATE TABLE `login_histories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip` varchar(45) NOT NULL,
  `date` date NOT NULL,
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`details`)),
  `type` varchar(50) NOT NULL DEFAULT 'login',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `login_histories`
--

INSERT INTO `login_histories` (`id`, `user_id`, `ip`, `date`, `details`, `type`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 1, '160.191.83.148', '2026-03-13', '{\"country\":\"Bangladesh\",\"countryCode\":\"BD\",\"region\":\"F\",\"regionName\":\"Rangpur Division\",\"city\":\"Lalmonirhat\",\"zip\":\"\",\"lat\":25.9172,\"lon\":89.446,\"timezone\":\"Asia\\/Dhaka\",\"isp\":\"Kloud Technologies Limited\",\"org\":\"Alawaf Technologies Limited\",\"as\":\"AS139904 Kloud Technologies Limited\",\"query\":\"160.191.83.148\",\"browser_name\":\"Chrome\",\"os_name\":\"Windows\",\"browser_language\":\"en\",\"device_type\":\"desktop\",\"status\":\"success\",\"referrer_host\":\"mcw24.top\",\"referrer_path\":\"\\/login\"}', 'superadmin', 1, '2026-03-13 01:41:55', '2026-03-13 01:41:55');

-- --------------------------------------------------------

--
-- Table structure for table `media`
--

CREATE TABLE `media` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL,
  `uuid` char(36) DEFAULT NULL,
  `collection_name` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `mime_type` varchar(255) DEFAULT NULL,
  `disk` varchar(255) NOT NULL,
  `conversions_disk` varchar(255) DEFAULT NULL,
  `size` bigint(20) UNSIGNED NOT NULL,
  `manipulations` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`manipulations`)),
  `custom_properties` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`custom_properties`)),
  `generated_conversions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`generated_conversions`)),
  `responsive_images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`responsive_images`)),
  `order_column` int(10) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `media_items`
--

CREATE TABLE `media_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `message_id` varchar(255) NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `sender_id` bigint(20) UNSIGNED NOT NULL,
  `recipient_id` bigint(20) UNSIGNED DEFAULT NULL,
  `conversation_id` bigint(20) UNSIGNED DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `content` text NOT NULL,
  `message_type` enum('direct','group','case','announcement') NOT NULL DEFAULT 'direct',
  `priority` enum('low','normal','high','urgent') NOT NULL DEFAULT 'normal',
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `read_at` timestamp NULL DEFAULT NULL,
  `attachments` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`attachments`)),
  `case_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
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
(4, '2025_01_27_084150_create_landing_page_settings_table', 1),
(5, '2025_01_27_120000_create_client_billing_currencies_table', 1),
(6, '2025_01_28_000001_create_client_types_table', 1),
(7, '2025_01_28_000001_create_webhooks_table', 1),
(8, '2025_01_28_000002_create_clients_table', 1),
(9, '2025_01_28_000002_create_notification_templates_table', 1),
(10, '2025_01_28_000003_create_notification_template_langs_table', 1),
(11, '2025_01_28_000004_create_client_documents_table', 1),
(12, '2025_01_28_000005_create_client_billing_info_table', 1),
(13, '2025_01_28_000007_create_company_profiles_table', 1),
(14, '2025_01_28_000008_create_practice_areas_table', 1),
(15, '2025_01_28_000009_create_company_settings_table', 1),
(16, '2025_01_28_000010_create_case_documents_table', 1),
(17, '2025_01_28_000011_create_case_notes_table', 1),
(18, '2025_01_28_add_advocate_fields_to_company_profiles_table', 1),
(19, '2025_01_29_000001_create_case_types_table', 1),
(20, '2025_01_29_000002_create_case_statuses_table', 1),
(21, '2025_01_29_000003_create_cases_table', 1),
(22, '2025_01_29_000004_create_case_timelines_table', 1),
(23, '2025_01_29_000005_create_case_team_members_table', 1),
(24, '2025_01_30_000001_add_case_ids_to_case_notes_table', 1),
(25, '2025_01_30_000002_add_case_id_to_case_documents_table', 1),
(26, '2025_01_30_000002_create_newsletter_subscriptions_table', 1),
(27, '2025_01_30_000003_create_document_types_table', 1),
(28, '2025_01_30_000004_add_document_type_id_to_case_documents_table', 1),
(29, '2025_01_30_000005_add_document_type_id_to_client_documents_table', 1),
(30, '2025_01_30_000006_create_event_types_table', 1),
(31, '2025_01_30_000007_add_event_type_id_to_case_timelines_table', 1),
(32, '2025_01_30_000008_create_courts_table', 1),
(33, '2025_01_30_000009_create_judges_table', 1),
(34, '2025_01_30_000010_create_hearing_types_table', 1),
(35, '2025_01_30_000011_create_court_types_table', 1),
(36, '2025_01_30_000012_add_court_type_id_to_courts_table', 1),
(37, '2025_01_30_000013_create_hearings_table', 1),
(38, '2025_01_30_000014_create_hearing_notifications_table', 1),
(39, '2025_01_31_000001_create_document_categories_table', 1),
(40, '2025_01_31_000002_create_documents_table', 1),
(41, '2025_01_31_000002_remove_user_id_from_notification_templates_table', 1),
(42, '2025_01_31_000005_create_document_versions_table', 1),
(43, '2025_01_31_000006_create_document_comments_table', 1),
(44, '2025_01_31_000007_create_document_permissions_table', 1),
(45, '2025_01_31_000009_create_research_projects_table', 1),
(46, '2025_01_31_000010_create_research_sources_table', 1),
(47, '2025_01_31_000011_create_research_categories_table', 1),
(48, '2025_01_31_000012_create_knowledge_articles_table', 1),
(49, '2025_01_31_000013_create_legal_precedents_table', 1),
(50, '2025_01_31_000014_create_research_notes_table', 1),
(51, '2025_01_31_000015_create_research_citations_table', 1),
(52, '2025_01_31_000016_create_research_types_table', 1),
(53, '2025_01_31_000017_add_research_type_id_to_research_projects_table', 1),
(54, '2025_01_31_000018_remove_research_type_from_research_projects_table', 1),
(55, '2025_01_31_000019_remove_assigned_to_from_research_projects_table', 1),
(56, '2025_01_31_000020_create_tasks_table', 1),
(57, '2025_01_31_000021_create_task_types_table', 1),
(58, '2025_01_31_000022_create_task_statuses_table', 1),
(59, '2025_01_31_000023_create_workflows_table', 1),
(60, '2025_01_31_000026_create_task_comments_table', 1),
(61, '2025_01_31_000027_add_foreign_keys_to_tasks_table', 1),
(62, '2025_01_31_000030_add_google_calendar_fields_to_tasks_table', 1),
(63, '2025_01_31_000030_create_dashboards_table', 1),
(64, '2025_01_31_000031_add_google_calendar_to_hearings_table', 1),
(65, '2025_01_31_000032_add_google_calendar_to_cases_table', 1),
(66, '2025_01_31_000033_add_google_calendar_to_case_timelines_table', 1),
(67, '2025_01_31_000034_add_google_calendar_to_case_team_members_table', 1),
(68, '2025_02_01_000001_create_compliance_categories_table', 1),
(69, '2025_02_01_000002_create_compliance_frequencies_table', 1),
(70, '2025_02_01_000003_create_compliance_requirements_table', 1),
(71, '2025_02_01_000004_create_professional_licenses_table', 1),
(72, '2025_02_01_000005_create_regulatory_bodies_table', 1),
(73, '2025_02_01_000006_create_cle_tracking_table', 1),
(74, '2025_02_01_000006_create_risk_categories_table', 1),
(75, '2025_02_01_000007_create_risk_assessments_table', 1),
(76, '2025_02_01_000008_create_audit_types_table', 1),
(77, '2025_02_01_000009_create_compliance_audits_table', 1),
(78, '2025_02_02_000001_create_time_entries_table', 1),
(79, '2025_02_02_000002_create_billing_rates_table', 1),
(80, '2025_02_02_000003_create_expense_categories_table', 1),
(81, '2025_02_02_000004_create_fee_types_table', 1),
(82, '2025_02_02_000005_create_expenses_table', 1),
(83, '2025_02_02_000006_create_fee_structures_table', 1),
(84, '2025_02_02_000007_create_invoices_table', 1),
(85, '2025_02_02_000008_create_payments_table', 1),
(86, '2025_02_02_000009_add_partial_paid_status_to_invoices', 1),
(87, '2025_02_03_000001_add_line_items_to_invoices_table', 1),
(88, '2025_02_03_000001_create_messages_table', 1),
(89, '2025_02_03_000002_add_invoice_id_to_time_entries_table', 1),
(90, '2025_02_03_000002_create_conversations_table', 1),
(91, '2025_02_03_000003_add_client_id_to_time_entries_table', 1),
(92, '2025_02_03_000004_add_tax_rate_to_clients_table', 1),
(93, '2025_02_04_000001_add_court_id_to_cases_table', 1),
(94, '2025_02_04_000001_add_invoice_id_to_expenses_table', 1),
(95, '2025_02_04_000002_add_billing_rate_type_to_time_entries_table', 1),
(96, '2025_05_25_000000_create_permission_tables', 1),
(97, '2025_06_18_000001_create_plans_table', 1),
(98, '2025_06_18_000004_add_plan_id_and_current_business_foreign_key', 1),
(99, '2025_06_18_105755_create_settings_table', 1),
(100, '2025_06_19_051735_create_coupons_table', 1),
(101, '2025_06_19_084856_create_plan_requests_table', 1),
(102, '2025_06_19_085023_create_plan_orders_table', 1),
(103, '2025_06_20_044143_create_referral_settings_table', 1),
(104, '2025_06_20_044158_create_referrals_table', 1),
(105, '2025_06_20_044206_create_payout_requests_table', 1),
(106, '2025_06_24_044208_create_currencies_table', 1),
(107, '2025_06_26_100501_create_payment_settings_table', 1),
(108, '2025_06_27_053245_create_media_table', 1),
(109, '2025_06_27_060535_create_media_items_table', 1),
(110, '2025_06_27_115807_create_email_templates_table', 1),
(111, '2025_06_27_115820_create_email_template_langs_table', 1),
(112, '2025_06_27_115828_create_user_email_templates_table', 1),
(113, '2025_07_02_094334_create_landing_page_custom_pages_table', 1),
(114, '2025_07_22_055549_create_contacts_table', 1),
(115, '2025_08_11_085531_add_payment_token_to_invoices_table', 1),
(116, '2025_08_11_100312_add_duration_to_plan_requests_table', 1),
(117, '2025_09_24_054122_add_transaction_fields_to_payments_table', 1),
(118, '2025_10_06_083650_create_login_histories_table', 1),
(119, '2025_10_31_062020_create_user_notification_templates_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(2, 'App\\Models\\User', 2),
(4, 'App\\Models\\User', 3),
(4, 'App\\Models\\User', 4);

-- --------------------------------------------------------

--
-- Table structure for table `newsletter_subscriptions`
--

CREATE TABLE `newsletter_subscriptions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(255) NOT NULL,
  `subscribed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `unsubscribed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notification_templates`
--

CREATE TABLE `notification_templates` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'slack',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notification_templates`
--

INSERT INTO `notification_templates` (`id`, `name`, `type`, `created_at`, `updated_at`) VALUES
(1, 'New Case', 'slack', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(2, 'New Client', 'slack', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(3, 'New Task', 'slack', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(4, 'New Hearing', 'slack', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(5, 'New Invoice', 'slack', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(6, 'Invoice Sent', 'slack', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(7, 'New Court', 'slack', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(8, 'New Judge', 'slack', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(9, 'New License', 'slack', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(10, 'New Regulatory Body', 'slack', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(11, 'New CLE Record', 'slack', '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(12, 'Team Member Created', 'slack', '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(13, 'New Case', 'twilio', '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(14, 'New Client', 'twilio', '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(15, 'New Hearing', 'twilio', '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(16, 'New Invoice', 'twilio', '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(17, 'Invoice Sent', 'twilio', '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(18, 'New Court', 'twilio', '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(19, 'New Judge', 'twilio', '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(20, 'New Regulatory Body', 'twilio', '2026-03-13 01:40:42', '2026-03-13 01:40:42');

-- --------------------------------------------------------

--
-- Table structure for table `notification_template_langs`
--

CREATE TABLE `notification_template_langs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `parent_id` bigint(20) UNSIGNED NOT NULL,
  `lang` varchar(10) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notification_template_langs`
--

INSERT INTO `notification_template_langs` (`id`, `parent_id`, `lang`, `title`, `content`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 1, 'en', 'New Case Created: {case_number}', 'A new case \"{case_number}\" has been created for client {client_name}. Case type: {case_type}. Created by: {created_by}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(2, 1, 'es', 'Nuevo caso creado: {case_number}', 'Se ha creado un nuevo caso \"{case_number}\" para el cliente {client_name}. Tipo de caso: {case_type}. Creado por: {created_by}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(3, 1, 'ar', 'تم إنشاء قضية جديدة: {case_number}', 'تم إنشاء قضية جديدة \"{case_number}\" للعميل {client_name}. نوع القضية: {case_type}. تم الإنشاء بواسطة: {created_by}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(4, 1, 'da', 'Ny sag oprettet: {case_number}', 'En ny sag \"{case_number}\" er blevet oprettet for klienten {client_name}. Sagstype: {case_type}. Oprettet af: {created_by}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(5, 1, 'de', 'Neuer Fall erstellt: {case_number}', 'Ein neuer Fall \"{case_number}\" wurde für den Kunden {client_name} erstellt. Falltyp: {case_type}. Erstellt von: {created_by}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(6, 1, 'fr', 'Nouveau dossier créé : {case_number}', 'Un nouveau dossier \"{case_number}\" a été créé pour le client {client_name}. Type de dossier : {case_type}. Créé par : {created_by}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(7, 1, 'he', 'נוצר תיק חדש: {case_number}', 'נוצר תיק חדש \"{case_number}\" עבור הלקוח {client_name}. סוג תיק: {case_type}. נוצר על ידי: {created_by}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(8, 1, 'it', 'Nuovo caso creato: {case_number}', 'È stato creato un nuovo caso \"{case_number}\" per il cliente {client_name}. Tipo di caso: {case_type}. Creato da: {created_by}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(9, 1, 'ja', '新しい案件が作成されました: {case_number}', 'クライアント {client_name} のために新しい案件「{case_number}」が作成されました。案件の種類: {case_type}。作成者: {created_by}。', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(10, 1, 'nl', 'Nieuwe zaak aangemaakt: {case_number}', 'Er is een nieuwe zaak \"{case_number}\" aangemaakt voor klant {client_name}. Zaaktype: {case_type}. Aangemaakt door: {created_by}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(11, 1, 'pl', 'Nowa sprawa utworzona: {case_number}', 'Utworzono nową sprawę \"{case_number}\" dla klienta {client_name}. Typ sprawy: {case_type}. Utworzył: {created_by}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(12, 1, 'pt', 'Novo caso criado: {case_number}', 'Um novo caso \"{case_number}\" foi criado para o cliente {client_name}. Tipo de caso: {case_type}. Criado por: {created_by}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(13, 1, 'pt-BR', 'Novo caso criado: {case_number}', 'Um novo caso \"{case_number}\" foi criado para o cliente {client_name}. Tipo de caso: {case_type}. Criado por: {created_by}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(14, 1, 'ru', 'Создано новое дело: {case_number}', 'Создано новое дело \"{case_number}\" для клиента {client_name}. Тип дела: {case_type}. Создано пользователем: {created_by}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(15, 1, 'tr', 'Yeni Dava Oluşturuldu: {case_number}', '\"{case_number}\" adlı yeni dava, {client_name} müşterisi için oluşturuldu. Dava türü: {case_type}. Oluşturan: {created_by}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(16, 1, 'zh', '已创建新案件: {case_number}', '为客户 {client_name} 创建了新案件“{case_number}”。案件类型: {case_type}。创建者: {created_by}。', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(17, 1, 'en', 'New Case Created: {case_number}', 'A new case \"{case_number}\" has been created for client {client_name}. Case type: {case_type}. Created by: {created_by}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(18, 1, 'es', 'Nuevo caso creado: {case_number}', 'Se ha creado un nuevo caso \"{case_number}\" para el cliente {client_name}. Tipo de caso: {case_type}. Creado por: {created_by}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(19, 1, 'ar', 'تم إنشاء قضية جديدة: {case_number}', 'تم إنشاء قضية جديدة \"{case_number}\" للعميل {client_name}. نوع القضية: {case_type}. تم الإنشاء بواسطة: {created_by}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(20, 1, 'da', 'Ny sag oprettet: {case_number}', 'En ny sag \"{case_number}\" er blevet oprettet for klienten {client_name}. Sagstype: {case_type}. Oprettet af: {created_by}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(21, 1, 'de', 'Neuer Fall erstellt: {case_number}', 'Ein neuer Fall \"{case_number}\" wurde für den Kunden {client_name} erstellt. Falltyp: {case_type}. Erstellt von: {created_by}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(22, 1, 'fr', 'Nouveau dossier créé : {case_number}', 'Un nouveau dossier \"{case_number}\" a été créé pour le client {client_name}. Type de dossier : {case_type}. Créé par : {created_by}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(23, 1, 'he', 'נוצר תיק חדש: {case_number}', 'נוצר תיק חדש \"{case_number}\" עבור הלקוח {client_name}. סוג תיק: {case_type}. נוצר על ידי: {created_by}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(24, 1, 'it', 'Nuovo caso creato: {case_number}', 'È stato creato un nuovo caso \"{case_number}\" per il cliente {client_name}. Tipo di caso: {case_type}. Creato da: {created_by}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(25, 1, 'ja', '新しい案件が作成されました: {case_number}', 'クライアント {client_name} のために新しい案件「{case_number}」が作成されました。案件の種類: {case_type}。作成者: {created_by}。', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(26, 1, 'nl', 'Nieuwe zaak aangemaakt: {case_number}', 'Er is een nieuwe zaak \"{case_number}\" aangemaakt voor klant {client_name}. Zaaktype: {case_type}. Aangemaakt door: {created_by}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(27, 1, 'pl', 'Nowa sprawa utworzona: {case_number}', 'Utworzono nową sprawę \"{case_number}\" dla klienta {client_name}. Typ sprawy: {case_type}. Utworzył: {created_by}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(28, 1, 'pt', 'Novo caso criado: {case_number}', 'Um novo caso \"{case_number}\" foi criado para o cliente {client_name}. Tipo de caso: {case_type}. Criado por: {created_by}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(29, 1, 'pt-BR', 'Novo caso criado: {case_number}', 'Um novo caso \"{case_number}\" foi criado para o cliente {client_name}. Tipo de caso: {case_type}. Criado por: {created_by}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(30, 1, 'ru', 'Создано новое дело: {case_number}', 'Создано новое дело \"{case_number}\" для клиента {client_name}. Тип дела: {case_type}. Создано пользователем: {created_by}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(31, 1, 'tr', 'Yeni Dava Oluşturuldu: {case_number}', '\"{case_number}\" adlı yeni dava, {client_name} müşterisi için oluşturuldu. Dava türü: {case_type}. Oluşturan: {created_by}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(32, 1, 'zh', '已创建新案件: {case_number}', '为客户 {client_name} 创建了新案件“{case_number}”。案件类型: {case_type}。创建者: {created_by}。', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(33, 2, 'en', 'New Client Added: {client_name}', 'A new client \"{client_name}\" has been added to the system. Client type: {client_type}. Email: {email}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(34, 2, 'es', 'Nuevo cliente agregado: {client_name}', 'Se ha agregado un nuevo cliente \"{client_name}\" al sistema. Tipo de cliente: {client_type}. Correo electrónico: {email}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(35, 2, 'ar', 'تمت إضافة عميل جديد: {client_name}', 'تمت إضافة عميل جديد \"{client_name}\" إلى النظام. نوع العميل: {client_type}. البريد الإلكتروني: {email}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(36, 2, 'da', 'Ny kunde tilføjet: {client_name}', 'En ny kunde \"{client_name}\" er blevet tilføjet til systemet. Kundetype: {client_type}. E-mail: {email}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(37, 2, 'de', 'Neuer Kunde hinzugefügt: {client_name}', 'Ein neuer Kunde \"{client_name}\" wurde dem System hinzugefügt. Kundentyp: {client_type}. E-Mail: {email}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(38, 2, 'fr', 'Nouveau client ajouté : {client_name}', 'Un nouveau client \"{client_name}\" a été ajouté au système. Type de client : {client_type}. E-mail : {email}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(39, 2, 'he', 'נוסף לקוח חדש: {client_name}', 'נוסף לקוח חדש \"{client_name}\" למערכת. סוג לקוח: {client_type}. דוא\"ל: {email}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(40, 2, 'it', 'Nuovo cliente aggiunto: {client_name}', 'È stato aggiunto un nuovo cliente \"{client_name}\" al sistema. Tipo di cliente: {client_type}. Email: {email}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(41, 2, 'ja', '新しいクライアントが追加されました: {client_name}', '新しいクライアント「{client_name}」がシステムに追加されました。クライアントの種類: {client_type}。メール: {email}。', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(42, 2, 'nl', 'Nieuwe klant toegevoegd: {client_name}', 'Een nieuwe klant \"{client_name}\" is toegevoegd aan het systeem. Klanttype: {client_type}. E-mail: {email}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(43, 2, 'pl', 'Dodano nowego klienta: {client_name}', 'Nowy klient \"{client_name}\" został dodany do systemu. Typ klienta: {client_type}. E-mail: {email}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(44, 2, 'pt', 'Novo cliente adicionado: {client_name}', 'Um novo cliente \"{client_name}\" foi adicionado ao sistema. Tipo de cliente: {client_type}. E-mail: {email}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(45, 2, 'pt-BR', 'Novo cliente adicionado: {client_name}', 'Um novo cliente \"{client_name}\" foi adicionado ao sistema. Tipo de cliente: {client_type}. E-mail: {email}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(46, 2, 'ru', 'Добавлен новый клиент: {client_name}', 'В систему добавлен новый клиент \"{client_name}\". Тип клиента: {client_type}. Электронная почта: {email}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(47, 2, 'tr', 'Yeni Müşteri Eklendi: {client_name}', 'Sisteme yeni bir müşteri \"{client_name}\" eklendi. Müşteri türü: {client_type}. E-posta: {email}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(48, 2, 'zh', '已添加新客户: {client_name}', '系统中已添加新客户“{client_name}”。客户类型: {client_type}。电子邮件: {email}。', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(49, 2, 'en', 'New Client Added: {client_name}', 'A new client \"{client_name}\" has been added to the system. Client type: {client_type}. Email: {email}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(50, 2, 'es', 'Nuevo cliente agregado: {client_name}', 'Se ha agregado un nuevo cliente \"{client_name}\" al sistema. Tipo de cliente: {client_type}. Correo electrónico: {email}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(51, 2, 'ar', 'تمت إضافة عميل جديد: {client_name}', 'تمت إضافة عميل جديد \"{client_name}\" إلى النظام. نوع العميل: {client_type}. البريد الإلكتروني: {email}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(52, 2, 'da', 'Ny kunde tilføjet: {client_name}', 'En ny kunde \"{client_name}\" er blevet tilføjet til systemet. Kundetype: {client_type}. E-mail: {email}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(53, 2, 'de', 'Neuer Kunde hinzugefügt: {client_name}', 'Ein neuer Kunde \"{client_name}\" wurde dem System hinzugefügt. Kundentyp: {client_type}. E-Mail: {email}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(54, 2, 'fr', 'Nouveau client ajouté : {client_name}', 'Un nouveau client \"{client_name}\" a été ajouté au système. Type de client : {client_type}. E-mail : {email}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(55, 2, 'he', 'נוסף לקוח חדש: {client_name}', 'נוסף לקוח חדש \"{client_name}\" למערכת. סוג לקוח: {client_type}. דוא\"ל: {email}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(56, 2, 'it', 'Nuovo cliente aggiunto: {client_name}', 'È stato aggiunto un nuovo cliente \"{client_name}\" al sistema. Tipo di cliente: {client_type}. Email: {email}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(57, 2, 'ja', '新しいクライアントが追加されました: {client_name}', '新しいクライアント「{client_name}」がシステムに追加されました。クライアントの種類: {client_type}。メール: {email}。', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(58, 2, 'nl', 'Nieuwe klant toegevoegd: {client_name}', 'Een nieuwe klant \"{client_name}\" is toegevoegd aan het systeem. Klanttype: {client_type}. E-mail: {email}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(59, 2, 'pl', 'Dodano nowego klienta: {client_name}', 'Nowy klient \"{client_name}\" został dodany do systemu. Typ klienta: {client_type}. E-mail: {email}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(60, 2, 'pt', 'Novo cliente adicionado: {client_name}', 'Um novo cliente \"{client_name}\" foi adicionado ao sistema. Tipo de cliente: {client_type}. E-mail: {email}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(61, 2, 'pt-BR', 'Novo cliente adicionado: {client_name}', 'Um novo cliente \"{client_name}\" foi adicionado ao sistema. Tipo de cliente: {client_type}. E-mail: {email}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(62, 2, 'ru', 'Добавлен новый клиент: {client_name}', 'В систему добавлен новый клиент \"{client_name}\". Тип клиента: {client_type}. Электронная почта: {email}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(63, 2, 'tr', 'Yeni Müşteri Eklendi: {client_name}', 'Sisteme yeni bir müşteri \"{client_name}\" eklendi. Müşteri türü: {client_type}. E-posta: {email}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(64, 2, 'zh', '已添加新客户: {client_name}', '系统中已添加新客户“{client_name}”。客户类型: {client_type}。电子邮件: {email}。', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(65, 3, 'en', 'New Task Assigned: {task_title}', 'You have been assigned a new task \"{task_title}\". Priority: {priority}. Due date: {due_date}. Assigned to: {assigned_to}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(66, 3, 'es', 'Nueva tarea asignada: {task_title}', 'Se te ha asignado una nueva tarea \"{task_title}\". Prioridad: {priority}. Fecha de vencimiento: {due_date}. Asignado a: {assigned_to}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(67, 3, 'ar', 'تم تعيين مهمة جديدة: {task_title}', 'تم تعيين مهمة جديدة لك بعنوان \"{task_title}\". الأولوية: {priority}. تاريخ الاستحقاق: {due_date}. تم التعيين إلى: {assigned_to}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(68, 3, 'da', 'Ny opgave tildelt: {task_title}', 'Du er blevet tildelt en ny opgave \"{task_title}\". Prioritet: {priority}. Forfaldsdato: {due_date}. Tildelt til: {assigned_to}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(69, 3, 'de', 'Neue Aufgabe zugewiesen: {task_title}', 'Ihnen wurde eine neue Aufgabe \"{task_title}\" zugewiesen. Priorität: {priority}. Fälligkeitsdatum: {due_date}. Zugewiesen an: {assigned_to}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(70, 3, 'fr', 'Nouvelle tâche attribuée : {task_title}', 'Une nouvelle tâche \"{task_title}\" vous a été attribuée. Priorité : {priority}. Date d\'échéance : {due_date}. Assigné à : {assigned_to}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(71, 3, 'he', 'הוקצתה משימה חדשה: {task_title}', 'הוקצתה לך משימה חדשה \"{task_title}\". עדיפות: {priority}. תאריך יעד: {due_date}. הוקצה ל: {assigned_to}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(72, 3, 'it', 'Nuovo compito assegnato: {task_title}', 'Ti è stato assegnato un nuovo compito \"{task_title}\". Priorità: {priority}. Scadenza: {due_date}. Assegnato a: {assigned_to}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(73, 3, 'ja', '新しいタスクが割り当てられました: {task_title}', 'あなたに新しいタスク「{task_title}」が割り当てられました。優先度: {priority}。期限: {due_date}。担当者: {assigned_to}。', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(74, 3, 'nl', 'Nieuwe taak toegewezen: {task_title}', 'Je hebt een nieuwe taak \"{task_title}\" toegewezen gekregen. Prioriteit: {priority}. Vervaldatum: {due_date}. Toegewezen aan: {assigned_to}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(75, 3, 'pl', 'Nowe zadanie przydzielone: {task_title}', 'Przydzielono Ci nowe zadanie \"{task_title}\". Priorytet: {priority}. Termin: {due_date}. Przydzielono do: {assigned_to}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(76, 3, 'pt', 'Nova tarefa atribuída: {task_title}', 'Você recebeu uma nova tarefa \"{task_title}\". Prioridade: {priority}. Data de vencimento: {due_date}. Atribuído a: {assigned_to}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(77, 3, 'pt-BR', 'Nova tarefa atribuída: {task_title}', 'Você recebeu uma nova tarefa \"{task_title}\". Prioridade: {priority}. Data de vencimento: {due_date}. Atribuído a: {assigned_to}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(78, 3, 'ru', 'Назначена новая задача: {task_title}', 'Вам назначена новая задача \"{task_title}\". Приоритет: {priority}. Срок: {due_date}. Назначено на: {assigned_to}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(79, 3, 'tr', 'Yeni Görev Atandı: {task_title}', 'Size yeni bir görev \"{task_title}\" atandı. Öncelik: {priority}. Bitiş tarihi: {due_date}. Atanan kişi: {assigned_to}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(80, 3, 'zh', '已分配新任务: {task_title}', '您已被分配新任务“{task_title}”。优先级: {priority}。截止日期: {due_date}。分配给: {assigned_to}。', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(81, 3, 'en', 'New Task Assigned: {task_title}', 'You have been assigned a new task \"{task_title}\". Priority: {priority}. Due date: {due_date}. Assigned to: {assigned_to}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(82, 3, 'es', 'Nueva tarea asignada: {task_title}', 'Se te ha asignado una nueva tarea \"{task_title}\". Prioridad: {priority}. Fecha de vencimiento: {due_date}. Asignado a: {assigned_to}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(83, 3, 'ar', 'تم تعيين مهمة جديدة: {task_title}', 'تم تعيين مهمة جديدة لك بعنوان \"{task_title}\". الأولوية: {priority}. تاريخ الاستحقاق: {due_date}. تم التعيين إلى: {assigned_to}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(84, 3, 'da', 'Ny opgave tildelt: {task_title}', 'Du er blevet tildelt en ny opgave \"{task_title}\". Prioritet: {priority}. Forfaldsdato: {due_date}. Tildelt til: {assigned_to}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(85, 3, 'de', 'Neue Aufgabe zugewiesen: {task_title}', 'Ihnen wurde eine neue Aufgabe \"{task_title}\" zugewiesen. Priorität: {priority}. Fälligkeitsdatum: {due_date}. Zugewiesen an: {assigned_to}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(86, 3, 'fr', 'Nouvelle tâche attribuée : {task_title}', 'Une nouvelle tâche \"{task_title}\" vous a été attribuée. Priorité : {priority}. Date d\'échéance : {due_date}. Assigné à : {assigned_to}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(87, 3, 'he', 'הוקצתה משימה חדשה: {task_title}', 'הוקצתה לך משימה חדשה \"{task_title}\". עדיפות: {priority}. תאריך יעד: {due_date}. הוקצה ל: {assigned_to}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(88, 3, 'it', 'Nuovo compito assegnato: {task_title}', 'Ti è stato assegnato un nuovo compito \"{task_title}\". Priorità: {priority}. Scadenza: {due_date}. Assegnato a: {assigned_to}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(89, 3, 'ja', '新しいタスクが割り当てられました: {task_title}', 'あなたに新しいタスク「{task_title}」が割り当てられました。優先度: {priority}。期限: {due_date}。担当者: {assigned_to}。', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(90, 3, 'nl', 'Nieuwe taak toegewezen: {task_title}', 'Je hebt een nieuwe taak \"{task_title}\" toegewezen gekregen. Prioriteit: {priority}. Vervaldatum: {due_date}. Toegewezen aan: {assigned_to}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(91, 3, 'pl', 'Nowe zadanie przydzielone: {task_title}', 'Przydzielono Ci nowe zadanie \"{task_title}\". Priorytet: {priority}. Termin: {due_date}. Przydzielono do: {assigned_to}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(92, 3, 'pt', 'Nova tarefa atribuída: {task_title}', 'Você recebeu uma nova tarefa \"{task_title}\". Prioridade: {priority}. Data de vencimento: {due_date}. Atribuído a: {assigned_to}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(93, 3, 'pt-BR', 'Nova tarefa atribuída: {task_title}', 'Você recebeu uma nova tarefa \"{task_title}\". Prioridade: {priority}. Data de vencimento: {due_date}. Atribuído a: {assigned_to}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(94, 3, 'ru', 'Назначена новая задача: {task_title}', 'Вам назначена новая задача \"{task_title}\". Приоритет: {priority}. Срок: {due_date}. Назначено на: {assigned_to}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(95, 3, 'tr', 'Yeni Görev Atandı: {task_title}', 'Size yeni bir görev \"{task_title}\" atandı. Öncelik: {priority}. Bitiş tarihi: {due_date}. Atanan kişi: {assigned_to}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(96, 3, 'zh', '已分配新任务: {task_title}', '您已被分配新任务“{task_title}”。优先级: {priority}。截止日期: {due_date}。分配给: {assigned_to}。', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(97, 4, 'en', 'New Hearing Scheduled: {case_number}', 'A new hearing has been scheduled for case {case_number}. Date: {hearing_date}. Court: {court}. Judge: {judge}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(98, 4, 'es', 'Nueva audiencia programada: {case_number}', 'Se ha programado una nueva audiencia para el caso {case_number}. Fecha: {hearing_date}. Tribunal: {court}. Juez: {judge}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(99, 4, 'ar', 'تم تحديد جلسة جديدة: {case_number}', 'تم تحديد جلسة جديدة للقضية {case_number}. التاريخ: {hearing_date}. المحكمة: {court}. القاضي: {judge}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(100, 4, 'da', 'Ny høring planlagt: {case_number}', 'En ny høring er blevet planlagt for sag {case_number}. Dato: {hearing_date}. Ret: {court}. Dommer: {judge}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(101, 4, 'de', 'Neue Anhörung angesetzt: {case_number}', 'Eine neue Anhörung wurde für den Fall {case_number} angesetzt. Datum: {hearing_date}. Gericht: {court}. Richter: {judge}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(102, 4, 'fr', 'Nouvelle audience programmée : {case_number}', 'Une nouvelle audience a été programmée pour le dossier {case_number}. Date : {hearing_date}. Tribunal : {court}. Juge : {judge}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(103, 4, 'he', 'נקבע דיון חדש: {case_number}', 'נקבע דיון חדש בתיק {case_number}. תאריך: {hearing_date}. בית משפט: {court}. שופט: {judge}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(104, 4, 'it', 'Nuova udienza programmata: {case_number}', 'È stata programmata una nuova udienza per il caso {case_number}. Data: {hearing_date}. Tribunale: {court}. Giudice: {judge}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(105, 4, 'ja', '新しい公聴会が予定されました: {case_number}', '事件 {case_number} の新しい公聴会が予定されました。日付: {hearing_date}。裁判所: {court}。裁判官: {judge}。', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(106, 4, 'nl', 'Nieuwe zitting gepland: {case_number}', 'Er is een nieuwe zitting gepland voor zaak {case_number}. Datum: {hearing_date}. Rechtbank: {court}. Rechter: {judge}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(107, 4, 'pl', 'Wyznaczono nową rozprawę: {case_number}', 'Wyznaczono nową rozprawę dla sprawy {case_number}. Data: {hearing_date}. Sąd: {court}. Sędzia: {judge}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(108, 4, 'pt', 'Nova audiência agendada: {case_number}', 'Uma nova audiência foi agendada para o caso {case_number}. Data: {hearing_date}. Tribunal: {court}. Juiz: {judge}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(109, 4, 'pt-BR', 'Nova audiência agendada: {case_number}', 'Uma nova audiência foi agendada para o caso {case_number}. Data: {hearing_date}. Tribunal: {court}. Juiz: {judge}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(110, 4, 'ru', 'Назначено новое заседание: {case_number}', 'Назначено новое судебное заседание по делу {case_number}. Дата: {hearing_date}. Суд: {court}. Судья: {judge}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(111, 4, 'tr', 'Yeni Duruşma Planlandı: {case_number}', '{case_number} numaralı dava için yeni bir duruşma planlandı. Tarih: {hearing_date}. Mahkeme: {court}. Hakim: {judge}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(112, 4, 'zh', '已安排新听证会: {case_number}', '案件 {case_number} 已安排新听证会。日期: {hearing_date}。法院: {court}。法官: {judge}。', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(113, 4, 'en', 'New Hearing Scheduled: {case_number}', 'A new hearing has been scheduled for case {case_number}. Date: {hearing_date}. Court: {court}. Judge: {judge}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(114, 4, 'es', 'Nueva audiencia programada: {case_number}', 'Se ha programado una nueva audiencia para el caso {case_number}. Fecha: {hearing_date}. Tribunal: {court}. Juez: {judge}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(115, 4, 'ar', 'تم تحديد جلسة جديدة: {case_number}', 'تم تحديد جلسة جديدة للقضية {case_number}. التاريخ: {hearing_date}. المحكمة: {court}. القاضي: {judge}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(116, 4, 'da', 'Ny høring planlagt: {case_number}', 'En ny høring er blevet planlagt for sag {case_number}. Dato: {hearing_date}. Ret: {court}. Dommer: {judge}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(117, 4, 'de', 'Neue Anhörung angesetzt: {case_number}', 'Eine neue Anhörung wurde für den Fall {case_number} angesetzt. Datum: {hearing_date}. Gericht: {court}. Richter: {judge}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(118, 4, 'fr', 'Nouvelle audience programmée : {case_number}', 'Une nouvelle audience a été programmée pour le dossier {case_number}. Date : {hearing_date}. Tribunal : {court}. Juge : {judge}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(119, 4, 'he', 'נקבע דיון חדש: {case_number}', 'נקבע דיון חדש בתיק {case_number}. תאריך: {hearing_date}. בית משפט: {court}. שופט: {judge}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(120, 4, 'it', 'Nuova udienza programmata: {case_number}', 'È stata programmata una nuova udienza per il caso {case_number}. Data: {hearing_date}. Tribunale: {court}. Giudice: {judge}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(121, 4, 'ja', '新しい公聴会が予定されました: {case_number}', '事件 {case_number} の新しい公聴会が予定されました。日付: {hearing_date}。裁判所: {court}。裁判官: {judge}。', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(122, 4, 'nl', 'Nieuwe zitting gepland: {case_number}', 'Er is een nieuwe zitting gepland voor zaak {case_number}. Datum: {hearing_date}. Rechtbank: {court}. Rechter: {judge}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(123, 4, 'pl', 'Wyznaczono nową rozprawę: {case_number}', 'Wyznaczono nową rozprawę dla sprawy {case_number}. Data: {hearing_date}. Sąd: {court}. Sędzia: {judge}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(124, 4, 'pt', 'Nova audiência agendada: {case_number}', 'Uma nova audiência foi agendada para o caso {case_number}. Data: {hearing_date}. Tribunal: {court}. Juiz: {judge}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(125, 4, 'pt-BR', 'Nova audiência agendada: {case_number}', 'Uma nova audiência foi agendada para o caso {case_number}. Data: {hearing_date}. Tribunal: {court}. Juiz: {judge}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(126, 4, 'ru', 'Назначено новое заседание: {case_number}', 'Назначено новое судебное заседание по делу {case_number}. Дата: {hearing_date}. Суд: {court}. Судья: {judge}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(127, 4, 'tr', 'Yeni Duruşma Planlandı: {case_number}', '{case_number} numaralı dava için yeni bir duruşma planlandı. Tarih: {hearing_date}. Mahkeme: {court}. Hakim: {judge}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(128, 4, 'zh', '已安排新听证会: {case_number}', '案件 {case_number} 已安排新听证会。日期: {hearing_date}。法院: {court}。法官: {judge}。', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(129, 5, 'en', 'New Invoice Created: {invoice_number}', 'A new invoice {invoice_number} has been created for {client_name}. Amount: {amount}. Due date: {due_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(130, 5, 'es', 'Nueva factura creada: {invoice_number}', 'Se ha creado una nueva factura {invoice_number} para {client_name}. Importe: {amount}. Fecha de vencimiento: {due_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(131, 5, 'ar', 'تم إنشاء فاتورة جديدة: {invoice_number}', 'تم إنشاء فاتورة جديدة {invoice_number} للعميل {client_name}. المبلغ: {amount}. تاريخ الاستحقاق: {due_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(132, 5, 'da', 'Ny faktura oprettet: {invoice_number}', 'En ny faktura {invoice_number} er blevet oprettet for {client_name}. Beløb: {amount}. Forfaldsdato: {due_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(133, 5, 'de', 'Neue Rechnung erstellt: {invoice_number}', 'Eine neue Rechnung {invoice_number} wurde für {client_name} erstellt. Betrag: {amount}. Fälligkeitsdatum: {due_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(134, 5, 'fr', 'Nouvelle facture créée : {invoice_number}', 'Une nouvelle facture {invoice_number} a été créée pour {client_name}. Montant : {amount}. Date d’échéance : {due_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(135, 5, 'he', 'נוצרה חשבונית חדשה: {invoice_number}', 'נוצרה חשבונית חדשה {invoice_number} עבור {client_name}. סכום: {amount}. תאריך יעד: {due_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(136, 5, 'it', 'Nuova fattura creata: {invoice_number}', 'È stata creata una nuova fattura {invoice_number} per {client_name}. Importo: {amount}. Scadenza: {due_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(137, 5, 'ja', '新しい請求書が作成されました: {invoice_number}', '{client_name} のために新しい請求書 {invoice_number} が作成されました。金額: {amount}。期限: {due_date}。', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(138, 5, 'nl', 'Nieuwe factuur aangemaakt: {invoice_number}', 'Een nieuwe factuur {invoice_number} is aangemaakt voor {client_name}. Bedrag: {amount}. Vervaldatum: {due_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(139, 5, 'pl', 'Utworzono nową fakturę: {invoice_number}', 'Utworzono nową fakturę {invoice_number} dla klienta {client_name}. Kwota: {amount}. Termin płatności: {due_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(140, 5, 'pt', 'Nova fatura criada: {invoice_number}', 'Uma nova fatura {invoice_number} foi criada para {client_name}. Valor: {amount}. Data de vencimento: {due_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(141, 5, 'pt-BR', 'Nova fatura criada: {invoice_number}', 'Uma nova fatura {invoice_number} foi criada para {client_name}. Valor: {amount}. Data de vencimento: {due_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(142, 5, 'ru', 'Создан новый счет: {invoice_number}', 'Создан новый счет {invoice_number} для клиента {client_name}. Сумма: {amount}. Срок оплаты: {due_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(143, 5, 'tr', 'Yeni Fatura Oluşturuldu: {invoice_number}', '{client_name} için yeni bir fatura {invoice_number} oluşturuldu. Tutar: {amount}. Son ödeme tarihi: {due_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(144, 5, 'zh', '已创建新发票: {invoice_number}', '为客户 {client_name} 创建了新发票 {invoice_number}。金额: {amount}。到期日: {due_date}。', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(145, 5, 'en', 'New Invoice Created: {invoice_number}', 'A new invoice {invoice_number} has been created for {client_name}. Amount: {amount}. Due date: {due_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(146, 5, 'es', 'Nueva factura creada: {invoice_number}', 'Se ha creado una nueva factura {invoice_number} para {client_name}. Importe: {amount}. Fecha de vencimiento: {due_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(147, 5, 'ar', 'تم إنشاء فاتورة جديدة: {invoice_number}', 'تم إنشاء فاتورة جديدة {invoice_number} للعميل {client_name}. المبلغ: {amount}. تاريخ الاستحقاق: {due_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(148, 5, 'da', 'Ny faktura oprettet: {invoice_number}', 'En ny faktura {invoice_number} er blevet oprettet for {client_name}. Beløb: {amount}. Forfaldsdato: {due_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(149, 5, 'de', 'Neue Rechnung erstellt: {invoice_number}', 'Eine neue Rechnung {invoice_number} wurde für {client_name} erstellt. Betrag: {amount}. Fälligkeitsdatum: {due_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(150, 5, 'fr', 'Nouvelle facture créée : {invoice_number}', 'Une nouvelle facture {invoice_number} a été créée pour {client_name}. Montant : {amount}. Date d’échéance : {due_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(151, 5, 'he', 'נוצרה חשבונית חדשה: {invoice_number}', 'נוצרה חשבונית חדשה {invoice_number} עבור {client_name}. סכום: {amount}. תאריך יעד: {due_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(152, 5, 'it', 'Nuova fattura creata: {invoice_number}', 'È stata creata una nuova fattura {invoice_number} per {client_name}. Importo: {amount}. Scadenza: {due_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(153, 5, 'ja', '新しい請求書が作成されました: {invoice_number}', '{client_name} のために新しい請求書 {invoice_number} が作成されました。金額: {amount}。期限: {due_date}。', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(154, 5, 'nl', 'Nieuwe factuur aangemaakt: {invoice_number}', 'Een nieuwe factuur {invoice_number} is aangemaakt voor {client_name}. Bedrag: {amount}. Vervaldatum: {due_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(155, 5, 'pl', 'Utworzono nową fakturę: {invoice_number}', 'Utworzono nową fakturę {invoice_number} dla klienta {client_name}. Kwota: {amount}. Termin płatności: {due_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(156, 5, 'pt', 'Nova fatura criada: {invoice_number}', 'Uma nova fatura {invoice_number} foi criada para {client_name}. Valor: {amount}. Data de vencimento: {due_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(157, 5, 'pt-BR', 'Nova fatura criada: {invoice_number}', 'Uma nova fatura {invoice_number} foi criada para {client_name}. Valor: {amount}. Data de vencimento: {due_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(158, 5, 'ru', 'Создан новый счет: {invoice_number}', 'Создан новый счет {invoice_number} для клиента {client_name}. Сумма: {amount}. Срок оплаты: {due_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(159, 5, 'tr', 'Yeni Fatura Oluşturuldu: {invoice_number}', '{client_name} için yeni bir fatura {invoice_number} oluşturuldu. Tutar: {amount}. Son ödeme tarihi: {due_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(160, 5, 'zh', '已创建新发票: {invoice_number}', '为客户 {client_name} 创建了新发票 {invoice_number}。金额: {amount}。到期日: {due_date}。', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(161, 6, 'en', 'Invoice Sent: {invoice_number}', 'Invoice {invoice_number} has been sent to {client_name}. Amount: {amount}. Sent on: {sent_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(162, 6, 'es', 'Factura enviada: {invoice_number}', 'La factura {invoice_number} ha sido enviada a {client_name}. Importe: {amount}. Enviada el: {sent_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(163, 6, 'ar', 'تم إرسال الفاتورة: {invoice_number}', 'تم إرسال الفاتورة {invoice_number} إلى {client_name}. المبلغ: {amount}. تم الإرسال في: {sent_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(164, 6, 'da', 'Faktura sendt: {invoice_number}', 'Faktura {invoice_number} er sendt til {client_name}. Beløb: {amount}. Sendt den: {sent_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(165, 6, 'de', 'Rechnung gesendet: {invoice_number}', 'Rechnung {invoice_number} wurde an {client_name} gesendet. Betrag: {amount}. Gesendet am: {sent_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(166, 6, 'fr', 'Facture envoyée : {invoice_number}', 'La facture {invoice_number} a été envoyée à {client_name}. Montant : {amount}. Envoyée le : {sent_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(167, 6, 'he', 'החשבונית נשלחה: {invoice_number}', 'החשבונית {invoice_number} נשלחה אל {client_name}. סכום: {amount}. נשלחה בתאריך: {sent_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(168, 6, 'it', 'Fattura inviata: {invoice_number}', 'La fattura {invoice_number} è stata inviata a {client_name}. Importo: {amount}. Inviata il: {sent_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(169, 6, 'ja', '請求書が送信されました: {invoice_number}', '請求書 {invoice_number} が {client_name} に送信されました。金額: {amount}。送信日: {sent_date}。', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(170, 6, 'nl', 'Factuur verzonden: {invoice_number}', 'Factuur {invoice_number} is verzonden naar {client_name}. Bedrag: {amount}. Verzonden op: {sent_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(171, 6, 'pl', 'Wysłano fakturę: {invoice_number}', 'Faktura {invoice_number} została wysłana do {client_name}. Kwota: {amount}. Wysłano dnia: {sent_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(172, 6, 'pt', 'Fatura enviada: {invoice_number}', 'A fatura {invoice_number} foi enviada para {client_name}. Valor: {amount}. Enviada em: {sent_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(173, 6, 'pt-BR', 'Fatura enviada: {invoice_number}', 'A fatura {invoice_number} foi enviada para {client_name}. Valor: {amount}. Enviada em: {sent_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(174, 6, 'ru', 'Счет отправлен: {invoice_number}', 'Счет {invoice_number} отправлен клиенту {client_name}. Сумма: {amount}. Отправлено: {sent_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(175, 6, 'tr', 'Fatura Gönderildi: {invoice_number}', '{invoice_number} numaralı fatura {client_name} müşterisine gönderildi. Tutar: {amount}. Gönderim tarihi: {sent_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(176, 6, 'zh', '发票已发送: {invoice_number}', '发票 {invoice_number} 已发送给 {client_name}。金额: {amount}。发送日期: {sent_date}。', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(177, 6, 'en', 'Invoice Sent: {invoice_number}', 'Invoice {invoice_number} has been sent to {client_name}. Amount: {amount}. Sent on: {sent_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(178, 6, 'es', 'Factura enviada: {invoice_number}', 'La factura {invoice_number} ha sido enviada a {client_name}. Importe: {amount}. Enviada el: {sent_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(179, 6, 'ar', 'تم إرسال الفاتورة: {invoice_number}', 'تم إرسال الفاتورة {invoice_number} إلى {client_name}. المبلغ: {amount}. تم الإرسال في: {sent_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(180, 6, 'da', 'Faktura sendt: {invoice_number}', 'Faktura {invoice_number} er sendt til {client_name}. Beløb: {amount}. Sendt den: {sent_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(181, 6, 'de', 'Rechnung gesendet: {invoice_number}', 'Rechnung {invoice_number} wurde an {client_name} gesendet. Betrag: {amount}. Gesendet am: {sent_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(182, 6, 'fr', 'Facture envoyée : {invoice_number}', 'La facture {invoice_number} a été envoyée à {client_name}. Montant : {amount}. Envoyée le : {sent_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(183, 6, 'he', 'החשבונית נשלחה: {invoice_number}', 'החשבונית {invoice_number} נשלחה אל {client_name}. סכום: {amount}. נשלחה בתאריך: {sent_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(184, 6, 'it', 'Fattura inviata: {invoice_number}', 'La fattura {invoice_number} è stata inviata a {client_name}. Importo: {amount}. Inviata il: {sent_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(185, 6, 'ja', '請求書が送信されました: {invoice_number}', '請求書 {invoice_number} が {client_name} に送信されました。金額: {amount}。送信日: {sent_date}。', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(186, 6, 'nl', 'Factuur verzonden: {invoice_number}', 'Factuur {invoice_number} is verzonden naar {client_name}. Bedrag: {amount}. Verzonden op: {sent_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(187, 6, 'pl', 'Wysłano fakturę: {invoice_number}', 'Faktura {invoice_number} została wysłana do {client_name}. Kwota: {amount}. Wysłano dnia: {sent_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(188, 6, 'pt', 'Fatura enviada: {invoice_number}', 'A fatura {invoice_number} foi enviada para {client_name}. Valor: {amount}. Enviada em: {sent_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(189, 6, 'pt-BR', 'Fatura enviada: {invoice_number}', 'A fatura {invoice_number} foi enviada para {client_name}. Valor: {amount}. Enviada em: {sent_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(190, 6, 'ru', 'Счет отправлен: {invoice_number}', 'Счет {invoice_number} отправлен клиенту {client_name}. Сумма: {amount}. Отправлено: {sent_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(191, 6, 'tr', 'Fatura Gönderildi: {invoice_number}', '{invoice_number} numaralı fatura {client_name} müşterisine gönderildi. Tutar: {amount}. Gönderim tarihi: {sent_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(192, 6, 'zh', '发票已发送: {invoice_number}', '发票 {invoice_number} 已发送给 {client_name}。金额: {amount}。发送日期: {sent_date}。', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(193, 7, 'en', 'New Court Added: {court_name}', 'A new court \"{court_name}\" has been added to the system. Type: {court_type}. Location: {location}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(194, 7, 'es', 'Nuevo tribunal agregado: {court_name}', 'Se ha agregado un nuevo tribunal \"{court_name}\" al sistema. Tipo: {court_type}. Ubicación: {location}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(195, 7, 'ar', 'تمت إضافة محكمة جديدة: {court_name}', 'تمت إضافة محكمة جديدة \"{court_name}\" إلى النظام. النوع: {court_type}. الموقع: {location}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(196, 7, 'da', 'Ny domstol tilføjet: {court_name}', 'En ny domstol \"{court_name}\" er blevet tilføjet til systemet. Type: {court_type}. Placering: {location}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(197, 7, 'de', 'Neues Gericht hinzugefügt: {court_name}', 'Ein neues Gericht \"{court_name}\" wurde dem System hinzugefügt. Typ: {court_type}. Standort: {location}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(198, 7, 'fr', 'Nouveau tribunal ajouté : {court_name}', 'Un nouveau tribunal \"{court_name}\" a été ajouté au système. Type : {court_type}. Emplacement : {location}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(199, 7, 'he', 'בית משפט חדש נוסף: {court_name}', 'בית משפט חדש \"{court_name}\" נוסף למערכת. סוג: {court_type}. מיקום: {location}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(200, 7, 'it', 'Nuovo tribunale aggiunto: {court_name}', 'È stato aggiunto un nuovo tribunale \"{court_name}\" al sistema. Tipo: {court_type}. Posizione: {location}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(201, 7, 'ja', '新しい裁判所が追加されました: {court_name}', '新しい裁判所「{court_name}」がシステムに追加されました。種類: {court_type}。場所: {location}。', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(202, 7, 'nl', 'Nieuwe rechtbank toegevoegd: {court_name}', 'Een nieuwe rechtbank \"{court_name}\" is toegevoegd aan het systeem. Type: {court_type}. Locatie: {location}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(203, 7, 'pl', 'Dodano nowy sąd: {court_name}', 'Nowy sąd \"{court_name}\" został dodany do systemu. Typ: {court_type}. Lokalizacja: {location}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(204, 7, 'pt', 'Novo tribunal adicionado: {court_name}', 'Um novo tribunal \"{court_name}\" foi adicionado ao sistema. Tipo: {court_type}. Localização: {location}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(205, 7, 'pt-BR', 'Novo tribunal adicionado: {court_name}', 'Um novo tribunal \"{court_name}\" foi adicionado ao sistema. Tipo: {court_type}. Localização: {location}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(206, 7, 'ru', 'Добавлен новый суд: {court_name}', 'Новый суд \"{court_name}\" был добавлен в систему. Тип: {court_type}. Местоположение: {location}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(207, 7, 'tr', 'Yeni Mahkeme Eklendi: {court_name}', 'Sisteme yeni bir mahkeme \"{court_name}\" eklendi. Tür: {court_type}. Konum: {location}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(208, 7, 'zh', '已添加新法院: {court_name}', '新法院 \"{court_name}\" 已添加到系统中。类型：{court_type}。位置：{location}。', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(209, 7, 'en', 'New Court Added: {court_name}', 'A new court \"{court_name}\" has been added to the system. Type: {court_type}. Location: {location}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(210, 7, 'es', 'Nuevo tribunal agregado: {court_name}', 'Se ha agregado un nuevo tribunal \"{court_name}\" al sistema. Tipo: {court_type}. Ubicación: {location}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(211, 7, 'ar', 'تمت إضافة محكمة جديدة: {court_name}', 'تمت إضافة محكمة جديدة \"{court_name}\" إلى النظام. النوع: {court_type}. الموقع: {location}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(212, 7, 'da', 'Ny domstol tilføjet: {court_name}', 'En ny domstol \"{court_name}\" er blevet tilføjet til systemet. Type: {court_type}. Placering: {location}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(213, 7, 'de', 'Neues Gericht hinzugefügt: {court_name}', 'Ein neues Gericht \"{court_name}\" wurde dem System hinzugefügt. Typ: {court_type}. Standort: {location}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(214, 7, 'fr', 'Nouveau tribunal ajouté : {court_name}', 'Un nouveau tribunal \"{court_name}\" a été ajouté au système. Type : {court_type}. Emplacement : {location}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(215, 7, 'he', 'בית משפט חדש נוסף: {court_name}', 'בית משפט חדש \"{court_name}\" נוסף למערכת. סוג: {court_type}. מיקום: {location}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(216, 7, 'it', 'Nuovo tribunale aggiunto: {court_name}', 'È stato aggiunto un nuovo tribunale \"{court_name}\" al sistema. Tipo: {court_type}. Posizione: {location}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(217, 7, 'ja', '新しい裁判所が追加されました: {court_name}', '新しい裁判所「{court_name}」がシステムに追加されました。種類: {court_type}。場所: {location}。', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(218, 7, 'nl', 'Nieuwe rechtbank toegevoegd: {court_name}', 'Een nieuwe rechtbank \"{court_name}\" is toegevoegd aan het systeem. Type: {court_type}. Locatie: {location}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(219, 7, 'pl', 'Dodano nowy sąd: {court_name}', 'Nowy sąd \"{court_name}\" został dodany do systemu. Typ: {court_type}. Lokalizacja: {location}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(220, 7, 'pt', 'Novo tribunal adicionado: {court_name}', 'Um novo tribunal \"{court_name}\" foi adicionado ao sistema. Tipo: {court_type}. Localização: {location}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(221, 7, 'pt-BR', 'Novo tribunal adicionado: {court_name}', 'Um novo tribunal \"{court_name}\" foi adicionado ao sistema. Tipo: {court_type}. Localização: {location}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(222, 7, 'ru', 'Добавлен новый суд: {court_name}', 'Новый суд \"{court_name}\" был добавлен в систему. Тип: {court_type}. Местоположение: {location}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(223, 7, 'tr', 'Yeni Mahkeme Eklendi: {court_name}', 'Sisteme yeni bir mahkeme \"{court_name}\" eklendi. Tür: {court_type}. Konum: {location}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(224, 7, 'zh', '已添加新法院: {court_name}', '新法院 \"{court_name}\" 已添加到系统中。类型：{court_type}。位置：{location}。', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(225, 8, 'en', 'New Judge Added: {judge_name}', 'A new judge \"{judge_name}\" has been added to the system. Court: {court}. Specialization: {specialization}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(226, 8, 'es', 'Nuevo juez agregado: {judge_name}', 'Se ha agregado un nuevo juez \"{judge_name}\" al sistema. Tribunal: {court}. Especialización: {specialization}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(227, 8, 'ar', 'تمت إضافة قاضٍ جديد: {judge_name}', 'تمت إضافة القاضي الجديد \"{judge_name}\" إلى النظام. المحكمة: {court}. التخصص: {specialization}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(228, 8, 'da', 'Ny dommer tilføjet: {judge_name}', 'En ny dommer \"{judge_name}\" er blevet tilføjet til systemet. Domstol: {court}. Speciale: {specialization}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(229, 8, 'de', 'Neuer Richter hinzugefügt: {judge_name}', 'Ein neuer Richter \"{judge_name}\" wurde dem System hinzugefügt. Gericht: {court}. Spezialisierung: {specialization}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(230, 8, 'fr', 'Nouveau juge ajouté : {judge_name}', 'Un nouveau juge \"{judge_name}\" a été ajouté au système. Tribunal : {court}. Spécialisation : {specialization}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(231, 8, 'he', 'נוסף שופט חדש: {judge_name}', 'השופט החדש \"{judge_name}\" נוסף למערכת. בית משפט: {court}. התמחות: {specialization}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(232, 8, 'it', 'Nuovo giudice aggiunto: {judge_name}', 'È stato aggiunto un nuovo giudice \"{judge_name}\" al sistema. Tribunale: {court}. Specializzazione: {specialization}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(233, 8, 'ja', '新しい裁判官が追加されました: {judge_name}', '新しい裁判官「{judge_name}」がシステムに追加されました。裁判所: {court}。専門分野: {specialization}。', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(234, 8, 'nl', 'Nieuwe rechter toegevoegd: {judge_name}', 'Een nieuwe rechter \"{judge_name}\" is toegevoegd aan het systeem. Rechtbank: {court}. Specialisatie: {specialization}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(235, 8, 'pl', 'Dodano nowego sędziego: {judge_name}', 'Nowy sędzia \"{judge_name}\" został dodany do systemu. Sąd: {court}. Specjalizacja: {specialization}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(236, 8, 'pt', 'Novo juiz adicionado: {judge_name}', 'Um novo juiz \"{judge_name}\" foi adicionado ao sistema. Tribunal: {court}. Especialização: {specialization}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41');
INSERT INTO `notification_template_langs` (`id`, `parent_id`, `lang`, `title`, `content`, `created_by`, `created_at`, `updated_at`) VALUES
(237, 8, 'pt-BR', 'Novo juiz adicionado: {judge_name}', 'Um novo juiz \"{judge_name}\" foi adicionado ao sistema. Tribunal: {court}. Especialização: {specialization}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(238, 8, 'ru', 'Добавлен новый судья: {judge_name}', 'Новый судья \"{judge_name}\" был добавлен в систему. Суд: {court}. Специализация: {specialization}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(239, 8, 'tr', 'Yeni Hâkim Eklendi: {judge_name}', 'Sisteme yeni bir hâkim \"{judge_name}\" eklendi. Mahkeme: {court}. Uzmanlık alanı: {specialization}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(240, 8, 'zh', '已添加新法官: {judge_name}', '新法官 \"{judge_name}\" 已添加到系统中。法院：{court}。专长：{specialization}。', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(241, 8, 'en', 'New Judge Added: {judge_name}', 'A new judge \"{judge_name}\" has been added to the system. Court: {court}. Specialization: {specialization}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(242, 8, 'es', 'Nuevo juez agregado: {judge_name}', 'Se ha agregado un nuevo juez \"{judge_name}\" al sistema. Tribunal: {court}. Especialización: {specialization}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(243, 8, 'ar', 'تمت إضافة قاضٍ جديد: {judge_name}', 'تمت إضافة القاضي الجديد \"{judge_name}\" إلى النظام. المحكمة: {court}. التخصص: {specialization}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(244, 8, 'da', 'Ny dommer tilføjet: {judge_name}', 'En ny dommer \"{judge_name}\" er blevet tilføjet til systemet. Domstol: {court}. Speciale: {specialization}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(245, 8, 'de', 'Neuer Richter hinzugefügt: {judge_name}', 'Ein neuer Richter \"{judge_name}\" wurde dem System hinzugefügt. Gericht: {court}. Spezialisierung: {specialization}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(246, 8, 'fr', 'Nouveau juge ajouté : {judge_name}', 'Un nouveau juge \"{judge_name}\" a été ajouté au système. Tribunal : {court}. Spécialisation : {specialization}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(247, 8, 'he', 'נוסף שופט חדש: {judge_name}', 'השופט החדש \"{judge_name}\" נוסף למערכת. בית משפט: {court}. התמחות: {specialization}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(248, 8, 'it', 'Nuovo giudice aggiunto: {judge_name}', 'È stato aggiunto un nuovo giudice \"{judge_name}\" al sistema. Tribunale: {court}. Specializzazione: {specialization}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(249, 8, 'ja', '新しい裁判官が追加されました: {judge_name}', '新しい裁判官「{judge_name}」がシステムに追加されました。裁判所: {court}。専門分野: {specialization}。', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(250, 8, 'nl', 'Nieuwe rechter toegevoegd: {judge_name}', 'Een nieuwe rechter \"{judge_name}\" is toegevoegd aan het systeem. Rechtbank: {court}. Specialisatie: {specialization}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(251, 8, 'pl', 'Dodano nowego sędziego: {judge_name}', 'Nowy sędzia \"{judge_name}\" został dodany do systemu. Sąd: {court}. Specjalizacja: {specialization}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(252, 8, 'pt', 'Novo juiz adicionado: {judge_name}', 'Um novo juiz \"{judge_name}\" foi adicionado ao sistema. Tribunal: {court}. Especialização: {specialization}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(253, 8, 'pt-BR', 'Novo juiz adicionado: {judge_name}', 'Um novo juiz \"{judge_name}\" foi adicionado ao sistema. Tribunal: {court}. Especialização: {specialization}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(254, 8, 'ru', 'Добавлен новый судья: {judge_name}', 'Новый судья \"{judge_name}\" был добавлен в систему. Суд: {court}. Специализация: {specialization}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(255, 8, 'tr', 'Yeni Hâkim Eklendi: {judge_name}', 'Sisteme yeni bir hâkim \"{judge_name}\" eklendi. Mahkeme: {court}. Uzmanlık alanı: {specialization}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(256, 8, 'zh', '已添加新法官: {judge_name}', '新法官 \"{judge_name}\" 已添加到系统中。法院：{court}。专长：{specialization}。', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(257, 9, 'en', 'New Professional License: {license_number}', 'A new professional license \"{license_number}\" has been added. Type: {license_type}. Issuing Authority: {issuing_authority}. Expiry: {expiry_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(258, 9, 'es', 'Nueva licencia profesional: {license_number}', 'Se ha agregado una nueva licencia profesional \"{license_number}\". Tipo: {license_type}. Autoridad emisora: {issuing_authority}. Vencimiento: {expiry_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(259, 9, 'ar', 'تمت إضافة ترخيص مهني جديد: {license_number}', 'تمت إضافة الترخيص المهني الجديد \"{license_number}\". النوع: {license_type}. جهة الإصدار: {issuing_authority}. تاريخ الانتهاء: {expiry_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(260, 9, 'da', 'Ny professionel licens: {license_number}', 'En ny professionel licens \"{license_number}\" er blevet tilføjet. Type: {license_type}. Udstedende myndighed: {issuing_authority}. Udløbsdato: {expiry_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(261, 9, 'de', 'Neue Berufslizenz: {license_number}', 'Eine neue Berufslizenz \"{license_number}\" wurde hinzugefügt. Typ: {license_type}. Ausstellende Behörde: {issuing_authority}. Ablaufdatum: {expiry_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(262, 9, 'fr', 'Nouvelle licence professionnelle : {license_number}', 'Une nouvelle licence professionnelle \"{license_number}\" a été ajoutée. Type : {license_type}. Autorité émettrice : {issuing_authority}. Expiration : {expiry_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(263, 9, 'he', 'נוספה רישיון מקצועי חדש: {license_number}', 'הרישיון המקצועי החדש \"{license_number}\" נוסף למערכת. סוג: {license_type}. רשות מנפיקה: {issuing_authority}. תוקף: {expiry_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(264, 9, 'it', 'Nuova licenza professionale: {license_number}', 'È stata aggiunta una nuova licenza professionale \"{license_number}\". Tipo: {license_type}. Autorità emittente: {issuing_authority}. Scadenza: {expiry_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(265, 9, 'ja', '新しい職業ライセンスが追加されました: {license_number}', '新しい職業ライセンス「{license_number}」が追加されました。種類: {license_type}。発行機関: {issuing_authority}。有効期限: {expiry_date}。', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(266, 9, 'nl', 'Nieuwe professionele licentie: {license_number}', 'Een nieuwe professionele licentie \"{license_number}\" is toegevoegd. Type: {license_type}. Uitgevende autoriteit: {issuing_authority}. Vervaldatum: {expiry_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(267, 9, 'pl', 'Dodano nową licencję zawodową: {license_number}', 'Nowa licencja zawodowa \"{license_number}\" została dodana. Typ: {license_type}. Organ wydający: {issuing_authority}. Data wygaśnięcia: {expiry_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(268, 9, 'pt', 'Nova licença profissional: {license_number}', 'Uma nova licença profissional \"{license_number}\" foi adicionada. Tipo: {license_type}. Autoridade emissora: {issuing_authority}. Validade: {expiry_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(269, 9, 'pt-BR', 'Nova licença profissional: {license_number}', 'Uma nova licença profissional \"{license_number}\" foi adicionada. Tipo: {license_type}. Autoridade emissora: {issuing_authority}. Validade: {expiry_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(270, 9, 'ru', 'Добавлена новая профессиональная лицензия: {license_number}', 'Добавлена новая профессиональная лицензия \"{license_number}\". Тип: {license_type}. Выдавший орган: {issuing_authority}. Срок действия: {expiry_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(271, 9, 'tr', 'Yeni Profesyonel Lisans: {license_number}', 'Yeni bir profesyonel lisans \"{license_number}\" eklendi. Tür: {license_type}. Veren Otorite: {issuing_authority}. Bitiş Tarihi: {expiry_date}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(272, 9, 'zh', '已添加新职业许可证: {license_number}', '新的职业许可证 \"{license_number}\" 已添加。类型：{license_type}。签发机构：{issuing_authority}。到期日：{expiry_date}。', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(273, 9, 'en', 'New Professional License: {license_number}', 'A new professional license \"{license_number}\" has been added. Type: {license_type}. Issuing Authority: {issuing_authority}. Expiry: {expiry_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(274, 9, 'es', 'Nueva licencia profesional: {license_number}', 'Se ha agregado una nueva licencia profesional \"{license_number}\". Tipo: {license_type}. Autoridad emisora: {issuing_authority}. Vencimiento: {expiry_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(275, 9, 'ar', 'تمت إضافة ترخيص مهني جديد: {license_number}', 'تمت إضافة الترخيص المهني الجديد \"{license_number}\". النوع: {license_type}. جهة الإصدار: {issuing_authority}. تاريخ الانتهاء: {expiry_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(276, 9, 'da', 'Ny professionel licens: {license_number}', 'En ny professionel licens \"{license_number}\" er blevet tilføjet. Type: {license_type}. Udstedende myndighed: {issuing_authority}. Udløbsdato: {expiry_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(277, 9, 'de', 'Neue Berufslizenz: {license_number}', 'Eine neue Berufslizenz \"{license_number}\" wurde hinzugefügt. Typ: {license_type}. Ausstellende Behörde: {issuing_authority}. Ablaufdatum: {expiry_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(278, 9, 'fr', 'Nouvelle licence professionnelle : {license_number}', 'Une nouvelle licence professionnelle \"{license_number}\" a été ajoutée. Type : {license_type}. Autorité émettrice : {issuing_authority}. Expiration : {expiry_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(279, 9, 'he', 'נוספה רישיון מקצועי חדש: {license_number}', 'הרישיון המקצועי החדש \"{license_number}\" נוסף למערכת. סוג: {license_type}. רשות מנפיקה: {issuing_authority}. תוקף: {expiry_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(280, 9, 'it', 'Nuova licenza professionale: {license_number}', 'È stata aggiunta una nuova licenza professionale \"{license_number}\". Tipo: {license_type}. Autorità emittente: {issuing_authority}. Scadenza: {expiry_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(281, 9, 'ja', '新しい職業ライセンスが追加されました: {license_number}', '新しい職業ライセンス「{license_number}」が追加されました。種類: {license_type}。発行機関: {issuing_authority}。有効期限: {expiry_date}。', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(282, 9, 'nl', 'Nieuwe professionele licentie: {license_number}', 'Een nieuwe professionele licentie \"{license_number}\" is toegevoegd. Type: {license_type}. Uitgevende autoriteit: {issuing_authority}. Vervaldatum: {expiry_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(283, 9, 'pl', 'Dodano nową licencję zawodową: {license_number}', 'Nowa licencja zawodowa \"{license_number}\" została dodana. Typ: {license_type}. Organ wydający: {issuing_authority}. Data wygaśnięcia: {expiry_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(284, 9, 'pt', 'Nova licença profissional: {license_number}', 'Uma nova licença profissional \"{license_number}\" foi adicionada. Tipo: {license_type}. Autoridade emissora: {issuing_authority}. Validade: {expiry_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(285, 9, 'pt-BR', 'Nova licença profissional: {license_number}', 'Uma nova licença profissional \"{license_number}\" foi adicionada. Tipo: {license_type}. Autoridade emissora: {issuing_authority}. Validade: {expiry_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(286, 9, 'ru', 'Добавлена новая профессиональная лицензия: {license_number}', 'Добавлена новая профессиональная лицензия \"{license_number}\". Тип: {license_type}. Выдавший орган: {issuing_authority}. Срок действия: {expiry_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(287, 9, 'tr', 'Yeni Profesyonel Lisans: {license_number}', 'Yeni bir profesyonel lisans \"{license_number}\" eklendi. Tür: {license_type}. Veren Otorite: {issuing_authority}. Bitiş Tarihi: {expiry_date}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(288, 9, 'zh', '已添加新职业许可证: {license_number}', '新的职业许可证 \"{license_number}\" 已添加。类型：{license_type}。签发机构：{issuing_authority}。到期日：{expiry_date}。', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(289, 10, 'en', 'New Regulatory Body: {body_name}', 'A new regulatory body \"{body_name}\" has been added. Jurisdiction: {jurisdiction}. Contact: {contact_info}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(290, 10, 'es', 'Nuevo organismo regulador: {body_name}', 'Se ha agregado un nuevo organismo regulador \"{body_name}\". Jurisdicción: {jurisdiction}. Contacto: {contact_info}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(291, 10, 'ar', 'تمت إضافة جهة تنظيمية جديدة: {body_name}', 'تمت إضافة الجهة التنظيمية الجديدة \"{body_name}\". الولاية القضائية: {jurisdiction}. جهة الاتصال: {contact_info}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(292, 10, 'da', 'Ny tilsynsmyndighed tilføjet: {body_name}', 'En ny tilsynsmyndighed \"{body_name}\" er blevet tilføjet. Jurisdiktion: {jurisdiction}. Kontakt: {contact_info}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(293, 10, 'de', 'Neue Aufsichtsbehörde hinzugefügt: {body_name}', 'Eine neue Aufsichtsbehörde \"{body_name}\" wurde hinzugefügt. Zuständigkeit: {jurisdiction}. Kontakt: {contact_info}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(294, 10, 'fr', 'Nouvel organisme de régulation : {body_name}', 'Un nouvel organisme de régulation \"{body_name}\" a été ajouté. Juridiction : {jurisdiction}. Contact : {contact_info}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(295, 10, 'he', 'נוסף גוף רגולטורי חדש: {body_name}', 'הגוף הרגולטורי החדש \"{body_name}\" נוסף למערכת. סמכות שיפוט: {jurisdiction}. איש קשר: {contact_info}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(296, 10, 'it', 'Nuovo ente regolatore: {body_name}', 'È stato aggiunto un nuovo ente regolatore \"{body_name}\". Giurisdizione: {jurisdiction}. Contatto: {contact_info}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(297, 10, 'ja', '新しい規制機関が追加されました: {body_name}', '新しい規制機関「{body_name}」が追加されました。管轄: {jurisdiction}。連絡先: {contact_info}。', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(298, 10, 'nl', 'Nieuwe regelgevende instantie toegevoegd: {body_name}', 'Een nieuwe regelgevende instantie \"{body_name}\" is toegevoegd. Rechtsgebied: {jurisdiction}. Contact: {contact_info}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(299, 10, 'pl', 'Dodano nowy organ regulacyjny: {body_name}', 'Nowy organ regulacyjny \"{body_name}\" został dodany. Jurysdykcja: {jurisdiction}. Kontakt: {contact_info}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(300, 10, 'pt', 'Novo órgão regulador: {body_name}', 'Um novo órgão regulador \"{body_name}\" foi adicionado. Jurisdição: {jurisdiction}. Contato: {contact_info}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(301, 10, 'pt-BR', 'Novo órgão regulador: {body_name}', 'Um novo órgão regulador \"{body_name}\" foi adicionado. Jurisdição: {jurisdiction}. Contato: {contact_info}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(302, 10, 'ru', 'Добавлен новый регулирующий орган: {body_name}', 'Новый регулирующий орган \"{body_name}\" был добавлен. Юрисдикция: {jurisdiction}. Контакт: {contact_info}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(303, 10, 'tr', 'Yeni Düzenleyici Kurum: {body_name}', 'Yeni bir düzenleyici kurum \"{body_name}\" eklendi. Yargı Yetkisi: {jurisdiction}. İletişim: {contact_info}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(304, 10, 'zh', '已添加新监管机构: {body_name}', '新的监管机构 \"{body_name}\" 已添加。管辖权：{jurisdiction}。联系方式：{contact_info}。', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(305, 10, 'en', 'New Regulatory Body: {body_name}', 'A new regulatory body \"{body_name}\" has been added. Jurisdiction: {jurisdiction}. Contact: {contact_info}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(306, 10, 'es', 'Nuevo organismo regulador: {body_name}', 'Se ha agregado un nuevo organismo regulador \"{body_name}\". Jurisdicción: {jurisdiction}. Contacto: {contact_info}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(307, 10, 'ar', 'تمت إضافة جهة تنظيمية جديدة: {body_name}', 'تمت إضافة الجهة التنظيمية الجديدة \"{body_name}\". الولاية القضائية: {jurisdiction}. جهة الاتصال: {contact_info}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(308, 10, 'da', 'Ny tilsynsmyndighed tilføjet: {body_name}', 'En ny tilsynsmyndighed \"{body_name}\" er blevet tilføjet. Jurisdiktion: {jurisdiction}. Kontakt: {contact_info}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(309, 10, 'de', 'Neue Aufsichtsbehörde hinzugefügt: {body_name}', 'Eine neue Aufsichtsbehörde \"{body_name}\" wurde hinzugefügt. Zuständigkeit: {jurisdiction}. Kontakt: {contact_info}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(310, 10, 'fr', 'Nouvel organisme de régulation : {body_name}', 'Un nouvel organisme de régulation \"{body_name}\" a été ajouté. Juridiction : {jurisdiction}. Contact : {contact_info}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(311, 10, 'he', 'נוסף גוף רגולטורי חדש: {body_name}', 'הגוף הרגולטורי החדש \"{body_name}\" נוסף למערכת. סמכות שיפוט: {jurisdiction}. איש קשר: {contact_info}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(312, 10, 'it', 'Nuovo ente regolatore: {body_name}', 'È stato aggiunto un nuovo ente regolatore \"{body_name}\". Giurisdizione: {jurisdiction}. Contatto: {contact_info}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(313, 10, 'ja', '新しい規制機関が追加されました: {body_name}', '新しい規制機関「{body_name}」が追加されました。管轄: {jurisdiction}。連絡先: {contact_info}。', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(314, 10, 'nl', 'Nieuwe regelgevende instantie toegevoegd: {body_name}', 'Een nieuwe regelgevende instantie \"{body_name}\" is toegevoegd. Rechtsgebied: {jurisdiction}. Contact: {contact_info}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(315, 10, 'pl', 'Dodano nowy organ regulacyjny: {body_name}', 'Nowy organ regulacyjny \"{body_name}\" został dodany. Jurysdykcja: {jurisdiction}. Kontakt: {contact_info}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(316, 10, 'pt', 'Novo órgão regulador: {body_name}', 'Um novo órgão regulador \"{body_name}\" foi adicionado. Jurisdição: {jurisdiction}. Contato: {contact_info}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(317, 10, 'pt-BR', 'Novo órgão regulador: {body_name}', 'Um novo órgão regulador \"{body_name}\" foi adicionado. Jurisdição: {jurisdiction}. Contato: {contact_info}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(318, 10, 'ru', 'Добавлен новый регулирующий орган: {body_name}', 'Новый регулирующий орган \"{body_name}\" был добавлен. Юрисдикция: {jurisdiction}. Контакт: {contact_info}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(319, 10, 'tr', 'Yeni Düzenleyici Kurum: {body_name}', 'Yeni bir düzenleyici kurum \"{body_name}\" eklendi. Yargı Yetkisi: {jurisdiction}. İletişim: {contact_info}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(320, 10, 'zh', '已添加新监管机构: {body_name}', '新的监管机构 \"{body_name}\" 已添加。管辖权：{jurisdiction}。联系方式：{contact_info}。', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(321, 11, 'en', 'New CLE Record: {course_title}', 'A new CLE record \"{course_title}\" has been added. Credits: {credits_earned}. Completion Date: {completion_date}. Provider: {provider}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(322, 11, 'es', 'Nuevo registro CLE: {course_title}', 'Se ha agregado un nuevo registro CLE \"{course_title}\". Créditos: {credits_earned}. Fecha de finalización: {completion_date}. Proveedor: {provider}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(323, 11, 'ar', 'تمت إضافة سجل CLE جديد: {course_title}', 'تمت إضافة سجل CLE الجديد \"{course_title}\". الاعتمادات: {credits_earned}. تاريخ الإكمال: {completion_date}. المزود: {provider}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(324, 11, 'da', 'Ny CLE-post tilføjet: {course_title}', 'En ny CLE-post \"{course_title}\" er blevet tilføjet. Point: {credits_earned}. Afslutningsdato: {completion_date}. Udbyder: {provider}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(325, 11, 'de', 'Neuer CLE-Eintrag: {course_title}', 'Ein neuer CLE-Eintrag \"{course_title}\" wurde hinzugefügt. Punkte: {credits_earned}. Abschlussdatum: {completion_date}. Anbieter: {provider}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(326, 11, 'fr', 'Nouvel enregistrement CLE : {course_title}', 'Un nouvel enregistrement CLE \"{course_title}\" a été ajouté. Crédits : {credits_earned}. Date d\'achèvement : {completion_date}. Fournisseur : {provider}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(327, 11, 'he', 'נוסף רישום CLE חדש: {course_title}', 'נוסף רישום CLE חדש \"{course_title}\". נקודות זכות: {credits_earned}. תאריך השלמה: {completion_date}. ספק: {provider}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(328, 11, 'it', 'Nuovo record CLE: {course_title}', 'È stato aggiunto un nuovo record CLE \"{course_title}\". Crediti: {credits_earned}. Data di completamento: {completion_date}. Fornitore: {provider}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(329, 11, 'ja', '新しいCLE記録が追加されました: {course_title}', '新しいCLE記録「{course_title}」が追加されました。単位: {credits_earned}。修了日: {completion_date}。提供者: {provider}。', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(330, 11, 'nl', 'Nieuw CLE-record toegevoegd: {course_title}', 'Een nieuw CLE-record \"{course_title}\" is toegevoegd. Punten: {credits_earned}. Voltooiingsdatum: {completion_date}. Aanbieder: {provider}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(331, 11, 'pl', 'Dodano nowy wpis CLE: {course_title}', 'Nowy wpis CLE \"{course_title}\" został dodany. Punkty: {credits_earned}. Data ukończenia: {completion_date}. Dostawca: {provider}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(332, 11, 'pt', 'Novo registro CLE: {course_title}', 'Um novo registro CLE \"{course_title}\" foi adicionado. Créditos: {credits_earned}. Data de conclusão: {completion_date}. Provedor: {provider}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(333, 11, 'pt-BR', 'Novo registro CLE: {course_title}', 'Um novo registro CLE \"{course_title}\" foi adicionado. Créditos: {credits_earned}. Data de conclusão: {completion_date}. Provedor: {provider}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(334, 11, 'ru', 'Новая запись CLE: {course_title}', 'Добавлена новая запись CLE \"{course_title}\". Кредиты: {credits_earned}. Дата завершения: {completion_date}. Провайдер: {provider}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(335, 11, 'tr', 'Yeni CLE Kaydı: {course_title}', 'Yeni bir CLE kaydı \"{course_title}\" eklendi. Krediler: {credits_earned}. Tamamlama Tarihi: {completion_date}. Sağlayıcı: {provider}.', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(336, 11, 'zh', '已添加新的CLE记录: {course_title}', '新的CLE记录 \"{course_title}\" 已添加。学分：{credits_earned}。完成日期：{completion_date}。提供者：{provider}。', 2, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(337, 11, 'en', 'New CLE Record: {course_title}', 'A new CLE record \"{course_title}\" has been added. Credits: {credits_earned}. Completion Date: {completion_date}. Provider: {provider}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(338, 11, 'es', 'Nuevo registro CLE: {course_title}', 'Se ha agregado un nuevo registro CLE \"{course_title}\". Créditos: {credits_earned}. Fecha de finalización: {completion_date}. Proveedor: {provider}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(339, 11, 'ar', 'تمت إضافة سجل CLE جديد: {course_title}', 'تمت إضافة سجل CLE الجديد \"{course_title}\". الاعتمادات: {credits_earned}. تاريخ الإكمال: {completion_date}. المزود: {provider}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(340, 11, 'da', 'Ny CLE-post tilføjet: {course_title}', 'En ny CLE-post \"{course_title}\" er blevet tilføjet. Point: {credits_earned}. Afslutningsdato: {completion_date}. Udbyder: {provider}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(341, 11, 'de', 'Neuer CLE-Eintrag: {course_title}', 'Ein neuer CLE-Eintrag \"{course_title}\" wurde hinzugefügt. Punkte: {credits_earned}. Abschlussdatum: {completion_date}. Anbieter: {provider}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(342, 11, 'fr', 'Nouvel enregistrement CLE : {course_title}', 'Un nouvel enregistrement CLE \"{course_title}\" a été ajouté. Crédits : {credits_earned}. Date d\'achèvement : {completion_date}. Fournisseur : {provider}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(343, 11, 'he', 'נוסף רישום CLE חדש: {course_title}', 'נוסף רישום CLE חדש \"{course_title}\". נקודות זכות: {credits_earned}. תאריך השלמה: {completion_date}. ספק: {provider}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(344, 11, 'it', 'Nuovo record CLE: {course_title}', 'È stato aggiunto un nuovo record CLE \"{course_title}\". Crediti: {credits_earned}. Data di completamento: {completion_date}. Fornitore: {provider}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(345, 11, 'ja', '新しいCLE記録が追加されました: {course_title}', '新しいCLE記録「{course_title}」が追加されました。単位: {credits_earned}。修了日: {completion_date}。提供者: {provider}。', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(346, 11, 'nl', 'Nieuw CLE-record toegevoegd: {course_title}', 'Een nieuw CLE-record \"{course_title}\" is toegevoegd. Punten: {credits_earned}. Voltooiingsdatum: {completion_date}. Aanbieder: {provider}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(347, 11, 'pl', 'Dodano nowy wpis CLE: {course_title}', 'Nowy wpis CLE \"{course_title}\" został dodany. Punkty: {credits_earned}. Data ukończenia: {completion_date}. Dostawca: {provider}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(348, 11, 'pt', 'Novo registro CLE: {course_title}', 'Um novo registro CLE \"{course_title}\" foi adicionado. Créditos: {credits_earned}. Data de conclusão: {completion_date}. Provedor: {provider}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(349, 11, 'pt-BR', 'Novo registro CLE: {course_title}', 'Um novo registro CLE \"{course_title}\" foi adicionado. Créditos: {credits_earned}. Data de conclusão: {completion_date}. Provedor: {provider}.', 1, '2026-03-13 01:40:41', '2026-03-13 01:40:41'),
(350, 11, 'ru', 'Новая запись CLE: {course_title}', 'Добавлена новая запись CLE \"{course_title}\". Кредиты: {credits_earned}. Дата завершения: {completion_date}. Провайдер: {provider}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(351, 11, 'tr', 'Yeni CLE Kaydı: {course_title}', 'Yeni bir CLE kaydı \"{course_title}\" eklendi. Krediler: {credits_earned}. Tamamlama Tarihi: {completion_date}. Sağlayıcı: {provider}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(352, 11, 'zh', '已添加新的CLE记录: {course_title}', '新的CLE记录 \"{course_title}\" 已添加。学分：{credits_earned}。完成日期：{completion_date}。提供者：{provider}。', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(353, 12, 'en', 'New Team Member: {member_name}', 'A new team member \"{member_name}\" has been added to the system. Email: {email}. Role: {role}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(354, 12, 'es', 'Nuevo miembro del equipo: {member_name}', 'Se ha agregado un nuevo miembro del equipo \"{member_name}\" al sistema. Correo electrónico: {email}. Rol: {role}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(355, 12, 'ar', 'عضو فريق جديد: {member_name}', 'تمت إضافة عضو فريق جديد \"{member_name}\" إلى النظام. البريد الإلكتروني: {email}. الدور: {role}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(356, 12, 'da', 'Nyt teammedlem: {member_name}', 'Et nyt teammedlem \"{member_name}\" er blevet tilføjet til systemet. E-mail: {email}. Rolle: {role}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(357, 12, 'de', 'Neues Teammitglied: {member_name}', 'Ein neues Teammitglied \"{member_name}\" wurde dem System hinzugefügt. E-Mail: {email}. Rolle: {role}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(358, 12, 'fr', 'Nouveau membre de l\'équipe : {member_name}', 'Un nouveau membre de l\'équipe \"{member_name}\" a été ajouté au système. E-mail : {email}. Rôle : {role}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(359, 12, 'he', 'נוסף חבר צוות חדש: {member_name}', 'נוסף חבר צוות חדש \"{member_name}\" למערכת. אימייל: {email}. תפקיד: {role}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(360, 12, 'it', 'Nuovo membro del team: {member_name}', 'È stato aggiunto un nuovo membro del team \"{member_name}\" al sistema. Email: {email}. Ruolo: {role}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(361, 12, 'ja', '新しいチームメンバー: {member_name}', '新しいチームメンバー「{member_name}」がシステムに追加されました。メール: {email}。役割: {role}。', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(362, 12, 'nl', 'Nieuw teamlid: {member_name}', 'Een nieuw teamlid \"{member_name}\" is toegevoegd aan het systeem. E-mail: {email}. Rol: {role}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(363, 12, 'pl', 'Nowy członek zespołu: {member_name}', 'Nowy członek zespołu \"{member_name}\" został dodany do systemu. E-mail: {email}. Rola: {role}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(364, 12, 'pt', 'Novo membro da equipe: {member_name}', 'Um novo membro da equipe \"{member_name}\" foi adicionado ao sistema. E-mail: {email}. Função: {role}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(365, 12, 'pt-BR', 'Novo membro da equipe: {member_name}', 'Um novo membro da equipe \"{member_name}\" foi adicionado ao sistema. E-mail: {email}. Função: {role}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(366, 12, 'ru', 'Новый участник команды: {member_name}', 'В систему добавлен новый участник команды \"{member_name}\". Эл. почта: {email}. Роль: {role}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(367, 12, 'tr', 'Yeni Ekip Üyesi: {member_name}', 'Yeni bir ekip üyesi \"{member_name}\" sisteme eklendi. E-posta: {email}. Rol: {role}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(368, 12, 'zh', '新团队成员: {member_name}', '新的团队成员“{member_name}”已添加到系统。电子邮件：{email}。角色：{role}。', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(369, 12, 'en', 'New Team Member: {member_name}', 'A new team member \"{member_name}\" has been added to the system. Email: {email}. Role: {role}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(370, 12, 'es', 'Nuevo miembro del equipo: {member_name}', 'Se ha agregado un nuevo miembro del equipo \"{member_name}\" al sistema. Correo electrónico: {email}. Rol: {role}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(371, 12, 'ar', 'عضو فريق جديد: {member_name}', 'تمت إضافة عضو فريق جديد \"{member_name}\" إلى النظام. البريد الإلكتروني: {email}. الدور: {role}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(372, 12, 'da', 'Nyt teammedlem: {member_name}', 'Et nyt teammedlem \"{member_name}\" er blevet tilføjet til systemet. E-mail: {email}. Rolle: {role}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(373, 12, 'de', 'Neues Teammitglied: {member_name}', 'Ein neues Teammitglied \"{member_name}\" wurde dem System hinzugefügt. E-Mail: {email}. Rolle: {role}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(374, 12, 'fr', 'Nouveau membre de l\'équipe : {member_name}', 'Un nouveau membre de l\'équipe \"{member_name}\" a été ajouté au système. E-mail : {email}. Rôle : {role}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(375, 12, 'he', 'נוסף חבר צוות חדש: {member_name}', 'נוסף חבר צוות חדש \"{member_name}\" למערכת. אימייל: {email}. תפקיד: {role}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(376, 12, 'it', 'Nuovo membro del team: {member_name}', 'È stato aggiunto un nuovo membro del team \"{member_name}\" al sistema. Email: {email}. Ruolo: {role}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(377, 12, 'ja', '新しいチームメンバー: {member_name}', '新しいチームメンバー「{member_name}」がシステムに追加されました。メール: {email}。役割: {role}。', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(378, 12, 'nl', 'Nieuw teamlid: {member_name}', 'Een nieuw teamlid \"{member_name}\" is toegevoegd aan het systeem. E-mail: {email}. Rol: {role}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(379, 12, 'pl', 'Nowy członek zespołu: {member_name}', 'Nowy członek zespołu \"{member_name}\" został dodany do systemu. E-mail: {email}. Rola: {role}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(380, 12, 'pt', 'Novo membro da equipe: {member_name}', 'Um novo membro da equipe \"{member_name}\" foi adicionado ao sistema. E-mail: {email}. Função: {role}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(381, 12, 'pt-BR', 'Novo membro da equipe: {member_name}', 'Um novo membro da equipe \"{member_name}\" foi adicionado ao sistema. E-mail: {email}. Função: {role}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(382, 12, 'ru', 'Новый участник команды: {member_name}', 'В систему добавлен новый участник команды \"{member_name}\". Эл. почта: {email}. Роль: {role}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(383, 12, 'tr', 'Yeni Ekip Üyesi: {member_name}', 'Yeni bir ekip üyesi \"{member_name}\" sisteme eklendi. E-posta: {email}. Rol: {role}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(384, 12, 'zh', '新团队成员: {member_name}', '新的团队成员“{member_name}”已添加到系统。电子邮件：{email}。角色：{role}。', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(385, 13, 'en', 'New Case: {case_number}', 'A new case ({case_number}) has been opened for you. Type: {case_type}. Assigned by {created_by}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(386, 13, 'es', 'Nuevo caso: {case_number}', 'Se ha abierto un nuevo caso ({case_number}) para usted. Tipo: {case_type}. Asignado por {created_by}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(387, 13, 'ar', 'قضية جديدة: {case_number}', 'تم فتح قضية جديدة ({case_number}) لك. النوع: {case_type}. تم التعيين بواسطة {created_by}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(388, 13, 'da', 'Ny sag: {case_number}', 'En ny sag ({case_number}) er blevet oprettet til dig. Type: {case_type}. Tildelt af {created_by}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(389, 13, 'de', 'Neuer Fall: {case_number}', 'Ein neuer Fall ({case_number}) wurde für Sie eröffnet. Typ: {case_type}. Zugewiesen von {created_by}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(390, 13, 'fr', 'Nouveau dossier : {case_number}', 'Un nouveau dossier ({case_number}) a été ouvert pour vous. Type : {case_type}. Assigné par {created_by}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(391, 13, 'he', 'תיק חדש: {case_number}', 'נפתח עבורך תיק חדש ({case_number}). סוג: {case_type}. הוקצה על ידי {created_by}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(392, 13, 'it', 'Nuovo caso: {case_number}', 'È stato aperto un nuovo caso ({case_number}) per te. Tipo: {case_type}. Assegnato da {created_by}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(393, 13, 'ja', '新しい案件: {case_number}', 'あなたのために新しい案件 ({case_number}) が作成されました。種類: {case_type}。担当者: {created_by}。', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(394, 13, 'nl', 'Nieuwe zaak: {case_number}', 'Een nieuwe zaak ({case_number}) is voor u geopend. Type: {case_type}. Toegevoegd door {created_by}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(395, 13, 'pl', 'Nowa sprawa: {case_number}', 'Nowa sprawa ({case_number}) została otwarta dla Ciebie. Typ: {case_type}. Przydzielony przez {created_by}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(396, 13, 'pt', 'Novo caso: {case_number}', 'Um novo caso ({case_number}) foi aberto para você. Tipo: {case_type}. Atribuído por {created_by}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(397, 13, 'pt-BR', 'Novo caso: {case_number}', 'Um novo caso ({case_number}) foi aberto para você. Tipo: {case_type}. Atribuído por {created_by}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(398, 13, 'ru', 'Новое дело: {case_number}', 'Для вас открыто новое дело ({case_number}). Тип: {case_type}. Назначено {created_by}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(399, 13, 'tr', 'Yeni Dava: {case_number}', 'Sizin için yeni bir dava ({case_number}) açıldı. Tür: {case_type}. Atayan: {created_by}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(400, 13, 'zh', '新案件: {case_number}', '为您开立了新案件 ({case_number})。类型：{case_type}。分配人：{created_by}。', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(401, 13, 'en', 'New Case: {case_number}', 'A new case ({case_number}) has been opened for you. Type: {case_type}. Assigned by {created_by}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(402, 13, 'es', 'Nuevo caso: {case_number}', 'Se ha abierto un nuevo caso ({case_number}) para usted. Tipo: {case_type}. Asignado por {created_by}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(403, 13, 'ar', 'قضية جديدة: {case_number}', 'تم فتح قضية جديدة ({case_number}) لك. النوع: {case_type}. تم التعيين بواسطة {created_by}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(404, 13, 'da', 'Ny sag: {case_number}', 'En ny sag ({case_number}) er blevet oprettet til dig. Type: {case_type}. Tildelt af {created_by}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(405, 13, 'de', 'Neuer Fall: {case_number}', 'Ein neuer Fall ({case_number}) wurde für Sie eröffnet. Typ: {case_type}. Zugewiesen von {created_by}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(406, 13, 'fr', 'Nouveau dossier : {case_number}', 'Un nouveau dossier ({case_number}) a été ouvert pour vous. Type : {case_type}. Assigné par {created_by}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(407, 13, 'he', 'תיק חדש: {case_number}', 'נפתח עבורך תיק חדש ({case_number}). סוג: {case_type}. הוקצה על ידי {created_by}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(408, 13, 'it', 'Nuovo caso: {case_number}', 'È stato aperto un nuovo caso ({case_number}) per te. Tipo: {case_type}. Assegnato da {created_by}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(409, 13, 'ja', '新しい案件: {case_number}', 'あなたのために新しい案件 ({case_number}) が作成されました。種類: {case_type}。担当者: {created_by}。', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(410, 13, 'nl', 'Nieuwe zaak: {case_number}', 'Een nieuwe zaak ({case_number}) is voor u geopend. Type: {case_type}. Toegevoegd door {created_by}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(411, 13, 'pl', 'Nowa sprawa: {case_number}', 'Nowa sprawa ({case_number}) została otwarta dla Ciebie. Typ: {case_type}. Przydzielony przez {created_by}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(412, 13, 'pt', 'Novo caso: {case_number}', 'Um novo caso ({case_number}) foi aberto para você. Tipo: {case_type}. Atribuído por {created_by}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(413, 13, 'pt-BR', 'Novo caso: {case_number}', 'Um novo caso ({case_number}) foi aberto para você. Tipo: {case_type}. Atribuído por {created_by}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(414, 13, 'ru', 'Новое дело: {case_number}', 'Для вас открыто новое дело ({case_number}). Тип: {case_type}. Назначено {created_by}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(415, 13, 'tr', 'Yeni Dava: {case_number}', 'Sizin için yeni bir dava ({case_number}) açıldı. Tür: {case_type}. Atayan: {created_by}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(416, 13, 'zh', '新案件: {case_number}', '为您开立了新案件 ({case_number})。类型：{case_type}。分配人：{created_by}。', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(417, 14, 'en', 'New Client: {client_name}', 'Welcome {client_name}! Your profile has been added successfully. Type: {client_type}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(418, 14, 'es', 'Nuevo cliente: {client_name}', '¡Bienvenido {client_name}! Su perfil se ha agregado correctamente. Tipo: {client_type}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(419, 14, 'ar', 'عميل جديد: {client_name}', 'مرحبًا {client_name}! تم إضافة ملفك الشخصي بنجاح. النوع: {client_type}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(420, 14, 'da', 'Ny klient: {client_name}', 'Velkommen {client_name}! Din profil er blevet tilføjet med succes. Type: {client_type}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(421, 14, 'de', 'Neuer Kunde: {client_name}', 'Willkommen {client_name}! Ihr Profil wurde erfolgreich hinzugefügt. Typ: {client_type}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(422, 14, 'fr', 'Nouveau client : {client_name}', 'Bienvenue {client_name} ! Votre profil a été ajouté avec succès. Type : {client_type}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(423, 14, 'he', 'לקוח חדש: {client_name}', 'ברוך הבא {client_name}! הפרופיל שלך נוסף בהצלחה. סוג: {client_type}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(424, 14, 'it', 'Nuovo cliente: {client_name}', 'Benvenuto {client_name}! Il tuo profilo è stato aggiunto con successo. Tipo: {client_type}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(425, 14, 'ja', '新しいクライアント: {client_name}', 'ようこそ {client_name} さん！あなたのプロフィールが正常に追加されました。タイプ: {client_type}。', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(426, 14, 'nl', 'Nieuwe klant: {client_name}', 'Welkom {client_name}! Uw profiel is succesvol toegevoegd. Type: {client_type}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(427, 14, 'pl', 'Nowy klient: {client_name}', 'Witamy {client_name}! Twój profil został pomyślnie dodany. Typ: {client_type}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(428, 14, 'pt', 'Novo cliente: {client_name}', 'Bem-vindo {client_name}! O seu perfil foi adicionado com sucesso. Tipo: {client_type}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(429, 14, 'pt-BR', 'Novo cliente: {client_name}', 'Bem-vindo {client_name}! Seu perfil foi adicionado com sucesso. Tipo: {client_type}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(430, 14, 'ru', 'Новый клиент: {client_name}', 'Добро пожаловать, {client_name}! Ваш профиль успешно добавлен. Тип: {client_type}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(431, 14, 'tr', 'Yeni Müşteri: {client_name}', 'Hoş geldiniz {client_name}! Profiliniz başarıyla eklendi. Tür: {client_type}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(432, 14, 'zh', '新客户: {client_name}', '欢迎 {client_name}！您的资料已成功添加。类型：{client_type}。', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(433, 14, 'en', 'New Client: {client_name}', 'Welcome {client_name}! Your profile has been added successfully. Type: {client_type}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(434, 14, 'es', 'Nuevo cliente: {client_name}', '¡Bienvenido {client_name}! Su perfil se ha agregado correctamente. Tipo: {client_type}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(435, 14, 'ar', 'عميل جديد: {client_name}', 'مرحبًا {client_name}! تم إضافة ملفك الشخصي بنجاح. النوع: {client_type}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(436, 14, 'da', 'Ny klient: {client_name}', 'Velkommen {client_name}! Din profil er blevet tilføjet med succes. Type: {client_type}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(437, 14, 'de', 'Neuer Kunde: {client_name}', 'Willkommen {client_name}! Ihr Profil wurde erfolgreich hinzugefügt. Typ: {client_type}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(438, 14, 'fr', 'Nouveau client : {client_name}', 'Bienvenue {client_name} ! Votre profil a été ajouté avec succès. Type : {client_type}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(439, 14, 'he', 'לקוח חדש: {client_name}', 'ברוך הבא {client_name}! הפרופיל שלך נוסף בהצלחה. סוג: {client_type}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(440, 14, 'it', 'Nuovo cliente: {client_name}', 'Benvenuto {client_name}! Il tuo profilo è stato aggiunto con successo. Tipo: {client_type}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(441, 14, 'ja', '新しいクライアント: {client_name}', 'ようこそ {client_name} さん！あなたのプロフィールが正常に追加されました。タイプ: {client_type}。', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(442, 14, 'nl', 'Nieuwe klant: {client_name}', 'Welkom {client_name}! Uw profiel is succesvol toegevoegd. Type: {client_type}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(443, 14, 'pl', 'Nowy klient: {client_name}', 'Witamy {client_name}! Twój profil został pomyślnie dodany. Typ: {client_type}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(444, 14, 'pt', 'Novo cliente: {client_name}', 'Bem-vindo {client_name}! O seu perfil foi adicionado com sucesso. Tipo: {client_type}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(445, 14, 'pt-BR', 'Novo cliente: {client_name}', 'Bem-vindo {client_name}! Seu perfil foi adicionado com sucesso. Tipo: {client_type}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(446, 14, 'ru', 'Новый клиент: {client_name}', 'Добро пожаловать, {client_name}! Ваш профиль успешно добавлен. Тип: {client_type}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(447, 14, 'tr', 'Yeni Müşteri: {client_name}', 'Hoş geldiniz {client_name}! Profiliniz başarıyla eklendi. Tür: {client_type}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(448, 14, 'zh', '新客户: {client_name}', '欢迎 {client_name}！您的资料已成功添加。类型：{client_type}。', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(449, 15, 'en', 'New Hearing: {case_number}', 'Your hearing for case {case_number} is scheduled on {hearing_date} at {court}. Judge: {judge}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(450, 15, 'es', 'Nueva audiencia: {case_number}', 'Su audiencia para el caso {case_number} está programada para el {hearing_date} en {court}. Juez: {judge}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(451, 15, 'ar', 'جلسة جديدة: {case_number}', 'تم تحديد جلستك للقضية {case_number} في {court} بتاريخ {hearing_date}. القاضي: {judge}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(452, 15, 'da', 'Ny høring: {case_number}', 'Din høring for sag {case_number} er planlagt til {hearing_date} ved {court}. Dommer: {judge}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(453, 15, 'de', 'Neue Anhörung: {case_number}', 'Ihre Anhörung für den Fall {case_number} ist für den {hearing_date} am {court} geplant. Richter: {judge}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(454, 15, 'fr', 'Nouvelle audience : {case_number}', 'Votre audience pour l\'affaire {case_number} est prévue le {hearing_date} au tribunal {court}. Juge : {judge}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(455, 15, 'he', 'דיון חדש: {case_number}', 'הדיון שלך בתיק {case_number} נקבע ליום {hearing_date} בבית המשפט {court}. שופט: {judge}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(456, 15, 'it', 'Nuova udienza: {case_number}', 'La tua udienza per il caso {case_number} è fissata per il {hearing_date} presso {court}. Giudice: {judge}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(457, 15, 'ja', '新しい審理: {case_number}', '{case_number} の審理は {hearing_date} に {court} で予定されています。裁判官: {judge}。', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(458, 15, 'nl', 'Nieuwe zitting: {case_number}', 'Uw zitting voor zaak {case_number} is gepland op {hearing_date} bij {court}. Rechter: {judge}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(459, 15, 'pl', 'Nowe przesłuchanie: {case_number}', 'Twoje przesłuchanie w sprawie {case_number} zaplanowano na {hearing_date} w {court}. Sędzia: {judge}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(460, 15, 'pt', 'Nova audiência: {case_number}', 'Sua audiência do caso {case_number} está marcada para {hearing_date} no tribunal {court}. Juiz: {judge}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(461, 15, 'pt-BR', 'Nova audiência: {case_number}', 'Sua audiência do caso {case_number} está marcada para {hearing_date} no tribunal {court}. Juiz: {judge}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(462, 15, 'ru', 'Новое слушание: {case_number}', 'Ваше слушание по делу {case_number} назначено на {hearing_date} в суде {court}. Судья: {judge}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(463, 15, 'tr', 'Yeni Duruşma: {case_number}', '{case_number} numaralı dava için duruşmanız {hearing_date} tarihinde {court}’ta planlandı. Hakim: {judge}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(464, 15, 'zh', '新听证会: {case_number}', '您的案件 {case_number} 的听证会已安排在 {hearing_date}，地点：{court}。法官：{judge}。', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(465, 15, 'en', 'New Hearing: {case_number}', 'Your hearing for case {case_number} is scheduled on {hearing_date} at {court}. Judge: {judge}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(466, 15, 'es', 'Nueva audiencia: {case_number}', 'Su audiencia para el caso {case_number} está programada para el {hearing_date} en {court}. Juez: {judge}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(467, 15, 'ar', 'جلسة جديدة: {case_number}', 'تم تحديد جلستك للقضية {case_number} في {court} بتاريخ {hearing_date}. القاضي: {judge}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(468, 15, 'da', 'Ny høring: {case_number}', 'Din høring for sag {case_number} er planlagt til {hearing_date} ved {court}. Dommer: {judge}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(469, 15, 'de', 'Neue Anhörung: {case_number}', 'Ihre Anhörung für den Fall {case_number} ist für den {hearing_date} am {court} geplant. Richter: {judge}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(470, 15, 'fr', 'Nouvelle audience : {case_number}', 'Votre audience pour l\'affaire {case_number} est prévue le {hearing_date} au tribunal {court}. Juge : {judge}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(471, 15, 'he', 'דיון חדש: {case_number}', 'הדיון שלך בתיק {case_number} נקבע ליום {hearing_date} בבית המשפט {court}. שופט: {judge}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(472, 15, 'it', 'Nuova udienza: {case_number}', 'La tua udienza per il caso {case_number} è fissata per il {hearing_date} presso {court}. Giudice: {judge}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(473, 15, 'ja', '新しい審理: {case_number}', '{case_number} の審理は {hearing_date} に {court} で予定されています。裁判官: {judge}。', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42');
INSERT INTO `notification_template_langs` (`id`, `parent_id`, `lang`, `title`, `content`, `created_by`, `created_at`, `updated_at`) VALUES
(474, 15, 'nl', 'Nieuwe zitting: {case_number}', 'Uw zitting voor zaak {case_number} is gepland op {hearing_date} bij {court}. Rechter: {judge}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(475, 15, 'pl', 'Nowe przesłuchanie: {case_number}', 'Twoje przesłuchanie w sprawie {case_number} zaplanowano na {hearing_date} w {court}. Sędzia: {judge}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(476, 15, 'pt', 'Nova audiência: {case_number}', 'Sua audiência do caso {case_number} está marcada para {hearing_date} no tribunal {court}. Juiz: {judge}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(477, 15, 'pt-BR', 'Nova audiência: {case_number}', 'Sua audiência do caso {case_number} está marcada para {hearing_date} no tribunal {court}. Juiz: {judge}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(478, 15, 'ru', 'Новое слушание: {case_number}', 'Ваше слушание по делу {case_number} назначено на {hearing_date} в суде {court}. Судья: {judge}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(479, 15, 'tr', 'Yeni Duruşma: {case_number}', '{case_number} numaralı dava için duruşmanız {hearing_date} tarihinde {court}’ta planlandı. Hakim: {judge}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(480, 15, 'zh', '新听证会: {case_number}', '您的案件 {case_number} 的听证会已安排在 {hearing_date}，地点：{court}。法官：{judge}。', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(481, 16, 'en', 'New Invoice: {invoice_number}', 'Invoice {invoice_number} issued for {client_name}. Amount: {amount}. Due on {due_date}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(482, 16, 'es', 'Nueva factura: {invoice_number}', 'Se emitió la factura {invoice_number} para {client_name}. Importe: {amount}. Vence el {due_date}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(483, 16, 'ar', 'فاتورة جديدة: {invoice_number}', 'تم إصدار الفاتورة {invoice_number} للعميل {client_name}. المبلغ: {amount}. تاريخ الاستحقاق: {due_date}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(484, 16, 'da', 'Ny faktura: {invoice_number}', 'Faktura {invoice_number} er udstedt til {client_name}. Beløb: {amount}. Forfalder den {due_date}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(485, 16, 'de', 'Neue Rechnung: {invoice_number}', 'Rechnung {invoice_number} wurde für {client_name} ausgestellt. Betrag: {amount}. Fällig am {due_date}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(486, 16, 'fr', 'Nouvelle facture : {invoice_number}', 'La facture {invoice_number} a été émise pour {client_name}. Montant : {amount}. Échéance : {due_date}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(487, 16, 'he', 'חשבונית חדשה: {invoice_number}', 'הונפקה חשבונית {invoice_number} עבור {client_name}. סכום: {amount}. תאריך יעד: {due_date}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(488, 16, 'it', 'Nuova fattura: {invoice_number}', 'La fattura {invoice_number} è stata emessa per {client_name}. Importo: {amount}. Scadenza: {due_date}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(489, 16, 'ja', '新しい請求書: {invoice_number}', '{client_name} 向けに請求書 {invoice_number} が発行されました。金額: {amount}。期限: {due_date}。', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(490, 16, 'nl', 'Nieuwe factuur: {invoice_number}', 'Factuur {invoice_number} is uitgegeven voor {client_name}. Bedrag: {amount}. Vervaldatum: {due_date}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(491, 16, 'pl', 'Nowa faktura: {invoice_number}', 'Wystawiono fakturę {invoice_number} dla {client_name}. Kwota: {amount}. Termin płatności: {due_date}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(492, 16, 'pt', 'Nova fatura: {invoice_number}', 'A fatura {invoice_number} foi emitida para {client_name}. Valor: {amount}. Vencimento: {due_date}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(493, 16, 'pt-BR', 'Nova fatura: {invoice_number}', 'A fatura {invoice_number} foi emitida para {client_name}. Valor: {amount}. Vencimento: {due_date}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(494, 16, 'ru', 'Новый счет: {invoice_number}', 'Счет {invoice_number} выставлен для {client_name}. Сумма: {amount}. Срок оплаты: {due_date}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(495, 16, 'tr', 'Yeni Fatura: {invoice_number}', '{client_name} için {invoice_number} numaralı fatura düzenlendi. Tutar: {amount}. Son tarih: {due_date}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(496, 16, 'zh', '新发票: {invoice_number}', '已为 {client_name} 开具发票 {invoice_number}。金额: {amount}。到期日: {due_date}。', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(497, 16, 'en', 'New Invoice: {invoice_number}', 'Invoice {invoice_number} issued for {client_name}. Amount: {amount}. Due on {due_date}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(498, 16, 'es', 'Nueva factura: {invoice_number}', 'Se emitió la factura {invoice_number} para {client_name}. Importe: {amount}. Vence el {due_date}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(499, 16, 'ar', 'فاتورة جديدة: {invoice_number}', 'تم إصدار الفاتورة {invoice_number} للعميل {client_name}. المبلغ: {amount}. تاريخ الاستحقاق: {due_date}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(500, 16, 'da', 'Ny faktura: {invoice_number}', 'Faktura {invoice_number} er udstedt til {client_name}. Beløb: {amount}. Forfalder den {due_date}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(501, 16, 'de', 'Neue Rechnung: {invoice_number}', 'Rechnung {invoice_number} wurde für {client_name} ausgestellt. Betrag: {amount}. Fällig am {due_date}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(502, 16, 'fr', 'Nouvelle facture : {invoice_number}', 'La facture {invoice_number} a été émise pour {client_name}. Montant : {amount}. Échéance : {due_date}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(503, 16, 'he', 'חשבונית חדשה: {invoice_number}', 'הונפקה חשבונית {invoice_number} עבור {client_name}. סכום: {amount}. תאריך יעד: {due_date}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(504, 16, 'it', 'Nuova fattura: {invoice_number}', 'La fattura {invoice_number} è stata emessa per {client_name}. Importo: {amount}. Scadenza: {due_date}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(505, 16, 'ja', '新しい請求書: {invoice_number}', '{client_name} 向けに請求書 {invoice_number} が発行されました。金額: {amount}。期限: {due_date}。', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(506, 16, 'nl', 'Nieuwe factuur: {invoice_number}', 'Factuur {invoice_number} is uitgegeven voor {client_name}. Bedrag: {amount}. Vervaldatum: {due_date}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(507, 16, 'pl', 'Nowa faktura: {invoice_number}', 'Wystawiono fakturę {invoice_number} dla {client_name}. Kwota: {amount}. Termin płatności: {due_date}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(508, 16, 'pt', 'Nova fatura: {invoice_number}', 'A fatura {invoice_number} foi emitida para {client_name}. Valor: {amount}. Vencimento: {due_date}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(509, 16, 'pt-BR', 'Nova fatura: {invoice_number}', 'A fatura {invoice_number} foi emitida para {client_name}. Valor: {amount}. Vencimento: {due_date}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(510, 16, 'ru', 'Новый счет: {invoice_number}', 'Счет {invoice_number} выставлен для {client_name}. Сумма: {amount}. Срок оплаты: {due_date}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(511, 16, 'tr', 'Yeni Fatura: {invoice_number}', '{client_name} için {invoice_number} numaralı fatura düzenlendi. Tutar: {amount}. Son tarih: {due_date}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(512, 16, 'zh', '新发票: {invoice_number}', '已为 {client_name} 开具发票 {invoice_number}。金额: {amount}。到期日: {due_date}。', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(513, 17, 'en', 'Invoice Sent: {invoice_number}', 'Your invoice {invoice_number} has been sent. Please review and complete payment by {due_date}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(514, 17, 'es', 'Factura enviada: {invoice_number}', 'Su factura {invoice_number} ha sido enviada. Revísela y complete el pago antes del {due_date}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(515, 17, 'ar', 'تم إرسال الفاتورة: {invoice_number}', 'تم إرسال فاتورتك {invoice_number}. يرجى المراجعة وإكمال الدفع قبل {due_date}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(516, 17, 'da', 'Faktura sendt: {invoice_number}', 'Din faktura {invoice_number} er blevet sendt. Gennemgå og betal inden {due_date}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(517, 17, 'de', 'Rechnung gesendet: {invoice_number}', 'Ihre Rechnung {invoice_number} wurde gesendet. Bitte prüfen und bezahlen bis {due_date}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(518, 17, 'fr', 'Facture envoyée : {invoice_number}', 'Votre facture {invoice_number} a été envoyée. Veuillez vérifier et effectuer le paiement avant le {due_date}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(519, 17, 'he', 'חשבונית נשלחה: {invoice_number}', 'החשבונית שלך {invoice_number} נשלחה. אנא בדוק ושלם עד {due_date}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(520, 17, 'it', 'Fattura inviata: {invoice_number}', 'La tua fattura {invoice_number} è stata inviata. Controlla e completa il pagamento entro il {due_date}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(521, 17, 'ja', '請求書送付済み: {invoice_number}', '請求書 {invoice_number} が送信されました。{due_date} までに確認して支払いを完了してください。', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(522, 17, 'nl', 'Factuur verzonden: {invoice_number}', 'Uw factuur {invoice_number} is verzonden. Controleer en betaal vóór {due_date}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(523, 17, 'pl', 'Faktura wysłana: {invoice_number}', 'Twoja faktura {invoice_number} została wysłana. Sprawdź i dokonaj płatności do {due_date}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(524, 17, 'pt', 'Fatura enviada: {invoice_number}', 'A sua fatura {invoice_number} foi enviada. Verifique e conclua o pagamento até {due_date}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(525, 17, 'pt-BR', 'Fatura enviada: {invoice_number}', 'Sua fatura {invoice_number} foi enviada. Verifique e conclua o pagamento até {due_date}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(526, 17, 'ru', 'Счет отправлен: {invoice_number}', 'Ваш счет {invoice_number} был отправлен. Проверьте и оплатите до {due_date}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(527, 17, 'tr', 'Fatura Gönderildi: {invoice_number}', 'Faturanız {invoice_number} gönderildi. Lütfen {due_date} tarihine kadar inceleyip ödemeyi tamamlayın.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(528, 17, 'zh', '发票已发送: {invoice_number}', '您的发票 {invoice_number} 已发送。请在 {due_date} 前查看并完成付款。', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(529, 17, 'en', 'Invoice Sent: {invoice_number}', 'Your invoice {invoice_number} has been sent. Please review and complete payment by {due_date}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(530, 17, 'es', 'Factura enviada: {invoice_number}', 'Su factura {invoice_number} ha sido enviada. Revísela y complete el pago antes del {due_date}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(531, 17, 'ar', 'تم إرسال الفاتورة: {invoice_number}', 'تم إرسال فاتورتك {invoice_number}. يرجى المراجعة وإكمال الدفع قبل {due_date}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(532, 17, 'da', 'Faktura sendt: {invoice_number}', 'Din faktura {invoice_number} er blevet sendt. Gennemgå og betal inden {due_date}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(533, 17, 'de', 'Rechnung gesendet: {invoice_number}', 'Ihre Rechnung {invoice_number} wurde gesendet. Bitte prüfen und bezahlen bis {due_date}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(534, 17, 'fr', 'Facture envoyée : {invoice_number}', 'Votre facture {invoice_number} a été envoyée. Veuillez vérifier et effectuer le paiement avant le {due_date}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(535, 17, 'he', 'חשבונית נשלחה: {invoice_number}', 'החשבונית שלך {invoice_number} נשלחה. אנא בדוק ושלם עד {due_date}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(536, 17, 'it', 'Fattura inviata: {invoice_number}', 'La tua fattura {invoice_number} è stata inviata. Controlla e completa il pagamento entro il {due_date}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(537, 17, 'ja', '請求書送付済み: {invoice_number}', '請求書 {invoice_number} が送信されました。{due_date} までに確認して支払いを完了してください。', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(538, 17, 'nl', 'Factuur verzonden: {invoice_number}', 'Uw factuur {invoice_number} is verzonden. Controleer en betaal vóór {due_date}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(539, 17, 'pl', 'Faktura wysłana: {invoice_number}', 'Twoja faktura {invoice_number} została wysłana. Sprawdź i dokonaj płatności do {due_date}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(540, 17, 'pt', 'Fatura enviada: {invoice_number}', 'A sua fatura {invoice_number} foi enviada. Verifique e conclua o pagamento até {due_date}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(541, 17, 'pt-BR', 'Fatura enviada: {invoice_number}', 'Sua fatura {invoice_number} foi enviada. Verifique e conclua o pagamento até {due_date}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(542, 17, 'ru', 'Счет отправлен: {invoice_number}', 'Ваш счет {invoice_number} был отправлен. Проверьте и оплатите до {due_date}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(543, 17, 'tr', 'Fatura Gönderildi: {invoice_number}', 'Faturanız {invoice_number} gönderildi. Lütfen {due_date} tarihine kadar inceleyip ödemeyi tamamlayın.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(544, 17, 'zh', '发票已发送: {invoice_number}', '您的发票 {invoice_number} 已发送。请在 {due_date} 前查看并完成付款。', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(545, 18, 'en', 'New Court: {court_name}', 'A new court \"{court_name}\" has been added to our records. Location: {location}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(546, 18, 'es', 'Nuevo tribunal: {court_name}', 'Se ha agregado un nuevo tribunal \"{court_name}\" a nuestros registros. Ubicación: {location}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(547, 18, 'ar', 'محكمة جديدة: {court_name}', 'تمت إضافة محكمة جديدة \"{court_name}\" إلى سجلاتنا. الموقع: {location}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(548, 18, 'da', 'Ny domstol: {court_name}', 'En ny domstol \"{court_name}\" er blevet tilføjet til vores registre. Placering: {location}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(549, 18, 'de', 'Neues Gericht: {court_name}', 'Ein neues Gericht \"{court_name}\" wurde zu unseren Aufzeichnungen hinzugefügt. Standort: {location}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(550, 18, 'fr', 'Nouveau tribunal : {court_name}', 'Un nouveau tribunal \"{court_name}\" a été ajouté à nos registres. Emplacement : {location}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(551, 18, 'he', 'בית משפט חדש: {court_name}', 'בית משפט חדש \"{court_name}\" נוסף לרישומים שלנו. מיקום: {location}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(552, 18, 'it', 'Nuovo tribunale: {court_name}', 'È stato aggiunto un nuovo tribunale \"{court_name}\" ai nostri archivi. Posizione: {location}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(553, 18, 'ja', '新しい裁判所: {court_name}', '新しい裁判所「{court_name}」が記録に追加されました。場所: {location}。', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(554, 18, 'nl', 'Nieuwe rechtbank: {court_name}', 'Een nieuwe rechtbank \"{court_name}\" is toegevoegd aan onze administratie. Locatie: {location}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(555, 18, 'pl', 'Nowy sąd: {court_name}', 'Nowy sąd \"{court_name}\" został dodany do naszych rejestrów. Lokalizacja: {location}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(556, 18, 'pt', 'Novo tribunal: {court_name}', 'Um novo tribunal \"{court_name}\" foi adicionado aos nossos registros. Localização: {location}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(557, 18, 'pt-BR', 'Novo tribunal: {court_name}', 'Um novo tribunal \"{court_name}\" foi adicionado aos nossos registros. Localização: {location}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(558, 18, 'ru', 'Новый суд: {court_name}', 'Новый суд \"{court_name}\" был добавлен в наши записи. Местоположение: {location}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(559, 18, 'tr', 'Yeni Mahkeme: {court_name}', 'Kayıtlarımıza yeni bir mahkeme \"{court_name}\" eklendi. Konum: {location}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(560, 18, 'zh', '新法院: {court_name}', '新的法院“{court_name}”已添加到我们的记录中。位置：{location}。', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(561, 18, 'en', 'New Court: {court_name}', 'A new court \"{court_name}\" has been added to our records. Location: {location}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(562, 18, 'es', 'Nuevo tribunal: {court_name}', 'Se ha agregado un nuevo tribunal \"{court_name}\" a nuestros registros. Ubicación: {location}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(563, 18, 'ar', 'محكمة جديدة: {court_name}', 'تمت إضافة محكمة جديدة \"{court_name}\" إلى سجلاتنا. الموقع: {location}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(564, 18, 'da', 'Ny domstol: {court_name}', 'En ny domstol \"{court_name}\" er blevet tilføjet til vores registre. Placering: {location}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(565, 18, 'de', 'Neues Gericht: {court_name}', 'Ein neues Gericht \"{court_name}\" wurde zu unseren Aufzeichnungen hinzugefügt. Standort: {location}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(566, 18, 'fr', 'Nouveau tribunal : {court_name}', 'Un nouveau tribunal \"{court_name}\" a été ajouté à nos registres. Emplacement : {location}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(567, 18, 'he', 'בית משפט חדש: {court_name}', 'בית משפט חדש \"{court_name}\" נוסף לרישומים שלנו. מיקום: {location}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(568, 18, 'it', 'Nuovo tribunale: {court_name}', 'È stato aggiunto un nuovo tribunale \"{court_name}\" ai nostri archivi. Posizione: {location}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(569, 18, 'ja', '新しい裁判所: {court_name}', '新しい裁判所「{court_name}」が記録に追加されました。場所: {location}。', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(570, 18, 'nl', 'Nieuwe rechtbank: {court_name}', 'Een nieuwe rechtbank \"{court_name}\" is toegevoegd aan onze administratie. Locatie: {location}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(571, 18, 'pl', 'Nowy sąd: {court_name}', 'Nowy sąd \"{court_name}\" został dodany do naszych rejestrów. Lokalizacja: {location}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(572, 18, 'pt', 'Novo tribunal: {court_name}', 'Um novo tribunal \"{court_name}\" foi adicionado aos nossos registros. Localização: {location}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(573, 18, 'pt-BR', 'Novo tribunal: {court_name}', 'Um novo tribunal \"{court_name}\" foi adicionado aos nossos registros. Localização: {location}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(574, 18, 'ru', 'Новый суд: {court_name}', 'Новый суд \"{court_name}\" был добавлен в наши записи. Местоположение: {location}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(575, 18, 'tr', 'Yeni Mahkeme: {court_name}', 'Kayıtlarımıza yeni bir mahkeme \"{court_name}\" eklendi. Konum: {location}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(576, 18, 'zh', '新法院: {court_name}', '新的法院“{court_name}”已添加到我们的记录中。位置：{location}。', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(577, 19, 'en', 'New Judge: {judge_name}', 'Judge {judge_name} ({specialization}) has been assigned to court {court}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(578, 19, 'es', 'Nuevo juez: {judge_name}', 'El juez {judge_name} ({specialization}) ha sido asignado al tribunal {court}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(579, 19, 'ar', 'قاضٍ جديد: {judge_name}', 'تم تعيين القاضي {judge_name} ({specialization}) في المحكمة {court}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(580, 19, 'da', 'Ny dommer: {judge_name}', 'Dommer {judge_name} ({specialization}) er blevet tildelt retten {court}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(581, 19, 'de', 'Neuer Richter: {judge_name}', 'Richter {judge_name} ({specialization}) wurde dem Gericht {court} zugewiesen.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(582, 19, 'fr', 'Nouveau juge : {judge_name}', 'Le juge {judge_name} ({specialization}) a été affecté au tribunal {court}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(583, 19, 'he', 'שופט חדש: {judge_name}', 'השופט {judge_name} ({specialization}) הוקצה לבית המשפט {court}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(584, 19, 'it', 'Nuovo giudice: {judge_name}', 'Il giudice {judge_name} ({specialization}) è stato assegnato al tribunale {court}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(585, 19, 'ja', '新しい裁判官: {judge_name}', '裁判官 {judge_name} ({specialization}) が裁判所 {court} に配属されました。', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(586, 19, 'nl', 'Nieuwe rechter: {judge_name}', 'Rechter {judge_name} ({specialization}) is toegewezen aan rechtbank {court}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(587, 19, 'pl', 'Nowy sędzia: {judge_name}', 'Sędzia {judge_name} ({specialization}) został przydzielony do sądu {court}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(588, 19, 'pt', 'Novo juiz: {judge_name}', 'O juiz {judge_name} ({specialization}) foi designado para o tribunal {court}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(589, 19, 'pt-BR', 'Novo juiz: {judge_name}', 'O juiz {judge_name} ({specialization}) foi designado para o tribunal {court}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(590, 19, 'ru', 'Новый судья: {judge_name}', 'Судья {judge_name} ({specialization}) назначен в суд {court}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(591, 19, 'tr', 'Yeni Hakim: {judge_name}', 'Hakim {judge_name} ({specialization}), {court} mahkemesine atandı.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(592, 19, 'zh', '新法官: {judge_name}', '法官“{judge_name}”（{specialization}）已被分配到法院 {court}。', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(593, 19, 'en', 'New Judge: {judge_name}', 'Judge {judge_name} ({specialization}) has been assigned to court {court}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(594, 19, 'es', 'Nuevo juez: {judge_name}', 'El juez {judge_name} ({specialization}) ha sido asignado al tribunal {court}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(595, 19, 'ar', 'قاضٍ جديد: {judge_name}', 'تم تعيين القاضي {judge_name} ({specialization}) في المحكمة {court}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(596, 19, 'da', 'Ny dommer: {judge_name}', 'Dommer {judge_name} ({specialization}) er blevet tildelt retten {court}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(597, 19, 'de', 'Neuer Richter: {judge_name}', 'Richter {judge_name} ({specialization}) wurde dem Gericht {court} zugewiesen.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(598, 19, 'fr', 'Nouveau juge : {judge_name}', 'Le juge {judge_name} ({specialization}) a été affecté au tribunal {court}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(599, 19, 'he', 'שופט חדש: {judge_name}', 'השופט {judge_name} ({specialization}) הוקצה לבית המשפט {court}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(600, 19, 'it', 'Nuovo giudice: {judge_name}', 'Il giudice {judge_name} ({specialization}) è stato assegnato al tribunale {court}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(601, 19, 'ja', '新しい裁判官: {judge_name}', '裁判官 {judge_name} ({specialization}) が裁判所 {court} に配属されました。', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(602, 19, 'nl', 'Nieuwe rechter: {judge_name}', 'Rechter {judge_name} ({specialization}) is toegewezen aan rechtbank {court}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(603, 19, 'pl', 'Nowy sędzia: {judge_name}', 'Sędzia {judge_name} ({specialization}) został przydzielony do sądu {court}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(604, 19, 'pt', 'Novo juiz: {judge_name}', 'O juiz {judge_name} ({specialization}) foi designado para o tribunal {court}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(605, 19, 'pt-BR', 'Novo juiz: {judge_name}', 'O juiz {judge_name} ({specialization}) foi designado para o tribunal {court}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(606, 19, 'ru', 'Новый судья: {judge_name}', 'Судья {judge_name} ({specialization}) назначен в суд {court}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(607, 19, 'tr', 'Yeni Hakim: {judge_name}', 'Hakim {judge_name} ({specialization}), {court} mahkemesine atandı.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(608, 19, 'zh', '新法官: {judge_name}', '法官“{judge_name}”（{specialization}）已被分配到法院 {court}。', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(609, 20, 'en', 'New Regulatory Body: {body_name}', 'Regulatory body \"{body_name}\" has been added under {jurisdiction}. Contact: {contact_info}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(610, 20, 'es', 'Nuevo organismo regulador: {body_name}', 'El organismo regulador \"{body_name}\" se ha añadido bajo {jurisdiction}. Contacto: {contact_info}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(611, 20, 'ar', 'هيئة تنظيمية جديدة: {body_name}', 'تمت إضافة الهيئة التنظيمية \"{body_name}\" ضمن {jurisdiction}. جهة الاتصال: {contact_info}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(612, 20, 'da', 'Ny tilsynsmyndighed: {body_name}', 'Tilsynsmyndigheden \"{body_name}\" er blevet tilføjet under {jurisdiction}. Kontakt: {contact_info}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(613, 20, 'de', 'Neue Aufsichtsbehörde: {body_name}', 'Die Aufsichtsbehörde \"{body_name}\" wurde unter {jurisdiction} hinzugefügt. Kontakt: {contact_info}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(614, 20, 'fr', 'Nouvel organisme de régulation : {body_name}', 'L\'organisme de régulation \"{body_name}\" a été ajouté sous {jurisdiction}. Contact : {contact_info}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(615, 20, 'he', 'גוף רגולטורי חדש: {body_name}', 'גוף רגולטורי \"{body_name}\" נוסף תחת {jurisdiction}. איש קשר: {contact_info}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(616, 20, 'it', 'Nuovo ente regolatore: {body_name}', 'L\'ente regolatore \"{body_name}\" è stato aggiunto sotto {jurisdiction}. Contatto: {contact_info}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(617, 20, 'ja', '新しい規制機関: {body_name}', '規制機関「{body_name}」が{jurisdiction}の下に追加されました。連絡先: {contact_info}。', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(618, 20, 'nl', 'Nieuwe regelgevende instantie: {body_name}', 'De regelgevende instantie \"{body_name}\" is toegevoegd onder {jurisdiction}. Contact: {contact_info}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(619, 20, 'pl', 'Nowy organ regulacyjny: {body_name}', 'Organ regulacyjny \"{body_name}\" został dodany pod {jurisdiction}. Kontakt: {contact_info}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(620, 20, 'pt', 'Novo órgão regulador: {body_name}', 'O órgão regulador \"{body_name}\" foi adicionado sob {jurisdiction}. Contato: {contact_info}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(621, 20, 'pt-BR', 'Novo órgão regulador: {body_name}', 'O órgão regulador \"{body_name}\" foi adicionado sob {jurisdiction}. Contato: {contact_info}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(622, 20, 'ru', 'Новый регулирующий орган: {body_name}', 'Регулирующий орган \"{body_name}\" добавлен в {jurisdiction}. Контакт: {contact_info}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(623, 20, 'tr', 'Yeni Düzenleyici Kurum: {body_name}', 'Düzenleyici kurum \"{body_name}\" {jurisdiction} yetkisi altına eklendi. İletişim: {contact_info}.', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(624, 20, 'zh', '新监管机构: {body_name}', '监管机构“{body_name}”已添加至 {jurisdiction}。联系方式：{contact_info}。', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(625, 20, 'en', 'New Regulatory Body: {body_name}', 'Regulatory body \"{body_name}\" has been added under {jurisdiction}. Contact: {contact_info}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(626, 20, 'es', 'Nuevo organismo regulador: {body_name}', 'El organismo regulador \"{body_name}\" se ha añadido bajo {jurisdiction}. Contacto: {contact_info}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(627, 20, 'ar', 'هيئة تنظيمية جديدة: {body_name}', 'تمت إضافة الهيئة التنظيمية \"{body_name}\" ضمن {jurisdiction}. جهة الاتصال: {contact_info}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(628, 20, 'da', 'Ny tilsynsmyndighed: {body_name}', 'Tilsynsmyndigheden \"{body_name}\" er blevet tilføjet under {jurisdiction}. Kontakt: {contact_info}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(629, 20, 'de', 'Neue Aufsichtsbehörde: {body_name}', 'Die Aufsichtsbehörde \"{body_name}\" wurde unter {jurisdiction} hinzugefügt. Kontakt: {contact_info}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(630, 20, 'fr', 'Nouvel organisme de régulation : {body_name}', 'L\'organisme de régulation \"{body_name}\" a été ajouté sous {jurisdiction}. Contact : {contact_info}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(631, 20, 'he', 'גוף רגולטורי חדש: {body_name}', 'גוף רגולטורי \"{body_name}\" נוסף תחת {jurisdiction}. איש קשר: {contact_info}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(632, 20, 'it', 'Nuovo ente regolatore: {body_name}', 'L\'ente regolatore \"{body_name}\" è stato aggiunto sotto {jurisdiction}. Contatto: {contact_info}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(633, 20, 'ja', '新しい規制機関: {body_name}', '規制機関「{body_name}」が{jurisdiction}の下に追加されました。連絡先: {contact_info}。', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(634, 20, 'nl', 'Nieuwe regelgevende instantie: {body_name}', 'De regelgevende instantie \"{body_name}\" is toegevoegd onder {jurisdiction}. Contact: {contact_info}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(635, 20, 'pl', 'Nowy organ regulacyjny: {body_name}', 'Organ regulacyjny \"{body_name}\" został dodany pod {jurisdiction}. Kontakt: {contact_info}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(636, 20, 'pt', 'Novo órgão regulador: {body_name}', 'O órgão regulador \"{body_name}\" foi adicionado sob {jurisdiction}. Contato: {contact_info}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(637, 20, 'pt-BR', 'Novo órgão regulador: {body_name}', 'O órgão regulador \"{body_name}\" foi adicionado sob {jurisdiction}. Contato: {contact_info}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(638, 20, 'ru', 'Новый регулирующий орган: {body_name}', 'Регулирующий орган \"{body_name}\" добавлен в {jurisdiction}. Контакт: {contact_info}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(639, 20, 'tr', 'Yeni Düzenleyici Kurum: {body_name}', 'Düzenleyici kurum \"{body_name}\" {jurisdiction} yetkisi altına eklendi. İletişim: {contact_info}.', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42'),
(640, 20, 'zh', '新监管机构: {body_name}', '监管机构“{body_name}”已添加至 {jurisdiction}。联系方式：{contact_info}。', 1, '2026-03-13 01:40:42', '2026-03-13 01:40:42');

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
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `invoice_id` bigint(20) UNSIGNED NOT NULL,
  `payment_method` varchar(255) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_date` date NOT NULL,
  `transaction_id` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'completed',
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payment_settings`
--

CREATE TABLE `payment_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(255) NOT NULL,
  `value` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payout_requests`
--

CREATE TABLE `payout_requests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `module` varchar(255) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `label` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `module`, `name`, `guard_name`, `label`, `description`, `created_at`, `updated_at`) VALUES
(1, 'dashboard', 'manage-dashboard', 'web', 'Manage Dashboard', 'Can view dashboard', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(2, 'users', 'manage-users', 'web', 'Manage Users', 'Can manage users', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(3, 'users', 'manage-any-users', 'web', 'Manage All Users', 'Manage Any Users', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(4, 'users', 'manage-own-users', 'web', 'Manage Own Users', 'Manage Limited Users that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(5, 'users', 'view-users', 'web', 'Manage Users', 'View Users', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(6, 'users', 'create-users', 'web', 'Create Users', 'Can create users', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(7, 'users', 'edit-users', 'web', 'Edit Users', 'Can edit users', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(8, 'users', 'delete-users', 'web', 'Delete Users', 'Can delete users', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(9, 'users', 'reset-password-users', 'web', 'Reset Password Users', 'Can reset password users', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(10, 'users', 'toggle-status-users', 'web', 'Change Status Users', 'Can change status users', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(11, 'roles', 'manage-roles', 'web', 'Manage Roles', 'Can manage roles', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(12, 'roles', 'manage-any-roles', 'web', 'Manage All Roles', 'Manage Any Roles', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(13, 'roles', 'manage-own-roles', 'web', 'Manage Own Roles', 'Manage Limited Roles that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(14, 'roles', 'view-roles', 'web', 'View Roles', 'View Roles', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(15, 'roles', 'create-roles', 'web', 'Create Roles', 'Can create roles', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(16, 'roles', 'edit-roles', 'web', 'Edit Roles', 'Can edit roles', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(17, 'roles', 'delete-roles', 'web', 'Delete Roles', 'Can delete roles', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(18, 'permissions', 'manage-permissions', 'web', 'Manage Permissions', 'Can manage permissions', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(19, 'permissions', 'manage-any-permissions', 'web', 'Manage All Permissions', 'Manage Any Permissions', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(20, 'permissions', 'manage-own-permissions', 'web', 'Manage Own Permissions', 'Manage Limited Permissions that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(21, 'permissions', 'view-permissions', 'web', 'View Permissions', 'View Permissions', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(22, 'permissions', 'create-permissions', 'web', 'Create Permissions', 'Can create permissions', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(23, 'permissions', 'edit-permissions', 'web', 'Edit Permissions', 'Can edit permissions', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(24, 'permissions', 'delete-permissions', 'web', 'Delete Permissions', 'Can delete permissions', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(25, 'companies', 'manage-companies', 'web', 'Manage Companies', 'Can manage Companies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(26, 'companies', 'manage-any-companies', 'web', 'Manage All Companies', 'Manage Any Companies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(27, 'companies', 'manage-own-companies', 'web', 'Manage Own Companies', 'Manage Limited Companies that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(28, 'companies', 'view-companies', 'web', 'View Companies', 'View Companies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(29, 'companies', 'create-companies', 'web', 'Create Companies', 'Can create Companies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(30, 'companies', 'edit-companies', 'web', 'Edit Companies', 'Can edit Companies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(31, 'companies', 'delete-companies', 'web', 'Delete Companies', 'Can delete Companies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(32, 'companies', 'reset-password-companies', 'web', 'Reset Password Companies', 'Can reset password Companies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(33, 'companies', 'toggle-status-companies', 'web', 'Change Status Companies', 'Can change status companies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(34, 'companies', 'manage-plans-companies', 'web', 'Manage Plan Companies', 'Can manage plans companies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(35, 'companies', 'upgrade-plan-companies', 'web', 'Upgrade Plan Companies', 'Can upgrade plan of companies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(36, 'plans', 'manage-plans', 'web', 'Manage Plans', 'Can manage subscription plans', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(37, 'plans', 'manage-any-plans', 'web', 'Manage All Plans', 'Manage Any Plans', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(38, 'plans', 'manage-own-plans', 'web', 'Manage Own Plans', 'Manage Limited Plans that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(39, 'plans', 'view-plans', 'web', 'View Plans', 'View Plans', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(40, 'plans', 'create-plans', 'web', 'Create Plans', 'Can create subscription plans', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(41, 'plans', 'edit-plans', 'web', 'Edit Plans', 'Can edit subscription plans', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(42, 'plans', 'delete-plans', 'web', 'Delete Plans', 'Can delete subscription plans', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(43, 'plans', 'request-plans', 'web', 'Request Plans', 'Can request subscription plans', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(44, 'plans', 'trial-plans', 'web', 'Trial Plans', 'Can start trial for subscription plans', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(45, 'plans', 'subscribe-plans', 'web', 'Subscribe Plans', 'Can subscribe to subscription plans', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(46, 'coupons', 'manage-coupons', 'web', 'Manage Coupons', 'Can manage subscription Coupons', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(47, 'coupons', 'manage-any-coupons', 'web', 'Manage All Coupons', 'Manage Any Coupons', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(48, 'coupons', 'manage-own-coupons', 'web', 'Manage Own Coupons', 'Manage Limited Coupons that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(49, 'coupons', 'view-coupons', 'web', 'View Coupons', 'View Coupons', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(50, 'coupons', 'create-coupons', 'web', 'Create Coupons', 'Can create subscription Coupons', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(51, 'coupons', 'edit-coupons', 'web', 'Edit Coupons', 'Can edit subscription Coupons', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(52, 'coupons', 'delete-coupons', 'web', 'Delete Coupons', 'Can delete subscription Coupons', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(53, 'coupons', 'toggle-status-coupons', 'web', 'Change Status Coupons', 'Can change status Coupons', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(54, 'plan_requests', 'manage-plan-requests', 'web', 'Manage Plan Requests', 'Can manage plan requests', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(55, 'plan_requests', 'manage-any-plan-requests', 'web', 'Manage All Plan Requests', 'Manage Any Plan Requests', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(56, 'plan_requests', 'manage-own-plan-requests', 'web', 'Manage Own Plan Requests', 'Manage Limited Plan Requests that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(57, 'plan_requests', 'view-plan-requests', 'web', 'View Plan Requests', 'View Plan Requests', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(58, 'plan_requests', 'create-plan-requests', 'web', 'Create Plan Requests', 'Can create plan requests', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(59, 'plan_requests', 'edit-plan-requests', 'web', 'Edit Plan Requests', 'Can edit plan requests', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(60, 'plan_requests', 'delete-plan-requests', 'web', 'Delete Plan Requests', 'Can delete plan requests', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(61, 'plan_requests', 'approve-plan-requests', 'web', 'Approve plan requests', 'Can approve plan requests', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(62, 'plan_requests', 'reject-plan-requests', 'web', 'Reject plan requests', 'Can reject plplan requests', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(63, 'plan_orders', 'manage-plan-orders', 'web', 'Manage Plan Orders', 'Can manage plan orders', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(64, 'plan_orders', 'manage-any-plan-orders', 'web', 'Manage All Plan Orders', 'Manage Any Plan Orders', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(65, 'plan_orders', 'manage-own-plan-orders', 'web', 'Manage Own Plan Orders', 'Manage Limited Plan Orders that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(66, 'plan_orders', 'view-plan-orders', 'web', 'View Plan Orders', 'View Plan Orders', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(67, 'plan_orders', 'create-plan-orders', 'web', 'Create Plan Orders', 'Can create plan orders', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(68, 'plan_orders', 'edit-plan-orders', 'web', 'Edit Plan Orders', 'Can edit plan orders', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(69, 'plan_orders', 'delete-plan-orders', 'web', 'Delete Plan Orders', 'Can delete plan orders', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(70, 'plan_orders', 'approve-plan-orders', 'web', 'Approve Plan Orders', 'Can approve plan orders', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(71, 'plan_orders', 'reject-plan-orders', 'web', 'Reject Plan Orders', 'Can reject plan orders', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(72, 'settings', 'manage-settings', 'web', 'Manage Settings', 'Can manage All settings', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(73, 'settings', 'manage-system-settings', 'web', 'Manage System Settings', 'Can manage system settings', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(74, 'settings', 'manage-email-settings', 'web', 'Manage Email Settings', 'Can manage email settings', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(75, 'settings', 'manage-brand-settings', 'web', 'Manage Brand Settings', 'Can manage brand settings', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(76, 'settings', 'manage-company-settings', 'web', 'Manage Company Settings', 'Can manage Company settings', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(77, 'settings', 'manage-storage-settings', 'web', 'Manage Storage Settings', 'Can manage storage settings', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(78, 'settings', 'manage-payment-settings', 'web', 'Manage Payment Settings', 'Can manage payment settings', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(79, 'settings', 'manage-currency-settings', 'web', 'Manage Currency Settings', 'Can manage currency settings', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(80, 'settings', 'manage-recaptcha-settings', 'web', 'Manage ReCaptch Settings', 'Can manage recaptcha settings', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(81, 'settings', 'manage-chatgpt-settings', 'web', 'Manage ChatGpt Settings', 'Can manage chatgpt settings', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(82, 'settings', 'manage-cookie-settings', 'web', 'Manage Cookie(GDPR) Settings', 'Can manage cookie settings', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(83, 'settings', 'manage-seo-settings', 'web', 'Manage Seo Settings', 'Can manage seo settings', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(84, 'settings', 'manage-cache-settings', 'web', 'Manage Cache Settings', 'Can manage cache settings', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(85, 'settings', 'manage-account-settings', 'web', 'Manage Account Settings', 'Can manage account settings', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(86, 'contact-us', 'manage-contact-us', 'web', 'Manage Contact Us', 'Can manage contact us messages', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(87, 'contact-us', 'view-contact-us', 'web', 'View Contact Us', 'View Contact Us messages', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(88, 'currencies', 'manage-currencies', 'web', 'Manage Currencies', 'Can manage currencies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(89, 'currencies', 'manage-any-currencies', 'web', 'Manage All currencies', 'Manage Any currencies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(90, 'currencies', 'manage-own-currencies', 'web', 'Manage Own currencies', 'Manage Limited currencies that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(91, 'currencies', 'view-currencies', 'web', 'View Currencies', 'View Currencies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(92, 'currencies', 'create-currencies', 'web', 'Create Currencies', 'Can create currencies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(93, 'currencies', 'edit-currencies', 'web', 'Edit Currencies', 'Can edit currencies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(94, 'currencies', 'delete-currencies', 'web', 'Delete Currencies', 'Can delete currencies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(95, 'client_billing_currencies', 'manage-client-billing-currencies', 'web', 'Manage Client Billing Currencies', 'Can manage client billing currencies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(96, 'client_billing_currencies', 'manage-any-client-billing-currencies', 'web', 'Manage All Client Billing Currencies', 'Manage Any Client Billing Currencies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(97, 'client_billing_currencies', 'manage-own-client-billing-currencies', 'web', 'Manage Own Client Billing Currencies', 'Manage Limited Client Billing Currencies that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(98, 'client_billing_currencies', 'view-client-billing-currencies', 'web', 'View Client Billing Currencies', 'View Client Billing Currencies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(99, 'client_billing_currencies', 'create-client-billing-currencies', 'web', 'Create Client Billing Currencies', 'Can create client billing currencies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(100, 'client_billing_currencies', 'edit-client-billing-currencies', 'web', 'Edit Client Billing Currencies', 'Can edit client billing currencies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(101, 'client_billing_currencies', 'delete-client-billing-currencies', 'web', 'Delete Client Billing Currencies', 'Can delete client billing currencies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(102, 'referral', 'manage-referral', 'web', 'Manage Referral', 'Can manage referral program', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(103, 'referral', 'manage-any-referral', 'web', 'Manage All Referral', 'Manage Any Referral', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(104, 'referral', 'manage-own-referral', 'web', 'Manage Own Referral', 'Manage Limited Referral that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(105, 'referral', 'manage-users-referral', 'web', 'Manage User Referral', 'Can manage user referral program', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(106, 'referral', 'manage-setting-referral', 'web', 'Manage Referral Setting', 'Can manage Referral Setting', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(107, 'referral', 'manage-payout-referral', 'web', 'Manage Referral Payout', 'Can manage Referral Payout program', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(108, 'referral', 'approve-payout-referral', 'web', 'Manage Referral', 'Can approve payout request', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(109, 'referral', 'reject-payout-referral', 'web', 'Manage Referral', 'Can approve payout request', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(110, 'language', 'manage-language', 'web', 'Manage Language', 'Can manage language', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(111, 'language', 'manage-any-language', 'web', 'Manage All Language', 'Manage Any Language', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(112, 'language', 'manage-own-language', 'web', 'Manage Own Language', 'Manage Limited Language that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(113, 'language', 'edit-language', 'web', 'Edit Language', 'Edit Language', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(114, 'language', 'view-language', 'web', 'View Language', 'View Language', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(115, 'media', 'manage-media', 'web', 'Manage Media', 'Can manage media', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(116, 'media', 'manage-any-media', 'web', 'Manage All Media', 'Manage Any media', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(117, 'media', 'manage-own-media', 'web', 'Manage Own Media', 'Manage Limited media that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(118, 'media', 'create-media', 'web', 'Create media', 'Create media', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(119, 'media', 'edit-media', 'web', 'Edit media', 'Edit media', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(120, 'media', 'delete-media', 'web', 'Delete media', 'Delete media', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(121, 'media', 'view-media', 'web', 'View media', 'View media', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(122, 'media', 'download-media', 'web', 'Download media', 'Download media', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(123, 'settings', 'manage-webhook-settings', 'web', 'Manage Webhook Settings', 'Can manage webhook settings', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(124, 'landing_page', 'manage-landing-page', 'web', 'Manage Landing Page', 'Can manage landing page', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(125, 'landing_page', 'manage-any-landing-page', 'web', 'Manage All Landing Page', 'Manage Any Landing Page', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(126, 'landing_page', 'manage-own-landing-page', 'web', 'Manage Own Landing Page', 'Manage Limited Landing Page that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(127, 'landing_page', 'view-landing-page', 'web', 'View Landing Page', 'View landing page', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(128, 'landing_page', 'edit-landing-page', 'web', 'Edit Landing Page', 'Edit landing page', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(129, 'client_types', 'manage-client-types', 'web', 'Manage Client Types', 'Can manage client types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(130, 'client_types', 'manage-any-client-types', 'web', 'Manage All Client Types', 'Manage Any Client Types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(131, 'client_types', 'manage-own-client-types', 'web', 'Manage Own Client Types', 'Manage Limited Client Types that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(132, 'client_types', 'view-client-types', 'web', 'View Client Types', 'View Client Types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(133, 'client_types', 'create-client-types', 'web', 'Create Client Types', 'Can create client types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(134, 'client_types', 'edit-client-types', 'web', 'Edit Client Types', 'Can edit client types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(135, 'client_types', 'delete-client-types', 'web', 'Delete Client Types', 'Can delete client types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(136, 'client_types', 'toggle-status-client-types', 'web', 'Toggle Status Client Types', 'Can toggle status of client types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(137, 'clients', 'manage-clients', 'web', 'Manage Clients', 'Can manage clients', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(138, 'clients', 'manage-any-clients', 'web', 'Manage All Clients', 'Manage Any Clients', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(139, 'clients', 'manage-own-clients', 'web', 'Manage Own Clients', 'Manage Limited Clients that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(140, 'clients', 'view-clients', 'web', 'View Clients', 'View Clients', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(141, 'clients', 'create-clients', 'web', 'Create Clients', 'Can create clients', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(142, 'clients', 'edit-clients', 'web', 'Edit Clients', 'Can edit clients', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(143, 'clients', 'delete-clients', 'web', 'Delete Clients', 'Can delete clients', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(144, 'clients', 'toggle-status-clients', 'web', 'Toggle Status Clients', 'Can toggle status of clients', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(145, 'clients', 'reset-client-password', 'web', 'Reset Client Password', 'Can reset client passwords', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(146, 'client_documents', 'manage-client-documents', 'web', 'Manage Client Documents', 'Can manage client documents', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(147, 'client_documents', 'manage-any-client-documents', 'web', 'Manage All Client Documents', 'Manage Any Client Documents', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(148, 'client_documents', 'manage-own-client-documents', 'web', 'Manage Own Client Documents', 'Manage Limited Client Documents that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(149, 'client_documents', 'view-client-documents', 'web', 'View Client Documents', 'View Client Documents', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(150, 'client_documents', 'create-client-documents', 'web', 'Create Client Documents', 'Can create client documents', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(151, 'client_documents', 'edit-client-documents', 'web', 'Edit Client Documents', 'Can edit client documents', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(152, 'client_documents', 'delete-client-documents', 'web', 'Delete Client Documents', 'Can delete client documents', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(153, 'client_documents', 'download-client-documents', 'web', 'Download Client Documents', 'Can download client documents', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(154, 'client_billing', 'manage-client-billing', 'web', 'Manage Client Billing', 'Can manage client billing information', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(155, 'client_billing', 'manage-any-client-billing', 'web', 'Manage All Client Billing', 'Manage Any Client Billing', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(156, 'client_billing', 'manage-own-client-billing', 'web', 'Manage Own Client Billing', 'Manage Limited Client Billing that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(157, 'client_billing', 'view-client-billing', 'web', 'View Client Billing', 'View Client Billing', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(158, 'client_billing', 'create-client-billing', 'web', 'Create Client Billing', 'Can create client billing information', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(159, 'client_billing', 'edit-client-billing', 'web', 'Edit Client Billing', 'Can edit client billing information', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(160, 'client_billing', 'delete-client-billing', 'web', 'Delete Client Billing', 'Can delete client billing information', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(161, 'company_profiles', 'manage-company-profiles', 'web', 'Manage Company Profiles', 'Can manage company profiles', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(162, 'company_profiles', 'manage-any-company-profiles', 'web', 'Manage All Company Profiles', 'Manage Any Company Profiles', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(163, 'company_profiles', 'manage-own-company-profiles', 'web', 'Manage Own Company Profiles', 'Manage Limited Company Profiles that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(164, 'company_profiles', 'view-company-profiles', 'web', 'View Company Profiles', 'View Company Profiles', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(165, 'company_profiles', 'create-company-profiles', 'web', 'Create Company Profiles', 'Can create company profiles', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(166, 'company_profiles', 'edit-company-profiles', 'web', 'Edit Company Profiles', 'Can edit company profiles', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(167, 'company_profiles', 'delete-company-profiles', 'web', 'Delete Company Profiles', 'Can delete company profiles', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(168, 'company_profiles', 'toggle-status-company-profiles', 'web', 'Toggle Status Company Profiles', 'Can toggle status of company profiles', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(169, 'practice_areas', 'manage-practice-areas', 'web', 'Manage Practice Areas', 'Can manage practice areas', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(170, 'practice_areas', 'manage-any-practice-areas', 'web', 'Manage All Practice Areas', 'Manage Any Practice Areas', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(171, 'practice_areas', 'manage-own-practice-areas', 'web', 'Manage Own Practice Areas', 'Manage Limited Practice Areas that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(172, 'practice_areas', 'view-practice-areas', 'web', 'View Practice Areas', 'View Practice Areas', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(173, 'practice_areas', 'create-practice-areas', 'web', 'Create Practice Areas', 'Can create practice areas', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(174, 'practice_areas', 'edit-practice-areas', 'web', 'Edit Practice Areas', 'Can edit practice areas', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(175, 'practice_areas', 'delete-practice-areas', 'web', 'Delete Practice Areas', 'Can delete practice areas', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(176, 'practice_areas', 'toggle-status-practice-areas', 'web', 'Toggle Status Practice Areas', 'Can toggle status of practice areas', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(177, 'company_settings', 'manage-any-company-settings', 'web', 'Manage All Company Settings', 'Manage Any Company Settings', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(178, 'company_settings', 'manage-own-company-settings', 'web', 'Manage Own Company Settings', 'Manage Limited Company Settings that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(179, 'company_settings', 'view-company-settings', 'web', 'View Company Settings', 'View Company Settings', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(180, 'company_settings', 'edit-company-settings', 'web', 'Edit Company Settings', 'Can edit company settings', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(181, 'case_documents', 'manage-case-documents', 'web', 'Manage Case Documents', 'Can manage case documents', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(182, 'case_documents', 'manage-any-case-documents', 'web', 'Manage All Case Documents', 'Manage Any Case Documents', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(183, 'case_documents', 'manage-own-case-documents', 'web', 'Manage Own Case Documents', 'Manage Limited Case Documents that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(184, 'case_documents', 'view-case-documents', 'web', 'View Case Documents', 'View Case Documents', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(185, 'case_documents', 'create-case-documents', 'web', 'Create Case Documents', 'Can create case documents', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(186, 'case_documents', 'edit-case-documents', 'web', 'Edit Case Documents', 'Can edit case documents', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(187, 'case_documents', 'delete-case-documents', 'web', 'Delete Case Documents', 'Can delete case documents', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(188, 'case_documents', 'download-case-documents', 'web', 'Download Case Documents', 'Can download case documents', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(189, 'case_notes', 'manage-case-notes', 'web', 'Manage Case Notes', 'Can manage case notes', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(190, 'case_notes', 'manage-any-case-notes', 'web', 'Manage All Case Notes', 'Manage Any Case Notes', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(191, 'case_notes', 'manage-own-case-notes', 'web', 'Manage Own Case Notes', 'Manage Limited Case Notes that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(192, 'case_notes', 'view-case-notes', 'web', 'View Case Notes', 'View Case Notes', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(193, 'case_notes', 'create-case-notes', 'web', 'Create Case Notes', 'Can create case notes', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(194, 'case_notes', 'edit-case-notes', 'web', 'Edit Case Notes', 'Can edit case notes', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(195, 'case_notes', 'delete-case-notes', 'web', 'Delete Case Notes', 'Can delete case notes', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(196, 'cases', 'manage-cases', 'web', 'Manage Cases', 'Can manage cases', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(197, 'cases', 'manage-any-cases', 'web', 'Manage All Cases', 'Manage Any Cases', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(198, 'cases', 'manage-own-cases', 'web', 'Manage Own Cases', 'Manage Limited Cases that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(199, 'cases', 'view-cases', 'web', 'View Cases', 'View Cases', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(200, 'cases', 'create-cases', 'web', 'Create Cases', 'Can create cases', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(201, 'cases', 'edit-cases', 'web', 'Edit Cases', 'Can edit cases', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(202, 'cases', 'delete-cases', 'web', 'Delete Cases', 'Can delete cases', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(203, 'cases', 'toggle-status-cases', 'web', 'Toggle Status Cases', 'Can toggle status of cases', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(204, 'case_types', 'manage-case-types', 'web', 'Manage Case Types', 'Can manage case types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(205, 'case_types', 'manage-any-case-types', 'web', 'Manage All Case Types', 'Manage Any Case Types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(206, 'case_types', 'manage-own-case-types', 'web', 'Manage Own Case Types', 'Manage Limited Case Types that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(207, 'case_types', 'view-case-types', 'web', 'View Case Types', 'View Case Types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(208, 'case_types', 'create-case-types', 'web', 'Create Case Types', 'Can create case types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(209, 'case_types', 'edit-case-types', 'web', 'Edit Case Types', 'Can edit case types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(210, 'case_types', 'delete-case-types', 'web', 'Delete Case Types', 'Can delete case types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(211, 'case_types', 'toggle-status-case-types', 'web', 'Toggle Status Case Types', 'Can toggle status of case types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(212, 'case_statuses', 'manage-case-statuses', 'web', 'Manage Case Statuses', 'Can manage case statuses', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(213, 'case_statuses', 'manage-any-case-statuses', 'web', 'Manage All Case Statuses', 'Manage Any Case Statuses', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(214, 'case_statuses', 'manage-own-case-statuses', 'web', 'Manage Own Case Statuses', 'Manage Limited Case Statuses that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(215, 'case_statuses', 'view-case-statuses', 'web', 'View Case Statuses', 'View Case Statuses', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(216, 'case_statuses', 'create-case-statuses', 'web', 'Create Case Statuses', 'Can create case statuses', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(217, 'case_statuses', 'edit-case-statuses', 'web', 'Edit Case Statuses', 'Can edit case statuses', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(218, 'case_statuses', 'delete-case-statuses', 'web', 'Delete Case Statuses', 'Can delete case statuses', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(219, 'case_statuses', 'toggle-status-case-statuses', 'web', 'Toggle Status Case Statuses', 'Can toggle status of case statuses', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(220, 'case_timelines', 'manage-case-timelines', 'web', 'Manage Case Timelines', 'Can manage case timelines', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(221, 'case_timelines', 'manage-any-case-timelines', 'web', 'Manage All Case Timelines', 'Manage Any Case Timelines', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(222, 'case_timelines', 'manage-own-case-timelines', 'web', 'Manage Own Case Timelines', 'Manage Limited Case Timelines that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(223, 'case_timelines', 'view-case-timelines', 'web', 'View Case Timelines', 'View Case Timelines', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(224, 'case_timelines', 'create-case-timelines', 'web', 'Create Case Timelines', 'Can create case timelines', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(225, 'case_timelines', 'edit-case-timelines', 'web', 'Edit Case Timelines', 'Can edit case timelines', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(226, 'case_timelines', 'delete-case-timelines', 'web', 'Delete Case Timelines', 'Can delete case timelines', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(227, 'case_timelines', 'toggle-status-case-timelines', 'web', 'Toggle Status Case Timelines', 'Can toggle status of case timelines', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(228, 'case_team_members', 'manage-case-team-members', 'web', 'Manage Case Team Members', 'Can manage case team members', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(229, 'case_team_members', 'manage-any-case-team-members', 'web', 'Manage All Case Team Members', 'Manage Any Case Team Members', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(230, 'case_team_members', 'manage-own-case-team-members', 'web', 'Manage Own Case Team Members', 'Manage Limited Case Team Members that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(231, 'case_team_members', 'view-case-team-members', 'web', 'View Case Team Members', 'View Case Team Members', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(232, 'case_team_members', 'create-case-team-members', 'web', 'Create Case Team Members', 'Can create case team members', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(233, 'case_team_members', 'edit-case-team-members', 'web', 'Edit Case Team Members', 'Can edit case team members', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(234, 'case_team_members', 'delete-case-team-members', 'web', 'Delete Case Team Members', 'Can delete case team members', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(235, 'case_team_members', 'toggle-status-case-team-members', 'web', 'Toggle Status Case Team Members', 'Can toggle status of case team members', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(236, 'document_types', 'manage-document-types', 'web', 'Manage Document Types', 'Can manage document types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(237, 'document_types', 'manage-any-document-types', 'web', 'Manage All Document Types', 'Manage Any Document Types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(238, 'document_types', 'manage-own-document-types', 'web', 'Manage Own Document Types', 'Manage Limited Document Types that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(239, 'document_types', 'view-document-types', 'web', 'View Document Types', 'View Document Types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(240, 'document_types', 'create-document-types', 'web', 'Create Document Types', 'Can create document types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(241, 'document_types', 'edit-document-types', 'web', 'Edit Document Types', 'Can edit document types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(242, 'document_types', 'delete-document-types', 'web', 'Delete Document Types', 'Can delete document types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(243, 'document_categories', 'manage-document-categories', 'web', 'Manage Document Categories', 'Can manage document categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(244, 'document_categories', 'manage-any-document-categories', 'web', 'Manage All Document Categories', 'Manage Any Document Categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(245, 'document_categories', 'manage-own-document-categories', 'web', 'Manage Own Document Categories', 'Manage Limited Document Categories that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(246, 'document_categories', 'view-document-categories', 'web', 'View Document Categories', 'View Document Categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(247, 'document_categories', 'create-document-categories', 'web', 'Create Document Categories', 'Can create document categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(248, 'document_categories', 'edit-document-categories', 'web', 'Edit Document Categories', 'Can edit document categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(249, 'document_categories', 'delete-document-categories', 'web', 'Delete Document Categories', 'Can delete document categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(250, 'document_categories', 'toggle-status-document-categories', 'web', 'Toggle Status Document Categories', 'Can toggle status of document categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(251, 'event_types', 'manage-event-types', 'web', 'Manage Event Types', 'Can manage event types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(252, 'event_types', 'manage-any-event-types', 'web', 'Manage All Event Types', 'Manage Any Event Types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(253, 'event_types', 'manage-own-event-types', 'web', 'Manage Own Event Types', 'Manage Limited Event Types that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(254, 'event_types', 'view-event-types', 'web', 'View Event Types', 'View Event Types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(255, 'event_types', 'create-event-types', 'web', 'Create Event Types', 'Can create event types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(256, 'event_types', 'edit-event-types', 'web', 'Edit Event Types', 'Can edit event types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(257, 'event_types', 'delete-event-types', 'web', 'Delete Event Types', 'Can delete event types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(258, 'court_types', 'manage-court-types', 'web', 'Manage Court Types', 'Can manage court types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(259, 'court_types', 'manage-any-court-types', 'web', 'Manage All Court Types', 'Manage Any Court Types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(260, 'court_types', 'manage-own-court-types', 'web', 'Manage Own Court Types', 'Manage Limited Court Types that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(261, 'court_types', 'view-court-types', 'web', 'View Court Types', 'View Court Types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(262, 'court_types', 'create-court-types', 'web', 'Create Court Types', 'Can create court types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(263, 'court_types', 'edit-court-types', 'web', 'Edit Court Types', 'Can edit court types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(264, 'court_types', 'delete-court-types', 'web', 'Delete Court Types', 'Can delete court types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(265, 'hearings', 'manage-hearings', 'web', 'Manage Hearings', 'Can manage hearings', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(266, 'hearings', 'manage-any-hearings', 'web', 'Manage All Hearings', 'Manage Any Hearings', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(267, 'hearings', 'manage-own-hearings', 'web', 'Manage Own Hearings', 'Manage Limited Hearings that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(268, 'hearings', 'view-hearings', 'web', 'View Hearings', 'View Hearings', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(269, 'hearings', 'create-hearings', 'web', 'Create Hearings', 'Can create hearings', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(270, 'hearings', 'edit-hearings', 'web', 'Edit Hearings', 'Can edit hearings', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(271, 'hearings', 'delete-hearings', 'web', 'Delete Hearings', 'Can delete hearings', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(272, 'courts', 'manage-courts', 'web', 'Manage Courts', 'Can manage courts', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(273, 'courts', 'manage-any-courts', 'web', 'Manage All Courts', 'Manage Any Courts', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(274, 'courts', 'manage-own-courts', 'web', 'Manage Own Courts', 'Manage Limited Courts that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(275, 'courts', 'view-courts', 'web', 'View Courts', 'View Courts', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(276, 'courts', 'create-courts', 'web', 'Create Courts', 'Can create courts', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(277, 'courts', 'edit-courts', 'web', 'Edit Courts', 'Can edit courts', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(278, 'courts', 'delete-courts', 'web', 'Delete Courts', 'Can delete courts', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(279, 'courts', 'toggle-status-courts', 'web', 'Toggle Status Courts', 'Can toggle status of courts', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(280, 'judges', 'manage-judges', 'web', 'Manage Judges', 'Can manage judges', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(281, 'judges', 'manage-any-judges', 'web', 'Manage All Judges', 'Manage Any Judges', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(282, 'judges', 'manage-own-judges', 'web', 'Manage Own Judges', 'Manage Limited Judges that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(283, 'judges', 'view-judges', 'web', 'View Judges', 'View Judges', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(284, 'judges', 'create-judges', 'web', 'Create Judges', 'Can create judges', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(285, 'judges', 'edit-judges', 'web', 'Edit Judges', 'Can edit judges', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(286, 'judges', 'delete-judges', 'web', 'Delete Judges', 'Can delete judges', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(287, 'judges', 'toggle-status-judges', 'web', 'Toggle Status Judges', 'Can toggle status of judges', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(288, 'hearing_types', 'manage-hearing-types', 'web', 'Manage Hearing Types', 'Can manage hearing types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(289, 'hearing_types', 'manage-any-hearing-types', 'web', 'Manage All Hearing Types', 'Manage Any Hearing Types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(290, 'hearing_types', 'manage-own-hearing-types', 'web', 'Manage Own Hearing Types', 'Manage Limited Hearing Types that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(291, 'hearing_types', 'view-hearing-types', 'web', 'View Hearing Types', 'View Hearing Types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(292, 'hearing_types', 'create-hearing-types', 'web', 'Create Hearing Types', 'Can create hearing types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(293, 'hearing_types', 'edit-hearing-types', 'web', 'Edit Hearing Types', 'Can edit hearing types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(294, 'hearing_types', 'delete-hearing-types', 'web', 'Delete Hearing Types', 'Can delete hearing types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(295, 'hearing_types', 'toggle-status-hearing-types', 'web', 'Toggle Status Hearing Types', 'Can toggle status of hearing types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(296, 'documents', 'manage-documents', 'web', 'Manage Documents', 'Can manage documents', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(297, 'documents', 'manage-any-documents', 'web', 'Manage All Documents', 'Manage Any Documents', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(298, 'documents', 'manage-own-documents', 'web', 'Manage Own Documents', 'Manage Limited Documents that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(299, 'documents', 'view-documents', 'web', 'View Documents', 'View Documents', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(300, 'documents', 'create-documents', 'web', 'Create Documents', 'Can create documents', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(301, 'documents', 'edit-documents', 'web', 'Edit Documents', 'Can edit documents', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(302, 'documents', 'delete-documents', 'web', 'Delete Documents', 'Can delete documents', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(303, 'documents', 'download-documents', 'web', 'Download Documents', 'Can download documents', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(304, 'documents', 'toggle-status-documents', 'web', 'Toggle Status Documents', 'Can toggle status of documents', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(305, 'document_versions', 'manage-document-versions', 'web', 'Manage Document Versions', 'Can manage document versions', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(306, 'document_versions', 'manage-any-document-versions', 'web', 'Manage All Document Versions', 'Manage Any Document Versions', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(307, 'document_versions', 'manage-own-document-versions', 'web', 'Manage Own Document Versions', 'Manage Limited Document Versions that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(308, 'document_versions', 'view-document-versions', 'web', 'View Document Versions', 'View Document Versions', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(309, 'document_versions', 'create-document-versions', 'web', 'Create Document Versions', 'Can create document versions', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(310, 'document_versions', 'delete-document-versions', 'web', 'Delete Document Versions', 'Can delete document versions', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(311, 'document_versions', 'download-document-versions', 'web', 'Download Document Versions', 'Can download document versions', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(312, 'document_versions', 'restore-document-versions', 'web', 'Restore Document Versions', 'Can restore document versions', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(313, 'document_comments', 'manage-document-comments', 'web', 'Manage Document Comments', 'Can manage document comments', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(314, 'document_comments', 'manage-any-document-comments', 'web', 'Manage All Document Comments', 'Manage Any Document Comments', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(315, 'document_comments', 'manage-own-document-comments', 'web', 'Manage Own Document Comments', 'Manage Limited Document Comments that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(316, 'document_comments', 'view-document-comments', 'web', 'View Document Comments', 'View Document Comments', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(317, 'document_comments', 'create-document-comments', 'web', 'Create Document Comments', 'Can create document comments', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(318, 'document_comments', 'edit-document-comments', 'web', 'Edit Document Comments', 'Can edit document comments', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(319, 'document_comments', 'delete-document-comments', 'web', 'Delete Document Comments', 'Can delete document comments', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(320, 'document_comments', 'resolve-document-comments', 'web', 'Resolve Document Comments', 'Can resolve document comments', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(321, 'document_permissions', 'manage-document-permissions', 'web', 'Manage Document Permissions', 'Can manage document permissions', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(322, 'document_permissions', 'manage-any-document-permissions', 'web', 'Manage All Document Permissions', 'Manage Any Document Permissions', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(323, 'document_permissions', 'manage-own-document-permissions', 'web', 'Manage Own Document Permissions', 'Manage Limited Document Permissions that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(324, 'document_permissions', 'view-document-permissions', 'web', 'View Document Permissions', 'View Document Permissions', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(325, 'document_permissions', 'create-document-permissions', 'web', 'Create Document Permissions', 'Can create document permissions', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(326, 'document_permissions', 'edit-document-permissions', 'web', 'Edit Document Permissions', 'Can edit document permissions', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(327, 'document_permissions', 'delete-document-permissions', 'web', 'Delete Document Permissions', 'Can delete document permissions', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(328, 'research_projects', 'manage-research-projects', 'web', 'Manage Research Projects', 'Can manage research projects', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(329, 'research_projects', 'manage-any-research-projects', 'web', 'Manage All Research Projects', 'Manage Any Research Projects', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(330, 'research_projects', 'manage-own-research-projects', 'web', 'Manage Own Research Projects', 'Manage Limited Research Projects that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39');
INSERT INTO `permissions` (`id`, `module`, `name`, `guard_name`, `label`, `description`, `created_at`, `updated_at`) VALUES
(331, 'research_projects', 'view-research-projects', 'web', 'View Research Projects', 'View Research Projects', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(332, 'research_projects', 'create-research-projects', 'web', 'Create Research Projects', 'Can create research projects', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(333, 'research_projects', 'edit-research-projects', 'web', 'Edit Research Projects', 'Can edit research projects', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(334, 'research_projects', 'delete-research-projects', 'web', 'Delete Research Projects', 'Can delete research projects', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(335, 'research_projects', 'toggle-status-research-projects', 'web', 'Toggle Status Research Projects', 'Can toggle status of research projects', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(336, 'research_sources', 'manage-research-sources', 'web', 'Manage Research Sources', 'Can manage research sources', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(337, 'research_sources', 'manage-any-research-sources', 'web', 'Manage All Research Sources', 'Manage Any Research Sources', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(338, 'research_sources', 'manage-own-research-sources', 'web', 'Manage Own Research Sources', 'Manage Limited Research Sources that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(339, 'research_sources', 'view-research-sources', 'web', 'View Research Sources', 'View Research Sources', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(340, 'research_sources', 'create-research-sources', 'web', 'Create Research Sources', 'Can create research sources', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(341, 'research_sources', 'edit-research-sources', 'web', 'Edit Research Sources', 'Can edit research sources', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(342, 'research_sources', 'delete-research-sources', 'web', 'Delete Research Sources', 'Can delete research sources', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(343, 'research_sources', 'toggle-status-research-sources', 'web', 'Toggle Status Research Sources', 'Can toggle status of research sources', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(344, 'research_categories', 'manage-research-categories', 'web', 'Manage Research Categories', 'Can manage research categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(345, 'research_categories', 'manage-any-research-categories', 'web', 'Manage All Research Categories', 'Manage Any Research Categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(346, 'research_categories', 'manage-own-research-categories', 'web', 'Manage Own Research Categories', 'Manage Limited Research Categories that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(347, 'research_categories', 'view-research-categories', 'web', 'View Research Categories', 'View Research Categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(348, 'research_categories', 'create-research-categories', 'web', 'Create Research Categories', 'Can create research categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(349, 'research_categories', 'edit-research-categories', 'web', 'Edit Research Categories', 'Can edit research categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(350, 'research_categories', 'delete-research-categories', 'web', 'Delete Research Categories', 'Can delete research categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(351, 'research_categories', 'toggle-status-research-categories', 'web', 'Toggle Status Research Categories', 'Can toggle status of research categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(352, 'knowledge_articles', 'manage-knowledge-articles', 'web', 'Manage Knowledge Articles', 'Can manage knowledge articles', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(353, 'knowledge_articles', 'manage-any-knowledge-articles', 'web', 'Manage All Knowledge Articles', 'Manage Any Knowledge Articles', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(354, 'knowledge_articles', 'manage-own-knowledge-articles', 'web', 'Manage Own Knowledge Articles', 'Manage Limited Knowledge Articles that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(355, 'knowledge_articles', 'view-knowledge-articles', 'web', 'View Knowledge Articles', 'View Knowledge Articles', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(356, 'knowledge_articles', 'create-knowledge-articles', 'web', 'Create Knowledge Articles', 'Can create knowledge articles', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(357, 'knowledge_articles', 'edit-knowledge-articles', 'web', 'Edit Knowledge Articles', 'Can edit knowledge articles', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(358, 'knowledge_articles', 'delete-knowledge-articles', 'web', 'Delete Knowledge Articles', 'Can delete knowledge articles', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(359, 'knowledge_articles', 'publish-knowledge-articles', 'web', 'Publish Knowledge Articles', 'Can publish knowledge articles', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(360, 'legal_precedents', 'manage-legal-precedents', 'web', 'Manage Legal Precedents', 'Can manage legal precedents', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(361, 'legal_precedents', 'manage-any-legal-precedents', 'web', 'Manage All Legal Precedents', 'Manage Any Legal Precedents', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(362, 'legal_precedents', 'manage-own-legal-precedents', 'web', 'Manage Own Legal Precedents', 'Manage Limited Legal Precedents that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(363, 'legal_precedents', 'view-legal-precedents', 'web', 'View Legal Precedents', 'View Legal Precedents', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(364, 'legal_precedents', 'create-legal-precedents', 'web', 'Create Legal Precedents', 'Can create legal precedents', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(365, 'legal_precedents', 'edit-legal-precedents', 'web', 'Edit Legal Precedents', 'Can edit legal precedents', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(366, 'legal_precedents', 'delete-legal-precedents', 'web', 'Delete Legal Precedents', 'Can delete legal precedents', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(367, 'legal_precedents', 'toggle-status-legal-precedents', 'web', 'Toggle Status Legal Precedents', 'Can toggle status of legal precedents', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(368, 'research_notes', 'manage-research-notes', 'web', 'Manage Research Notes', 'Can manage research notes', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(369, 'research_notes', 'manage-any-research-notes', 'web', 'Manage All Research Notes', 'Manage Any Research Notes', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(370, 'research_notes', 'manage-own-research-notes', 'web', 'Manage Own Research Notes', 'Manage Limited Research Notes that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(371, 'research_notes', 'view-research-notes', 'web', 'View Research Notes', 'View Research Notes', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(372, 'research_notes', 'create-research-notes', 'web', 'Create Research Notes', 'Can create research notes', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(373, 'research_notes', 'edit-research-notes', 'web', 'Edit Research Notes', 'Can edit research notes', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(374, 'research_notes', 'delete-research-notes', 'web', 'Delete Research Notes', 'Can delete research notes', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(375, 'research_citations', 'manage-research-citations', 'web', 'Manage Research Citations', 'Can manage research citations', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(376, 'research_citations', 'manage-any-research-citations', 'web', 'Manage All Research Citations', 'Manage Any Research Citations', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(377, 'research_citations', 'manage-own-research-citations', 'web', 'Manage Own Research Citations', 'Manage Limited Research Citations that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(378, 'research_citations', 'view-research-citations', 'web', 'View Research Citations', 'View Research Citations', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(379, 'research_citations', 'create-research-citations', 'web', 'Create Research Citations', 'Can create research citations', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(380, 'research_citations', 'edit-research-citations', 'web', 'Edit Research Citations', 'Can edit research citations', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(381, 'research_citations', 'delete-research-citations', 'web', 'Delete Research Citations', 'Can delete research citations', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(382, 'research_types', 'manage-research-types', 'web', 'Manage Research Types', 'Can manage research types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(383, 'research_types', 'manage-any-research-types', 'web', 'Manage All Research Types', 'Manage Any Research Types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(384, 'research_types', 'manage-own-research-types', 'web', 'Manage Own Research Types', 'Manage Limited Research Types that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(385, 'research_types', 'view-research-types', 'web', 'View Research Types', 'View Research Types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(386, 'research_types', 'create-research-types', 'web', 'Create Research Types', 'Can create research types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(387, 'research_types', 'edit-research-types', 'web', 'Edit Research Types', 'Can edit research types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(388, 'research_types', 'delete-research-types', 'web', 'Delete Research Types', 'Can delete research types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(389, 'research_types', 'toggle-status-research-types', 'web', 'Toggle Status Research Types', 'Can toggle status of research types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(390, 'compliance_requirements', 'manage-compliance-requirements', 'web', 'Manage Compliance Requirements', 'Can manage compliance requirements', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(391, 'compliance_requirements', 'manage-any-compliance-requirements', 'web', 'Manage All Compliance Requirements', 'Manage Any Compliance Requirements', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(392, 'compliance_requirements', 'manage-own-compliance-requirements', 'web', 'Manage Own Compliance Requirements', 'Manage Limited Compliance Requirements that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(393, 'compliance_requirements', 'view-compliance-requirements', 'web', 'View Compliance Requirements', 'View Compliance Requirements', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(394, 'compliance_requirements', 'create-compliance-requirements', 'web', 'Create Compliance Requirements', 'Can create compliance requirements', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(395, 'compliance_requirements', 'edit-compliance-requirements', 'web', 'Edit Compliance Requirements', 'Can edit compliance requirements', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(396, 'compliance_requirements', 'delete-compliance-requirements', 'web', 'Delete Compliance Requirements', 'Can delete compliance requirements', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(397, 'compliance_requirements', 'toggle-status-compliance-requirements', 'web', 'Toggle Status Compliance Requirements', 'Can toggle status of compliance requirements', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(398, 'compliance_categories', 'manage-compliance-categories', 'web', 'Manage Compliance Categories', 'Can manage compliance categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(399, 'compliance_categories', 'manage-any-compliance-categories', 'web', 'Manage All Compliance Categories', 'Manage Any Compliance Categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(400, 'compliance_categories', 'manage-own-compliance-categories', 'web', 'Manage Own Compliance Categories', 'Manage Limited Compliance Categories that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(401, 'compliance_categories', 'view-compliance-categories', 'web', 'View Compliance Categories', 'View Compliance Categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(402, 'compliance_categories', 'create-compliance-categories', 'web', 'Create Compliance Categories', 'Can create compliance categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(403, 'compliance_categories', 'edit-compliance-categories', 'web', 'Edit Compliance Categories', 'Can edit compliance categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(404, 'compliance_categories', 'delete-compliance-categories', 'web', 'Delete Compliance Categories', 'Can delete compliance categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(405, 'compliance_categories', 'toggle-status-compliance-categories', 'web', 'Toggle Status Compliance Categories', 'Can toggle status of compliance categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(406, 'compliance_frequencies', 'manage-compliance-frequencies', 'web', 'Manage Compliance Frequencies', 'Can manage compliance frequencies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(407, 'compliance_frequencies', 'manage-any-compliance-frequencies', 'web', 'Manage All Compliance Frequencies', 'Manage Any Compliance Frequencies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(408, 'compliance_frequencies', 'manage-own-compliance-frequencies', 'web', 'Manage Own Compliance Frequencies', 'Manage Limited Compliance Frequencies that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(409, 'compliance_frequencies', 'view-compliance-frequencies', 'web', 'View Compliance Frequencies', 'View Compliance Frequencies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(410, 'compliance_frequencies', 'create-compliance-frequencies', 'web', 'Create Compliance Frequencies', 'Can create compliance frequencies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(411, 'compliance_frequencies', 'edit-compliance-frequencies', 'web', 'Edit Compliance Frequencies', 'Can edit compliance frequencies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(412, 'compliance_frequencies', 'delete-compliance-frequencies', 'web', 'Delete Compliance Frequencies', 'Can delete compliance frequencies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(413, 'compliance_frequencies', 'toggle-status-compliance-frequencies', 'web', 'Toggle Status Compliance Frequencies', 'Can toggle status of compliance frequencies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(414, 'professional_licenses', 'manage-professional-licenses', 'web', 'Manage Professional Licenses', 'Can manage professional licenses', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(415, 'professional_licenses', 'manage-any-professional-licenses', 'web', 'Manage All Professional Licenses', 'Manage Any Professional Licenses', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(416, 'professional_licenses', 'manage-own-professional-licenses', 'web', 'Manage Own Professional Licenses', 'Manage Limited Professional Licenses that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(417, 'professional_licenses', 'view-professional-licenses', 'web', 'View Professional Licenses', 'View Professional Licenses', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(418, 'professional_licenses', 'create-professional-licenses', 'web', 'Create Professional Licenses', 'Can create professional licenses', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(419, 'professional_licenses', 'edit-professional-licenses', 'web', 'Edit Professional Licenses', 'Can edit professional licenses', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(420, 'professional_licenses', 'delete-professional-licenses', 'web', 'Delete Professional Licenses', 'Can delete professional licenses', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(421, 'professional_licenses', 'toggle-status-professional-licenses', 'web', 'Toggle Status Professional Licenses', 'Can toggle status of professional licenses', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(422, 'regulatory_bodies', 'manage-regulatory-bodies', 'web', 'Manage Regulatory Bodies', 'Can manage regulatory bodies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(423, 'regulatory_bodies', 'manage-any-regulatory-bodies', 'web', 'Manage All Regulatory Bodies', 'Manage Any Regulatory Bodies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(424, 'regulatory_bodies', 'manage-own-regulatory-bodies', 'web', 'Manage Own Regulatory Bodies', 'Manage Limited Regulatory Bodies that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(425, 'regulatory_bodies', 'view-regulatory-bodies', 'web', 'View Regulatory Bodies', 'View Regulatory Bodies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(426, 'regulatory_bodies', 'create-regulatory-bodies', 'web', 'Create Regulatory Bodies', 'Can create regulatory bodies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(427, 'regulatory_bodies', 'edit-regulatory-bodies', 'web', 'Edit Regulatory Bodies', 'Can edit regulatory bodies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(428, 'regulatory_bodies', 'delete-regulatory-bodies', 'web', 'Delete Regulatory Bodies', 'Can delete regulatory bodies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(429, 'regulatory_bodies', 'toggle-status-regulatory-bodies', 'web', 'Toggle Status Regulatory Bodies', 'Can toggle status of regulatory bodies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(430, 'compliance_policies', 'manage-compliance-policies', 'web', 'Manage Compliance Policies', 'Can manage compliance policies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(431, 'compliance_policies', 'manage-any-compliance-policies', 'web', 'Manage All Compliance Policies', 'Manage Any Compliance Policies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(432, 'compliance_policies', 'manage-own-compliance-policies', 'web', 'Manage Own Compliance Policies', 'Manage Limited Compliance Policies that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(433, 'compliance_policies', 'view-compliance-policies', 'web', 'View Compliance Policies', 'View Compliance Policies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(434, 'compliance_policies', 'create-compliance-policies', 'web', 'Create Compliance Policies', 'Can create compliance policies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(435, 'compliance_policies', 'edit-compliance-policies', 'web', 'Edit Compliance Policies', 'Can edit compliance policies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(436, 'compliance_policies', 'delete-compliance-policies', 'web', 'Delete Compliance Policies', 'Can delete compliance policies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(437, 'compliance_policies', 'toggle-status-compliance-policies', 'web', 'Toggle Status Compliance Policies', 'Can toggle status of compliance policies', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(438, 'cle_tracking', 'manage-cle-tracking', 'web', 'Manage CLE Tracking', 'Can manage CLE tracking records', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(439, 'cle_tracking', 'manage-any-cle-tracking', 'web', 'Manage All CLE Tracking', 'Manage Any CLE Tracking', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(440, 'cle_tracking', 'manage-own-cle-tracking', 'web', 'Manage Own CLE Tracking', 'Manage Limited CLE Tracking that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(441, 'cle_tracking', 'view-cle-tracking', 'web', 'View CLE Tracking', 'View CLE Tracking', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(442, 'cle_tracking', 'create-cle-tracking', 'web', 'Create CLE Tracking', 'Can create CLE tracking records', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(443, 'cle_tracking', 'edit-cle-tracking', 'web', 'Edit CLE Tracking', 'Can edit CLE tracking records', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(444, 'cle_tracking', 'delete-cle-tracking', 'web', 'Delete CLE Tracking', 'Can delete CLE tracking records', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(445, 'cle_tracking', 'download-cle-tracking', 'web', 'Download CLE Tracking', 'Can download CLE certificate files', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(446, 'risk_categories', 'manage-risk-categories', 'web', 'Manage Risk Categories', 'Can manage risk categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(447, 'risk_categories', 'manage-any-risk-categories', 'web', 'Manage All Risk Categories', 'Manage Any Risk Categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(448, 'risk_categories', 'manage-own-risk-categories', 'web', 'Manage Own Risk Categories', 'Manage Limited Risk Categories that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(449, 'risk_categories', 'view-risk-categories', 'web', 'View Risk Categories', 'View Risk Categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(450, 'risk_categories', 'create-risk-categories', 'web', 'Create Risk Categories', 'Can create risk categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(451, 'risk_categories', 'edit-risk-categories', 'web', 'Edit Risk Categories', 'Can edit risk categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(452, 'risk_categories', 'delete-risk-categories', 'web', 'Delete Risk Categories', 'Can delete risk categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(453, 'risk_categories', 'toggle-status-risk-categories', 'web', 'Toggle Status Risk Categories', 'Can toggle status of risk categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(454, 'risk_assessments', 'manage-risk-assessments', 'web', 'Manage Risk Assessments', 'Can manage risk assessments', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(455, 'risk_assessments', 'manage-any-risk-assessments', 'web', 'Manage All Risk Assessments', 'Manage Any Risk Assessments', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(456, 'risk_assessments', 'manage-own-risk-assessments', 'web', 'Manage Own Risk Assessments', 'Manage Limited Risk Assessments that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(457, 'risk_assessments', 'view-risk-assessments', 'web', 'View Risk Assessments', 'View Risk Assessments', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(458, 'risk_assessments', 'create-risk-assessments', 'web', 'Create Risk Assessments', 'Can create risk assessments', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(459, 'risk_assessments', 'edit-risk-assessments', 'web', 'Edit Risk Assessments', 'Can edit risk assessments', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(460, 'risk_assessments', 'delete-risk-assessments', 'web', 'Delete Risk Assessments', 'Can delete risk assessments', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(461, 'audit_types', 'manage-audit-types', 'web', 'Manage Audit Types', 'Can manage audit types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(462, 'audit_types', 'manage-any-audit-types', 'web', 'Manage All Audit Types', 'Manage Any Audit Types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(463, 'audit_types', 'manage-own-audit-types', 'web', 'Manage Own Audit Types', 'Manage Limited Audit Types that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(464, 'audit_types', 'view-audit-types', 'web', 'View Audit Types', 'View Audit Types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(465, 'audit_types', 'create-audit-types', 'web', 'Create Audit Types', 'Can create audit types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(466, 'audit_types', 'edit-audit-types', 'web', 'Edit Audit Types', 'Can edit audit types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(467, 'audit_types', 'delete-audit-types', 'web', 'Delete Audit Types', 'Can delete audit types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(468, 'audit_types', 'toggle-status-audit-types', 'web', 'Toggle Status Audit Types', 'Can toggle status of audit types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(469, 'compliance_audits', 'manage-compliance-audits', 'web', 'Manage Compliance Audits', 'Can manage compliance audits', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(470, 'compliance_audits', 'manage-any-compliance-audits', 'web', 'Manage All Compliance Audits', 'Manage Any Compliance Audits', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(471, 'compliance_audits', 'manage-own-compliance-audits', 'web', 'Manage Own Compliance Audits', 'Manage Limited Compliance Audits that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(472, 'compliance_audits', 'view-compliance-audits', 'web', 'View Compliance Audits', 'View Compliance Audits', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(473, 'compliance_audits', 'create-compliance-audits', 'web', 'Create Compliance Audits', 'Can create compliance audits', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(474, 'compliance_audits', 'edit-compliance-audits', 'web', 'Edit Compliance Audits', 'Can edit compliance audits', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(475, 'compliance_audits', 'delete-compliance-audits', 'web', 'Delete Compliance Audits', 'Can delete compliance audits', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(476, 'time_entries', 'manage-time-entries', 'web', 'Manage Time Entries', 'Can manage time entries', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(477, 'time_entries', 'manage-any-time-entries', 'web', 'Manage All Time Entries', 'Manage Any Time Entries', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(478, 'time_entries', 'manage-own-time-entries', 'web', 'Manage Own Time Entries', 'Manage Limited Time Entries that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(479, 'time_entries', 'view-time-entries', 'web', 'View Time Entries', 'View Time Entries', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(480, 'time_entries', 'create-time-entries', 'web', 'Create Time Entries', 'Can create time entries', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(481, 'time_entries', 'edit-time-entries', 'web', 'Edit Time Entries', 'Can edit time entries', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(482, 'time_entries', 'delete-time-entries', 'web', 'Delete Time Entries', 'Can delete time entries', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(483, 'time_entries', 'approve-time-entries', 'web', 'Approve Time Entries', 'Can approve time entries', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(484, 'time_entries', 'start-timer', 'web', 'Start Timer', 'Can start time tracking timer', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(485, 'time_entries', 'stop-timer', 'web', 'Stop Timer', 'Can stop time tracking timer', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(486, 'billing_rates', 'manage-billing-rates', 'web', 'Manage Billing Rates', 'Can manage billing rates', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(487, 'billing_rates', 'manage-any-billing-rates', 'web', 'Manage All Billing Rates', 'Manage Any Billing Rates', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(488, 'billing_rates', 'manage-own-billing-rates', 'web', 'Manage Own Billing Rates', 'Manage Limited Billing Rates that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(489, 'billing_rates', 'view-billing-rates', 'web', 'View Billing Rates', 'View Billing Rates', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(490, 'billing_rates', 'create-billing-rates', 'web', 'Create Billing Rates', 'Can create billing rates', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(491, 'billing_rates', 'edit-billing-rates', 'web', 'Edit Billing Rates', 'Can edit billing rates', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(492, 'billing_rates', 'delete-billing-rates', 'web', 'Delete Billing Rates', 'Can delete billing rates', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(493, 'billing_rates', 'toggle-status-billing-rates', 'web', 'Toggle Status Billing Rates', 'Can toggle status of billing rates', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(494, 'fee_types', 'manage-fee-types', 'web', 'Manage Fee Types', 'Can manage fee types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(495, 'fee_types', 'manage-any-fee-types', 'web', 'Manage All Fee Types', 'Manage Any Fee Types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(496, 'fee_types', 'manage-own-fee-types', 'web', 'Manage Own Fee Types', 'Manage Limited Fee Types that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(497, 'fee_types', 'view-fee-types', 'web', 'View Fee Types', 'View Fee Types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(498, 'fee_types', 'create-fee-types', 'web', 'Create Fee Types', 'Can create fee types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(499, 'fee_types', 'edit-fee-types', 'web', 'Edit Fee Types', 'Can edit fee types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(500, 'fee_types', 'delete-fee-types', 'web', 'Delete Fee Types', 'Can delete fee types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(501, 'fee_types', 'toggle-status-fee-types', 'web', 'Toggle Status Fee Types', 'Can toggle status of fee types', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(502, 'fee_structures', 'manage-fee-structures', 'web', 'Manage Fee Structures', 'Can manage fee structures', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(503, 'fee_structures', 'manage-any-fee-structures', 'web', 'Manage All Fee Structures', 'Manage Any Fee Structures', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(504, 'fee_structures', 'manage-own-fee-structures', 'web', 'Manage Own Fee Structures', 'Manage Limited Fee Structures that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(505, 'fee_structures', 'view-fee-structures', 'web', 'View Fee Structures', 'View Fee Structures', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(506, 'fee_structures', 'create-fee-structures', 'web', 'Create Fee Structures', 'Can create fee structures', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(507, 'fee_structures', 'edit-fee-structures', 'web', 'Edit Fee Structures', 'Can edit fee structures', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(508, 'fee_structures', 'delete-fee-structures', 'web', 'Delete Fee Structures', 'Can delete fee structures', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(509, 'fee_structures', 'toggle-status-fee-structures', 'web', 'Toggle Status Fee Structures', 'Can toggle status of fee structures', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(510, 'expenses', 'manage-expenses', 'web', 'Manage Expenses', 'Can manage expenses', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(511, 'expenses', 'manage-any-expenses', 'web', 'Manage All Expenses', 'Manage Any Expenses', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(512, 'expenses', 'manage-own-expenses', 'web', 'Manage Own Expenses', 'Manage Limited Expenses that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(513, 'expenses', 'view-expenses', 'web', 'View Expenses', 'View Expenses', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(514, 'expenses', 'create-expenses', 'web', 'Create Expenses', 'Can create expenses', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(515, 'expenses', 'edit-expenses', 'web', 'Edit Expenses', 'Can edit expenses', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(516, 'expenses', 'delete-expenses', 'web', 'Delete Expenses', 'Can delete expenses', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(517, 'expenses', 'approve-expenses', 'web', 'Approve Expenses', 'Can approve expenses', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(518, 'expense_categories', 'manage-expense-categories', 'web', 'Manage Expense Categories', 'Can manage expense categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(519, 'expense_categories', 'manage-any-expense-categories', 'web', 'Manage All Expense Categories', 'Manage Any Expense Categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(520, 'expense_categories', 'manage-own-expense-categories', 'web', 'Manage Own Expense Categories', 'Manage Limited Expense Categories that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(521, 'expense_categories', 'view-expense-categories', 'web', 'View Expense Categories', 'View Expense Categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(522, 'expense_categories', 'create-expense-categories', 'web', 'Create Expense Categories', 'Can create expense categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(523, 'expense_categories', 'edit-expense-categories', 'web', 'Edit Expense Categories', 'Can edit expense categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(524, 'expense_categories', 'delete-expense-categories', 'web', 'Delete Expense Categories', 'Can delete expense categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(525, 'expense_categories', 'toggle-status-expense-categories', 'web', 'Toggle Status Expense Categories', 'Can toggle status of expense categories', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(526, 'invoices', 'manage-invoices', 'web', 'Manage Invoices', 'Can manage invoices', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(527, 'invoices', 'manage-any-invoices', 'web', 'Manage All Invoices', 'Manage Any Invoices', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(528, 'invoices', 'manage-own-invoices', 'web', 'Manage Own Invoices', 'Manage Limited Invoices that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(529, 'invoices', 'view-invoices', 'web', 'View Invoices', 'View Invoices', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(530, 'invoices', 'create-invoices', 'web', 'Create Invoices', 'Can create invoices', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(531, 'invoices', 'edit-invoices', 'web', 'Edit Invoices', 'Can edit invoices', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(532, 'invoices', 'delete-invoices', 'web', 'Delete Invoices', 'Can delete invoices', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(533, 'invoices', 'send-invoices', 'web', 'Send Invoices', 'Can send invoices to clients', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(534, 'payments', 'manage-payments', 'web', 'Manage Payments', 'Can manage payments', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(535, 'payments', 'manage-any-payments', 'web', 'Manage All Payments', 'Manage Any Payments', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(536, 'payments', 'manage-own-payments', 'web', 'Manage Own Payments', 'Manage Limited Payments that is created by own', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(537, 'payments', 'view-payments', 'web', 'View Payments', 'View Payments', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(538, 'payments', 'create-payments', 'web', 'Create Payments', 'Can create payments', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(539, 'payments', 'edit-payments', 'web', 'Edit Payments', 'Can edit payments', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(540, 'payments', 'delete-payments', 'web', 'Delete Payments', 'Can delete payments', '2026-03-13 01:40:39', '2026-03-13 01:40:39'),
(541, 'tasks', 'manage-tasks', 'web', 'Manage Tasks', 'Can manage tasks', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(542, 'tasks', 'manage-any-tasks', 'web', 'Manage All Tasks', 'Manage Any Tasks', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(543, 'tasks', 'manage-own-tasks', 'web', 'Manage Own Tasks', 'Manage Limited Tasks that is created by own', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(544, 'tasks', 'view-tasks', 'web', 'View Tasks', 'View Tasks', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(545, 'tasks', 'create-tasks', 'web', 'Create Tasks', 'Can create tasks', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(546, 'tasks', 'edit-tasks', 'web', 'Edit Tasks', 'Can edit tasks', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(547, 'tasks', 'delete-tasks', 'web', 'Delete Tasks', 'Can delete tasks', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(548, 'tasks', 'assign-tasks', 'web', 'Assign Tasks', 'Can assign tasks to users', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(549, 'tasks', 'toggle-status-tasks', 'web', 'Toggle Status Tasks', 'Can toggle status of tasks', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(550, 'task_types', 'manage-task-types', 'web', 'Manage Task Types', 'Can manage task types', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(551, 'task_types', 'manage-any-task-types', 'web', 'Manage All Task Types', 'Manage Any Task Types', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(552, 'task_types', 'manage-own-task-types', 'web', 'Manage Own Task Types', 'Manage Limited Task Types that is created by own', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(553, 'task_types', 'view-task-types', 'web', 'View Task Types', 'View Task Types', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(554, 'task_types', 'create-task-types', 'web', 'Create Task Types', 'Can create task types', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(555, 'task_types', 'edit-task-types', 'web', 'Edit Task Types', 'Can edit task types', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(556, 'task_types', 'delete-task-types', 'web', 'Delete Task Types', 'Can delete task types', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(557, 'task_types', 'toggle-status-task-types', 'web', 'Toggle Status Task Types', 'Can toggle status of task types', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(558, 'task_statuses', 'manage-task-statuses', 'web', 'Manage Task Statuses', 'Can manage task statuses', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(559, 'task_statuses', 'manage-any-task-statuses', 'web', 'Manage All Task Statuses', 'Manage Any Task Statuses', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(560, 'task_statuses', 'manage-own-task-statuses', 'web', 'Manage Own Task Statuses', 'Manage Limited Task Statuses that is created by own', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(561, 'task_statuses', 'view-task-statuses', 'web', 'View Task Statuses', 'View Task Statuses', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(562, 'task_statuses', 'create-task-statuses', 'web', 'Create Task Statuses', 'Can create task statuses', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(563, 'task_statuses', 'edit-task-statuses', 'web', 'Edit Task Statuses', 'Can edit task statuses', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(564, 'task_statuses', 'delete-task-statuses', 'web', 'Delete Task Statuses', 'Can delete task statuses', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(565, 'task_statuses', 'toggle-status-task-statuses', 'web', 'Toggle Status Task Statuses', 'Can toggle status of task statuses', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(566, 'workflows', 'manage-workflows', 'web', 'Manage Workflows', 'Can manage workflows', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(567, 'workflows', 'manage-any-workflows', 'web', 'Manage All Workflows', 'Manage Any Workflows', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(568, 'workflows', 'manage-own-workflows', 'web', 'Manage Own Workflows', 'Manage Limited Workflows that is created by own', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(569, 'workflows', 'view-workflows', 'web', 'View Workflows', 'View Workflows', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(570, 'workflows', 'create-workflows', 'web', 'Create Workflows', 'Can create workflows', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(571, 'workflows', 'edit-workflows', 'web', 'Edit Workflows', 'Can edit workflows', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(572, 'workflows', 'delete-workflows', 'web', 'Delete Workflows', 'Can delete workflows', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(573, 'workflows', 'toggle-status-workflows', 'web', 'Toggle Status Workflows', 'Can toggle status of workflows', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(574, 'task_comments', 'manage-task-comments', 'web', 'Manage Task Comments', 'Can manage task comments', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(575, 'task_comments', 'manage-any-task-comments', 'web', 'Manage All Task Comments', 'Manage Any Task Comments', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(576, 'task_comments', 'manage-own-task-comments', 'web', 'Manage Own Task Comments', 'Manage Limited Task Comments that is created by own', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(577, 'task_comments', 'view-task-comments', 'web', 'View Task Comments', 'View Task Comments', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(578, 'task_comments', 'create-task-comments', 'web', 'Create Task Comments', 'Can create task comments', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(579, 'task_comments', 'edit-task-comments', 'web', 'Edit Task Comments', 'Can edit task comments', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(580, 'task_comments', 'delete-task-comments', 'web', 'Delete Task Comments', 'Can delete task comments', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(581, 'messages', 'manage-messages', 'web', 'Manage Messages', 'Can manage internal messages', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(582, 'messages', 'manage-any-messages', 'web', 'Manage All Messages', 'Manage Any Messages', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(583, 'messages', 'manage-own-messages', 'web', 'Manage Own Messages', 'Manage Limited Messages that is created by own', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(584, 'messages', 'view-messages', 'web', 'View Messages', 'View Messages', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(585, 'messages', 'send-messages', 'web', 'Send Messages', 'Can send messages', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(586, 'messages', 'delete-messages', 'web', 'Delete Messages', 'Can delete messages', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(587, 'calendar', 'manage-calendar', 'web', 'Manage Calendar', 'Can manage calendar', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(588, 'calendar', 'manage-any-calendar', 'web', 'Manage All Calendar', 'Manage Any Calendar Events', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(589, 'calendar', 'manage-own-calendar', 'web', 'Manage Own Calendar', 'Manage Own Calendar Events', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(590, 'calendar', 'view-calendar', 'web', 'View Calendar', 'View Calendar', '2026-03-13 01:40:40', '2026-03-13 01:40:40');

-- --------------------------------------------------------

--
-- Table structure for table `plans`
--

CREATE TABLE `plans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `price` double NOT NULL DEFAULT 0,
  `yearly_price` double DEFAULT NULL,
  `duration` varchar(100) NOT NULL,
  `max_users` int(11) NOT NULL DEFAULT 0,
  `max_cases` int(11) NOT NULL DEFAULT 0,
  `max_clients` int(11) NOT NULL DEFAULT 0,
  `description` text DEFAULT NULL,
  `enable_branding` varchar(255) NOT NULL DEFAULT 'on',
  `pwa_business` varchar(255) NOT NULL DEFAULT 'off',
  `enable_chatgpt` varchar(255) NOT NULL DEFAULT 'on',
  `storage_limit` float NOT NULL DEFAULT 0,
  `is_trial` varchar(255) DEFAULT NULL,
  `trial_day` int(11) NOT NULL DEFAULT 0,
  `is_plan_enable` varchar(255) NOT NULL DEFAULT 'on',
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `plans`
--

INSERT INTO `plans` (`id`, `name`, `price`, `yearly_price`, `duration`, `max_users`, `max_cases`, `max_clients`, `description`, `enable_branding`, `pwa_business`, `enable_chatgpt`, `storage_limit`, `is_trial`, `trial_day`, `is_plan_enable`, `is_default`, `created_at`, `updated_at`) VALUES
(1, 'Free', 0, 0, 'monthly', 50, 100, 50, 'Basic plan for solo practitioners just getting started.', 'on', 'off', 'off', 1, NULL, 0, 'on', 1, '2026-03-13 01:40:40', '2026-03-13 01:40:40');

-- --------------------------------------------------------

--
-- Table structure for table `plan_orders`
--

CREATE TABLE `plan_orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `plan_id` bigint(20) UNSIGNED NOT NULL,
  `coupon_id` bigint(20) UNSIGNED DEFAULT NULL,
  `billing_cycle` varchar(255) DEFAULT NULL,
  `order_number` varchar(255) NOT NULL,
  `original_price` decimal(10,2) NOT NULL,
  `discount_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `final_price` decimal(10,2) NOT NULL,
  `coupon_code` varchar(255) DEFAULT NULL,
  `payment_method` varchar(255) DEFAULT NULL,
  `payment_id` text DEFAULT NULL,
  `status` enum('pending','approved','rejected','cancelled') NOT NULL DEFAULT 'pending',
  `ordered_at` timestamp NOT NULL,
  `processed_at` timestamp NULL DEFAULT NULL,
  `processed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `plan_requests`
--

CREATE TABLE `plan_requests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `plan_id` bigint(20) UNSIGNED NOT NULL,
  `duration` varchar(255) NOT NULL DEFAULT 'monthly',
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `message` text DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `rejected_at` timestamp NULL DEFAULT NULL,
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `rejected_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `practice_areas`
--

CREATE TABLE `practice_areas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `area_id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `expertise_level` enum('beginner','intermediate','expert') NOT NULL DEFAULT 'intermediate',
  `is_primary` tinyint(1) NOT NULL DEFAULT 0,
  `certifications` text DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `professional_licenses`
--

CREATE TABLE `professional_licenses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `license_type` varchar(255) NOT NULL,
  `license_number` varchar(255) NOT NULL,
  `issuing_authority` varchar(255) NOT NULL,
  `jurisdiction` varchar(255) NOT NULL,
  `issue_date` date NOT NULL,
  `expiry_date` date NOT NULL,
  `status` enum('active','expired','suspended','revoked') NOT NULL DEFAULT 'active',
  `notes` text DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `referrals`
--

CREATE TABLE `referrals` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `commission_percentage` decimal(5,2) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `plan_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `referral_settings`
--

CREATE TABLE `referral_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `is_enabled` tinyint(1) NOT NULL DEFAULT 1,
  `commission_percentage` decimal(5,2) NOT NULL DEFAULT 10.00,
  `threshold_amount` decimal(10,2) NOT NULL DEFAULT 50.00,
  `guidelines` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `regulatory_bodies`
--

CREATE TABLE `regulatory_bodies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `jurisdiction` varchar(255) NOT NULL,
  `contact_email` varchar(255) DEFAULT NULL,
  `contact_phone` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `research_categories`
--

CREATE TABLE `research_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `color` varchar(7) NOT NULL DEFAULT '#3b82f6',
  `practice_area_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `research_citations`
--

CREATE TABLE `research_citations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `research_project_id` bigint(20) UNSIGNED NOT NULL,
  `citation_text` varchar(255) NOT NULL,
  `source_id` bigint(20) UNSIGNED DEFAULT NULL,
  `page_number` varchar(255) DEFAULT NULL,
  `citation_type` enum('case','statute','article','book','website','other') NOT NULL DEFAULT 'case',
  `notes` text DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `research_notes`
--

CREATE TABLE `research_notes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `research_project_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `note_content` longtext NOT NULL,
  `source_reference` text DEFAULT NULL,
  `tags` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`tags`)),
  `is_private` tinyint(1) NOT NULL DEFAULT 0,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `research_projects`
--

CREATE TABLE `research_projects` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `research_id` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `research_type_id` bigint(20) UNSIGNED DEFAULT NULL,
  `case_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('active','completed','on_hold','cancelled') NOT NULL DEFAULT 'active',
  `priority` enum('low','medium','high','urgent') NOT NULL DEFAULT 'medium',
  `due_date` date DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `research_sources`
--

CREATE TABLE `research_sources` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `source_name` varchar(255) NOT NULL,
  `source_type` enum('database','case_law','statutory','regulatory','secondary','custom') NOT NULL DEFAULT 'database',
  `description` text DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  `access_info` text DEFAULT NULL,
  `credentials` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`credentials`)),
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `research_types`
--

CREATE TABLE `research_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `risk_assessments`
--

CREATE TABLE `risk_assessments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `risk_title` varchar(255) NOT NULL,
  `risk_category_id` bigint(20) UNSIGNED NOT NULL,
  `description` text NOT NULL,
  `probability` enum('very_low','low','medium','high','very_high') NOT NULL DEFAULT 'medium',
  `impact` enum('very_low','low','medium','high','very_high') NOT NULL DEFAULT 'medium',
  `mitigation_plan` text DEFAULT NULL,
  `control_measures` text DEFAULT NULL,
  `assessment_date` date NOT NULL,
  `review_date` date DEFAULT NULL,
  `status` enum('identified','assessed','mitigated','monitored','closed') NOT NULL DEFAULT 'identified',
  `responsible_person` varchar(255) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `risk_categories`
--

CREATE TABLE `risk_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `color` varchar(7) NOT NULL DEFAULT '#3B82F6',
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `label` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `label`, `description`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 'superadmin', 'web', 'Super Admin', 'Super Admin has full access to all features', NULL, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(2, 'company', 'web', 'Company', 'Company has access to manage buissness', NULL, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(3, 'attorney', 'web', 'Attorney', 'Attorney with case management access', NULL, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(4, 'team_member', 'web', 'Team Member', 'Team member with limited access to company modules', 2, '2026-03-13 01:40:42', '2026-03-13 01:40:42');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(1, 2),
(1, 4),
(2, 1),
(2, 2),
(3, 1),
(3, 2),
(4, 1),
(4, 2),
(5, 1),
(5, 2),
(6, 1),
(6, 2),
(7, 1),
(7, 2),
(8, 1),
(8, 2),
(9, 1),
(9, 2),
(10, 1),
(10, 2),
(11, 1),
(11, 2),
(12, 1),
(12, 2),
(13, 1),
(13, 2),
(14, 1),
(14, 2),
(15, 1),
(15, 2),
(16, 1),
(16, 2),
(17, 1),
(17, 2),
(18, 1),
(18, 2),
(19, 1),
(19, 2),
(20, 1),
(20, 2),
(21, 1),
(21, 2),
(22, 1),
(23, 1),
(24, 1),
(25, 1),
(25, 2),
(26, 1),
(26, 2),
(27, 1),
(27, 2),
(28, 1),
(29, 1),
(30, 1),
(31, 1),
(32, 1),
(33, 1),
(34, 1),
(35, 1),
(36, 1),
(36, 2),
(37, 1),
(37, 2),
(38, 1),
(38, 2),
(39, 1),
(39, 2),
(40, 1),
(41, 1),
(42, 1),
(43, 1),
(43, 2),
(44, 1),
(44, 2),
(45, 1),
(45, 2),
(46, 1),
(46, 2),
(47, 1),
(47, 2),
(48, 1),
(48, 2),
(49, 1),
(50, 1),
(51, 1),
(52, 1),
(53, 1),
(54, 1),
(54, 2),
(55, 1),
(55, 2),
(56, 1),
(56, 2),
(57, 1),
(58, 1),
(59, 1),
(60, 1),
(61, 1),
(62, 1),
(63, 1),
(63, 2),
(64, 1),
(64, 2),
(65, 1),
(65, 2),
(66, 1),
(67, 1),
(68, 1),
(69, 1),
(70, 1),
(71, 1),
(72, 1),
(72, 2),
(73, 1),
(73, 2),
(74, 1),
(74, 2),
(75, 1),
(75, 2),
(76, 1),
(76, 2),
(77, 1),
(78, 1),
(78, 2),
(79, 1),
(79, 2),
(80, 1),
(81, 1),
(82, 1),
(83, 1),
(84, 1),
(85, 1),
(86, 1),
(87, 1),
(88, 1),
(88, 2),
(89, 1),
(89, 2),
(90, 1),
(90, 2),
(91, 1),
(92, 1),
(93, 1),
(94, 1),
(95, 1),
(95, 2),
(96, 1),
(96, 2),
(97, 1),
(97, 2),
(98, 1),
(98, 2),
(99, 1),
(99, 2),
(100, 1),
(100, 2),
(101, 1),
(101, 2),
(102, 1),
(102, 2),
(103, 1),
(103, 2),
(104, 1),
(104, 2),
(105, 1),
(105, 2),
(106, 1),
(107, 1),
(108, 1),
(109, 1),
(110, 1),
(110, 2),
(111, 1),
(111, 2),
(112, 1),
(112, 2),
(113, 1),
(113, 2),
(114, 1),
(114, 2),
(115, 1),
(115, 2),
(115, 4),
(116, 1),
(116, 2),
(117, 1),
(117, 2),
(117, 4),
(118, 1),
(118, 2),
(119, 1),
(119, 2),
(120, 1),
(120, 2),
(121, 1),
(121, 2),
(122, 1),
(122, 2),
(123, 1),
(123, 2),
(124, 1),
(125, 1),
(125, 2),
(126, 1),
(126, 2),
(127, 1),
(127, 2),
(128, 1),
(129, 1),
(129, 2),
(130, 1),
(130, 2),
(131, 1),
(131, 2),
(132, 1),
(132, 2),
(133, 1),
(133, 2),
(134, 1),
(134, 2),
(135, 1),
(135, 2),
(136, 1),
(136, 2),
(137, 1),
(137, 2),
(137, 3),
(137, 4),
(138, 1),
(138, 2),
(139, 1),
(139, 2),
(140, 1),
(140, 2),
(140, 3),
(140, 4),
(141, 1),
(141, 2),
(141, 4),
(142, 1),
(142, 2),
(142, 4),
(143, 1),
(143, 2),
(144, 1),
(144, 2),
(145, 1),
(145, 2),
(146, 1),
(146, 2),
(147, 1),
(147, 2),
(148, 1),
(148, 2),
(149, 1),
(149, 2),
(150, 1),
(150, 2),
(151, 1),
(151, 2),
(152, 1),
(152, 2),
(153, 1),
(153, 2),
(154, 1),
(154, 2),
(155, 1),
(155, 2),
(156, 1),
(156, 2),
(157, 1),
(157, 2),
(158, 1),
(158, 2),
(159, 1),
(159, 2),
(160, 1),
(160, 2),
(161, 1),
(161, 2),
(162, 1),
(162, 2),
(163, 1),
(163, 2),
(164, 1),
(164, 2),
(165, 1),
(165, 2),
(166, 1),
(166, 2),
(167, 1),
(167, 2),
(168, 1),
(168, 2),
(169, 1),
(169, 2),
(170, 1),
(170, 2),
(171, 1),
(171, 2),
(172, 1),
(172, 2),
(173, 1),
(173, 2),
(174, 1),
(174, 2),
(175, 1),
(175, 2),
(176, 1),
(176, 2),
(177, 1),
(177, 2),
(178, 1),
(178, 2),
(179, 1),
(179, 2),
(180, 1),
(180, 2),
(181, 1),
(181, 2),
(181, 4),
(182, 1),
(182, 2),
(183, 1),
(183, 2),
(184, 1),
(184, 2),
(184, 4),
(185, 1),
(185, 2),
(185, 4),
(186, 1),
(186, 2),
(186, 4),
(187, 1),
(187, 2),
(188, 1),
(188, 2),
(188, 4),
(189, 1),
(189, 2),
(189, 4),
(190, 1),
(190, 2),
(191, 1),
(191, 2),
(192, 1),
(192, 2),
(192, 4),
(193, 1),
(193, 2),
(193, 4),
(194, 1),
(194, 2),
(194, 4),
(195, 1),
(195, 2),
(196, 1),
(196, 2),
(196, 3),
(196, 4),
(197, 1),
(197, 2),
(198, 1),
(198, 2),
(199, 1),
(199, 2),
(199, 3),
(199, 4),
(200, 1),
(200, 2),
(200, 4),
(201, 1),
(201, 2),
(201, 4),
(202, 1),
(202, 2),
(203, 1),
(203, 2),
(203, 4),
(204, 1),
(204, 2),
(205, 1),
(205, 2),
(206, 1),
(206, 2),
(207, 1),
(207, 2),
(208, 1),
(208, 2),
(209, 1),
(209, 2),
(210, 1),
(210, 2),
(211, 1),
(211, 2),
(212, 1),
(212, 2),
(213, 1),
(213, 2),
(214, 1),
(214, 2),
(215, 1),
(215, 2),
(216, 1),
(216, 2),
(217, 1),
(217, 2),
(218, 1),
(218, 2),
(219, 1),
(219, 2),
(220, 1),
(220, 2),
(220, 4),
(221, 1),
(221, 2),
(222, 1),
(222, 2),
(223, 1),
(223, 2),
(223, 4),
(224, 1),
(224, 2),
(224, 4),
(225, 1),
(225, 2),
(225, 4),
(226, 1),
(226, 2),
(227, 1),
(227, 2),
(228, 1),
(228, 2),
(229, 1),
(229, 2),
(230, 1),
(230, 2),
(231, 1),
(231, 2),
(232, 1),
(232, 2),
(233, 1),
(233, 2),
(234, 1),
(234, 2),
(235, 1),
(235, 2),
(236, 1),
(236, 2),
(237, 1),
(237, 2),
(238, 1),
(238, 2),
(239, 1),
(239, 2),
(240, 1),
(240, 2),
(241, 1),
(241, 2),
(242, 1),
(242, 2),
(243, 1),
(243, 2),
(244, 1),
(244, 2),
(245, 1),
(245, 2),
(246, 1),
(246, 2),
(247, 1),
(247, 2),
(248, 1),
(248, 2),
(249, 1),
(249, 2),
(250, 1),
(250, 2),
(251, 1),
(251, 2),
(252, 1),
(252, 2),
(253, 1),
(253, 2),
(254, 1),
(254, 2),
(255, 1),
(255, 2),
(256, 1),
(256, 2),
(257, 1),
(257, 2),
(258, 1),
(258, 2),
(259, 1),
(259, 2),
(260, 1),
(260, 2),
(261, 1),
(261, 2),
(262, 1),
(262, 2),
(263, 1),
(263, 2),
(264, 1),
(264, 2),
(265, 1),
(265, 2),
(265, 4),
(266, 1),
(266, 2),
(267, 1),
(267, 2),
(268, 1),
(268, 2),
(268, 4),
(269, 1),
(269, 2),
(269, 4),
(270, 1),
(270, 2),
(270, 4),
(271, 1),
(271, 2),
(272, 1),
(272, 2),
(273, 1),
(273, 2),
(274, 1),
(274, 2),
(275, 1),
(275, 2),
(276, 1),
(276, 2),
(277, 1),
(277, 2),
(278, 1),
(278, 2),
(279, 1),
(279, 2),
(280, 1),
(280, 2),
(281, 1),
(281, 2),
(282, 1),
(282, 2),
(283, 1),
(283, 2),
(284, 1),
(284, 2),
(285, 1),
(285, 2),
(286, 1),
(286, 2),
(287, 1),
(287, 2),
(288, 1),
(288, 2),
(289, 1),
(289, 2),
(290, 1),
(290, 2),
(291, 1),
(291, 2),
(292, 1),
(292, 2),
(293, 1),
(293, 2),
(294, 1),
(294, 2),
(295, 1),
(295, 2),
(296, 1),
(296, 2),
(296, 3),
(296, 4),
(297, 1),
(297, 2),
(298, 1),
(298, 2),
(299, 1),
(299, 2),
(299, 3),
(299, 4),
(300, 1),
(300, 2),
(300, 4),
(301, 1),
(301, 2),
(301, 4),
(302, 1),
(302, 2),
(303, 1),
(303, 2),
(303, 4),
(304, 1),
(304, 2),
(305, 1),
(305, 2),
(306, 1),
(306, 2),
(307, 1),
(307, 2),
(308, 1),
(308, 2),
(309, 1),
(309, 2),
(310, 1),
(310, 2),
(311, 1),
(311, 2),
(312, 1),
(312, 2),
(313, 1),
(313, 2),
(313, 4),
(314, 1),
(314, 2),
(315, 1),
(315, 2),
(316, 1),
(316, 2),
(316, 4),
(317, 1),
(317, 2),
(317, 4),
(318, 1),
(318, 2),
(318, 4),
(319, 1),
(319, 2),
(320, 1),
(320, 2),
(321, 1),
(321, 2),
(321, 4),
(322, 1),
(322, 2),
(323, 1),
(323, 2),
(324, 1),
(324, 2),
(324, 4),
(325, 1),
(325, 2),
(326, 1),
(326, 2),
(327, 1),
(327, 2),
(328, 1),
(328, 2),
(328, 4),
(329, 1),
(329, 2),
(330, 1),
(330, 2),
(331, 1),
(331, 2),
(331, 4),
(332, 1),
(332, 2),
(332, 4),
(333, 1),
(333, 2),
(333, 4),
(334, 1),
(334, 2),
(335, 1),
(335, 2),
(336, 1),
(336, 2),
(337, 1),
(337, 2),
(338, 1),
(338, 2),
(339, 1),
(339, 2),
(340, 1),
(340, 2),
(341, 1),
(341, 2),
(342, 1),
(342, 2),
(343, 1),
(343, 2),
(344, 1),
(344, 2),
(345, 1),
(345, 2),
(346, 1),
(346, 2),
(347, 1),
(347, 2),
(348, 1),
(348, 2),
(349, 1),
(349, 2),
(350, 1),
(350, 2),
(351, 1),
(351, 2),
(352, 1),
(352, 2),
(352, 4),
(353, 1),
(353, 2),
(354, 1),
(354, 2),
(355, 1),
(355, 2),
(355, 4),
(356, 1),
(356, 2),
(356, 4),
(357, 1),
(357, 2),
(357, 4),
(358, 1),
(358, 2),
(359, 1),
(359, 2),
(360, 1),
(360, 2),
(360, 4),
(361, 1),
(361, 2),
(362, 1),
(362, 2),
(363, 1),
(363, 2),
(363, 4),
(364, 1),
(364, 2),
(364, 4),
(365, 1),
(365, 2),
(365, 4),
(366, 1),
(366, 2),
(367, 1),
(367, 2),
(368, 1),
(368, 2),
(369, 1),
(369, 2),
(370, 1),
(370, 2),
(371, 1),
(371, 2),
(372, 1),
(372, 2),
(373, 1),
(373, 2),
(374, 1),
(374, 2),
(375, 1),
(375, 2),
(376, 1),
(376, 2),
(377, 1),
(377, 2),
(378, 1),
(378, 2),
(379, 1),
(379, 2),
(380, 1),
(380, 2),
(381, 1),
(381, 2),
(382, 1),
(382, 2),
(383, 1),
(383, 2),
(384, 1),
(384, 2),
(385, 1),
(385, 2),
(386, 1),
(386, 2),
(387, 1),
(387, 2),
(388, 1),
(388, 2),
(389, 1),
(389, 2),
(390, 1),
(390, 2),
(391, 1),
(391, 2),
(392, 1),
(392, 2),
(393, 1),
(393, 2),
(394, 1),
(394, 2),
(395, 1),
(395, 2),
(396, 1),
(396, 2),
(397, 1),
(397, 2),
(398, 1),
(398, 2),
(399, 1),
(399, 2),
(400, 1),
(400, 2),
(401, 1),
(401, 2),
(402, 1),
(402, 2),
(403, 1),
(403, 2),
(404, 1),
(404, 2),
(405, 1),
(405, 2),
(406, 1),
(406, 2),
(407, 1),
(407, 2),
(408, 1),
(408, 2),
(409, 1),
(409, 2),
(410, 1),
(410, 2),
(411, 1),
(411, 2),
(412, 1),
(412, 2),
(413, 1),
(413, 2),
(414, 1),
(414, 2),
(415, 1),
(415, 2),
(416, 1),
(416, 2),
(417, 1),
(417, 2),
(418, 1),
(418, 2),
(419, 1),
(419, 2),
(420, 1),
(420, 2),
(421, 1),
(421, 2),
(422, 1),
(422, 2),
(423, 1),
(423, 2),
(424, 1),
(424, 2),
(425, 1),
(425, 2),
(426, 1),
(426, 2),
(427, 1),
(427, 2),
(428, 1),
(428, 2),
(429, 1),
(429, 2),
(430, 1),
(430, 2),
(431, 1),
(431, 2),
(432, 1),
(432, 2),
(433, 1),
(433, 2),
(434, 1),
(434, 2),
(435, 1),
(435, 2),
(436, 1),
(436, 2),
(437, 1),
(437, 2),
(438, 1),
(438, 2),
(439, 1),
(439, 2),
(440, 1),
(440, 2),
(441, 1),
(441, 2),
(442, 1),
(442, 2),
(443, 1),
(443, 2),
(444, 1),
(444, 2),
(445, 1),
(445, 2),
(446, 1),
(446, 2),
(447, 1),
(447, 2),
(448, 1),
(448, 2),
(449, 1),
(449, 2),
(450, 1),
(450, 2),
(451, 1),
(451, 2),
(452, 1),
(452, 2),
(453, 1),
(453, 2),
(454, 1),
(454, 2),
(455, 1),
(455, 2),
(456, 1),
(456, 2),
(457, 1),
(457, 2),
(458, 1),
(458, 2),
(459, 1),
(459, 2),
(460, 1),
(460, 2),
(461, 1),
(461, 2),
(462, 1),
(462, 2),
(463, 1),
(463, 2),
(464, 1),
(464, 2),
(465, 1),
(465, 2),
(466, 1),
(466, 2),
(467, 1),
(467, 2),
(468, 1),
(468, 2),
(469, 1),
(469, 2),
(470, 1),
(470, 2),
(471, 1),
(471, 2),
(472, 1),
(472, 2),
(473, 1),
(473, 2),
(474, 1),
(474, 2),
(475, 1),
(475, 2),
(476, 1),
(476, 2),
(476, 4),
(477, 1),
(477, 2),
(478, 1),
(478, 2),
(479, 1),
(479, 2),
(479, 4),
(480, 1),
(480, 2),
(480, 4),
(481, 1),
(481, 2),
(481, 4),
(482, 1),
(482, 2),
(483, 1),
(483, 2),
(484, 1),
(484, 2),
(484, 4),
(485, 1),
(485, 2),
(485, 4),
(486, 1),
(486, 2),
(487, 1),
(487, 2),
(488, 1),
(488, 2),
(489, 1),
(489, 2),
(490, 1),
(490, 2),
(491, 1),
(491, 2),
(492, 1),
(492, 2),
(493, 1),
(493, 2),
(494, 1),
(494, 2),
(495, 1),
(495, 2),
(496, 1),
(496, 2),
(497, 1),
(497, 2),
(498, 1),
(498, 2),
(499, 1),
(499, 2),
(500, 1),
(500, 2),
(501, 1),
(501, 2),
(502, 1),
(502, 2),
(503, 1),
(503, 2),
(504, 1),
(504, 2),
(505, 1),
(505, 2),
(506, 1),
(506, 2),
(507, 1),
(507, 2),
(508, 1),
(508, 2),
(509, 1),
(509, 2),
(510, 1),
(510, 2),
(511, 1),
(511, 2),
(512, 1),
(512, 2),
(513, 1),
(513, 2),
(514, 1),
(514, 2),
(515, 1),
(515, 2),
(516, 1),
(516, 2),
(517, 1),
(517, 2),
(518, 1),
(518, 2),
(519, 1),
(519, 2),
(520, 1),
(520, 2),
(521, 1),
(521, 2),
(522, 1),
(522, 2),
(523, 1),
(523, 2),
(524, 1),
(524, 2),
(525, 1),
(525, 2),
(526, 1),
(526, 2),
(527, 1),
(527, 2),
(528, 1),
(528, 2),
(529, 1),
(529, 2),
(530, 1),
(530, 2),
(531, 1),
(531, 2),
(532, 1),
(532, 2),
(533, 1),
(533, 2),
(534, 1),
(534, 2),
(535, 1),
(535, 2),
(536, 1),
(536, 2),
(537, 1),
(537, 2),
(538, 1),
(538, 2),
(539, 1),
(539, 2),
(540, 1),
(540, 2),
(541, 1),
(541, 2),
(541, 4),
(542, 1),
(542, 2),
(543, 1),
(543, 2),
(544, 1),
(544, 2),
(544, 4),
(545, 1),
(545, 2),
(545, 4),
(546, 1),
(546, 2),
(546, 4),
(547, 1),
(547, 2),
(548, 1),
(548, 2),
(548, 4),
(549, 1),
(549, 2),
(549, 4),
(550, 1),
(550, 2),
(551, 1),
(551, 2),
(552, 1),
(552, 2),
(553, 1),
(553, 2),
(554, 1),
(554, 2),
(555, 1),
(555, 2),
(556, 1),
(556, 2),
(557, 1),
(557, 2),
(558, 1),
(558, 2),
(559, 1),
(559, 2),
(560, 1),
(560, 2),
(561, 1),
(561, 2),
(562, 1),
(562, 2),
(563, 1),
(563, 2),
(564, 1),
(564, 2),
(565, 1),
(565, 2),
(566, 1),
(566, 2),
(567, 1),
(567, 2),
(568, 1),
(568, 2),
(569, 1),
(569, 2),
(570, 1),
(570, 2),
(571, 1),
(571, 2),
(572, 1),
(572, 2),
(573, 1),
(573, 2),
(574, 1),
(574, 2),
(575, 1),
(575, 2),
(576, 1),
(576, 2),
(577, 1),
(577, 2),
(578, 1),
(578, 2),
(579, 1),
(579, 2),
(580, 1),
(580, 2),
(581, 1),
(581, 2),
(581, 4),
(582, 1),
(582, 2),
(583, 1),
(583, 2),
(584, 1),
(584, 2),
(584, 4),
(585, 1),
(585, 2),
(585, 4),
(586, 1),
(586, 2),
(587, 1),
(587, 2),
(587, 4),
(588, 1),
(588, 2),
(589, 1),
(589, 2),
(589, 4),
(590, 1),
(590, 2),
(590, 4);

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
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(255) NOT NULL,
  `value` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `user_id`, `key`, `value`, `created_at`, `updated_at`) VALUES
(1, 1, 'defaultLanguage', 'en', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(2, 1, 'dateFormat', 'Y-m-d', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(3, 1, 'timeFormat', 'H:i', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(4, 1, 'calendarStartDay', 'sunday', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(5, 1, 'defaultTimezone', 'UTC', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(6, 1, 'emailVerification', '0', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(7, 1, 'landingPageEnabled', '1', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(8, 1, 'logoDark', '/images/logos/logo-dark.png', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(9, 1, 'logoLight', '/images/logos/logo-light.png', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(10, 1, 'favicon', '/images/logos/favicon.png', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(11, 1, 'titleText', 'Advocate', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(12, 1, 'footerText', '© 2026 Advocate. All rights reserved.', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(13, 1, 'themeColor', 'green', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(14, 1, 'customColor', '#10b77f', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(15, 1, 'sidebarVariant', 'inset', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(16, 1, 'sidebarStyle', 'plain', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(17, 1, 'layoutDirection', 'left', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(18, 1, 'themeMode', 'light', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(19, 1, 'storage_type', 'local', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(20, 1, 'storage_file_types', 'jpg,png,webp,gif,pdf,doc,docx,txt,csv', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(21, 1, 'storage_max_upload_size', '2048', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(22, 1, 'aws_access_key_id', '', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(23, 1, 'aws_secret_access_key', '', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(24, 1, 'aws_default_region', 'us-east-1', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(25, 1, 'aws_bucket', '', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(26, 1, 'aws_url', '', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(27, 1, 'aws_endpoint', '', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(28, 1, 'wasabi_access_key', '', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(29, 1, 'wasabi_secret_key', '', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(30, 1, 'wasabi_region', 'us-east-1', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(31, 1, 'wasabi_bucket', '', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(32, 1, 'wasabi_url', '', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(33, 1, 'wasabi_root', '', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(34, 1, 'decimalFormat', '2', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(35, 1, 'defaultCurrency', 'BDT', '2026-03-13 01:40:40', '2026-03-13 01:43:19'),
(36, 1, 'decimalSeparator', '.', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(37, 1, 'thousandsSeparator', ',', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(38, 1, 'floatNumber', '1', '2026-03-13 01:40:40', '2026-03-13 01:43:19'),
(39, 1, 'currencySymbolSpace', '1', '2026-03-13 01:40:40', '2026-03-13 01:43:19'),
(40, 1, 'currencySymbolPosition', 'before', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(41, 1, 'slack_enabled', '0', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(42, 1, 'slack_webhook_url', '', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(43, 1, 'recaptchaEnabled', '0', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(44, 1, 'recaptchaVersion', 'v2', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(45, 1, 'recaptchaSiteKey', '', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(46, 1, 'recaptchaSecretKey', '', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(47, 1, 'enableLogging', '0', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(48, 1, 'strictlyNecessaryCookies', '1', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(49, 1, 'cookieTitle', 'Cookie Consent', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(50, 1, 'strictlyCookieTitle', 'Strictly Necessary Cookies', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(51, 1, 'cookieDescription', 'We use cookies to enhance your browsing experience and provide personalized content.', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(52, 1, 'strictlyCookieDescription', 'These cookies are essential for the website to function properly.', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(53, 1, 'contactUsDescription', 'If you have any questions about our cookie policy, please contact us.', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(54, 1, 'contactUsUrl', 'https://example.com/contact', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(55, 2, 'calendarStartDay', 'sunday', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(56, 2, 'dateFormat', 'Y-m-d', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(57, 2, 'defaultLanguage', 'en', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(58, 2, 'defaultTimezone', 'UTC', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(59, 2, 'emailVerification', '0', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(60, 2, 'favicon', '/images/logos/favicon.png', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(61, 2, 'footerText', '© 2026 Advocate. All rights reserved.', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(62, 2, 'landingPageEnabled', '1', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(63, 2, 'logoDark', '/images/logos/logo-dark.png', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(64, 2, 'logoLight', '/images/logos/logo-light.png', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(65, 2, 'timeFormat', 'H:i', '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(66, 2, 'titleText', 'Advocate', '2026-03-13 01:40:40', '2026-03-13 01:40:40');

-- --------------------------------------------------------

--
-- Table structure for table `tasks`
--

CREATE TABLE `tasks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `task_id` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `priority` enum('critical','high','medium','low') NOT NULL DEFAULT 'medium',
  `status` enum('not_started','in_progress','completed','on_hold') NOT NULL DEFAULT 'not_started',
  `due_date` datetime DEFAULT NULL,
  `estimated_duration` int(11) DEFAULT NULL,
  `case_id` bigint(20) UNSIGNED DEFAULT NULL,
  `assigned_to` bigint(20) UNSIGNED DEFAULT NULL,
  `task_type_id` bigint(20) UNSIGNED DEFAULT NULL,
  `task_status_id` bigint(20) UNSIGNED DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `google_calendar_event_id` varchar(255) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task_comments`
--

CREATE TABLE `task_comments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `task_id` bigint(20) UNSIGNED NOT NULL,
  `comment_text` text NOT NULL,
  `is_internal` tinyint(1) NOT NULL DEFAULT 0,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task_statuses`
--

CREATE TABLE `task_statuses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `color` varchar(7) NOT NULL DEFAULT '#6B7280',
  `is_completed` tinyint(1) NOT NULL DEFAULT 0,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task_types`
--

CREATE TABLE `task_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `color` varchar(7) NOT NULL DEFAULT '#3B82F6',
  `default_duration` int(11) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `time_entries`
--

CREATE TABLE `time_entries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `entry_id` varchar(255) NOT NULL,
  `case_id` bigint(20) UNSIGNED DEFAULT NULL,
  `client_id` bigint(20) UNSIGNED DEFAULT NULL,
  `invoice_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `description` text NOT NULL,
  `hours` decimal(8,2) NOT NULL,
  `billable_rate` decimal(10,2) DEFAULT NULL,
  `billing_rate_type` enum('hourly','fixed','contingency') NOT NULL DEFAULT 'hourly',
  `is_billable` tinyint(1) NOT NULL DEFAULT 1,
  `entry_date` date NOT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `status` enum('draft','submitted','approved','billed') NOT NULL DEFAULT 'draft',
  `notes` text DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `lang` varchar(255) DEFAULT 'en',
  `avatar` varchar(255) DEFAULT NULL,
  `type` varchar(20) NOT NULL DEFAULT 'company',
  `plan_id` bigint(20) UNSIGNED DEFAULT NULL,
  `plan_expire_date` date DEFAULT NULL,
  `requested_plan` int(11) NOT NULL DEFAULT 0,
  `created_by` int(11) NOT NULL DEFAULT 0,
  `mode` varchar(255) NOT NULL DEFAULT 'light',
  `plan_is_active` int(11) NOT NULL DEFAULT 1,
  `storage_limit` float NOT NULL DEFAULT 0,
  `is_enable_login` int(11) NOT NULL DEFAULT 1,
  `google2fa_enable` int(11) NOT NULL DEFAULT 0,
  `google2fa_secret` text DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'active',
  `is_trial` varchar(255) DEFAULT NULL,
  `trial_day` int(11) NOT NULL DEFAULT 0,
  `trial_expire_date` date DEFAULT NULL,
  `active_module` text DEFAULT NULL,
  `referral_code` int(11) NOT NULL DEFAULT 0,
  `used_referral_code` int(11) NOT NULL DEFAULT 0,
  `commission_amount` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `lang`, `avatar`, `type`, `plan_id`, `plan_expire_date`, `requested_plan`, `created_by`, `mode`, `plan_is_active`, `storage_limit`, `is_enable_login`, `google2fa_enable`, `google2fa_secret`, `status`, `is_trial`, `trial_day`, `trial_expire_date`, `active_module`, `referral_code`, `used_referral_code`, `commission_amount`, `created_at`, `updated_at`) VALUES
(1, 'Super Admin', 'superadmin@example.com', '2026-03-13 01:40:40', '$2y$12$m5qlkvpFul3skbGdrUQqQeA9Hb5jFnEY6gCGPwn8VMaqJWWUlrtkq', NULL, 'en', NULL, 'superadmin', NULL, NULL, 0, 0, 'light', 1, 0, 1, 0, NULL, 'active', NULL, 0, NULL, NULL, 0, 0, 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(2, 'Company', 'company@example.com', '2026-03-13 01:40:40', '$2y$12$hUqO/06OAObDebbRPnJ8COE9OzuqdRJpQjroxYVlSXjFL6WQQcIVy', NULL, 'en', NULL, 'company', 1, NULL, 0, 1, 'light', 1, 0, 1, 0, NULL, 'active', NULL, 0, NULL, NULL, 723464, 0, 0, '2026-03-13 01:40:40', '2026-03-13 01:40:40'),
(3, 'Team Member', 'team.member_2@example.com', NULL, '$2y$12$.Yw4xkeZnmr0W2R52lfOoueG3O2UqeGBjnxKHlh59iVa..rKPlYYi', NULL, 'en', NULL, 'team_member', NULL, NULL, 0, 2, 'light', 1, 0, 1, 0, NULL, 'active', NULL, 0, NULL, NULL, 0, 0, 0, '2026-03-13 01:40:43', '2026-03-13 01:40:43'),
(4, 'Assistant', 'assistant_2@example.com', NULL, '$2y$12$8JV7vB5T6NSDIv9wmgbsKeWs8IgMm1lQtX/WzBsdIfULcBsp5MYOy', NULL, 'en', NULL, 'team_member', NULL, NULL, 0, 2, 'light', 1, 0, 1, 0, NULL, 'active', NULL, 0, NULL, NULL, 0, 0, 0, '2026-03-13 01:40:43', '2026-03-13 01:40:43');

-- --------------------------------------------------------

--
-- Table structure for table `user_email_templates`
--

CREATE TABLE `user_email_templates` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `template_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_notification_templates`
--

CREATE TABLE `user_notification_templates` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `template_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 0,
  `type` varchar(255) NOT NULL DEFAULT 'slack',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `webhooks`
--

CREATE TABLE `webhooks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `module` enum('New User','New Appointment') NOT NULL,
  `method` enum('GET','POST') NOT NULL,
  `url` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `workflows`
--

CREATE TABLE `workflows` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `trigger_event` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `audit_types`
--
ALTER TABLE `audit_types`
  ADD PRIMARY KEY (`id`),
  ADD KEY `audit_types_created_by_status_index` (`created_by`,`status`);

--
-- Indexes for table `billing_rates`
--
ALTER TABLE `billing_rates`
  ADD PRIMARY KEY (`id`),
  ADD KEY `billing_rates_created_by_status_index` (`created_by`,`status`),
  ADD KEY `billing_rates_user_id_index` (`user_id`),
  ADD KEY `billing_rates_client_id_index` (`client_id`),
  ADD KEY `billing_rates_effective_date_index` (`effective_date`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cases`
--
ALTER TABLE `cases`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cases_case_id_unique` (`case_id`),
  ADD KEY `cases_created_by_status_index` (`created_by`,`status`),
  ADD KEY `cases_case_type_id_index` (`case_type_id`),
  ADD KEY `cases_case_status_id_index` (`case_status_id`),
  ADD KEY `cases_client_id_index` (`client_id`),
  ADD KEY `cases_court_id_index` (`court_id`);

--
-- Indexes for table `case_documents`
--
ALTER TABLE `case_documents`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `case_documents_document_id_unique` (`document_id`),
  ADD KEY `case_documents_created_by_status_index` (`created_by`,`status`),
  ADD KEY `case_documents_case_id_created_by_index` (`case_id`,`created_by`),
  ADD KEY `case_documents_document_type_id_foreign` (`document_type_id`);

--
-- Indexes for table `case_notes`
--
ALTER TABLE `case_notes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `case_notes_note_id_unique` (`note_id`),
  ADD KEY `case_notes_created_by_status_index` (`created_by`,`status`),
  ADD KEY `case_notes_note_type_created_by_index` (`note_type`,`created_by`),
  ADD KEY `case_notes_priority_created_by_index` (`priority`,`created_by`);

--
-- Indexes for table `case_statuses`
--
ALTER TABLE `case_statuses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `case_statuses_created_by_status_index` (`created_by`,`status`);

--
-- Indexes for table `case_team_members`
--
ALTER TABLE `case_team_members`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `case_team_members_case_id_user_id_unique` (`case_id`,`user_id`),
  ADD KEY `case_team_members_case_id_index` (`case_id`),
  ADD KEY `case_team_members_user_id_index` (`user_id`),
  ADD KEY `case_team_members_created_by_index` (`created_by`);

--
-- Indexes for table `case_timelines`
--
ALTER TABLE `case_timelines`
  ADD PRIMARY KEY (`id`),
  ADD KEY `case_timelines_case_id_event_date_index` (`case_id`,`event_date`),
  ADD KEY `case_timelines_created_by_index` (`created_by`),
  ADD KEY `case_timelines_event_type_id_foreign` (`event_type_id`);

--
-- Indexes for table `case_types`
--
ALTER TABLE `case_types`
  ADD PRIMARY KEY (`id`),
  ADD KEY `case_types_created_by_status_index` (`created_by`,`status`);

--
-- Indexes for table `cle_tracking`
--
ALTER TABLE `cle_tracking`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cle_tracking_user_id_status_index` (`user_id`,`status`),
  ADD KEY `cle_tracking_created_by_completion_date_index` (`created_by`,`completion_date`),
  ADD KEY `cle_tracking_expiry_date_status_index` (`expiry_date`,`status`);

--
-- Indexes for table `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `clients_client_id_unique` (`client_id`),
  ADD KEY `clients_created_by_status_index` (`created_by`,`status`),
  ADD KEY `clients_client_type_id_index` (`client_type_id`);

--
-- Indexes for table `client_billing_currencies`
--
ALTER TABLE `client_billing_currencies`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `client_billing_currencies_code_unique` (`code`),
  ADD KEY `client_billing_currencies_created_by_status_index` (`created_by`,`status`);

--
-- Indexes for table `client_billing_infos`
--
ALTER TABLE `client_billing_infos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `client_billing_infos_client_id_unique` (`client_id`),
  ADD KEY `client_billing_infos_created_by_status_index` (`created_by`,`status`);

--
-- Indexes for table `client_documents`
--
ALTER TABLE `client_documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `client_documents_client_id_index` (`client_id`),
  ADD KEY `client_documents_created_by_status_index` (`created_by`,`status`),
  ADD KEY `client_documents_document_type_id_foreign` (`document_type_id`);

--
-- Indexes for table `client_types`
--
ALTER TABLE `client_types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `client_types_name_created_by_unique` (`name`,`created_by`),
  ADD KEY `client_types_created_by_foreign` (`created_by`);

--
-- Indexes for table `company_profiles`
--
ALTER TABLE `company_profiles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `company_profiles_company_id_unique` (`company_id`),
  ADD KEY `company_profiles_created_by_status_index` (`created_by`,`status`);

--
-- Indexes for table `company_settings`
--
ALTER TABLE `company_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `company_settings_setting_key_created_by_unique` (`setting_key`,`created_by`),
  ADD KEY `company_settings_created_by_category_index` (`created_by`,`category`);

--
-- Indexes for table `compliance_audits`
--
ALTER TABLE `compliance_audits`
  ADD PRIMARY KEY (`id`),
  ADD KEY `compliance_audits_audit_type_id_foreign` (`audit_type_id`),
  ADD KEY `compliance_audits_created_by_status_index` (`created_by`,`status`),
  ADD KEY `compliance_audits_audit_date_index` (`audit_date`);

--
-- Indexes for table `compliance_categories`
--
ALTER TABLE `compliance_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `compliance_categories_created_by_status_index` (`created_by`,`status`);

--
-- Indexes for table `compliance_frequencies`
--
ALTER TABLE `compliance_frequencies`
  ADD PRIMARY KEY (`id`),
  ADD KEY `compliance_frequencies_created_by_status_index` (`created_by`,`status`);

--
-- Indexes for table `compliance_requirements`
--
ALTER TABLE `compliance_requirements`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `compliance_requirements_compliance_id_unique` (`compliance_id`),
  ADD KEY `compliance_requirements_frequency_id_foreign` (`frequency_id`),
  ADD KEY `compliance_requirements_created_by_status_index` (`created_by`,`status`),
  ADD KEY `compliance_requirements_deadline_status_index` (`deadline`,`status`),
  ADD KEY `compliance_requirements_category_id_status_index` (`category_id`,`status`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `conversations`
--
ALTER TABLE `conversations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `conversations_case_id_foreign` (`case_id`),
  ADD KEY `conversations_created_by_foreign` (`created_by`),
  ADD KEY `conversations_company_id_type_index` (`company_id`,`type`);

--
-- Indexes for table `coupons`
--
ALTER TABLE `coupons`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `coupons_code_unique` (`code`),
  ADD KEY `coupons_created_by_foreign` (`created_by`);

--
-- Indexes for table `courts`
--
ALTER TABLE `courts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `courts_court_id_unique` (`court_id`),
  ADD KEY `courts_created_by_status_index` (`created_by`,`status`),
  ADD KEY `courts_court_type_id_foreign` (`court_type_id`);

--
-- Indexes for table `court_types`
--
ALTER TABLE `court_types`
  ADD PRIMARY KEY (`id`),
  ADD KEY `court_types_created_by_status_index` (`created_by`,`status`);

--
-- Indexes for table `currencies`
--
ALTER TABLE `currencies`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `currencies_code_unique` (`code`);

--
-- Indexes for table `dashboards`
--
ALTER TABLE `dashboards`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `dashboards_dashboard_id_unique` (`dashboard_id`),
  ADD KEY `dashboards_created_by_status_index` (`created_by`,`status`),
  ADD KEY `dashboards_user_id_index` (`user_id`),
  ADD KEY `dashboards_dashboard_type_index` (`dashboard_type`);

--
-- Indexes for table `documents`
--
ALTER TABLE `documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `documents_created_by_status_index` (`created_by`,`status`),
  ADD KEY `documents_category_id_index` (`category_id`),
  ADD KEY `documents_confidentiality_index` (`confidentiality`);

--
-- Indexes for table `document_categories`
--
ALTER TABLE `document_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `document_categories_category_id_unique` (`category_id`),
  ADD KEY `document_categories_created_by_status_index` (`created_by`,`status`);

--
-- Indexes for table `document_comments`
--
ALTER TABLE `document_comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `document_comments_document_id_is_resolved_index` (`document_id`,`is_resolved`),
  ADD KEY `document_comments_created_by_index` (`created_by`);

--
-- Indexes for table `document_permissions`
--
ALTER TABLE `document_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `document_permissions_document_id_user_id_permission_type_unique` (`document_id`,`user_id`,`permission_type`),
  ADD KEY `document_permissions_created_by_foreign` (`created_by`),
  ADD KEY `document_permissions_document_id_index` (`document_id`),
  ADD KEY `document_permissions_user_id_index` (`user_id`);

--
-- Indexes for table `document_types`
--
ALTER TABLE `document_types`
  ADD PRIMARY KEY (`id`),
  ADD KEY `document_types_created_by_status_index` (`created_by`,`status`);

--
-- Indexes for table `document_versions`
--
ALTER TABLE `document_versions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `document_versions_document_id_is_current_index` (`document_id`,`is_current`),
  ADD KEY `document_versions_created_by_index` (`created_by`);

--
-- Indexes for table `email_templates`
--
ALTER TABLE `email_templates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `email_template_langs`
--
ALTER TABLE `email_template_langs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `email_template_langs_parent_id_foreign` (`parent_id`);

--
-- Indexes for table `event_types`
--
ALTER TABLE `event_types`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event_types_created_by_status_index` (`created_by`,`status`);

--
-- Indexes for table `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `expenses_expense_category_id_foreign` (`expense_category_id`),
  ADD KEY `expenses_created_by_is_billable_index` (`created_by`,`is_billable`),
  ADD KEY `expenses_invoice_id_foreign` (`invoice_id`),
  ADD KEY `expenses_is_billable_is_approved_invoice_id_index` (`is_billable`,`is_approved`,`invoice_id`);

--
-- Indexes for table `expense_categories`
--
ALTER TABLE `expense_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `expense_categories_created_by_status_index` (`created_by`,`status`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `fee_structures`
--
ALTER TABLE `fee_structures`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fee_structures_client_id_foreign` (`client_id`),
  ADD KEY `fee_structures_fee_type_id_foreign` (`fee_type_id`),
  ADD KEY `fee_structures_created_by_is_active_index` (`created_by`,`is_active`);

--
-- Indexes for table `fee_types`
--
ALTER TABLE `fee_types`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fee_types_created_by_status_index` (`created_by`,`status`);

--
-- Indexes for table `hearings`
--
ALTER TABLE `hearings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `hearings_hearing_id_unique` (`hearing_id`),
  ADD KEY `hearings_judge_id_foreign` (`judge_id`),
  ADD KEY `hearings_hearing_type_id_foreign` (`hearing_type_id`),
  ADD KEY `hearings_case_id_hearing_date_index` (`case_id`,`hearing_date`),
  ADD KEY `hearings_court_id_hearing_date_index` (`court_id`,`hearing_date`),
  ADD KEY `hearings_created_by_status_index` (`created_by`,`status`);

--
-- Indexes for table `hearing_notifications`
--
ALTER TABLE `hearing_notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hearing_notifications_hearing_id_foreign` (`hearing_id`),
  ADD KEY `hearing_notifications_user_id_foreign` (`user_id`),
  ADD KEY `hearing_notifications_scheduled_at_status_index` (`scheduled_at`,`status`);

--
-- Indexes for table `hearing_types`
--
ALTER TABLE `hearing_types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `hearing_types_type_id_unique` (`type_id`),
  ADD KEY `hearing_types_created_by_status_index` (`created_by`,`status`);

--
-- Indexes for table `invoices`
--
ALTER TABLE `invoices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `invoices_invoice_number_unique` (`invoice_number`),
  ADD UNIQUE KEY `invoices_payment_token_unique` (`payment_token`),
  ADD KEY `invoices_case_id_foreign` (`case_id`),
  ADD KEY `invoices_currency_id_foreign` (`currency_id`),
  ADD KEY `invoices_created_by_status_index` (`created_by`),
  ADD KEY `invoices_client_id_status_index` (`client_id`);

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
-- Indexes for table `judges`
--
ALTER TABLE `judges`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `judges_judge_id_unique` (`judge_id`),
  ADD KEY `judges_created_by_status_index` (`created_by`,`status`),
  ADD KEY `judges_court_id_index` (`court_id`);

--
-- Indexes for table `knowledge_articles`
--
ALTER TABLE `knowledge_articles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `knowledge_articles_created_by_status_index` (`created_by`,`status`),
  ADD KEY `knowledge_articles_category_id_index` (`category_id`),
  ADD KEY `knowledge_articles_is_public_index` (`is_public`);

--
-- Indexes for table `landing_page_custom_pages`
--
ALTER TABLE `landing_page_custom_pages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `landing_page_custom_pages_slug_unique` (`slug`);

--
-- Indexes for table `landing_page_settings`
--
ALTER TABLE `landing_page_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `legal_precedents`
--
ALTER TABLE `legal_precedents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `legal_precedents_created_by_status_index` (`created_by`,`status`),
  ADD KEY `legal_precedents_category_id_index` (`category_id`),
  ADD KEY `legal_precedents_jurisdiction_index` (`jurisdiction`),
  ADD KEY `legal_precedents_relevance_score_index` (`relevance_score`);

--
-- Indexes for table `login_histories`
--
ALTER TABLE `login_histories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `login_histories_user_id_index` (`user_id`),
  ADD KEY `login_histories_created_by_index` (`created_by`);

--
-- Indexes for table `media`
--
ALTER TABLE `media`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `media_uuid_unique` (`uuid`),
  ADD KEY `media_model_type_model_id_index` (`model_type`,`model_id`),
  ADD KEY `media_user_id_foreign` (`user_id`),
  ADD KEY `media_order_column_index` (`order_column`);

--
-- Indexes for table `media_items`
--
ALTER TABLE `media_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `messages_message_id_unique` (`message_id`),
  ADD KEY `messages_sender_id_foreign` (`sender_id`),
  ADD KEY `messages_recipient_id_foreign` (`recipient_id`),
  ADD KEY `messages_case_id_foreign` (`case_id`),
  ADD KEY `messages_created_by_foreign` (`created_by`),
  ADD KEY `messages_company_id_recipient_id_is_read_index` (`company_id`,`recipient_id`,`is_read`),
  ADD KEY `messages_conversation_id_created_at_index` (`conversation_id`,`created_at`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `newsletter_subscriptions`
--
ALTER TABLE `newsletter_subscriptions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `newsletter_subscriptions_email_unique` (`email`);

--
-- Indexes for table `notification_templates`
--
ALTER TABLE `notification_templates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notification_template_langs`
--
ALTER TABLE `notification_template_langs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `notification_template_langs_parent_id_lang_created_by_unique` (`parent_id`,`lang`,`created_by`),
  ADD KEY `notification_template_langs_created_by_foreign` (`created_by`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payments_invoice_id_foreign` (`invoice_id`),
  ADD KEY `payments_created_by_payment_date_index` (`created_by`,`payment_date`),
  ADD KEY `payments_transaction_id_index` (`transaction_id`);

--
-- Indexes for table `payment_settings`
--
ALTER TABLE `payment_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `payment_settings_user_id_key_unique` (`user_id`,`key`),
  ADD KEY `payment_settings_user_id_key_index` (`user_id`,`key`);

--
-- Indexes for table `payout_requests`
--
ALTER TABLE `payout_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payout_requests_company_id_foreign` (`company_id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `plans`
--
ALTER TABLE `plans`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `plans_name_unique` (`name`);

--
-- Indexes for table `plan_orders`
--
ALTER TABLE `plan_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `plan_orders_order_number_unique` (`order_number`),
  ADD KEY `plan_orders_user_id_foreign` (`user_id`),
  ADD KEY `plan_orders_plan_id_foreign` (`plan_id`),
  ADD KEY `plan_orders_coupon_id_foreign` (`coupon_id`),
  ADD KEY `plan_orders_processed_by_foreign` (`processed_by`);

--
-- Indexes for table `plan_requests`
--
ALTER TABLE `plan_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `plan_requests_user_id_foreign` (`user_id`),
  ADD KEY `plan_requests_plan_id_foreign` (`plan_id`),
  ADD KEY `plan_requests_approved_by_foreign` (`approved_by`),
  ADD KEY `plan_requests_rejected_by_foreign` (`rejected_by`);

--
-- Indexes for table `practice_areas`
--
ALTER TABLE `practice_areas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `practice_areas_area_id_unique` (`area_id`),
  ADD KEY `practice_areas_created_by_status_index` (`created_by`,`status`),
  ADD KEY `practice_areas_name_created_by_index` (`name`,`created_by`);

--
-- Indexes for table `professional_licenses`
--
ALTER TABLE `professional_licenses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `professional_licenses_license_number_unique` (`license_number`),
  ADD KEY `professional_licenses_created_by_status_index` (`created_by`,`status`),
  ADD KEY `professional_licenses_user_id_status_index` (`user_id`,`status`),
  ADD KEY `professional_licenses_expiry_date_status_index` (`expiry_date`,`status`);

--
-- Indexes for table `referrals`
--
ALTER TABLE `referrals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `referrals_user_id_foreign` (`user_id`),
  ADD KEY `referrals_company_id_foreign` (`company_id`),
  ADD KEY `referrals_plan_id_foreign` (`plan_id`);

--
-- Indexes for table `referral_settings`
--
ALTER TABLE `referral_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `regulatory_bodies`
--
ALTER TABLE `regulatory_bodies`
  ADD PRIMARY KEY (`id`),
  ADD KEY `regulatory_bodies_created_by_status_index` (`created_by`,`status`);

--
-- Indexes for table `research_categories`
--
ALTER TABLE `research_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `research_categories_created_by_status_index` (`created_by`,`status`),
  ADD KEY `research_categories_practice_area_id_index` (`practice_area_id`);

--
-- Indexes for table `research_citations`
--
ALTER TABLE `research_citations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `research_citations_research_project_id_index` (`research_project_id`),
  ADD KEY `research_citations_source_id_index` (`source_id`),
  ADD KEY `research_citations_citation_type_index` (`citation_type`),
  ADD KEY `research_citations_created_by_index` (`created_by`);

--
-- Indexes for table `research_notes`
--
ALTER TABLE `research_notes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `research_notes_research_project_id_index` (`research_project_id`),
  ADD KEY `research_notes_created_by_index` (`created_by`),
  ADD KEY `research_notes_is_private_index` (`is_private`);

--
-- Indexes for table `research_projects`
--
ALTER TABLE `research_projects`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `research_projects_research_id_unique` (`research_id`),
  ADD KEY `research_projects_created_by_status_index` (`created_by`,`status`),
  ADD KEY `research_projects_case_id_index` (`case_id`),
  ADD KEY `research_projects_research_type_id_foreign` (`research_type_id`);

--
-- Indexes for table `research_sources`
--
ALTER TABLE `research_sources`
  ADD PRIMARY KEY (`id`),
  ADD KEY `research_sources_created_by_status_index` (`created_by`,`status`),
  ADD KEY `research_sources_source_type_index` (`source_type`);

--
-- Indexes for table `research_types`
--
ALTER TABLE `research_types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `research_types_name_created_by_unique` (`name`,`created_by`),
  ADD KEY `research_types_created_by_foreign` (`created_by`);

--
-- Indexes for table `risk_assessments`
--
ALTER TABLE `risk_assessments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `risk_assessments_created_by_status_index` (`created_by`,`status`),
  ADD KEY `risk_assessments_risk_category_id_probability_impact_index` (`risk_category_id`,`probability`,`impact`);

--
-- Indexes for table `risk_categories`
--
ALTER TABLE `risk_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `risk_categories_created_by_status_index` (`created_by`,`status`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `roles_created_by_foreign` (`created_by`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `settings_user_id_key_unique` (`user_id`,`key`);

--
-- Indexes for table `tasks`
--
ALTER TABLE `tasks`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tasks_task_id_unique` (`task_id`),
  ADD KEY `tasks_created_by_status_index` (`created_by`,`status`),
  ADD KEY `tasks_assigned_to_index` (`assigned_to`),
  ADD KEY `tasks_case_id_index` (`case_id`),
  ADD KEY `tasks_due_date_index` (`due_date`),
  ADD KEY `tasks_task_type_id_foreign` (`task_type_id`),
  ADD KEY `tasks_task_status_id_foreign` (`task_status_id`);

--
-- Indexes for table `task_comments`
--
ALTER TABLE `task_comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `task_comments_created_by_task_id_index` (`created_by`,`task_id`),
  ADD KEY `task_comments_task_id_created_at_index` (`task_id`,`created_at`);

--
-- Indexes for table `task_statuses`
--
ALTER TABLE `task_statuses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `task_statuses_created_by_status_index` (`created_by`,`status`);

--
-- Indexes for table `task_types`
--
ALTER TABLE `task_types`
  ADD PRIMARY KEY (`id`),
  ADD KEY `task_types_created_by_status_index` (`created_by`,`status`);

--
-- Indexes for table `time_entries`
--
ALTER TABLE `time_entries`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `time_entries_entry_id_unique` (`entry_id`),
  ADD KEY `time_entries_created_by_status_index` (`created_by`,`status`),
  ADD KEY `time_entries_case_id_index` (`case_id`),
  ADD KEY `time_entries_user_id_index` (`user_id`),
  ADD KEY `time_entries_entry_date_index` (`entry_date`),
  ADD KEY `time_entries_invoice_id_foreign` (`invoice_id`),
  ADD KEY `time_entries_client_id_foreign` (`client_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_plan_id_foreign` (`plan_id`);

--
-- Indexes for table `user_email_templates`
--
ALTER TABLE `user_email_templates`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_email_templates_template_id_foreign` (`template_id`);

--
-- Indexes for table `user_notification_templates`
--
ALTER TABLE `user_notification_templates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_notification_templates_user_id_template_id_type_unique` (`user_id`,`template_id`,`type`),
  ADD KEY `user_notification_templates_template_id_foreign` (`template_id`);

--
-- Indexes for table `webhooks`
--
ALTER TABLE `webhooks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `webhooks_user_id_foreign` (`user_id`);

--
-- Indexes for table `workflows`
--
ALTER TABLE `workflows`
  ADD PRIMARY KEY (`id`),
  ADD KEY `workflows_created_by_is_active_index` (`created_by`,`is_active`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `audit_types`
--
ALTER TABLE `audit_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `billing_rates`
--
ALTER TABLE `billing_rates`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cases`
--
ALTER TABLE `cases`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `case_documents`
--
ALTER TABLE `case_documents`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `case_notes`
--
ALTER TABLE `case_notes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `case_statuses`
--
ALTER TABLE `case_statuses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `case_team_members`
--
ALTER TABLE `case_team_members`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `case_timelines`
--
ALTER TABLE `case_timelines`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `case_types`
--
ALTER TABLE `case_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cle_tracking`
--
ALTER TABLE `cle_tracking`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `clients`
--
ALTER TABLE `clients`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `client_billing_currencies`
--
ALTER TABLE `client_billing_currencies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `client_billing_infos`
--
ALTER TABLE `client_billing_infos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `client_documents`
--
ALTER TABLE `client_documents`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `client_types`
--
ALTER TABLE `client_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `company_profiles`
--
ALTER TABLE `company_profiles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `company_settings`
--
ALTER TABLE `company_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `compliance_audits`
--
ALTER TABLE `compliance_audits`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `compliance_categories`
--
ALTER TABLE `compliance_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `compliance_frequencies`
--
ALTER TABLE `compliance_frequencies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `compliance_requirements`
--
ALTER TABLE `compliance_requirements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `conversations`
--
ALTER TABLE `conversations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `coupons`
--
ALTER TABLE `coupons`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `courts`
--
ALTER TABLE `courts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `court_types`
--
ALTER TABLE `court_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `currencies`
--
ALTER TABLE `currencies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=110;

--
-- AUTO_INCREMENT for table `dashboards`
--
ALTER TABLE `dashboards`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `documents`
--
ALTER TABLE `documents`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `document_categories`
--
ALTER TABLE `document_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `document_comments`
--
ALTER TABLE `document_comments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `document_permissions`
--
ALTER TABLE `document_permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `document_types`
--
ALTER TABLE `document_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `document_versions`
--
ALTER TABLE `document_versions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `email_templates`
--
ALTER TABLE `email_templates`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `email_template_langs`
--
ALTER TABLE `email_template_langs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=193;

--
-- AUTO_INCREMENT for table `event_types`
--
ALTER TABLE `event_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `expenses`
--
ALTER TABLE `expenses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `expense_categories`
--
ALTER TABLE `expense_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fee_structures`
--
ALTER TABLE `fee_structures`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fee_types`
--
ALTER TABLE `fee_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hearings`
--
ALTER TABLE `hearings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hearing_notifications`
--
ALTER TABLE `hearing_notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hearing_types`
--
ALTER TABLE `hearing_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `invoices`
--
ALTER TABLE `invoices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `judges`
--
ALTER TABLE `judges`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `knowledge_articles`
--
ALTER TABLE `knowledge_articles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `landing_page_custom_pages`
--
ALTER TABLE `landing_page_custom_pages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `landing_page_settings`
--
ALTER TABLE `landing_page_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `legal_precedents`
--
ALTER TABLE `legal_precedents`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `login_histories`
--
ALTER TABLE `login_histories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `media`
--
ALTER TABLE `media`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `media_items`
--
ALTER TABLE `media_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=120;

--
-- AUTO_INCREMENT for table `newsletter_subscriptions`
--
ALTER TABLE `newsletter_subscriptions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notification_templates`
--
ALTER TABLE `notification_templates`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `notification_template_langs`
--
ALTER TABLE `notification_template_langs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=641;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payment_settings`
--
ALTER TABLE `payment_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payout_requests`
--
ALTER TABLE `payout_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=591;

--
-- AUTO_INCREMENT for table `plans`
--
ALTER TABLE `plans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `plan_orders`
--
ALTER TABLE `plan_orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `plan_requests`
--
ALTER TABLE `plan_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `practice_areas`
--
ALTER TABLE `practice_areas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `professional_licenses`
--
ALTER TABLE `professional_licenses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `referrals`
--
ALTER TABLE `referrals`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `referral_settings`
--
ALTER TABLE `referral_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `regulatory_bodies`
--
ALTER TABLE `regulatory_bodies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `research_categories`
--
ALTER TABLE `research_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `research_citations`
--
ALTER TABLE `research_citations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `research_notes`
--
ALTER TABLE `research_notes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `research_projects`
--
ALTER TABLE `research_projects`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `research_sources`
--
ALTER TABLE `research_sources`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `research_types`
--
ALTER TABLE `research_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `risk_assessments`
--
ALTER TABLE `risk_assessments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `risk_categories`
--
ALTER TABLE `risk_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT for table `tasks`
--
ALTER TABLE `tasks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `task_comments`
--
ALTER TABLE `task_comments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `task_statuses`
--
ALTER TABLE `task_statuses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `task_types`
--
ALTER TABLE `task_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `time_entries`
--
ALTER TABLE `time_entries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `user_email_templates`
--
ALTER TABLE `user_email_templates`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_notification_templates`
--
ALTER TABLE `user_notification_templates`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `webhooks`
--
ALTER TABLE `webhooks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `workflows`
--
ALTER TABLE `workflows`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `audit_types`
--
ALTER TABLE `audit_types`
  ADD CONSTRAINT `audit_types_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `billing_rates`
--
ALTER TABLE `billing_rates`
  ADD CONSTRAINT `billing_rates_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `billing_rates_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `billing_rates_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `cases`
--
ALTER TABLE `cases`
  ADD CONSTRAINT `cases_case_status_id_foreign` FOREIGN KEY (`case_status_id`) REFERENCES `case_statuses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cases_case_type_id_foreign` FOREIGN KEY (`case_type_id`) REFERENCES `case_types` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cases_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cases_court_id_foreign` FOREIGN KEY (`court_id`) REFERENCES `courts` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `cases_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `case_documents`
--
ALTER TABLE `case_documents`
  ADD CONSTRAINT `case_documents_case_id_foreign` FOREIGN KEY (`case_id`) REFERENCES `cases` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `case_documents_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `case_documents_document_type_id_foreign` FOREIGN KEY (`document_type_id`) REFERENCES `document_types` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `case_notes`
--
ALTER TABLE `case_notes`
  ADD CONSTRAINT `case_notes_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `case_statuses`
--
ALTER TABLE `case_statuses`
  ADD CONSTRAINT `case_statuses_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `case_team_members`
--
ALTER TABLE `case_team_members`
  ADD CONSTRAINT `case_team_members_case_id_foreign` FOREIGN KEY (`case_id`) REFERENCES `cases` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `case_team_members_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `case_team_members_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `case_timelines`
--
ALTER TABLE `case_timelines`
  ADD CONSTRAINT `case_timelines_case_id_foreign` FOREIGN KEY (`case_id`) REFERENCES `cases` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `case_timelines_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `case_timelines_event_type_id_foreign` FOREIGN KEY (`event_type_id`) REFERENCES `event_types` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `case_types`
--
ALTER TABLE `case_types`
  ADD CONSTRAINT `case_types_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `cle_tracking`
--
ALTER TABLE `cle_tracking`
  ADD CONSTRAINT `cle_tracking_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cle_tracking_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `clients`
--
ALTER TABLE `clients`
  ADD CONSTRAINT `clients_client_type_id_foreign` FOREIGN KEY (`client_type_id`) REFERENCES `client_types` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `clients_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `client_billing_currencies`
--
ALTER TABLE `client_billing_currencies`
  ADD CONSTRAINT `client_billing_currencies_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `client_billing_infos`
--
ALTER TABLE `client_billing_infos`
  ADD CONSTRAINT `client_billing_infos_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `client_billing_infos_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `client_documents`
--
ALTER TABLE `client_documents`
  ADD CONSTRAINT `client_documents_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `client_documents_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `client_documents_document_type_id_foreign` FOREIGN KEY (`document_type_id`) REFERENCES `document_types` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `client_types`
--
ALTER TABLE `client_types`
  ADD CONSTRAINT `client_types_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `company_profiles`
--
ALTER TABLE `company_profiles`
  ADD CONSTRAINT `company_profiles_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `company_settings`
--
ALTER TABLE `company_settings`
  ADD CONSTRAINT `company_settings_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `compliance_audits`
--
ALTER TABLE `compliance_audits`
  ADD CONSTRAINT `compliance_audits_audit_type_id_foreign` FOREIGN KEY (`audit_type_id`) REFERENCES `audit_types` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `compliance_audits_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `compliance_categories`
--
ALTER TABLE `compliance_categories`
  ADD CONSTRAINT `compliance_categories_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `compliance_frequencies`
--
ALTER TABLE `compliance_frequencies`
  ADD CONSTRAINT `compliance_frequencies_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `compliance_requirements`
--
ALTER TABLE `compliance_requirements`
  ADD CONSTRAINT `compliance_requirements_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `compliance_categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `compliance_requirements_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `compliance_requirements_frequency_id_foreign` FOREIGN KEY (`frequency_id`) REFERENCES `compliance_frequencies` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `conversations`
--
ALTER TABLE `conversations`
  ADD CONSTRAINT `conversations_case_id_foreign` FOREIGN KEY (`case_id`) REFERENCES `cases` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `conversations_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `coupons`
--
ALTER TABLE `coupons`
  ADD CONSTRAINT `coupons_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `courts`
--
ALTER TABLE `courts`
  ADD CONSTRAINT `courts_court_type_id_foreign` FOREIGN KEY (`court_type_id`) REFERENCES `court_types` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `courts_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `court_types`
--
ALTER TABLE `court_types`
  ADD CONSTRAINT `court_types_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `dashboards`
--
ALTER TABLE `dashboards`
  ADD CONSTRAINT `dashboards_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `documents`
--
ALTER TABLE `documents`
  ADD CONSTRAINT `documents_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `document_categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `documents_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `document_categories`
--
ALTER TABLE `document_categories`
  ADD CONSTRAINT `document_categories_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `document_comments`
--
ALTER TABLE `document_comments`
  ADD CONSTRAINT `document_comments_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `document_comments_document_id_foreign` FOREIGN KEY (`document_id`) REFERENCES `documents` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `document_permissions`
--
ALTER TABLE `document_permissions`
  ADD CONSTRAINT `document_permissions_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `document_permissions_document_id_foreign` FOREIGN KEY (`document_id`) REFERENCES `documents` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `document_permissions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `document_types`
--
ALTER TABLE `document_types`
  ADD CONSTRAINT `document_types_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `document_versions`
--
ALTER TABLE `document_versions`
  ADD CONSTRAINT `document_versions_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `document_versions_document_id_foreign` FOREIGN KEY (`document_id`) REFERENCES `documents` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `email_template_langs`
--
ALTER TABLE `email_template_langs`
  ADD CONSTRAINT `email_template_langs_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `email_templates` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `event_types`
--
ALTER TABLE `event_types`
  ADD CONSTRAINT `event_types_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `expenses`
--
ALTER TABLE `expenses`
  ADD CONSTRAINT `expenses_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `expenses_expense_category_id_foreign` FOREIGN KEY (`expense_category_id`) REFERENCES `expense_categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `expenses_invoice_id_foreign` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `expense_categories`
--
ALTER TABLE `expense_categories`
  ADD CONSTRAINT `expense_categories_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `fee_structures`
--
ALTER TABLE `fee_structures`
  ADD CONSTRAINT `fee_structures_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fee_structures_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fee_structures_fee_type_id_foreign` FOREIGN KEY (`fee_type_id`) REFERENCES `fee_types` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `fee_types`
--
ALTER TABLE `fee_types`
  ADD CONSTRAINT `fee_types_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hearings`
--
ALTER TABLE `hearings`
  ADD CONSTRAINT `hearings_case_id_foreign` FOREIGN KEY (`case_id`) REFERENCES `cases` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hearings_court_id_foreign` FOREIGN KEY (`court_id`) REFERENCES `courts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hearings_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hearings_hearing_type_id_foreign` FOREIGN KEY (`hearing_type_id`) REFERENCES `hearing_types` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `hearings_judge_id_foreign` FOREIGN KEY (`judge_id`) REFERENCES `judges` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `hearing_notifications`
--
ALTER TABLE `hearing_notifications`
  ADD CONSTRAINT `hearing_notifications_hearing_id_foreign` FOREIGN KEY (`hearing_id`) REFERENCES `hearings` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hearing_notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hearing_types`
--
ALTER TABLE `hearing_types`
  ADD CONSTRAINT `hearing_types_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `invoices`
--
ALTER TABLE `invoices`
  ADD CONSTRAINT `invoices_case_id_foreign` FOREIGN KEY (`case_id`) REFERENCES `cases` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `invoices_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `invoices_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `invoices_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `client_billing_currencies` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `judges`
--
ALTER TABLE `judges`
  ADD CONSTRAINT `judges_court_id_foreign` FOREIGN KEY (`court_id`) REFERENCES `courts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `judges_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `knowledge_articles`
--
ALTER TABLE `knowledge_articles`
  ADD CONSTRAINT `knowledge_articles_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `research_categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `knowledge_articles_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `legal_precedents`
--
ALTER TABLE `legal_precedents`
  ADD CONSTRAINT `legal_precedents_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `research_categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `legal_precedents_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `login_histories`
--
ALTER TABLE `login_histories`
  ADD CONSTRAINT `login_histories_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `login_histories_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `media`
--
ALTER TABLE `media`
  ADD CONSTRAINT `media_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `messages_case_id_foreign` FOREIGN KEY (`case_id`) REFERENCES `cases` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `messages_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `messages_recipient_id_foreign` FOREIGN KEY (`recipient_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `messages_sender_id_foreign` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `notification_template_langs`
--
ALTER TABLE `notification_template_langs`
  ADD CONSTRAINT `notification_template_langs_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `notification_template_langs_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `notification_templates` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `payments_invoice_id_foreign` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payment_settings`
--
ALTER TABLE `payment_settings`
  ADD CONSTRAINT `payment_settings_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payout_requests`
--
ALTER TABLE `payout_requests`
  ADD CONSTRAINT `payout_requests_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `plan_orders`
--
ALTER TABLE `plan_orders`
  ADD CONSTRAINT `plan_orders_coupon_id_foreign` FOREIGN KEY (`coupon_id`) REFERENCES `coupons` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `plan_orders_plan_id_foreign` FOREIGN KEY (`plan_id`) REFERENCES `plans` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `plan_orders_processed_by_foreign` FOREIGN KEY (`processed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `plan_orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `plan_requests`
--
ALTER TABLE `plan_requests`
  ADD CONSTRAINT `plan_requests_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `plan_requests_plan_id_foreign` FOREIGN KEY (`plan_id`) REFERENCES `plans` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `plan_requests_rejected_by_foreign` FOREIGN KEY (`rejected_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `plan_requests_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `practice_areas`
--
ALTER TABLE `practice_areas`
  ADD CONSTRAINT `practice_areas_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `professional_licenses`
--
ALTER TABLE `professional_licenses`
  ADD CONSTRAINT `professional_licenses_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `professional_licenses_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `referrals`
--
ALTER TABLE `referrals`
  ADD CONSTRAINT `referrals_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `referrals_plan_id_foreign` FOREIGN KEY (`plan_id`) REFERENCES `plans` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `referrals_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `regulatory_bodies`
--
ALTER TABLE `regulatory_bodies`
  ADD CONSTRAINT `regulatory_bodies_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `research_categories`
--
ALTER TABLE `research_categories`
  ADD CONSTRAINT `research_categories_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `research_categories_practice_area_id_foreign` FOREIGN KEY (`practice_area_id`) REFERENCES `practice_areas` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `research_citations`
--
ALTER TABLE `research_citations`
  ADD CONSTRAINT `research_citations_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `research_citations_research_project_id_foreign` FOREIGN KEY (`research_project_id`) REFERENCES `research_projects` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `research_citations_source_id_foreign` FOREIGN KEY (`source_id`) REFERENCES `research_sources` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `research_notes`
--
ALTER TABLE `research_notes`
  ADD CONSTRAINT `research_notes_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `research_notes_research_project_id_foreign` FOREIGN KEY (`research_project_id`) REFERENCES `research_projects` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `research_projects`
--
ALTER TABLE `research_projects`
  ADD CONSTRAINT `research_projects_case_id_foreign` FOREIGN KEY (`case_id`) REFERENCES `cases` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `research_projects_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `research_projects_research_type_id_foreign` FOREIGN KEY (`research_type_id`) REFERENCES `research_types` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `research_sources`
--
ALTER TABLE `research_sources`
  ADD CONSTRAINT `research_sources_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `research_types`
--
ALTER TABLE `research_types`
  ADD CONSTRAINT `research_types_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `risk_assessments`
--
ALTER TABLE `risk_assessments`
  ADD CONSTRAINT `risk_assessments_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `risk_assessments_risk_category_id_foreign` FOREIGN KEY (`risk_category_id`) REFERENCES `risk_categories` (`id`);

--
-- Constraints for table `roles`
--
ALTER TABLE `roles`
  ADD CONSTRAINT `roles_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `settings`
--
ALTER TABLE `settings`
  ADD CONSTRAINT `settings_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tasks`
--
ALTER TABLE `tasks`
  ADD CONSTRAINT `tasks_assigned_to_foreign` FOREIGN KEY (`assigned_to`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `tasks_case_id_foreign` FOREIGN KEY (`case_id`) REFERENCES `cases` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tasks_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tasks_task_status_id_foreign` FOREIGN KEY (`task_status_id`) REFERENCES `task_statuses` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `tasks_task_type_id_foreign` FOREIGN KEY (`task_type_id`) REFERENCES `task_types` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `task_comments`
--
ALTER TABLE `task_comments`
  ADD CONSTRAINT `task_comments_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `task_comments_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `task_statuses`
--
ALTER TABLE `task_statuses`
  ADD CONSTRAINT `task_statuses_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `task_types`
--
ALTER TABLE `task_types`
  ADD CONSTRAINT `task_types_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `time_entries`
--
ALTER TABLE `time_entries`
  ADD CONSTRAINT `time_entries_case_id_foreign` FOREIGN KEY (`case_id`) REFERENCES `cases` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `time_entries_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `time_entries_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `time_entries_invoice_id_foreign` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `time_entries_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_plan_id_foreign` FOREIGN KEY (`plan_id`) REFERENCES `plans` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `user_email_templates`
--
ALTER TABLE `user_email_templates`
  ADD CONSTRAINT `user_email_templates_template_id_foreign` FOREIGN KEY (`template_id`) REFERENCES `email_templates` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_notification_templates`
--
ALTER TABLE `user_notification_templates`
  ADD CONSTRAINT `user_notification_templates_template_id_foreign` FOREIGN KEY (`template_id`) REFERENCES `notification_templates` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `webhooks`
--
ALTER TABLE `webhooks`
  ADD CONSTRAINT `webhooks_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `workflows`
--
ALTER TABLE `workflows`
  ADD CONSTRAINT `workflows_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
