-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 30, 2025 at 09:20 AM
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
-- Database: `bd_address_selection_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `districts`
--

CREATE TABLE `districts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `division_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `districts`
--

INSERT INTO `districts` (`id`, `division_id`, `name`, `created_at`, `updated_at`) VALUES
(1, 1, 'Dhaka', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(2, 1, 'Gazipur', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(3, 1, 'Narsingdi', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(4, 2, 'Chattogram', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(5, 2, 'Cox\'s Bazar', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(6, 2, 'Comilla', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(7, 3, 'Khulna', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(8, 3, 'Jessore', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(9, 4, 'Rajshahi', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(10, 4, 'Natore', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(11, 5, 'Barishal', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(12, 6, 'Sylhet', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(13, 7, 'Rangpur', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(14, 8, 'Mymensingh', '2025-08-30 01:01:28', '2025-08-30 01:01:28');

-- --------------------------------------------------------

--
-- Table structure for table `divisions`
--

CREATE TABLE `divisions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `divisions`
--

INSERT INTO `divisions` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Dhaka', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(2, 'Chattogram', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(3, 'Khulna', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(4, 'Rajshahi', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(5, 'Barishal', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(6, 'Sylhet', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(7, 'Rangpur', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(8, 'Mymensingh', '2025-08-30 01:01:28', '2025-08-30 01:01:28');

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
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2025_08_30_044856_create_divisions_table', 1),
(6, '2025_08_30_045437_create_districts_table', 1),
(7, '2025_08_30_045835_create_upazilas_table', 1),
(8, '2025_08_30_045937_create_unions_table', 1);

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
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `unions`
--

CREATE TABLE `unions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `upazila_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `unions`
--

INSERT INTO `unions` (`id`, `upazila_id`, `name`, `created_at`, `updated_at`) VALUES
(1, 1, 'Dhamrai Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(2, 1, 'Dhamrai Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(3, 1, 'Dhamrai Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(4, 2, 'Keraniganj Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(5, 2, 'Keraniganj Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(6, 2, 'Keraniganj Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(7, 3, 'Savar Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(8, 3, 'Savar Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(9, 3, 'Savar Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(10, 4, 'Tongi Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(11, 4, 'Tongi Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(12, 4, 'Tongi Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(13, 5, 'Kaliakair Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(14, 5, 'Kaliakair Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(15, 5, 'Kaliakair Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(16, 6, 'Kapasia Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(17, 6, 'Kapasia Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(18, 6, 'Kapasia Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(19, 7, 'Palash Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(20, 7, 'Palash Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(21, 7, 'Palash Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(22, 8, 'Monohardi Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(23, 8, 'Monohardi Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(24, 8, 'Monohardi Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(25, 9, 'Raipura Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(26, 9, 'Raipura Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(27, 9, 'Raipura Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(28, 10, 'Patiya Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(29, 10, 'Patiya Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(30, 10, 'Patiya Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(31, 11, 'Rangunia Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(32, 11, 'Rangunia Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(33, 11, 'Rangunia Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(34, 12, 'Fatikchhari Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(35, 12, 'Fatikchhari Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(36, 12, 'Fatikchhari Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(37, 13, 'Chakaria Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(38, 13, 'Chakaria Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(39, 13, 'Chakaria Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(40, 14, 'Maheshkhali Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(41, 14, 'Maheshkhali Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(42, 14, 'Maheshkhali Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(43, 15, 'Ukhia Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(44, 15, 'Ukhia Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(45, 15, 'Ukhia Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(46, 16, 'Muradnagar Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(47, 16, 'Muradnagar Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(48, 16, 'Muradnagar Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(49, 17, 'Debidwar Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(50, 17, 'Debidwar Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(51, 17, 'Debidwar Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(52, 18, 'Homna Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(53, 18, 'Homna Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(54, 18, 'Homna Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(55, 19, 'Sonadanga Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(56, 19, 'Sonadanga Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(57, 19, 'Sonadanga Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(58, 20, 'Khalishpur Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(59, 20, 'Khalishpur Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(60, 20, 'Khalishpur Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(61, 21, 'Rupsha Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(62, 21, 'Rupsha Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(63, 21, 'Rupsha Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(64, 22, 'Abhaynagar Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(65, 22, 'Abhaynagar Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(66, 22, 'Abhaynagar Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(67, 23, 'Chaugachha Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(68, 23, 'Chaugachha Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(69, 23, 'Chaugachha Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(70, 24, 'Jhikargachha Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(71, 24, 'Jhikargachha Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(72, 24, 'Jhikargachha Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(73, 25, 'Paba Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(74, 25, 'Paba Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(75, 25, 'Paba Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(76, 26, 'Godagari Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(77, 26, 'Godagari Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(78, 26, 'Godagari Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(79, 27, 'Bagha Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(80, 27, 'Bagha Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(81, 27, 'Bagha Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(82, 28, 'Baraigram Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(83, 28, 'Baraigram Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(84, 28, 'Baraigram Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(85, 29, 'Bagatipara Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(86, 29, 'Bagatipara Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(87, 29, 'Bagatipara Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(88, 30, 'Natore Sadar Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(89, 30, 'Natore Sadar Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(90, 30, 'Natore Sadar Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(91, 31, 'Bakerganj Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(92, 31, 'Bakerganj Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(93, 31, 'Bakerganj Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(94, 32, 'Banaripara Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(95, 32, 'Banaripara Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(96, 32, 'Banaripara Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(97, 33, 'Babuganj Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(98, 33, 'Babuganj Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(99, 33, 'Babuganj Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(100, 34, 'Beanibazar Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(101, 34, 'Beanibazar Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(102, 34, 'Beanibazar Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(103, 35, 'Golapganj Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(104, 35, 'Golapganj Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(105, 35, 'Golapganj Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(106, 36, 'Sylhet Sadar Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(107, 36, 'Sylhet Sadar Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(108, 36, 'Sylhet Sadar Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(109, 37, 'Rangpur Sadar Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(110, 37, 'Rangpur Sadar Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(111, 37, 'Rangpur Sadar Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(112, 38, 'Kaunia Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(113, 38, 'Kaunia Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(114, 38, 'Kaunia Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(115, 39, 'Gangachhara Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(116, 39, 'Gangachhara Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(117, 39, 'Gangachhara Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(118, 40, 'Mymensingh Sadar Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(119, 40, 'Mymensingh Sadar Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(120, 40, 'Mymensingh Sadar Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(121, 41, 'Bhaluka Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(122, 41, 'Bhaluka Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(123, 41, 'Bhaluka Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(124, 42, 'Trishal Union 1', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(125, 42, 'Trishal Union 2', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(126, 42, 'Trishal Union 3', '2025-08-30 01:01:28', '2025-08-30 01:01:28');

-- --------------------------------------------------------

--
-- Table structure for table `upazilas`
--

CREATE TABLE `upazilas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `district_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `upazilas`
--

INSERT INTO `upazilas` (`id`, `district_id`, `name`, `created_at`, `updated_at`) VALUES
(1, 1, 'Dhamrai', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(2, 1, 'Keraniganj', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(3, 1, 'Savar', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(4, 2, 'Tongi', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(5, 2, 'Kaliakair', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(6, 2, 'Kapasia', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(7, 3, 'Palash', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(8, 3, 'Monohardi', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(9, 3, 'Raipura', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(10, 4, 'Patiya', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(11, 4, 'Rangunia', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(12, 4, 'Fatikchhari', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(13, 5, 'Chakaria', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(14, 5, 'Maheshkhali', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(15, 5, 'Ukhia', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(16, 6, 'Muradnagar', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(17, 6, 'Debidwar', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(18, 6, 'Homna', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(19, 7, 'Sonadanga', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(20, 7, 'Khalishpur', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(21, 7, 'Rupsha', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(22, 8, 'Abhaynagar', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(23, 8, 'Chaugachha', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(24, 8, 'Jhikargachha', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(25, 9, 'Paba', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(26, 9, 'Godagari', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(27, 9, 'Bagha', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(28, 10, 'Baraigram', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(29, 10, 'Bagatipara', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(30, 10, 'Natore Sadar', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(31, 11, 'Bakerganj', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(32, 11, 'Banaripara', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(33, 11, 'Babuganj', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(34, 12, 'Beanibazar', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(35, 12, 'Golapganj', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(36, 12, 'Sylhet Sadar', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(37, 13, 'Rangpur Sadar', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(38, 13, 'Kaunia', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(39, 13, 'Gangachhara', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(40, 14, 'Mymensingh Sadar', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(41, 14, 'Bhaluka', '2025-08-30 01:01:28', '2025-08-30 01:01:28'),
(42, 14, 'Trishal', '2025-08-30 01:01:28', '2025-08-30 01:01:28');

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
-- Indexes for table `districts`
--
ALTER TABLE `districts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `districts_division_id_foreign` (`division_id`);

--
-- Indexes for table `divisions`
--
ALTER TABLE `divisions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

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
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `unions`
--
ALTER TABLE `unions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `unions_upazila_id_foreign` (`upazila_id`);

--
-- Indexes for table `upazilas`
--
ALTER TABLE `upazilas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `upazilas_district_id_foreign` (`district_id`);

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
-- AUTO_INCREMENT for table `districts`
--
ALTER TABLE `districts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `divisions`
--
ALTER TABLE `divisions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `unions`
--
ALTER TABLE `unions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=127;

--
-- AUTO_INCREMENT for table `upazilas`
--
ALTER TABLE `upazilas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `districts`
--
ALTER TABLE `districts`
  ADD CONSTRAINT `districts_division_id_foreign` FOREIGN KEY (`division_id`) REFERENCES `divisions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `unions`
--
ALTER TABLE `unions`
  ADD CONSTRAINT `unions_upazila_id_foreign` FOREIGN KEY (`upazila_id`) REFERENCES `upazilas` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `upazilas`
--
ALTER TABLE `upazilas`
  ADD CONSTRAINT `upazilas_district_id_foreign` FOREIGN KEY (`district_id`) REFERENCES `districts` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
