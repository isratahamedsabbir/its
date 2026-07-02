-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 28, 2026 at 04:31 AM
-- Server version: 10.4.27-MariaDB
-- PHP Version: 8.2.0

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `web`
--

-- --------------------------------------------------------

--
-- Table structure for table `about_section_contents`
--

CREATE TABLE `about_section_contents` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `subtitle` text NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `about_section_contents`
--

INSERT INTO `about_section_contents` (`id`, `title`, `subtitle`, `image`, `created_at`, `updated_at`) VALUES
(1, 'আপনার অনলাইন ব্যবসার নির্ভরযোগ্য সহযোগী', 'আমরা দিচ্ছি প্রিমিয়াম কোয়ালিটির ই-কমার্স ওয়েবসাইট, ডিজিটাল মার্কেটিং এবং সফটওয়্যার সলিউশন। আপনার আইডিয়াকে বাস্তবে রূপ দিতে আমরা প্রস্তুত।', '1766477456.jpg', '2025-12-21 14:39:09', '2025-12-23 02:10:56');

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(100) DEFAULT NULL,
  `role_id` int(11) NOT NULL DEFAULT 1,
  `photo` varchar(191) DEFAULT NULL,
  `password` varchar(191) NOT NULL,
  `token` varchar(191) DEFAULT NULL,
  `verify` tinyint(4) NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `remember_token` varchar(191) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `name`, `email`, `phone`, `role_id`, `photo`, `password`, `token`, `verify`, `status`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Md Nazrul Islam', 'info@creativedesign.com.bd', '01849832178', 1, '1760002392174940349662408843.png', '$2y$10$RZiHzwGCjFRq7qTze.evOeBFooUH13z1hIHA7PZdZnExPDt5Ulpoq', NULL, 1, 1, 'gF0oup3S9KvE8p3USmPatbOwDABQY891QPHAKmPAXEzhfUhvQxpI9EoqaXY7', '2026-02-27 11:57:47', '2026-02-27 05:57:47');

-- --------------------------------------------------------

--
-- Table structure for table `admin_languages`
--

CREATE TABLE `admin_languages` (
  `id` int(11) NOT NULL,
  `is_default` tinyint(4) NOT NULL DEFAULT 0,
  `language` varchar(100) NOT NULL,
  `file` varchar(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `rtl` tinyint(4) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `admin_languages`
--

INSERT INTO `admin_languages` (`id`, `is_default`, `language`, `file`, `name`, `rtl`) VALUES
(1, 1, 'English', '1605077901sgDxsDx1.json', '1605077901sgDxsDx1', 0);

-- --------------------------------------------------------

--
-- Table structure for table `bot_flows`
--

CREATE TABLE `bot_flows` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `facebook_page_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `flow_data` longtext NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 0,
  `trigger_type` varchar(255) NOT NULL DEFAULT 'keyword',
  `trigger_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`trigger_values`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bot_flows`
--

INSERT INTO `bot_flows` (`id`, `user_id`, `facebook_page_id`, `name`, `description`, `flow_data`, `is_active`, `trigger_type`, `trigger_values`, `created_at`, `updated_at`) VALUES
(4, 123, 4, 'welcome', 'Thi is a Welcome botflow', '{\"drawflow\":{\"Home\":{\"data\":{\"1\":{\"id\":1,\"name\":\"start\",\"data\":[],\"class\":\"start\",\"html\":\"\\n            \\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-play\\\"><\\/i>\\n                Start\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":[],\"outputs\":{\"output_1\":{\"connections\":[{\"node\":\"2\",\"output\":\"input_1\"}]}},\"pos_x\":191,\"pos_y\":198},\"2\":{\"id\":2,\"name\":\"welcome_1\",\"data\":{\"text\":\"Hlw sir welcome to Our Page\"},\"class\":\"welcome\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-comment-dots\\\"><\\/i>\\n                Welcome\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"1\",\"input\":\"output_1\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]}},\"pos_x\":538,\"pos_y\":367}}}}}', 1, 'keyword', '[\"welcom\"]', '2026-01-30 08:19:13', '2026-02-15 00:26:48'),
(6, 122, 3, 'get sart', 'this is a get start flow', '{\"drawflow\":{\"Home\":{\"data\":{\"1\":{\"id\":1,\"name\":\"start\",\"data\":[],\"class\":\"start\",\"html\":\"\\n            \\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-play\\\"><\\/i>\\n                Start\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":[],\"outputs\":{\"output_1\":{\"connections\":[{\"node\":\"2\",\"output\":\"input_1\"}]}},\"pos_x\":100,\"pos_y\":100},\"2\":{\"id\":2,\"name\":\"button_1\",\"data\":{\"text\":\"\\u0986\\u09b8\\u09b8\\u09be\\u09b2\\u09be\\u09ae\\u09c1 \\u0986\\u09b2\\u09be\\u0987\\u0995\\u09c1\\u09ae, \\u09a6\\u09df\\u09be \\u0995\\u09b0\\u09c7 \\u09ad\\u09be\\u09b7\\u09be \\u09b8\\u09bf\\u09b2\\u09c7\\u0995\\u09cd\\u099f \\u0995\\u09b0\\u09c1\\u09a8\\u0964\\nAssalamu Alaikum, please select a language.\",\"buttons\":[{\"title\":\"\\u09ac\\u09be\\u0982\\u09b2\\u09be\",\"type\":\"postback\"},{\"title\":\"\\u0987\\u0982\\u09b0\\u09c7\\u099c\\u09bf\",\"type\":\"postback\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"1\",\"input\":\"output_1\"}]}},\"outputs\":{\"output_1\":{\"connections\":[{\"node\":\"4\",\"output\":\"input_1\"},{\"node\":\"6\",\"output\":\"input_1\"}]},\"output_2\":{\"connections\":[{\"node\":\"5\",\"output\":\"input_1\"},{\"node\":\"7\",\"output\":\"input_1\"}]}},\"pos_x\":57,\"pos_y\":240},\"4\":{\"id\":4,\"name\":\"button_2\",\"data\":{\"text\":\"\\u09a6\\u09df\\u09be \\u0995\\u09b0\\u09c7 \\u09a8\\u09bf\\u099a\\u09c7 \\u09a5\\u09c7\\u0995\\u09c7 \\u0995\\u09be\\u0999\\u09cd\\u0996\\u09bf\\u09a4 \\u0986\\u09aa\\u09a8\\u09be\\u09b0 \\u09b8\\u09c7\\u09ac\\u09be \\u09a8\\u09bf\\u09b0\\u09cd\\u09ac\\u09be\\u099a\\u09a8 \\u0995\\u09b0\\u09c1\\u09a8\\u0964\",\"buttons\":[{\"title\":\"\\u0987\\u0995\\u09ae\\u09be\\u09b0\\u09cd\\u09b8\",\"type\":\"postback\"},{\"title\":\"\\u09a8\\u09bf\\u0989\\u099c \\u09aa\\u09c7\\u09aa\\u09be\\u09b0\",\"type\":\"postback\"},{\"title\":\"\\u09a6\\u09cb\\u0995\\u09be\\u09a8 \\u09b8\\u09ab\\u099f\\u0993\\u09df\\u09cd\\u09af\\u09be\\u09b0\",\"type\":\"postback\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"2\",\"input\":\"output_1\"}]}},\"outputs\":{\"output_1\":{\"connections\":[{\"node\":\"8\",\"output\":\"input_1\"},{\"node\":\"9\",\"output\":\"input_1\"}]},\"output_2\":{\"connections\":[{\"node\":\"11\",\"output\":\"input_1\"},{\"node\":\"12\",\"output\":\"input_1\"}]},\"output_3\":{\"connections\":[{\"node\":\"13\",\"output\":\"input_1\"}]}},\"pos_x\":401,\"pos_y\":-75},\"5\":{\"id\":5,\"name\":\"button_1\",\"data\":{\"text\":\"Please select your desired service from below.\",\"buttons\":[{\"title\":\"Ecomerce\",\"type\":\"postback\"},{\"title\":\"News Protal\",\"type\":\"postback\"},{\"title\":\"Pos Softwar\",\"type\":\"postback\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"2\",\"input\":\"output_2\"}]}},\"outputs\":{\"output_1\":{\"connections\":[{\"node\":\"18\",\"output\":\"input_1\"},{\"node\":\"19\",\"output\":\"input_1\"}]},\"output_2\":{\"connections\":[{\"node\":\"20\",\"output\":\"input_1\"},{\"node\":\"21\",\"output\":\"input_1\"}]},\"output_3\":{\"connections\":[{\"node\":\"22\",\"output\":\"input_1\"}]}},\"pos_x\":-77,\"pos_y\":926},\"6\":{\"id\":6,\"name\":\"button_1\",\"data\":{\"text\":\"\\u09a8\\u09bf\\u099a\\u09c7 \\u09a5\\u09c7\\u0995\\u09c7 \\u0986\\u09b0\\u0993 \\u0985\\u09aa\\u09b6\\u09a8 \\u09b8\\u09bf\\u09b2\\u09c7\\u0995\\u09cd\\u099f \\u0995\\u09b0\\u09c1\\u09a8\\u0964\",\"buttons\":[{\"title\":\"\\u09b8\\u09cd\\u0995\\u09c1\\u09b2 \\u09b8\\u09ab\\u099f\\u0993\\u09df\\u09be\\u09b0\",\"type\":\"postback\"},{\"title\":\"\\u09a1\\u09be\\u09df\\u09be\\u0997\\u09a8\\u09b8\\u09cd\\u099f\\u09bf\\u0995 \\u09b8\\u09ab\\u099f\\u0993\\u09df\\u09be\\u09b0\",\"type\":\"postback\"},{\"title\":\"\\u0995\\u09be\\u09b8\\u09cd\\u099f\\u09ae \\u09a1\\u09bf\\u099c\\u09be\\u0987\\u09a8\",\"type\":\"postback\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"2\",\"input\":\"output_1\"}]}},\"outputs\":{\"output_1\":{\"connections\":[{\"node\":\"14\",\"output\":\"input_1\"}]},\"output_2\":{\"connections\":[{\"node\":\"15\",\"output\":\"input_1\"}]},\"output_3\":{\"connections\":[{\"node\":\"16\",\"output\":\"input_1\"}]}},\"pos_x\":408,\"pos_y\":297},\"7\":{\"id\":7,\"name\":\"button_1\",\"data\":{\"text\":\"Select more options from below.\",\"buttons\":[{\"title\":\"School Softwar\",\"type\":\"postback\"},{\"title\":\"Diagnostic Softwar\",\"type\":\"postback\"},{\"title\":\"Custom Design\",\"type\":\"postback\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"2\",\"input\":\"output_2\"}]}},\"outputs\":{\"output_1\":{\"connections\":[{\"node\":\"23\",\"output\":\"input_1\"}]},\"output_2\":{\"connections\":[{\"node\":\"24\",\"output\":\"input_1\"}]},\"output_3\":{\"connections\":[{\"node\":\"25\",\"output\":\"input_1\"}]}},\"pos_x\":-211,\"pos_y\":1210},\"8\":{\"id\":8,\"name\":\"button_1\",\"data\":{\"text\":\"\\u09a8\\u09bf\\u099a\\u09c7 \\u0995\\u09bf\\u099b\\u09c1 \\u09a1\\u09c7\\u09ae\\u09cb \\u09a6\\u09c7\\u0993\\u09df\\u09be \\u09b9\\u09cb\\u09b2 \\u09a6\\u09df\\u09be \\u0995\\u09b0\\u09c7 \\u09a6\\u09c7\\u0996\\u09c7 \\u09a8\\u09bf\\u09a8\",\"buttons\":[{\"title\":\"\\u0987\\u0995\\u09ae\\u09be\\u09b0\\u09cd\\u09b8 \\u09e7\",\"type\":\"web_url\",\"url\":\"https:\\/\\/ecommerce1.creativedesign.com.bd\\/\"},{\"title\":\"\\u0987\\u0995\\u09ae\\u09be\\u09b0\\u09cd\\u09b8 \\u09e8\",\"type\":\"web_url\",\"url\":\"https:\\/\\/ecommerce2.creativedesign.com.bd\\/\"},{\"title\":\"\\u0987\\u0995\\u09ae\\u09be\\u09b0\\u09cd\\u09b8 \\u09e9\",\"type\":\"web_url\",\"url\":\"https:\\/\\/ecommerce3.creativedesign.com.bd\\/\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"4\",\"input\":\"output_1\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]},\"output_2\":{\"connections\":[]},\"output_3\":{\"connections\":[]}},\"pos_x\":716,\"pos_y\":-233},\"9\":{\"id\":9,\"name\":\"button_1\",\"data\":{\"text\":\"\\u09a8\\u09bf\\u099a\\u09c7 \\u0986\\u09b0\\u0993 \\u0995\\u09bf\\u099b\\u09c1 \\u09a1\\u09c7\\u09ae\\u09cb \\u09a6\\u09c7\\u0993\\u09df\\u09be \\u09b9\\u09cb\\u09b2 \\u09a6\\u09c7\\u0996\\u09c7 \\u09a8\\u09bf\\u09a8\\u0964\",\"buttons\":[{\"title\":\"\\u0987\\u0995\\u09ae\\u09be\\u09b0\\u09cd\\u09b8 \\u09ea\",\"type\":\"web_url\",\"url\":\"https:\\/\\/ecommerce4.creativedesign.com.bd\\/\"},{\"title\":\"\\u0987\\u0995\\u09ae\\u09be\\u09b0\\u09cd\\u09b8 \\u09eb\",\"type\":\"web_url\",\"url\":\"https:\\/\\/ecommerce5.creativedesign.com.bd\\/\"},{\"title\":\"\\u0987\\u0995\\u09ae\\u09be\\u09b0\\u09cd\\u09b8 \\u09ec\",\"type\":\"web_url\",\"url\":\"https:\\/\\/ecommerce6.creativedesign.com.bd\\/\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"4\",\"input\":\"output_1\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]},\"output_2\":{\"connections\":[]},\"output_3\":{\"connections\":[]}},\"pos_x\":1058,\"pos_y\":-159},\"11\":{\"id\":11,\"name\":\"button_2\",\"data\":{\"text\":\"\\u09a8\\u09bf\\u099a\\u09c7 \\u0995\\u09bf\\u099b\\u09c1 \\u09a8\\u09bf\\u0989\\u099c \\u09aa\\u09c7\\u09aa\\u09be\\u09b0 \\u098f\\u09b0 \\u09a1\\u09c7\\u09ae \\u09a6\\u09c7\\u0993\\u09df\\u09be \\u09b9\\u09b2 \\u09a6\\u09c7\\u0996\\u09c7 \\u09a8\\u09bf\\u09a8\\u0964\",\"buttons\":[{\"title\":\"\\u09a8\\u09bf\\u0989\\u099c \\u09e7\",\"type\":\"web_url\",\"url\":\"https:\\/\\/news1.creativedesign.com.bd\\/\"},{\"title\":\"\\u09a8\\u09bf\\u0989\\u099c \\u09e8\",\"type\":\"web_url\",\"url\":\"https:\\/\\/news2.creativedesign.com.bd\\/\"},{\"title\":\"\\u09a8\\u09bf\\u0989\\u099c \\u09e9\",\"type\":\"web_url\",\"url\":\"https:\\/\\/news3.creativedesign.com.bd\\/\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"4\",\"input\":\"output_2\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]},\"output_2\":{\"connections\":[]},\"output_3\":{\"connections\":[]}},\"pos_x\":621,\"pos_y\":71},\"12\":{\"id\":12,\"name\":\"button_3\",\"data\":{\"text\":\"\\u0986\\u09b0\\u0993 \\u0995\\u09bf\\u099b\\u09c1 \\u09a1\\u09c7\\u09ae\\u09cb \\u09a6\\u09c7\\u0993\\u09df\\u09be \\u09b9\\u09cb\\u09b2 \\u09a6\\u09c7\\u0996\\u09c7 \\u09a8\\u09bf\\u09a8\",\"buttons\":[{\"title\":\"\\u09a8\\u09bf\\u0989\\u099c \\u09ea\",\"type\":\"web_url\",\"url\":\"https:\\/\\/news4.creativedesign.com.bd\\/\"},{\"title\":\"\\u09a8\\u09bf\\u0989\\u099c \\u09eb\",\"type\":\"web_url\",\"url\":\"https:\\/\\/news5.creativedesign.com.bd\\/\"},{\"title\":\"\\u09a8\\u09bf\\u0989\\u099c \\u09ec\",\"type\":\"web_url\",\"url\":\"https:\\/\\/news6.creativedesign.com.bd\\/\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"4\",\"input\":\"output_2\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]},\"output_2\":{\"connections\":[]},\"output_3\":{\"connections\":[]}},\"pos_x\":1171,\"pos_y\":62},\"13\":{\"id\":13,\"name\":\"button_1\",\"data\":{\"text\":\"\\u09a6\\u09cb\\u0995\\u09be\\u09a8 \\u09b8\\u09ab\\u099f\\u0993\\u09df\\u09be\\u09b0 \\u098f\\u09b0 \\u09a1\\u09c7\\u09ae\\u09cb \\u09a6\\u09c7\\u0993\\u09df\\u09be \\u09b9\\u09cb\\u09b2 \\u09a6\\u09df\\u09be \\u0995\\u09b0\\u09c7 \\u09a6\\u09c7\\u0996\\u09c7 \\u09a8\\u09bf\\u09a8\\u0964\\n\\u0987\\u0989\\u099c\\u09be\\u09b0 \\u0986\\u0987\\u09a1\\u09bf\\u0983 info@creativedesign.com.bd\\n\\u09aa\\u09be\\u09b8\\u0993\\u09df\\u09be\\u09b0\\u09cd\\u09a1\\u0983 12345678\",\"buttons\":[{\"title\":\"\\u09b8\\u09ab\\u099f\\u0993\\u09df\\u09be\\u09b0 \\u09e7\",\"type\":\"web_url\",\"url\":\"https:\\/\\/pos1.creativedesign.com.bd\"},{\"title\":\"\\u09b8\\u09ab\\u099f\\u0993\\u09df\\u09be\\u09b0 \\u09e8\",\"type\":\"web_url\",\"url\":\"https:\\/\\/pos2.creativedesign.com.bd\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"4\",\"input\":\"output_3\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]},\"output_2\":{\"connections\":[]}},\"pos_x\":899,\"pos_y\":195},\"14\":{\"id\":14,\"name\":\"button_1\",\"data\":{\"text\":\"\\u09a8\\u09bf\\u099a\\u09c7 \\u0995\\u09bf\\u099b\\u09c1 \\u09b8\\u09cd\\u0995\\u09c1\\u09b2 \\u09b8\\u09ab\\u099f\\u0993\\u09df\\u09be\\u09b0 \\u098f\\u09b0 \\u09a1\\u09c7\\u09ae\\u09cb \\u09a6\\u09c7\\u0993\\u09df\\u09be \\u09b9\\u09cb\\u09b2\\u0964 \\n\\u098f\\u09a1\\u09ae\\u09bf\\u09a8 \\u098f\\u0995\\u09be\\u0989\\u09a8\\u09cd\\u099f \\u09b2\\u0997\\u0987\\u09a8 \\u098f\\u0995\\u09cd\\u09b8\\u09b8\\u09c7\\u09b8\\u0983\\n\\u0987\\u0989\\u099c\\u09be\\u09b0\\u0983 info@creativedesign.com.bd\\n\\u09aa\\u09be\\u09b8\\u0993\\u09df\\u09be\\u09b0\\u09cd\\u09a1\\u0983 12345678\",\"buttons\":[{\"title\":\"\\u09b8\\u09cd\\u0995\\u09c1\\u09b2 \\u09e7\",\"type\":\"web_url\",\"url\":\"https:\\/\\/school1.creativedesign.com.bd\"},{\"title\":\"\\u09b8\\u09cd\\u0995\\u09c1\\u09b2 \\u09e8\",\"type\":\"web_url\",\"url\":\"https:\\/\\/school2.creativedesign.com.bd\"},{\"title\":\"\\u098f\\u09a1\\u09ae\\u09bf\\u09a8 \\u09aa\\u09cd\\u09af\\u09be\\u09a8\\u09c7\\u09b2\",\"type\":\"web_url\",\"url\":\"https:\\/\\/school1.creativedesign.com.bd\\/authentication\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"6\",\"input\":\"output_1\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]},\"output_2\":{\"connections\":[]},\"output_3\":{\"connections\":[]}},\"pos_x\":1098,\"pos_y\":357},\"15\":{\"id\":15,\"name\":\"button_1\",\"data\":{\"text\":\"\\u09a1\\u09be\\u09df\\u09be\\u0997\\u09a8\\u09b8\\u09cd\\u099f\\u09bf\\u0995 \\u09b8\\u09ab\\u099f\\u0993\\u09df\\u09cd\\u09af\\u09be\\u09b0 \\u098f\\u09b0 \\u09a1\\u09c7\\u09ae\\u09cb \\u09a8\\u09bf\\u099a\\u09c7 \\u09a6\\u09c7\\u0993\\u09df\\u09be \\u09b9\\u09cb\\u09b2\\u0964 \\n\\u098f\\u09a1\\u09ae\\u09bf\\u09a8 \\u098f\\u0995\\u09be\\u0989\\u09a8\\u09cd\\u099f \\u09b2\\u0997\\u0987\\u09a8 \\u098f\\u0995\\u09cd\\u09b8\\u09b8\\u09c7\\u09b8\\u0983\\n\\u0987\\u0989\\u099c\\u09be\\u09b0\\u0983 info@creativedesign.com.bd\\n\\u09aa\\u09be\\u09b8\\u0993\\u09df\\u09be\\u09b0\\u09cd\\u09a1\\u0983 12345678\",\"buttons\":[{\"title\":\"\\u09a1\\u09c7\\u09ae\\u09cb \",\"type\":\"web_url\",\"url\":\"https:\\/\\/lab.creativedesign.com.bd\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"6\",\"input\":\"output_2\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]}},\"pos_x\":1054,\"pos_y\":553},\"16\":{\"id\":16,\"name\":\"text_1\",\"data\":{\"text\":\"\\u09a6\\u09df\\u09be \\u0995\\u09b0\\u09c7 \\u0995\\u09bf\\u099b\\u09c1\\u0996\\u09a8 \\u0985\\u09aa\\u09c7\\u0995\\u09cd\\u09b7\\u09be \\u0995\\u09b0\\u09c1\\u09a8, \\u0986\\u09ae\\u09be\\u09a6\\u09c7\\u09b0 \\u098f\\u0995\\u099c\\u09a8 \\u09aa\\u09cd\\u09b0\\u09a4\\u09bf\\u09a8\\u09bf\\u09a7\\u09bf \\u0995\\u09be\\u09a8\\u09c7\\u0995\\u09cd\\u099f \\u09b9\\u09ac\\u09c7\\u09a8 \\u0985\\u09a5\\u09ac\\u09be \\u0986\\u09aa\\u09a8\\u09be\\u09b0 \\u09ae\\u09cb\\u09ac\\u09be\\u0987\\u09b2 \\u0993 \\u0987\\u09ae\\u09c7\\u0987\\u09b2 \\u098f\\u09a1\\u09cd\\u09b0\\u09c7\\u09b8 \\u09a6\\u09bf\\u09a8\\u0964\"},\"class\":\"text\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-font\\\"><\\/i>\\n                Text\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"6\",\"input\":\"output_3\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]}},\"pos_x\":766,\"pos_y\":510},\"18\":{\"id\":18,\"name\":\"button_2\",\"data\":{\"text\":\"Please check out some demos below.\",\"buttons\":[{\"title\":\"Ecommerce1\",\"type\":\"web_url\",\"url\":\"https:\\/\\/ecommerce1.creativedesign.com.bd\\/\"},{\"title\":\"Ecommerce 2\",\"type\":\"web_url\",\"url\":\"https:\\/\\/ecommerce2.creativedesign.com.bd\\/\"},{\"title\":\"Ecommerce 3\",\"type\":\"web_url\",\"url\":\"https:\\/\\/ecommerce3.creativedesign.com.bd\\/\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"5\",\"input\":\"output_1\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]},\"output_2\":{\"connections\":[]},\"output_3\":{\"connections\":[]}},\"pos_x\":480,\"pos_y\":549},\"19\":{\"id\":19,\"name\":\"button_1\",\"data\":{\"text\":\"Check out some more demos below.\",\"buttons\":[{\"title\":\"Ecommerce4\",\"type\":\"web_url\",\"url\":\"https:\\/\\/ecommerce4.creativedesign.com.bd\"},{\"title\":\"Ecommerce5\",\"type\":\"web_url\",\"url\":\"https:\\/\\/ecommerce5.creativedesign.com.bd\"},{\"title\":\"Ecommerce6\",\"type\":\"web_url\",\"url\":\"https:\\/\\/ecommerce6.creativedesign.com.bd\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"5\",\"input\":\"output_1\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]},\"output_2\":{\"connections\":[]},\"output_3\":{\"connections\":[]}},\"pos_x\":517,\"pos_y\":771},\"20\":{\"id\":20,\"name\":\"button_1\",\"data\":{\"text\":\"Below are some newspaper demos.\",\"buttons\":[{\"title\":\"News1\",\"type\":\"web_url\",\"url\":\"https:\\/\\/news1.creativedesign.com.bd\"},{\"title\":\"News2\",\"type\":\"web_url\",\"url\":\"https:\\/\\/news2.creativedesign.com.bd\"},{\"title\":\"News3\",\"type\":\"web_url\",\"url\":\"https:\\/\\/news3.creativedesign.com.bd\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"5\",\"input\":\"output_2\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]},\"output_2\":{\"connections\":[]},\"output_3\":{\"connections\":[]}},\"pos_x\":791,\"pos_y\":803},\"21\":{\"id\":21,\"name\":\"button_1\",\"data\":{\"text\":\"Check out some more demos provided.\",\"buttons\":[{\"title\":\"News4\",\"type\":\"web_url\",\"url\":\"https:\\/\\/news4.creativedesign.com.bd\"},{\"title\":\"News5\",\"type\":\"web_url\",\"url\":\"https:\\/\\/news5.creativedesign.com.bd\"},{\"title\":\"News6\",\"type\":\"web_url\",\"url\":\"https:\\/\\/news6.creativedesign.com.bd\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"5\",\"input\":\"output_2\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]},\"output_2\":{\"connections\":[]},\"output_3\":{\"connections\":[]}},\"pos_x\":685,\"pos_y\":1014},\"22\":{\"id\":22,\"name\":\"button_1\",\"data\":{\"text\":\"Please check out the demo of the shop software.\\nUser ID: info@creativedesign.com.bd\\nPassword: 12345678\",\"buttons\":[{\"title\":\"Pos1\",\"type\":\"web_url\",\"url\":\"https:\\/\\/pos1.creativedesign.com.bd\"},{\"title\":\"Pos2\",\"type\":\"web_url\",\"url\":\"https:\\/\\/pos2.creativedesign.com.bd\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"5\",\"input\":\"output_3\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]},\"output_2\":{\"connections\":[]}},\"pos_x\":416,\"pos_y\":1029},\"23\":{\"id\":23,\"name\":\"button_1\",\"data\":{\"text\":\"Below are some school software demos.\\nAdmin Account Login Access:\\nUser: info@creativedesign.com.bd\\nPassword: 12345678\",\"buttons\":[{\"title\":\"School1\",\"type\":\"web_url\",\"url\":\"https:\\/\\/school1.creativedesign.com.bd\"},{\"title\":\"School2\",\"type\":\"web_url\",\"url\":\"https:\\/\\/school2.creativedesign.com.bd\"},{\"title\":\"Admin\",\"type\":\"web_url\",\"url\":\"https:\\/\\/school1.creativedesign.com.bd\\/authentication\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"7\",\"input\":\"output_1\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]},\"output_2\":{\"connections\":[]},\"output_3\":{\"connections\":[]}},\"pos_x\":155,\"pos_y\":1124},\"24\":{\"id\":24,\"name\":\"button_2\",\"data\":{\"text\":\"The demo of the diagnostic software is given below.\\nAdmin Account Login Access:\\nUser: info@creativedesign.com.bd\\nPassword: 12345678\",\"buttons\":[{\"title\":\"Diagnostic\",\"type\":\"web_url\",\"url\":\"https:\\/\\/lab.creativedesign.com.bd\\/\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"7\",\"input\":\"output_2\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]}},\"pos_x\":246,\"pos_y\":1348},\"25\":{\"id\":25,\"name\":\"text_1\",\"data\":{\"text\":\"Please wait a moment, one of our representatives will connect or provide your mobile and email address.\"},\"class\":\"text\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-font\\\"><\\/i>\\n                Text\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"7\",\"input\":\"output_3\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]}},\"pos_x\":57,\"pos_y\":1487}}}}}', 1, 'button', '[\"hi\",\"hlw\",\"\\u09b9\\u09c7\\u09b2\\u09cb\",\"\\u09b9\\u09cd\\u09af\\u09be\\u09b2\\u09cb\",\"\\u0986\\u099b\\u09c7\\u09a8\",\"\\u0995\\u09c7\\u0989 \\u0986\\u099b\\u09c7\\u09a8\",\"anybody\",\"anybody here\",\"Can I learn more about your business?\",\"Can you tell me more about your ad?\",\"Is anyone available to chat?\"]', '2026-02-06 23:11:19', '2026-02-07 02:27:56'),
(7, 122, 3, 'custom replay', 'this is a custom replay', '{\"drawflow\":{\"Home\":{\"data\":{\"1\":{\"id\":1,\"name\":\"start\",\"data\":[],\"class\":\"start\",\"html\":\"\\n            \\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-play\\\"><\\/i>\\n                Start\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":[],\"outputs\":{\"output_1\":{\"connections\":[{\"node\":\"2\",\"output\":\"input_1\"},{\"node\":\"3\",\"output\":\"input_1\"}]}},\"pos_x\":100,\"pos_y\":100},\"2\":{\"id\":2,\"name\":\"button_1\",\"data\":{\"text\":\"\\u0986\\u09b8\\u09b8\\u09be\\u09b2\\u09be\\u09ae\\u09c1 \\u0986\\u09b2\\u09be\\u0987\\u0995\\u09c1\\u09ae, \\u0986\\u09aa\\u09a8\\u09be\\u0995\\u09c7 \\u0995\\u09cd\\u09b0\\u09bf\\u09df\\u09c7\\u099f\\u09bf\\u09ad \\u09a1\\u09bf\\u099c\\u09be\\u0987\\u09a8\\u09c7 \\u09b8\\u09cd\\u09ac\\u09be\\u0997\\u09a4\\u09ae, \\u09a6\\u09df\\u09be \\u0995\\u09b0\\u09c7 \\u09a8\\u09bf\\u099a\\u09c7 \\u09a5\\u09be\\u0995\\u09c7 \\u0986\\u09aa\\u09a8\\u09be\\u09b0 \\u0995\\u09be\\u0999\\u09cd\\u0996\\u09bf\\u09a4 \\u0985\\u09aa\\u09b6\\u09a8 \\u09b8\\u09bf\\u09b2\\u09c7\\u0995\\u09cd\\u099f \\u0995\\u09b0\\u09c1\\u09a8\\u0964\",\"buttons\":[{\"title\":\"\\u0987\\u0995\\u09ae\\u09be\\u09b0\\u09cd\\u09b8\",\"type\":\"postback\"},{\"title\":\"\\u09b8\\u09cd\\u09a8\\u09bf\\u0989\\u099c\",\"type\":\"postback\"},{\"title\":\"\\u09b8\\u09cd\\u0995\\u09c1\\u09b2 \\u09b8\\u09ab\\u099f\\u0993\\u09df\\u09cd\\u09af\\u09be\\u09b0\",\"type\":\"postback\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"1\",\"input\":\"output_1\"}]}},\"outputs\":{\"output_1\":{\"connections\":[{\"node\":\"4\",\"output\":\"input_1\"},{\"node\":\"5\",\"output\":\"input_1\"}]},\"output_2\":{\"connections\":[{\"node\":\"6\",\"output\":\"input_1\"},{\"node\":\"7\",\"output\":\"input_1\"}]},\"output_3\":{\"connections\":[{\"node\":\"8\",\"output\":\"input_1\"}]}},\"pos_x\":434,\"pos_y\":60},\"3\":{\"id\":3,\"name\":\"button_2\",\"data\":{\"text\":\"\\u09a8\\u09bf\\u099a\\u09c7 \\u0986\\u09b0\\u0993 \\u0995\\u09bf\\u099b\\u09c1 \\u0985\\u09aa\\u09b6\\u09a8 \\u09a6\\u09c7\\u0993\\u09df\\u09be  \\u09b9\\u09b2\\u0964\",\"buttons\":[{\"title\":\"\\u09a6\\u09cb\\u0995\\u09be\\u09a8 \\u09b8\\u09ab\\u099f\\u0993\\u09df\\u09cd\\u09af\\u09be\\u09b0\",\"type\":\"postback\"},{\"title\":\"\\u09a1\\u09be\\u09df\\u09be\\u0997\\u09a8\\u09cd\\u09b8\\u099f\\u09bf\\u0995 \\u09b8\\u09ab\\u099f\\u0993\\u09df\\u09cd\\u09af\\u09be\\u09b0\",\"type\":\"postback\"},{\"title\":\"\\u0995\\u09be\\u09b8\\u09cd\\u099f\\u09ae \\u09a1\\u09bf\\u099c\\u09be\\u0987\\u09a8\",\"type\":\"postback\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"1\",\"input\":\"output_1\"}]}},\"outputs\":{\"output_1\":{\"connections\":[{\"node\":\"9\",\"output\":\"input_1\"}]},\"output_2\":{\"connections\":[{\"node\":\"10\",\"output\":\"input_1\"}]},\"output_3\":{\"connections\":[{\"node\":\"11\",\"output\":\"input_1\"}]}},\"pos_x\":319,\"pos_y\":357},\"4\":{\"id\":4,\"name\":\"button_1\",\"data\":{\"text\":\"\\u09a8\\u09bf\\u099a\\u09c7 \\u0995\\u09bf\\u099b\\u09c1 \\u0987\\u0995\\u09ae\\u09be\\u09b0\\u09cd\\u09b8 \\u0993\\u09df\\u09c7\\u09ac \\u09b8\\u09be\\u0987\\u099f\\u09c7\\u09b0 \\u09a1\\u09c7\\u09ae\\u09cb \\u09a6\\u09c7\\u0993\\u09df\\u09be \\u09b9\\u09b2\\u0964\",\"buttons\":[{\"title\":\"\\u0987\\u0995\\u09ae\\u09be\\u09b0\\u09cd\\u09b8 \\u09e7\",\"type\":\"web_url\",\"url\":\"https:\\/\\/ecommerce1.creativedesign.com.bd\\/\"},{\"title\":\"\\u0987\\u0995\\u09ae\\u09be\\u09b0\\u09cd\\u09b8 \\u09e8\",\"type\":\"web_url\",\"url\":\"https:\\/\\/ecommerce2.creativedesign.com.bd\\/\"},{\"title\":\"\\u0987\\u0995\\u09ae\\u09be\\u09b0\\u09cd\\u09b8 \\u09e9\",\"type\":\"web_url\",\"url\":\"https:\\/\\/ecommerce3.creativedesign.com.bd\\/\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"2\",\"input\":\"output_1\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]},\"output_2\":{\"connections\":[]},\"output_3\":{\"connections\":[]}},\"pos_x\":933,\"pos_y\":-27},\"5\":{\"id\":5,\"name\":\"button_2\",\"data\":{\"text\":\"\\u0986\\u09b0\\u0993 \\u0995\\u09bf\\u099b\\u09c1 \\u09a1\\u09c7\\u09ae\\u09cb \\u09a6\\u09c7\\u0993\\u09df\\u09be \\u09b9\\u09b2\\u0964\",\"buttons\":[{\"title\":\"\\u0987\\u0995\\u09ae\\u09be\\u09b0\\u09cd\\u09b8 \\u09ea\",\"type\":\"web_url\",\"url\":\"https:\\/\\/ecommerce4.creativedesign.com.bd\\/\"},{\"title\":\"\\u0987\\u0995\\u09ae\\u09be\\u09b0\\u09cd\\u09b8 \\u09eb\",\"type\":\"web_url\",\"url\":\"https:\\/\\/ecommerce5.creativedesign.com.bd\\/\"},{\"title\":\"\\u0987\\u0995\\u09ae\\u09be\\u09b0\\u09cd\\u09b8 \\u09ec\",\"type\":\"web_url\",\"url\":\"https:\\/\\/ecommerce6.creativedesign.com.bd\\/\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"2\",\"input\":\"output_1\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]},\"output_2\":{\"connections\":[]},\"output_3\":{\"connections\":[]}},\"pos_x\":1203,\"pos_y\":-6},\"6\":{\"id\":6,\"name\":\"button_3\",\"data\":{\"text\":\"\\u09a8\\u09bf\\u099a\\u09c7 \\u0995\\u09bf\\u099b\\u09c1 \\u09a8\\u09bf\\u0989\\u099c \\u09aa\\u09c7\\u09aa\\u09be\\u09b0 \\u0993\\u09df\\u09c7\\u09ac \\u09b8\\u09be\\u0987\\u099f\\u09c7\\u09b0 \\u09a1\\u09c7\\u09ae\\u09cb \\u09a6\\u09c7\\u0993\\u09df\\u09be \\u09b9\\u09b2\\u0964\",\"buttons\":[{\"title\":\"\\u09a8\\u09bf\\u0989\\u099c \\u09e7\",\"type\":\"web_url\",\"url\":\"https:\\/\\/news1.creativedesign.com.bd\\/\"},{\"title\":\"\\u09a8\\u09bf\\u0989\\u099c \\u09e8\",\"type\":\"web_url\",\"url\":\"https:\\/\\/news2.creativedesign.com.bd\\/\"},{\"title\":\"\\u09a8\\u09bf\\u0989\\u099c \\u09e9\",\"type\":\"web_url\",\"url\":\"https:\\/\\/news3.creativedesign.com.bd\\/\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"2\",\"input\":\"output_2\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]},\"output_2\":{\"connections\":[]},\"output_3\":{\"connections\":[]}},\"pos_x\":938,\"pos_y\":203},\"7\":{\"id\":7,\"name\":\"button_4\",\"data\":{\"text\":\"\\u0986\\u09b0\\u0993 \\u0995\\u09bf\\u099b\\u09c1 \\u09a1\\u09c7\\u09ae\\u09cb \\u09a1\\u09bf\\u099c\\u09be\\u0987\\u09a8 \\u09a6\\u09c7\\u0993\\u09df\\u09be \\u09b9\\u09b2\\u0964\",\"buttons\":[{\"title\":\"\\u09a8\\u09bf\\u0989\\u099c \\u09ea\",\"type\":\"web_url\",\"url\":\"https:\\/\\/news4.creativedesign.com.bd\\/\"},{\"title\":\"\\u09a8\\u09bf\\u0989\\u099c \\u09eb\",\"type\":\"web_url\",\"url\":\"https:\\/\\/news5.creativedesign.com.bd\\/\"},{\"title\":\"\\u09a8\\u09bf\\u0989\\u099c \\u09ec\",\"type\":\"web_url\",\"url\":\"https:\\/\\/news6.creativedesign.com.bd\\/\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"2\",\"input\":\"output_2\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]},\"output_2\":{\"connections\":[]},\"output_3\":{\"connections\":[]}},\"pos_x\":1221,\"pos_y\":202},\"8\":{\"id\":8,\"name\":\"button_1\",\"data\":{\"text\":\"\\u09a8\\u09bf\\u099a\\u09c7 \\u0995\\u09bf\\u099b\\u09c1 \\u09b8\\u09cd\\u0995\\u09c1\\u09b2 \\u09b8\\u09ab\\u099f\\u0993\\u09df\\u09be\\u09b0 \\u098f\\u09b0 \\u09a1\\u09c7\\u09ae\\u09cb \\u09a6\\u09c7\\u0993\\u09df\\u09be \\u09b9\\u09cb\\u09b2\\u0964 \\n\\u098f\\u09a1\\u09ae\\u09bf\\u09a8 \\u098f\\u0995\\u09be\\u0989\\u09a8\\u09cd\\u099f \\u09b2\\u0997\\u0987\\u09a8 \\u098f\\u0995\\u09cd\\u09b8\\u09b8\\u09c7\\u09b8\\u0983\\n\\u0987\\u0989\\u099c\\u09be\\u09b0\\u0983 info@creativedesign.com.bd\\n\\u09aa\\u09be\\u09b8\\u0993\\u09df\\u09be\\u09b0\\u09cd\\u09a1\\u0983 12345678\",\"buttons\":[{\"title\":\"\\u09b8\\u09cd\\u0995\\u09c1\\u09b2 \\u09e7\",\"type\":\"web_url\",\"url\":\"https:\\/\\/school1.creativedesign.com.bd\"},{\"title\":\"\\u09b8\\u09cd\\u0995\\u09c1\\u09b2 \\u09e8\",\"type\":\"web_url\",\"url\":\"https:\\/\\/school2.creativedesign.com.bd\"},{\"title\":\"\\u098f\\u09a1\\u09ae\\u09bf\\u09a8 \\u09aa\\u09cd\\u09af\\u09be\\u09a8\\u09c7\\u09b2\",\"type\":\"web_url\",\"url\":\"https:\\/\\/school1.creativedesign.com.bd\\/authentication\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"2\",\"input\":\"output_3\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]},\"output_2\":{\"connections\":[]},\"output_3\":{\"connections\":[]}},\"pos_x\":1283,\"pos_y\":378},\"9\":{\"id\":9,\"name\":\"button_2\",\"data\":{\"text\":\"\\u09a6\\u09cb\\u0995\\u09be\\u09a8 \\u09b8\\u09ab\\u099f\\u0993\\u09df\\u09be\\u09b0 \\u098f\\u09b0 \\u09a1\\u09c7\\u09ae\\u09cb \\u09a6\\u09c7\\u0993\\u09df\\u09be \\u09b9\\u09cb\\u09b2 \\u09a6\\u09df\\u09be \\u0995\\u09b0\\u09c7 \\u09a6\\u09c7\\u0996\\u09c7 \\u09a8\\u09bf\\u09a8\\u0964\\n\\u0987\\u0989\\u099c\\u09be\\u09b0 \\u0986\\u0987\\u09a1\\u09bf\\u0983 info@creativedesign.com.bd\\n\\u09aa\\u09be\\u09b8\\u0993\\u09df\\u09be\\u09b0\\u09cd\\u09a1\\u0983 12345678\",\"buttons\":[{\"title\":\"\\u09b8\\u09ab\\u099f\\u0993\\u09df\\u09be\\u09b0 \\u09e7\",\"type\":\"web_url\",\"url\":\"https:\\/\\/pos1.creativedesign.com.bd\"},{\"title\":\"\\u09b8\\u09ab\\u099f\\u0993\\u09df\\u09be\\u09b0 \\u09e7\",\"type\":\"web_url\",\"url\":\"https:\\/\\/pos2.creativedesign.com.bd\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"3\",\"input\":\"output_1\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]},\"output_2\":{\"connections\":[]}},\"pos_x\":962,\"pos_y\":460},\"10\":{\"id\":10,\"name\":\"button_3\",\"data\":{\"text\":\"\\u09a1\\u09be\\u09df\\u09be\\u0997\\u09a8\\u09b8\\u09cd\\u099f\\u09bf\\u0995 \\u09b8\\u09ab\\u099f\\u0993\\u09df\\u09cd\\u09af\\u09be\\u09b0 \\u098f\\u09b0 \\u09a1\\u09c7\\u09ae\\u09cb \\u09a8\\u09bf\\u099a\\u09c7 \\u09a6\\u09c7\\u0993\\u09df\\u09be \\u09b9\\u09cb\\u09b2\\u0964 \\n\\u098f\\u09a1\\u09ae\\u09bf\\u09a8 \\u098f\\u0995\\u09be\\u0989\\u09a8\\u09cd\\u099f \\u09b2\\u0997\\u0987\\u09a8 \\u098f\\u0995\\u09cd\\u09b8\\u09b8\\u09c7\\u09b8\\u0983\\n\\u0987\\u0989\\u099c\\u09be\\u09b0\\u0983 info@creativedesign.com.bd\\n\\u09aa\\u09be\\u09b8\\u0993\\u09df\\u09be\\u09b0\\u09cd\\u09a1\\u0983 12345678\",\"buttons\":[{\"title\":\"\\u09a1\\u09c7\\u09ae\\u09cb \",\"type\":\"web_url\",\"url\":\"https:\\/\\/lab.creativedesign.com.bd\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"3\",\"input\":\"output_2\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]}},\"pos_x\":1121,\"pos_y\":691},\"11\":{\"id\":11,\"name\":\"button_4\",\"data\":{\"text\":\"\\u09a6\\u09df\\u09be \\u0995\\u09b0\\u09c7 \\u0995\\u09bf\\u099b\\u09c1\\u0996\\u09a8 \\u0985\\u09aa\\u09c7\\u0995\\u09cd\\u09b7\\u09be \\u0995\\u09b0\\u09c1\\u09a8, \\u0986\\u09ae\\u09be\\u09a6\\u09c7\\u09b0 \\u098f\\u0995\\u099c\\u09a8 \\u09aa\\u09cd\\u09b0\\u09a4\\u09bf\\u09a8\\u09bf\\u09a7\\u09bf \\u0995\\u09be\\u09a8\\u09c7\\u0995\\u09cd\\u099f \\u09b9\\u09ac\\u09c7\\u09a8 \\u0985\\u09a5\\u09ac\\u09be \\u0986\\u09aa\\u09a8\\u09be\\u09b0 \\u09ae\\u09cb\\u09ac\\u09be\\u0987\\u09b2 \\u0993 \\u0987\\u09ae\\u09c7\\u0987\\u09b2 \\u098f\\u09a1\\u09cd\\u09b0\\u09c7\\u09b8 \\u09a6\\u09bf\\u09a8\\u0964\",\"buttons\":[]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"3\",\"input\":\"output_3\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]}},\"pos_x\":619,\"pos_y\":601}}}}}', 1, 'keyword', '[\"demo\",\"\\u09a1\\u09c7\\u09ae\\u09cb\",\"\\u09a1\\u09c7\\u09ae\\u09c1\",\"\\u09b8\\u09cd\\u09af\\u09be\\u09ae\\u09cd\\u09aa\\u09b2 \\u09a6\\u09c7\\u0993\",\"\\u09b8\\u09cd\\u09af\\u09be\\u09ae\\u09cd\\u09aa\\u09b2\",\"\\u0987\\u0995\\u09ae\\u09be\\u09b0\\u09cd\\u09b8\",\"\\u0987-\\u0995\\u09ae\\u09be\\u09b0\\u09cd\\u09b8\",\"ecommerce\",\"e-commerce\",\"\\u09a8\\u09bf\\u0989\\u099c\",\"news\",\"news protal\",\"\\u09a8\\u09bf\\u0989\\u099c \\u09aa\\u09cd\\u09b0\\u099f\\u09be\\u09b2\",\"dokan softwar\",\"pos\",\"software\",\"pos software\",\"\\u09a6\\u09cb\\u0995\\u09be\\u09a8\",\"\\u09a6\\u09cb\\u0995\\u09be\\u09a8 \\u09b8\\u09ab\\u099f\\u0993\\u09df\\u09cd\\u09af\\u09be\\u09b0\",\"\\u09a6\\u09cb\\u0995\\u09be\\u09a8 \\u09ae\\u09cd\\u09af\\u09be\\u09a8\\u09c7\\u099c\\u09ae\\u09c7\\u09a8\\u09cd\\u099f\",\"pos managment\",\"lab\",\"diagnostic.\",\"\\u09a1\\u09be\\u09df\\u09be\\u0997\\u09a8\\u09b8\\u09cd\\u099f\\u09bf\\u0995\",\"acounting\",\"\\u098f\\u0995\\u09be\\u0989\\u09a8\\u09cd\\u099f\\u09bf\\u0982\",\"\\u09b8\\u09cd\\u0995\\u09c1\\u09b2\",\"\\u09b8\\u09cd\\u0995\\u09c1\\u09b2 \\u09ae\\u09cd\\u09af\\u09be\\u09a8\\u09c7\\u099c\\u09ae\\u09c7\\u09a8\\u09cd\\u099f\",\"school\",\"school\",\"managment\",\"offer\",\"offers\",\"\\u0985\\u09ab\\u09be\\u09b0\"]', '2026-02-07 02:13:27', '2026-02-07 02:29:39');
INSERT INTO `bot_flows` (`id`, `user_id`, `facebook_page_id`, `name`, `description`, `flow_data`, `is_active`, `trigger_type`, `trigger_values`, `created_at`, `updated_at`) VALUES
(9, 196, 5, 'welcome', 'hello', '{\"drawflow\":{\"Home\":{\"data\":{\"1\":{\"id\":1,\"name\":\"start\",\"data\":[],\"class\":\"start\",\"html\":\"\\n            \\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-play\\\"><\\/i>\\n                Start\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":[],\"outputs\":{\"output_1\":{\"connections\":[{\"node\":\"3\",\"output\":\"input_1\"}]}},\"pos_x\":100,\"pos_y\":100},\"3\":{\"id\":3,\"name\":\"button_1\",\"data\":{\"text\":\"\\u0986\\u09b8\\u09be\\u09b2\\u09be\\u09ae\\u09c1 \\u0986\\u09b2\\u09be\\u0987\\u0995\\u09c1\\u09ae \\u09a6\\u09df\\u09be \\u0995\\u09b0\\u09c7 \\u09ad\\u09be\\u09b7\\u09be \\u09b8\\u09bf\\u09b2\\u09c7\\u0995\\u09cd\\u099f \\u0995\\u09b0\\u09c1\\u09a8\",\"buttons\":[{\"title\":\"\\u09ac\\u09be\\u0982\\u09b2\\u09be\",\"type\":\"postback\"},{\"title\":\"English\",\"type\":\"postback\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"1\",\"input\":\"output_1\"}]}},\"outputs\":{\"output_1\":{\"connections\":[{\"node\":\"6\",\"output\":\"input_1\"},{\"node\":\"7\",\"output\":\"input_1\"}]},\"output_2\":{\"connections\":[{\"node\":\"5\",\"output\":\"input_1\"}]}},\"pos_x\":453,\"pos_y\":62},\"5\":{\"id\":5,\"name\":\"welcome_2\",\"data\":{\"text\":\"\\u09b8\\u09cd\\u09ac\\u09be\\u0997\\u09a4\\u09ae! \\u0986\\u09ae\\u09bf \\u0986\\u09aa\\u09a8\\u09be\\u0995\\u09c7 \\u0995\\u09bf\\u09ad\\u09be\\u09ac\\u09c7 \\u09b8\\u09be\\u09b9\\u09be\\u09af\\u09cd\\u09af \\u0995\\u09b0\\u09a4\\u09c7 \\u09aa\\u09be\\u09b0\\u09bf?\"},\"class\":\"welcome\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-comment-dots\\\"><\\/i>\\n                Welcome\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"3\",\"input\":\"output_2\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]}},\"pos_x\":850,\"pos_y\":234},\"6\":{\"id\":6,\"name\":\"button_1\",\"data\":{\"text\":\"\\u09a8\\u09bf\\u099a\\u09c7 \\u09a5\\u09c7\\u0995\\u09c7 \\u0986\\u09aa\\u09a8\\u09be\\u09b0 \\u0995\\u09be\\u0999\\u09cd\\u0995\\u09cd\\u09b7\\u09bf\\u09a4 \\u0985\\u09aa\\u09b6\\u09a8 \\u09b8\\u09bf\\u09b2\\u09c7\\u0995\\u09cd\\u099f \\u0995\\u09b0\\u09c1\\u09a8\\u0964\",\"buttons\":[{\"title\":\"\\u0987\\u0995\\u09ae\\u09be\\u09b0\\u09cd\\u09b8\",\"type\":\"postback\"},{\"title\":\"\\u09b8\\u09cd\\u09a8\\u09bf\\u0989\\u099c\",\"type\":\"postback\"},{\"title\":\"\\u09a6\\u09cb\\u0995\\u09be\\u09a8 \\u09b8\\u09ab\\u099f\\u0993\\u09df\\u09cd\\u09af\\u09be\\u09b0\",\"type\":\"postback\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"3\",\"input\":\"output_1\"}]}},\"outputs\":{\"output_1\":{\"connections\":[{\"node\":\"8\",\"output\":\"input_1\"},{\"node\":\"9\",\"output\":\"input_1\"}]},\"output_2\":{\"connections\":[{\"node\":\"10\",\"output\":\"input_1\"}]},\"output_3\":{\"connections\":[]}},\"pos_x\":868,\"pos_y\":-43},\"7\":{\"id\":7,\"name\":\"button_1\",\"data\":{\"text\":\"\\u09a8\\u09bf\\u099a\\u09c7 \\u0986\\u09aa\\u09a8\\u09be\\u0995\\u09c7 \\u0986\\u09b0\\u0993 \\u0995\\u09bf\\u099b\\u09c1 \\u0985\\u09aa\\u09b6\\u09a8 \\u09a6\\u09c7\\u0993\\u09df\\u09be \\u09b9\\u09b2\",\"buttons\":[{\"title\":\"\\u09a1\\u09be\\u09df\\u09be\\u0997\\u09a8\\u09b8\\u09cd\\u099f\\u09bf\\u0995\",\"type\":\"postback\"},{\"title\":\"\\u09b8\\u09cd\\u0995\\u09c1\\u09b2 \\u09b8\\u09ab\\u099f\\u0993\\u09df\\u09cd\\u09af\\u09be\\u09b0\",\"type\":\"postback\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"3\",\"input\":\"output_1\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]},\"output_2\":{\"connections\":[]}},\"pos_x\":1391,\"pos_y\":198},\"8\":{\"id\":8,\"name\":\"button_1\",\"data\":{\"text\":\"\\u09a8\\u09bf\\u099a\\u09c7 \\u0987\\u0995\\u09ae\\u09be\\u09b0\\u09cd\\u09b8 \\u098f\\u09b0 \\u09a1\\u09c7\\u09ae\\u09cb \\u09a6\\u09c7\\u0993\\u09df\\u09be \\u09b9\\u09b2\",\"buttons\":[{\"title\":\"\\u09a1\\u09c7\\u09ae\\u09cb \\u09e7\",\"type\":\"web_url\",\"url\":\"http:\\/\\/ecommerce1.bmitltd.com\\/\"},{\"title\":\"\\u09a1\\u09c7\\u09ae\\u09cb \\u09e8\",\"type\":\"web_url\",\"url\":\"http:\\/\\/ecommerce2.bmitltd.com\\/\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"6\",\"input\":\"output_1\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]},\"output_2\":{\"connections\":[]}},\"pos_x\":1406,\"pos_y\":-40},\"9\":{\"id\":9,\"name\":\"button_2\",\"data\":{\"text\":\"\\u09a8\\u09bf\\u099a\\u09c7 \\u0986\\u09b0\\u0993 \\u0995\\u09bf\\u099b\\u09c1 \\u09a1\\u09c7\\u09ae\\u09cb \\u09a6\\u09c7\\u0993\\u09df\\u09be \\u09b9\\u09b2\",\"buttons\":[{\"title\":\"\\u09a1\\u09c7\\u09ae\\u09cb \\u09e9\",\"type\":\"web_url\",\"url\":\"http:\\/\\/ecommerce3.bmitltd.com\\/\"},{\"title\":\"\\u09a1\\u09c7\\u09ae\\u09cb \\u09ea\",\"type\":\"web_url\",\"url\":\"http:\\/\\/ecommerce4.bmitltd.com\\/\"},{\"title\":\"\\u09a1\\u09c7\\u09ae\\u09cb \\u09eb\",\"type\":\"web_url\",\"url\":\"http:\\/\\/ecommerce5.bmitltd.com\\/\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"6\",\"input\":\"output_1\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]},\"output_2\":{\"connections\":[]},\"output_3\":{\"connections\":[]}},\"pos_x\":1674,\"pos_y\":13},\"10\":{\"id\":10,\"name\":\"button_1\",\"data\":{\"text\":\"\\u09a8\\u09bf\\u099a\\u09c7 \\u0995\\u09bf\\u099b\\u09c1 \\u0986\\u09b0 \\u0995\\u09bf\\u099b\\u09c1 \\u09a8\\u09bf\\u0989\\u099c \\u09aa\\u09c7\\u09aa\\u09be\\u09b0 \\u098f\\u09b0 \\u09a1\\u09c7\\u09ae\\u09cb \\u09a6\\u09c7\\u0993\\u09df\\u09be \\u09b9\\u09b2\",\"buttons\":[{\"title\":\"\\u09a8\\u09bf\\u0989\\u099c \\u09e7\",\"type\":\"web_url\",\"url\":\"https:\\/\\/news1.bmitltd.com\\/\"},{\"title\":\"\\u09a8\\u09bf\\u0989\\u099c \\u09e8\",\"type\":\"web_url\",\"url\":\"https:\\/\\/news2.bmitltd.com\\/\"}]},\"class\":\"button\",\"html\":\"\\n            <div class=\\\"node-delete\\\" onclick=\\\"deleteNodeByClass(event, this)\\\"><i class=\\\"fas fa-times\\\"><\\/i><\\/div>\\n            <div class=\\\"node-header\\\">\\n                <i class=\\\"fas fa-hand-pointer\\\"><\\/i>\\n                Button\\n            <\\/div>\\n            <div class=\\\"node-content\\\">\\n                <p>Loading...<\\/p>\\n            <\\/div>\\n        \",\"typenode\":false,\"inputs\":{\"input_1\":{\"connections\":[{\"node\":\"6\",\"input\":\"output_2\"}]}},\"outputs\":{\"output_1\":{\"connections\":[]},\"output_2\":{\"connections\":[]}},\"pos_x\":2024,\"pos_y\":48}}}}}', 1, 'keyword', '[\"hi\"]', '2026-02-15 00:22:41', '2026-02-15 01:12:34');

-- --------------------------------------------------------

--
-- Table structure for table `bot_replies`
--

CREATE TABLE `bot_replies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `facebook_page_id` bigint(20) UNSIGNED NOT NULL,
  `keyword` varchar(255) NOT NULL,
  `reply_text` text NOT NULL,
  `reply_type` enum('text','image','product_carousel') NOT NULL DEFAULT 'text',
  `attachment` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`attachment`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bot_replies`
--

INSERT INTO `bot_replies` (`id`, `facebook_page_id`, `keyword`, `reply_text`, `reply_type`, `attachment`, `created_at`, `updated_at`) VALUES
(5, 4, 'hello', 'This is a test reply', 'text', NULL, '2026-02-08 13:01:52', '2026-02-08 13:18:35'),
(6, 4, 'hi', 'hlw world', 'text', NULL, '2026-02-08 13:02:10', '2026-02-08 13:02:10');

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` int(11) NOT NULL,
  `name` varchar(191) DEFAULT NULL,
  `photo` varchar(191) NOT NULL,
  `url` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `photo`, `url`, `created_at`, `updated_at`) VALUES
(2, 'ফাকল পুলিশ লাইন্স স্কুল অ্যান্ড কলেজ', '1766158648phakal.png', 'https://phakal.edu.bd', '2025-12-19 09:37:28', '2025-12-19 09:37:28'),
(3, 'দৈনিক জনতার বাংলাদেশ', '1766158843doinik-jonatar-bngaladesh.png', 'https://www.dailyjanatarbangladesh.com/', '2025-12-19 09:40:43', '2025-12-19 09:40:43'),
(4, 'সততা উন্নয়ন ফোরাম', '1766159017sottat.png', 'https://web.facebook.com/p/%E0%A6%B8%E0%A6%A4%E0%A6%A4%E0%A6%BE-%E0%A6%89%E0%A6%A8%E0%A7%8D%E0%A6%A8%E0%A6%AF%E0%A6%BC%E0%A6%A8-%E0%A6%AB%E0%A7%8B%E0%A6%B0%E0%A6%BE%E0%A6%AE-100067069501902', '2025-12-19 09:43:37', '2025-12-19 09:43:37'),
(5, 'ইবইবিতান', '1766159594eboi.png', 'https://eboibitan.com/', '2025-12-19 09:52:14', '2025-12-19 09:53:14'),
(6, 'আস্থা অনলাইন শপ', '1766159723astha.png', 'https://asthaonlinnebd.shop/', '2025-12-19 09:55:23', '2025-12-19 09:55:23'),
(7, 'সুরক্ষা পে', '1766159831surokhha.png', 'https://surokkhapaybd.com', '2025-12-19 09:57:11', '2025-12-19 09:57:11'),
(8, 'মোমো ফুড', '1766160015momo.png', 'https://momo.com.bd/', '2025-12-19 10:00:15', '2025-12-19 10:00:15'),
(10, 'ক্রিয়েটিভ ডিজাইন', '1766477495mylogo.png', 'https://www.creativedesign.com.bd/', '2025-12-19 10:02:59', '2025-12-23 02:11:35');

-- --------------------------------------------------------

--
-- Table structure for table `chatbot_conversation_states`
--

CREATE TABLE `chatbot_conversation_states` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `sender_id` varchar(50) NOT NULL COMMENT 'Facebook Messenger user PSID',
  `facebook_page_id` bigint(20) UNSIGNED NOT NULL,
  `flow_id` bigint(20) UNSIGNED NOT NULL,
  `current_node_id` varchar(100) DEFAULT NULL COMMENT 'Current node in flow',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `chatbot_conversation_states`
--

INSERT INTO `chatbot_conversation_states` (`id`, `sender_id`, `facebook_page_id`, `flow_id`, `current_node_id`, `created_at`, `updated_at`) VALUES
(5, '25931938746437488', 2, 4, '2', '2026-01-31 04:48:34', '2026-01-31 04:48:34'),
(41, '9604330862943479', 3, 6, '9', '2026-02-07 02:30:07', '2026-02-15 00:08:26'),
(44, '25312894531702966', 3, 6, '2', '2026-02-07 03:49:44', '2026-02-07 03:49:44'),
(47, '29232762769672328', 3, 7, '3', '2026-02-07 06:13:43', '2026-02-07 06:13:55'),
(53, '25911257228506611', 3, 6, '2', '2026-02-07 07:47:59', '2026-02-07 07:47:59'),
(57, '26803695745887859', 3, 7, '5', '2026-02-07 10:43:12', '2026-02-07 10:43:32'),
(58, '25893912020294866', 3, 6, '9', '2026-02-07 11:37:31', '2026-02-07 11:39:32'),
(59, '24448705741388281', 3, 6, '2', '2026-02-07 12:03:54', '2026-02-07 12:03:54'),
(60, '26011841251776342', 3, 7, '5', '2026-02-07 12:08:45', '2026-02-07 12:09:00'),
(62, '33644747745140908', 3, 6, '2', '2026-02-07 12:18:58', '2026-02-07 12:18:58'),
(63, '31814201941528498', 3, 6, '2', '2026-02-07 12:23:50', '2026-02-07 12:23:50'),
(67, '24848356781505222', 3, 6, '2', '2026-02-07 14:08:18', '2026-02-07 14:08:18'),
(70, '25744634995227946', 3, 6, '2', '2026-02-07 16:04:59', '2026-02-07 16:04:59'),
(74, '33536076629369534', 3, 6, '13', '2026-02-07 22:56:33', '2026-02-07 22:57:17'),
(82, '34053599724223376', 3, 6, '2', '2026-02-08 03:11:05', '2026-02-08 03:11:05'),
(86, '26136142655980230', 3, 6, '16', '2026-02-08 04:27:59', '2026-02-08 04:28:18'),
(87, '33372443585704839', 3, 6, '2', '2026-02-08 05:30:12', '2026-02-08 05:30:12'),
(89, '33117404404574533', 3, 6, '9', '2026-02-08 07:52:14', '2026-02-08 07:52:14'),
(90, '25802479976081870', 3, 6, '2', '2026-02-08 08:19:31', '2026-02-08 08:19:31'),
(95, '34239343738997403', 3, 7, '5', '2026-02-08 08:58:42', '2026-02-08 09:00:42'),
(97, '10051165548238787', 3, 6, '2', '2026-02-08 09:05:36', '2026-02-08 09:05:36'),
(106, '9494505450673113', 3, 6, '2', '2026-02-08 10:43:58', '2026-02-08 10:43:58'),
(107, '26354671154117456', 3, 6, '2', '2026-02-08 11:01:54', '2026-02-08 11:01:54'),
(108, '25930139649939089', 3, 6, '2', '2026-02-08 11:02:16', '2026-02-08 11:02:16'),
(112, '26334053232869656', 3, 6, '2', '2026-02-08 12:27:56', '2026-02-08 12:27:56'),
(117, '24362436496724034', 3, 7, '5', '2026-02-08 14:25:36', '2026-02-08 14:26:19'),
(118, '26183606614597020', 3, 6, '2', '2026-02-08 15:25:14', '2026-02-08 15:25:14'),
(119, '33673790148934545', 3, 6, '2', '2026-02-08 20:15:08', '2026-02-08 20:15:08'),
(121, '26343217055285359', 3, 6, '19', '2026-02-08 22:13:04', '2026-02-08 22:13:39'),
(126, '25984475504516495', 3, 6, '12', '2026-02-08 23:37:07', '2026-02-10 03:53:51'),
(141, '26849230498011220', 3, 7, '11', '2026-02-11 08:37:23', '2026-02-11 08:42:19'),
(146, '30542533998724903', 3, 7, '3', '2026-02-13 23:49:19', '2026-02-13 23:51:53'),
(151, '25311935915105125', 3, 6, '2', '2026-02-14 22:38:08', '2026-02-14 22:38:08'),
(154, '29326439790303219', 3, 7, '3', '2026-02-14 23:10:12', '2026-02-14 23:10:12'),
(160, '25715278848155373', 5, 9, '9', '2026-02-15 01:01:57', '2026-02-17 23:45:43'),
(163, '9679264468851203', 3, 7, '3', '2026-02-15 01:31:28', '2026-02-15 01:31:28'),
(166, '29451860977793601', 3, 7, '3', '2026-02-15 01:54:38', '2026-02-15 01:54:38'),
(169, '25814543511488368', 3, 7, '5', '2026-02-15 02:03:44', '2026-02-15 02:09:42'),
(170, '25536638286036714', 3, 6, '2', '2026-02-15 02:17:21', '2026-02-15 02:17:21'),
(173, '24327934490238287', 3, 6, '2', '2026-02-15 03:37:14', '2026-02-15 03:37:14'),
(174, '25942085198756282', 3, 7, '3', '2026-02-15 03:40:55', '2026-02-15 03:45:40'),
(175, '33899437289671510', 3, 6, '6', '2026-02-15 03:41:07', '2026-02-15 03:41:54'),
(180, '25784946114503857', 3, 6, '6', '2026-02-15 06:29:16', '2026-02-15 06:29:29'),
(182, '29995421080057351', 3, 6, '2', '2026-02-15 07:11:42', '2026-02-18 22:32:14'),
(184, '25619179511087218', 3, 6, '2', '2026-02-15 07:49:59', '2026-02-15 07:49:59'),
(188, '26089901403975388', 3, 6, '9', '2026-02-15 08:34:29', '2026-02-15 08:34:52'),
(190, '25887865847543586', 3, 6, '9', '2026-02-15 08:40:22', '2026-02-15 09:07:45'),
(197, '33794617860186913', 3, 7, '3', '2026-02-15 10:10:08', '2026-02-15 10:10:08'),
(201, '25703740165977425', 3, 7, '3', '2026-02-15 10:56:03', '2026-02-15 10:56:03'),
(203, '33904871485777750', 3, 7, '3', '2026-02-15 11:06:52', '2026-02-15 11:06:52'),
(207, '25912817681712445', 3, 6, '9', '2026-02-15 12:09:31', '2026-02-15 12:11:37'),
(209, '25153629434310394', 3, 6, '2', '2026-02-15 12:22:27', '2026-02-15 12:22:27'),
(215, '25616741724687305', 5, 9, '9', '2026-02-15 12:56:02', '2026-02-15 12:56:37'),
(220, '25446896285009884', 3, 6, '2', '2026-02-15 23:14:42', '2026-02-15 23:14:42'),
(221, '25976908825302883', 3, 6, '9', '2026-02-15 23:19:33', '2026-02-15 23:29:42'),
(224, '26463241036607164', 3, 6, '2', '2026-02-16 00:19:44', '2026-02-16 00:19:44'),
(226, '25788501580800229', 3, 7, '3', '2026-02-16 01:29:05', '2026-02-16 01:29:05'),
(227, '9400637593366341', 3, 6, '19', '2026-02-16 01:34:47', '2026-02-20 17:16:38'),
(238, '25486568387680265', 3, 7, '3', '2026-02-16 07:12:51', '2026-02-16 07:12:51'),
(243, '26030419993259576', 3, 7, '5', '2026-02-16 07:54:26', '2026-02-16 08:05:18'),
(245, '26682140011391128', 3, 6, '2', '2026-02-16 07:58:00', '2026-02-16 07:58:00'),
(252, '26102686062684073', 3, 6, '2', '2026-02-16 09:24:00', '2026-02-16 09:24:00'),
(254, '33848935978083132', 3, 6, '9', '2026-02-16 09:25:25', '2026-02-16 09:25:55'),
(257, '32282514191363450', 3, 6, '2', '2026-02-16 10:39:58', '2026-02-16 10:39:58'),
(258, '26395349380070743', 3, 6, '2', '2026-02-16 10:42:38', '2026-02-20 07:11:21'),
(260, '33822853300662910', 3, 6, '9', '2026-02-16 10:43:46', '2026-02-16 10:43:59'),
(264, '26376339911962679', 3, 6, '2', '2026-02-16 11:36:57', '2026-02-16 11:36:57'),
(265, '26398216479763312', 3, 7, '3', '2026-02-16 11:43:39', '2026-02-16 11:43:39'),
(266, '26067064622931158', 3, 6, '2', '2026-02-16 11:45:17', '2026-02-16 11:45:17'),
(268, '31777331498579060', 3, 7, '3', '2026-02-16 12:08:21', '2026-02-16 12:08:21'),
(271, '31959749840339674', 3, 7, '3', '2026-02-16 13:00:58', '2026-02-16 13:00:58'),
(275, '25898590839790856', 3, 6, '12', '2026-02-16 17:17:31', '2026-02-16 17:19:13'),
(277, '25748215121529556', 3, 6, '9', '2026-02-16 21:26:42', '2026-02-16 21:28:11'),
(278, '33768448996135894', 3, 7, '3', '2026-02-16 21:27:53', '2026-02-16 21:27:53'),
(279, '25948484728140795', 3, 6, '9', '2026-02-16 22:25:49', '2026-02-16 22:26:43'),
(280, '9730014933792299', 3, 6, '9', '2026-02-16 23:33:54', '2026-02-16 23:34:10'),
(289, '9641698872576748', 3, 7, '3', '2026-02-17 05:16:41', '2026-02-17 05:16:41'),
(290, '25888782110785518', 3, 6, '2', '2026-02-17 05:33:15', '2026-02-17 05:33:15'),
(293, '26131455763147368', 3, 6, '2', '2026-02-17 06:57:29', '2026-02-17 06:57:29'),
(300, '33732369659739806', 3, 7, '11', '2026-02-17 10:02:52', '2026-02-17 10:03:21'),
(303, '26473322095598665', 5, 9, '3', '2026-02-17 11:03:26', '2026-02-17 11:03:26'),
(304, '26084621541149502', 5, 9, '3', '2026-02-17 11:30:45', '2026-02-17 11:30:45'),
(309, '23967093312897029', 3, 6, '6', '2026-02-17 11:48:43', '2026-02-17 11:48:52'),
(311, '25850047047991115', 3, 6, '9', '2026-02-17 12:29:00', '2026-02-17 12:29:00'),
(312, '25751365574532791', 5, 9, '3', '2026-02-17 21:48:41', '2026-02-17 21:48:41'),
(317, '34123006643979980', 5, 9, '5', '2026-02-18 03:48:18', '2026-02-18 03:48:18'),
(320, '27900880746162792', 5, 9, '3', '2026-02-18 07:35:40', '2026-02-18 07:35:40'),
(322, '26078513268456561', 5, 9, '9', '2026-02-18 09:56:40', '2026-02-18 10:00:29'),
(327, '25472377232465364', 3, 6, '2', '2026-02-18 21:57:00', '2026-02-18 21:57:00'),
(355, '33828478190131340', 3, 6, '9', '2026-02-19 07:57:54', '2026-02-19 07:58:12'),
(361, '34327476343517536', 3, 6, '16', '2026-02-19 08:40:25', '2026-02-19 08:40:25'),
(362, '25575634058803447', 3, 6, '2', '2026-02-19 08:52:01', '2026-02-19 08:52:01'),
(363, '9465941893495429', 3, 6, '9', '2026-02-19 09:17:55', '2026-02-19 09:18:20'),
(364, '25033927426260573', 3, 6, '2', '2026-02-19 09:38:51', '2026-02-23 05:14:08'),
(365, '25506691915669887', 3, 7, '3', '2026-02-19 09:40:13', '2026-02-19 09:40:13'),
(371, '30822999847298557', 3, 7, '9', '2026-02-19 22:43:33', '2026-02-19 22:44:03'),
(372, '25865171409833662', 3, 6, '9', '2026-02-19 23:08:14', '2026-02-19 23:09:22'),
(373, '23995563303446160', 3, 7, '3', '2026-02-19 23:39:28', '2026-02-19 23:39:28'),
(376, '25807510112208949', 3, 7, '11', '2026-02-20 02:27:12', '2026-02-20 03:23:57'),
(377, '27069017372698724', 3, 6, '2', '2026-02-20 02:36:19', '2026-02-20 02:36:19'),
(378, '25774721548821848', 3, 7, '3', '2026-02-20 02:58:19', '2026-02-20 02:58:19'),
(379, '26321140350857406', 3, 7, '3', '2026-02-20 02:58:30', '2026-02-20 02:58:30'),
(380, '25941987355461641', 3, 7, '3', '2026-02-20 02:58:47', '2026-02-20 02:58:47'),
(381, '25915203181470937', 3, 7, '3', '2026-02-20 02:59:19', '2026-02-20 02:59:19'),
(382, '34160397916907444', 3, 7, '3', '2026-02-20 02:59:23', '2026-02-20 02:59:23'),
(383, '25837148075979293', 3, 7, '3', '2026-02-20 02:59:37', '2026-02-20 02:59:37'),
(384, '26538199905772148', 3, 7, '3', '2026-02-20 02:59:53', '2026-02-20 02:59:53'),
(385, '34098613139786422', 3, 7, '3', '2026-02-20 03:00:35', '2026-02-20 03:00:35'),
(386, '25950247211307796', 3, 7, '3', '2026-02-20 03:00:50', '2026-02-20 03:00:50'),
(387, '26977878178468107', 3, 7, '3', '2026-02-20 03:01:00', '2026-02-20 03:01:00'),
(388, '34958318377115659', 3, 7, '3', '2026-02-20 03:01:03', '2026-02-20 03:01:03'),
(389, '26066132333054209', 3, 7, '3', '2026-02-20 03:01:36', '2026-02-20 03:01:36'),
(390, '25959253870401424', 3, 7, '3', '2026-02-20 03:01:36', '2026-02-20 03:01:36'),
(391, '35050311391222806', 3, 7, '3', '2026-02-20 03:02:11', '2026-02-20 03:02:11'),
(392, '25940465612240116', 3, 7, '3', '2026-02-20 03:02:14', '2026-02-20 03:02:14'),
(393, '33830314189949534', 3, 7, '3', '2026-02-20 03:02:35', '2026-02-20 03:02:35'),
(394, '26484578991146779', 3, 7, '3', '2026-02-20 03:03:09', '2026-02-20 03:03:09'),
(396, '25962279533453025', 3, 7, '5', '2026-02-20 03:13:17', '2026-02-20 03:13:37'),
(404, '26462546556682255', 3, 6, '2', '2026-02-20 04:47:27', '2026-02-20 04:47:27'),
(414, '26296449956625551', 3, 6, '2', '2026-02-20 07:38:01', '2026-02-20 07:38:01'),
(415, '25644654278496999', 3, 6, '7', '2026-02-20 07:46:28', '2026-02-20 09:50:01'),
(418, '25821227794206815', 3, 7, '3', '2026-02-20 09:13:33', '2026-02-20 09:13:33'),
(422, '26011497895203205', 3, 6, '9', '2026-02-20 09:51:52', '2026-02-20 09:52:27'),
(423, '25501022806246682', 3, 7, '5', '2026-02-20 09:55:41', '2026-02-20 10:04:33'),
(426, '26995225510067952', 5, 9, '3', '2026-02-20 11:42:23', '2026-02-20 11:42:23'),
(429, '26025692513765776', 5, 9, '9', '2026-02-20 12:02:02', '2026-02-20 12:03:23'),
(436, '25726899126959621', 3, 6, '2', '2026-02-20 12:45:53', '2026-02-22 06:55:39'),
(442, '26560300573588669', 5, 9, '3', '2026-02-20 13:35:33', '2026-02-20 13:35:33'),
(445, '34373439158936844', 3, 6, '2', '2026-02-20 17:39:10', '2026-02-20 17:39:10'),
(448, '26266678289622169', 3, 6, '2', '2026-02-20 21:49:44', '2026-02-20 21:49:44'),
(450, '26047000744939951', 3, 6, '2', '2026-02-20 22:54:32', '2026-02-20 22:54:32'),
(452, '33801881342790068', 3, 6, '2', '2026-02-20 23:58:51', '2026-02-20 23:58:51'),
(461, '29956683837263877', 3, 7, '5', '2026-02-21 03:36:51', '2026-02-21 03:43:44'),
(464, '26527006156883362', 3, 6, '2', '2026-02-21 04:34:17', '2026-02-21 04:34:17'),
(467, '33884518484526203', 3, 6, '9', '2026-02-21 06:54:33', '2026-02-21 06:55:26'),
(469, '26461182796800671', 3, 7, '3', '2026-02-21 08:22:47', '2026-02-21 08:22:47'),
(470, '9858346150939921', 3, 7, '8', '2026-02-21 08:29:55', '2026-02-21 08:33:25'),
(472, '26296438049950226', 3, 6, '2', '2026-02-21 10:23:06', '2026-02-21 10:23:06'),
(473, '26084133147934745', 3, 6, '7', '2026-02-21 10:51:34', '2026-02-21 10:52:17'),
(482, '25308459745494334', 3, 6, '2', '2026-02-22 02:08:34', '2026-02-22 02:08:34'),
(484, '26223270607310762', 5, 9, '9', '2026-02-22 02:13:18', '2026-02-22 02:13:27'),
(486, '24702431862723022', 3, 6, '12', '2026-02-22 03:33:22', '2026-02-22 03:33:51'),
(490, '26143293581968076', 3, 6, '7', '2026-02-22 05:51:53', '2026-02-22 06:25:02'),
(492, '35253427837604741', 3, 6, '2', '2026-02-22 06:24:11', '2026-02-22 06:24:11'),
(493, '25902449472756006', 3, 7, '3', '2026-02-22 06:42:11', '2026-02-22 06:42:11'),
(494, '25863889026566753', 3, 6, '2', '2026-02-22 06:52:10', '2026-02-22 06:52:10'),
(496, '25798735329812420', 3, 7, '3', '2026-02-22 08:21:32', '2026-02-22 08:21:32'),
(498, '25351407431203823', 3, 6, '2', '2026-02-22 09:16:08', '2026-02-22 09:16:08'),
(499, '26831784696423571', 5, 9, '9', '2026-02-22 09:37:49', '2026-02-22 09:38:21'),
(501, '29653829880932247', 3, 6, '2', '2026-02-22 10:26:31', '2026-02-22 10:26:31'),
(503, '26317675564483701', 3, 6, '9', '2026-02-22 10:37:41', '2026-02-22 10:38:04'),
(504, '24432276806385334', 3, 6, '2', '2026-02-23 01:19:50', '2026-02-23 01:19:50'),
(505, '24933064893035975', 3, 6, '14', '2026-02-23 01:21:11', '2026-02-23 03:57:20'),
(506, '25799309646418559', 3, 6, '2', '2026-02-23 01:32:53', '2026-02-23 01:32:53'),
(508, '25320058311016602', 3, 6, '2', '2026-02-23 03:55:50', '2026-02-23 03:58:22'),
(509, '9686922331390321', 3, 6, '2', '2026-02-23 04:25:49', '2026-02-23 04:25:49'),
(511, '34995749940023940', 3, 6, '2', '2026-02-23 05:02:14', '2026-02-23 05:02:14'),
(512, '26028490850133570', 3, 6, '2', '2026-02-23 05:13:24', '2026-02-23 05:13:24'),
(513, '26472757349056433', 3, 6, '2', '2026-02-23 05:20:17', '2026-02-23 05:20:17'),
(517, '9478434332207874', 3, 6, '6', '2026-02-23 05:36:39', '2026-02-23 05:37:23'),
(520, '25842481668706003', 3, 6, '2', '2026-02-23 07:27:37', '2026-02-23 07:27:37'),
(522, '25838725539111975', 3, 7, '3', '2026-02-23 08:12:47', '2026-02-23 08:12:47'),
(525, '26068495626103467', 3, 6, '9', '2026-02-23 08:50:07', '2026-02-23 08:50:07'),
(529, '25964054479921343', 3, 6, '2', '2026-02-23 10:18:55', '2026-02-23 10:18:55'),
(530, '25880874901540923', 3, 7, '5', '2026-02-23 10:49:54', '2026-02-23 10:54:46'),
(531, '26544111075197162', 3, 6, '16', '2026-02-23 10:52:03', '2026-02-23 10:52:38'),
(533, '26510226961916111', 3, 6, '16', '2026-02-23 11:44:14', '2026-02-23 16:57:27'),
(534, '25915431568107928', 3, 6, '13', '2026-02-23 11:54:28', '2026-02-23 11:59:05'),
(535, '26209972612025039', 3, 6, '2', '2026-02-23 13:08:06', '2026-02-23 13:08:06'),
(537, '26205350779085245', 3, 6, '2', '2026-02-23 13:30:52', '2026-02-23 13:30:52'),
(538, '9646016218854832', 3, 7, '3', '2026-02-23 14:22:52', '2026-02-23 14:30:25'),
(539, '26443613145225185', 3, 6, '25', '2026-02-23 16:45:06', '2026-02-23 16:45:51'),
(540, '26187119464261582', 3, 7, '3', '2026-02-23 17:18:54', '2026-02-23 17:18:54'),
(541, '25539954879017950', 3, 6, '2', '2026-02-23 17:44:19', '2026-02-23 17:44:19');

-- --------------------------------------------------------

--
-- Table structure for table `chatbot_packages`
--

CREATE TABLE `chatbot_packages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `name_bn` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `duration_days` int(11) NOT NULL DEFAULT 30,
  `page_limit` int(11) NOT NULL DEFAULT 1,
  `message_limit` int(11) NOT NULL DEFAULT 1000,
  `auto_reply_limit` int(11) NOT NULL DEFAULT 50,
  `comment_automation_limit` int(11) NOT NULL DEFAULT 50,
  `product_carousel` tinyint(1) NOT NULL DEFAULT 0,
  `analytics` tinyint(1) NOT NULL DEFAULT 0,
  `broadcast` tinyint(1) NOT NULL DEFAULT 0,
  `is_popular` tinyint(1) NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `chatbot_packages`
--

INSERT INTO `chatbot_packages` (`id`, `name`, `name_bn`, `description`, `price`, `duration_days`, `page_limit`, `message_limit`, `auto_reply_limit`, `comment_automation_limit`, `product_carousel`, `analytics`, `broadcast`, `is_popular`, `status`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 'Basic', 'বেসিক', 'Perfect for small businesses', '500.00', 30, 1, 1000, 20, 10, 0, 0, 0, 0, 1, 1, '2026-01-29 10:02:09', '2026-01-29 11:06:08'),
(2, 'Premium', 'প্রিমিয়াম', 'Most popular with advanced features', '1200.00', 30, 3, 5000, 100, 50, 1, 1, 0, 1, 1, 2, '2026-01-29 10:02:13', '2026-01-29 11:06:19'),
(3, 'Pro', 'প্রো', 'For large businesses with unlimited automation', '2500.00', 30, 10, 20000, 500, 200, 1, 1, 1, 0, 1, 3, '2026-01-29 10:02:15', '2026-01-29 11:06:31');

-- --------------------------------------------------------

--
-- Table structure for table `comment_automations`
--

CREATE TABLE `comment_automations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `facebook_page_id` bigint(20) UNSIGNED NOT NULL,
  `trigger_word` varchar(255) NOT NULL,
  `reply_comment` text DEFAULT NULL,
  `private_reply` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `comment_automations`
--

INSERT INTO `comment_automations` (`id`, `facebook_page_id`, `trigger_word`, `reply_comment`, `private_reply`, `created_at`, `updated_at`) VALUES
(4, 4, 'hi', 'hello boy', 'hi sir', '2026-02-08 12:22:00', '2026-02-08 12:22:00'),
(5, 4, 'hlw', 'hlw sir how can i help you', 'this is a private message from our page', '2026-02-08 13:02:40', '2026-02-08 13:02:51');

-- --------------------------------------------------------

--
-- Table structure for table `consultancies`
--

CREATE TABLE `consultancies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `message` text DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 0 COMMENT '0=Pending, 1=Completed',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `consultancies`
--

INSERT INTO `consultancies` (`id`, `name`, `email`, `phone`, `message`, `status`, `created_at`, `updated_at`) VALUES
(4, 'Md Nahidur Rahman', 'info@dhakacoaching.com', '01305069550', 'jkhhjkkj', 0, '2026-01-13 15:12:01', '2026-01-13 15:12:01'),
(5, 'Hkasif65', 'ibupahigeha442@gmail.com', '01971817566', 'Helli', 0, '2026-02-01 00:47:51', '2026-02-01 00:47:51'),
(6, 'Akteruzzaman', 'cvazaman@gmail.com', '01816599354', 'ID: #14 সাপোর্ট টিকেট দিয়েছি', 0, '2026-02-14 07:25:32', '2026-02-14 07:25:32'),
(7, 'A.K. AZAD', 'www.akazadapon4973@gmail.com', '+1 01773754973', '<!-- Text Gradient -->\r\n<linearGradient id=\"textGrad\" x1=\"0%\" y1=\"0%\" x2=\"100%\" y2=\"0%\">\r\n  <stop offset=\"0%\" style=\"stop-color:#f7971e\"/>\r\n  <stop offset=\"100%\" style=\"stop-color:#ffd200\"/>\r\n</linearGradient>\r\n\r\n<!-- Accent Gradient -->\r\n<linearGradient id=\"accentGrad\" x1=\"0%\" y1=\"0%\" x2=\"100%\" y2=\"100%\">\r\n  <stop offset=\"0%\" style=\"stop-color:#00c6ff\"/>\r\n  <stop offset=\"100%\" style=\"stop-color:#0072ff\"/>\r\n</linearGradient>\r\n\r\n<!-- Glow Filter -->\r\n<filter id=\"glow\">\r\n  <feGaussianBlur stdDeviation=\"3\" result=\"coloredBlur\"/>\r\n  <feMerge>\r\n    <feMergeNode in=\"coloredBlur\"/>\r\n    <feMergeNode in=\"SourceGraphic\"/>\r\n  </feMerge>\r\n</filter>\r\n\r\n<!-- Shadow Filter -->\r\n<filter id=\"shadow\">\r\n  <feDropShadow dx=\"2\" dy=\"2\" stdDeviation=\"3\" flood-color=\"#000\" flood-opacity=\"0.5\"/>\r\n</filter>', 0, '2026-02-22 21:59:00', '2026-02-22 21:59:00'),
(8, 'A.K. AZAD', 'www.akazadapon4973@gmail.com', '+1 01773754973', '<!-- Text Gradient -->\r\n<linearGradient id=\"textGrad\" x1=\"0%\" y1=\"0%\" x2=\"100%\" y2=\"0%\">\r\n  <stop offset=\"0%\" style=\"stop-color:#f7971e\"/>\r\n  <stop offset=\"100%\" style=\"stop-color:#ffd200\"/>\r\n</linearGradient>\r\n\r\n<!-- Accent Gradient -->\r\n<linearGradient id=\"accentGrad\" x1=\"0%\" y1=\"0%\" x2=\"100%\" y2=\"100%\">\r\n  <stop offset=\"0%\" style=\"stop-color:#00c6ff\"/>\r\n  <stop offset=\"100%\" style=\"stop-color:#0072ff\"/>\r\n</linearGradient>\r\n\r\n<!-- Glow Filter -->\r\n<filter id=\"glow\">\r\n  <feGaussianBlur stdDeviation=\"3\" result=\"coloredBlur\"/>\r\n  <feMerge>\r\n    <feMergeNode in=\"coloredBlur\"/>\r\n    <feMergeNode in=\"SourceGraphic\"/>\r\n  </feMerge>\r\n</filter>\r\n\r\n<!-- Shadow Filter -->\r\n<filter id=\"shadow\">\r\n  <feDropShadow dx=\"2\" dy=\"2\" stdDeviation=\"3\" flood-color=\"#000\" flood-opacity=\"0.5\"/>\r\n</filter>', 0, '2026-02-22 21:59:27', '2026-02-22 21:59:27'),
(9, 'Motaher', 'motaherbot@gmail.com', '+880 1850820992', 'বানিজিক খামার সম্পর্কে', 0, '2026-02-23 08:53:16', '2026-02-23 08:53:16'),
(10, 'Motaher', 'motaherbot@gmail.com', '+880 1850820992', 'বানিজ্যিক খামার সম্পর্কে', 0, '2026-02-23 08:56:38', '2026-02-23 08:56:38'),
(11, 'Nahid Hasan', 'nahidhasangpd@gmail.com', '01337720590', 'Akta ecommarce website banate cay', 0, '2026-02-23 13:17:34', '2026-02-23 13:17:34');

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `message` text NOT NULL,
  `status` tinyint(1) DEFAULT 0 COMMENT '0=Unread, 1=Read',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contacts`
--

INSERT INTO `contacts` (`id`, `name`, `email`, `subject`, `message`, `status`, `created_at`, `updated_at`) VALUES
(5, 'Elite Design', 'info.elitedesign.com.bd@gmail.com', 'test for check', 'ফহহহহহহহ', 0, '2026-01-13 15:11:47', '2026-01-13 15:11:47'),
(6, 'Abdulla al Mufed', 'freelanchermufid@gmail.com', 'script', 'শুধু script  বিক্রি করেন \r\n  whatsup: 01315289787', 0, '2026-01-24 03:01:37', '2026-01-24 03:01:37'),
(7, 'pranto', 'info@anpshop.com', 'c-panel reset', 'https://payment.creativedesign.com.bd/', 0, '2026-01-24 06:23:28', '2026-01-24 06:23:28'),
(8, 'Rakib', 'rakiboppoa15s@gmail.com', 'dress & fashion website', 'i need a webiste with full source code . domain + hosting nibo apnader kas thake', 0, '2026-01-29 06:47:12', '2026-01-29 06:47:12'),
(9, 'Md Akteruzzaman', 'cvazaman@gmail.com', 'ID: #14', 'ID: #14 . আজকে হবে বলছিলেন ? প্লিজ দ্রুত আপডেট করেন', 0, '2026-02-15 08:11:35', '2026-02-15 08:11:35'),
(10, 'Md Akteruzzaman', 'cvazaman@gmail.com', 'সফটওয়্যার আপডেট করারা জন্য', 'আমার সাপোর্ট ID: #14 টিকট কি রিসিভ করা হয়েছে ?', 0, '2026-02-15 10:12:43', '2026-02-15 10:12:43'),
(11, 'Md Akteruzzaman', 'cvazaman@gmail.com', NULL, 'ID: #15\r\nসফটওয়্যার আপডেট এবং লাইসেন্স আপডেট করারা জন্য\r\nভাই আমি আদৌ সার্ভিস পাব ? প্লিজ জানাবেন', 0, '2026-02-15 22:20:59', '2026-02-15 22:20:59'),
(12, 'Md Akteruzzaman', 'cvazaman@gmail.com', 'সফটওয়্যার আপডেট করারা জন্য', 'Ticket #17 প্লিজ ভাই যদি সার্ভিস না দেন - বলে দেন - আর অপেক্ষায় থাকব না', 0, '2026-02-16 11:10:31', '2026-02-16 11:10:31'),
(13, 'Salahuddin Ahmed Sumon', 'Sumonbd52@gmail.com', 'সাপোর্ট', '\"আসসালামু আলাইকুম, \r\nআমি আপনাদের তৈরি করা ই-কমার্স ওয়েবসাইট \'Organic Shop\' বি, এম, আইটি থেকে কিনেছি। তারা সব সেট-আপ করে দিয়েছে। ৪,০০০ টাকা নিয়েছে। কিন্তু আমি কিছু সমস্যা ফেস করছি, যেমন ফরগেট পাসওয়ার্ড কাজ করছে না, অনেক API অনেক সময় মিস করছে। আরও অনেক সমস্যা আছে। এজন্য এখন আমি কি করতে পারি একটু জানাবেন। এখন আমি দেখলাম এটা আপনাদের তৈরি।\"  01877697009', 0, '2026-02-22 07:35:29', '2026-02-22 07:35:29'),
(14, 'Ashik Uddin', 'ashikuddin76544@gmail.com', 'Website buy', 'Ami apnader demo ecommerce1 website ti nite chai', 0, '2026-02-23 15:10:52', '2026-02-23 15:10:52');

-- --------------------------------------------------------

--
-- Table structure for table `counters`
--

CREATE TABLE `counters` (
  `id` int(11) NOT NULL,
  `title` varchar(191) NOT NULL,
  `count_value` varchar(100) NOT NULL,
  `icon` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `counters`
--

INSERT INTO `counters` (`id`, `title`, `count_value`, `icon`, `created_at`, `updated_at`) VALUES
(1, 'হ্যাপি ক্লায়েন্ট', '১০০০+', NULL, '2025-12-20 08:11:10', '2025-12-20 08:15:27'),
(2, 'প্রজেক্ট সম্পন্ন', '১৩০০+', NULL, '2025-12-20 08:11:41', '2025-12-20 08:15:04'),
(3, 'সাপোর্ট অ্যাক্টিভ', '২৪/৭', NULL, '2025-12-20 08:12:06', '2025-12-20 08:12:06'),
(4, 'বছরের অভিজ্ঞতা', '৬+', NULL, '2025-12-20 08:12:24', '2025-12-20 09:02:41');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(11) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `phone` varchar(191) NOT NULL,
  `address` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `user_id`, `name`, `phone`, `address`, `created_at`, `updated_at`) VALUES
(1, NULL, 'Jakir Hosain', '01796825863', NULL, '2025-12-28 16:55:37', '2025-12-28 16:55:37'),
(2, NULL, 'Jakir Hosain', '01775457008', NULL, '2025-12-28 16:56:51', '2025-12-28 16:56:51'),
(3, NULL, 'Jononi Madical Hall', '01849832178', NULL, '2025-12-28 17:09:45', '2025-12-28 17:09:45'),
(4, NULL, 'Engineering Lab', '01915711407', NULL, '2025-12-28 18:03:54', '2025-12-28 18:03:54'),
(5, NULL, 'Jononi Madical Hall', '01403130512', 'Mudhur More, RK Road, Kurigram', '2025-12-28 19:08:57', '2025-12-28 19:54:35'),
(6, NULL, 'Barishal Bar', '01716774246', NULL, '2025-12-29 08:21:30', '2025-12-29 08:21:30'),
(7, 123, 'md nayeem', '01876685711', 'House: Munshi Bari,Beside nayar Hat High School,Borobari,Lalmonir Hat Sadar', '2026-01-06 12:16:27', '2026-01-13 09:55:23'),
(8, NULL, 'Md jemi', '01870829343', NULL, '2026-01-06 12:45:37', '2026-01-06 12:45:37'),
(9, NULL, 'Elite Design', '01614628005', NULL, '2026-01-08 02:49:14', '2026-01-08 02:49:14'),
(10, 140, 'Redwan Ahmed', '01327949940', NULL, '2026-01-10 07:55:59', '2026-01-10 07:55:59'),
(11, 141, 'Ummah Islamic Institute', '01782295954', NULL, '2026-01-10 08:16:05', '2026-01-10 08:16:05'),
(12, 134, 'Abdul Aziz', '01601601123', 'Hazaribagh,Dhaka, Bangladesh', '2026-01-15 00:39:31', '2026-01-15 00:39:31'),
(13, 144, 'TOUHIDUL ISLAM', '01711254142', 'Rojakpur Marigold Para,Naogaon', '2026-01-15 00:54:22', '2026-01-15 00:54:22'),
(14, 128, 'Md Moazzem', '01844992094', '1No.Ward:Golmunda,Joldhaka,Nilphamari', '2026-01-15 01:33:36', '2026-01-15 01:33:36'),
(15, 145, 'Salman Ahmed Sohel', '01329461408', 'Dharmapur, Victoria College Road,', '2026-01-15 02:02:41', '2026-01-15 02:02:41'),
(16, 146, 'Shahin Khan', '01716831091', 'Gala, Ghatail, Tangail 1980', '2026-01-15 02:06:19', '2026-01-15 02:06:19'),
(17, 147, 'Akteruzzaman Vai', '01750735993', 'Borobari,Lalmonirhat', '2026-01-15 02:09:45', '2026-01-15 02:09:45'),
(18, 148, 'Discount Shop', '01309338930', '167 West Shewrapara Mirpur', '2026-01-15 02:13:58', '2026-01-15 02:13:58'),
(19, 149, 'Abul Kalam (Suruj)', '01710068673', '89, Sayed Grand Center,level-8', '2026-01-15 02:17:27', '2026-01-15 02:17:27'),
(20, 150, 'Mohammed Zahed', '01715381707', '1/1 Khaje Dol Shing Lane, Chawk Bazar', '2026-01-15 02:24:21', '2026-01-15 02:24:21'),
(21, 151, 'Muzahid Mridha', '01712289288', 'Alfadanga.Faridpur', '2026-01-15 02:28:17', '2026-01-15 02:28:17'),
(22, 152, 'MD RAJAN', '01322204569', 'Chandpur, Bangladesh', '2026-01-15 02:31:18', '2026-01-15 02:31:18'),
(23, 153, 'Veryvia Bd', '01860474811', 'kalnajani, bakta, fulbaria, mymensingh', '2026-01-15 02:48:09', '2026-01-15 02:48:09'),
(24, 154, 'Saifullah Ahamed', '01581649289', 'Katpotty Road Barisal', '2026-01-15 02:54:17', '2026-01-15 02:54:17'),
(25, 143, 'এই মেইলটা কেন এসেছে?', '9174528890', 'এই মেইলটা কেন এসেছে?', '2026-01-15 02:56:19', '2026-01-15 02:56:19'),
(26, 155, 'Hasib Mahamud', '01976616684', '223/1 East Kazipara, Mirpur-1216', '2026-01-16 08:45:42', '2026-01-16 08:45:42'),
(27, 164, 'Md Faruk', '01607773434', 'Chakaria coxbazar', '2026-01-21 08:48:48', '2026-01-21 08:48:48'),
(28, 175, 'Khokan Bhuiyan', '01715677191', 'H-14/7/B.  Block -B. Babar Road.Mohammad Pur.Dhaka -1207.', '2026-02-03 01:32:16', '2026-02-03 01:32:16'),
(33, 181, 'Md. Kamal hossen', '01973192029', 'ggg', '2026-02-04 02:29:29', '2026-02-04 02:29:29'),
(34, 183, 'Nimni Akther', '01976055795', 'dhaka', '2026-02-04 02:38:45', '2026-02-04 02:38:45'),
(35, 184, 'Md nayeem', '01631843149', NULL, '2026-02-05 03:48:00', '2026-02-05 03:48:00'),
(36, 186, 'Farhad Hossain', '01978728487', 'dhaka', '2026-02-06 03:03:35', '2026-02-06 03:03:35'),
(37, 188, 'Humayun Kabir', '01712642662', 'humayunqu@gmail.com', '2026-02-07 06:53:41', '2026-02-07 06:53:41'),
(38, 174, 'AHAMMED IMTIAZ', '01717692557', 'hlw', '2026-02-08 09:42:37', '2026-02-08 09:42:37'),
(39, 190, 'Juyel', '01754529810', NULL, '2026-02-08 22:24:41', '2026-02-08 22:24:41'),
(40, 196, 'Mehedi Hasan', '01840144646', NULL, '2026-02-14 23:59:55', '2026-02-14 23:59:55'),
(41, 179, 'Mamun Or Rashid', '01400054000', NULL, '2026-02-15 05:53:44', '2026-02-15 05:53:44'),
(42, 198, 'Farhad Chowdhury', '01923609609', 'Dhaka', '2026-02-15 10:03:42', '2026-02-15 10:03:42'),
(43, 202, 'Asiful Islam', '01710484327', 'গ্রাম: চর হাজিগঞ্জ বাজার,,ডাকঘর: চর হাজিগঞ্জ-৭৮০০ ,থানা: চর ভদ্রাসন, জেলা: ফরিদপুর', '2026-02-16 07:30:31', '2026-02-16 07:30:31'),
(47, 206, 'Nur Mohammed', '01327949948', 'dhaka', '2026-02-17 10:29:02', '2026-02-17 10:29:02'),
(48, 207, 'Touhidur Rahman', '01854432212', NULL, '2026-02-18 00:28:06', '2026-02-18 00:28:06'),
(49, 209, 'Mahedi Hasan', '01990561324', 'Gazipur', '2026-02-18 22:40:55', '2026-02-18 22:40:55'),
(50, 210, 'Naharelegant', '01966344500', NULL, '2026-02-19 02:32:18', '2026-02-19 02:32:18'),
(51, 211, 'Md Farid', '01767441536', NULL, '2026-02-19 09:42:45', '2026-02-19 09:42:45'),
(52, 213, 'Md Shakib Khan', '01611858637', 'Dhakka', '2026-02-21 02:54:38', '2026-02-21 02:54:38'),
(53, 219, 'Rakib', '01345696649', 'dhaka', '2026-02-21 03:32:39', '2026-02-21 03:32:39'),
(54, 218, 'Antu Roy', '01703439593', 'Dhaka', '2026-02-21 04:24:49', '2026-02-21 04:24:49'),
(55, 216, 'AL AMIN', '01941513120', NULL, '2026-02-21 22:10:51', '2026-02-21 22:10:51'),
(56, 228, 'Sazzad', '01954213731', 'dhaka', '2026-02-23 10:05:19', '2026-02-23 10:05:19');

-- --------------------------------------------------------

--
-- Table structure for table `deposits`
--

CREATE TABLE `deposits` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(11) NOT NULL,
  `amount` decimal(11,2) NOT NULL,
  `method` varchar(50) NOT NULL,
  `trx_id` varchar(100) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `deposits`
--

INSERT INTO `deposits` (`id`, `user_id`, `amount`, `method`, `trx_id`, `status`, `created_at`, `updated_at`) VALUES
(6, 123, '50.00', 'POS / Admin', 'REC-696DE66DC865E', 'completed', '2026-01-19 02:09:35', '2026-01-19 02:09:35'),
(7, 123, '170.00', 'POS / Admin', 'REC-6979B75F535DD', 'completed', '2026-01-28 01:15:24', '2026-01-28 01:15:24'),
(8, 123, '70.00', 'Other', 'yFE98L5HQN3dzvb4ba62', 'completed', '2026-01-30 00:40:37', '2026-01-30 00:40:37'),
(9, 181, '20.00', 'Other', 'gMENuHivxW5P7qW9anVjmQZDBsy3KzJjj5BA7ket', 'completed', '2026-02-08 12:03:44', '2026-02-08 12:03:44'),
(10, 190, '50.00', 'Other', 'sTomnQIp2ITecNFvUctXto2SI3KPsJPfqgiqusPr', 'completed', '2026-02-08 22:24:41', '2026-02-08 22:24:41'),
(11, 179, '100.00', 'Other', 'v8QzC33e665ZT3SbjpJYkTIWcIdtzXA56mGAOVTo', 'completed', '2026-02-15 05:53:44', '2026-02-15 05:53:44'),
(12, 207, '50.00', 'Other', 'a2x1yxn1sx5gQyy2YoHxtbRfFE5fXkoQMbhPKHUV', 'completed', '2026-02-22 14:23:24', '2026-02-22 14:23:24');

-- --------------------------------------------------------

--
-- Table structure for table `domain_extensions`
--

CREATE TABLE `domain_extensions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `extension` varchar(20) NOT NULL COMMENT 'যেমন: .com, .net, .xyz',
  `registration_price` decimal(10,2) NOT NULL,
  `renewal_price` decimal(10,2) NOT NULL,
  `transfer_price` decimal(10,2) NOT NULL,
  `registrar_api` varchar(50) DEFAULT 'manual' COMMENT 'যেমন: namecheap, resellerclub বা manual',
  `status` tinyint(1) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `domain_extensions`
--

INSERT INTO `domain_extensions` (`id`, `extension`, `registration_price`, `renewal_price`, `transfer_price`, `registrar_api`, `status`, `created_at`, `updated_at`) VALUES
(1, '.com', '1300.00', '1300.00', '1300.00', 'manual', 1, '2026-01-12 10:51:52', '2026-01-13 09:45:59'),
(4, '.biz', '600.00', '1500.00', '1500.00', 'manual', 1, '2026-01-12 10:52:58', '2026-01-12 10:52:58'),
(5, '.info', '499.00', '2500.00', '2500.00', 'manual', 1, '2026-01-12 10:53:20', '2026-01-12 10:53:20'),
(6, '.xyz', '400.00', '1500.00', '1500.00', 'manual', 1, '2026-01-12 10:53:36', '2026-01-12 10:53:36'),
(7, '.me', '800.00', '2600.00', '2600.00', 'manual', 1, '2026-01-12 10:53:57', '2026-01-12 10:53:57'),
(8, '.online', '499.00', '3700.00', '3700.00', 'manual', 1, '2026-01-12 10:54:41', '2026-01-12 11:03:20'),
(9, '.top', '500.00', '1000.00', '1000.00', 'manual', 1, '2026-01-12 10:55:03', '2026-01-12 10:55:03'),
(10, '.shop', '600.00', '1500.00', '1500.00', 'manual', 1, '2026-01-14 11:35:09', '2026-01-14 11:35:09');

-- --------------------------------------------------------

--
-- Table structure for table `domain_renewal_orders`
--

CREATE TABLE `domain_renewal_orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `user_domain_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `invoice_id` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `paid_at` timestamp NULL DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `expenses`
--

CREATE TABLE `expenses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `expense_date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `facebook_app_settings`
--

CREATE TABLE `facebook_app_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `app_id` varchar(255) DEFAULT NULL,
  `app_secret` text DEFAULT NULL,
  `verify_token` varchar(255) DEFAULT NULL,
  `graph_version` varchar(255) NOT NULL DEFAULT 'v18.0',
  `webhook_url` varchar(255) DEFAULT NULL,
  `is_connected` tinyint(1) NOT NULL DEFAULT 0,
  `page_access_token` text DEFAULT NULL,
  `connected_at` timestamp NULL DEFAULT NULL,
  `webhook_fields` text DEFAULT NULL,
  `permissions` text DEFAULT NULL,
  `error_log` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `redirect_url` text DEFAULT NULL,
  `privacy_policy_url` text DEFAULT NULL,
  `terms_of_service_url` text DEFAULT NULL,
  `data_deletion_url` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `facebook_app_settings`
--

INSERT INTO `facebook_app_settings` (`id`, `app_id`, `app_secret`, `verify_token`, `graph_version`, `webhook_url`, `is_connected`, `page_access_token`, `connected_at`, `webhook_fields`, `permissions`, `error_log`, `created_at`, `updated_at`, `redirect_url`, `privacy_policy_url`, `terms_of_service_url`, `data_deletion_url`) VALUES
(1, '1576640346795900', 'eyJpdiI6IjdQWmJXYTQrZTBySGZtbWJjZktmWGc9PSIsInZhbHVlIjoiWHJnWkY2Wng4d0NDUGFUSUpZMGp6N2lLblNhY1J1c2h5QnNBZFJRdXl5aXNJTHZVNjBpWXBiVGxiV0lrQkFudCIsIm1hYyI6IjJhY2ZkODI0NDZiNTJjNzY5ZDFjN2U3YWE0YTBmYmU5NzhhM2VlMjA2ODYwYmU3NTVhMGVhYmIwYmFlOTVmYWQiLCJ0YWciOiIifQ==', 'wBe73rx5b7Fg2hoIzf9cEL6bcTIAX4jB', 'v18.0', 'https://www.creativedesign.com.bd/chatbot/webhook/facebook', 1, NULL, '2026-01-30 02:15:33', NULL, NULL, NULL, '2026-01-29 10:09:33', '2026-01-30 03:34:13', 'https://creativedesign.com.bd/auth/facebook/callback', 'https://creativedesign.com.bd/privacy-policy', 'https://creativedesign.com.bd/terms-of-service', 'https://creativedesign.com.bd/data-deletion');

-- --------------------------------------------------------

--
-- Table structure for table `facebook_pages`
--

CREATE TABLE `facebook_pages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `page_id` varchar(255) NOT NULL,
  `page_name` varchar(255) NOT NULL,
  `page_access_token` text NOT NULL,
  `is_connected` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `facebook_pages`
--

INSERT INTO `facebook_pages` (`id`, `user_id`, `page_id`, `page_name`, `page_access_token`, `is_connected`, `created_at`, `updated_at`) VALUES
(1, 123, '345435788657782', 'Creative Design', 'EAAWZA8iZCPL3wBQi0pg6mE4vnTfy6gtZB7zjkPhmgxezFIkxR6zxU8OzQaD9WWsVNS1pBNPj8ZBSfDOQX91G1PNqxkKRZAkhBMaTHZClZBWhBZAECrtRaCaZBad5IxZAk0NRgoUSKtBqIGjIv01KBZAhcf6CT5sr6Up6TrmmSwVEZBiZBI1CJNfzd0iK3kw3RqimZAfb71DJkIrmwcykZAaXqZAsw9b2', 0, '2026-01-30 02:54:03', '2026-01-30 03:48:01'),
(2, 123, '603563792844127', 'Uddokta Pro', 'EAAWZA8iZCPL3wBQnfFCJc6RgPsUCngYEUisL305fUlEnFlOV3bZARM3jgrJ5GmvKVHMCTS8AWAbINzHW5VLmZA6qD43OAYKNDjpVnqvPGPj6fxWGZAZAN3czVBHXCN7Jud9z99gZAUZCkbDC9CQVjA0H8owUklaW1ya4zv3VNNJ92MqY1PQwzWfy78kZAOrNBuo8QFU0a3437khjL5fTy2H17', 0, '2026-01-30 03:48:23', '2026-02-05 03:51:25'),
(3, 122, '345435788657782', 'Creative Design', 'EAAWZA8iZCPL3wBQq74H8ZCddju39ZBLrAe83AxFfRPUNbuffuVfKmxh0HKrWepTdQJ5cRC4PasM0ts1fUJJ7q7MjK8FZACBGI2KA4x9xhSONdUn9dbiSGP87QExLZB3F4pxBOs8TfYaRqYwpw9ZB8U1kZB07Ye4mMBofv6Vd0rSJoCCYdVDdMCasBBXBOex5WjPsRIQmKVqoyZCS5EJlzLV2n0OXY', 1, '2026-02-05 10:03:35', '2026-02-05 10:03:35'),
(4, 123, '105286945656083', 'Shadow host', 'EAAWZA8iZCPL3wBQjWf2yeJfeu9ga4x4wvpiaGZARbHb0XZATuLtZCYvI9GZAe6CfgGfJUfWoButZCbr7JPadXke5V1sAzZCgSdLOEUhv4Dg9MWTM7yWuZAI4G1CZBex2aLPBZCofUFJJwxl5yDHEO0UewLcH9tEMC6raqReRWObEDsonEt7kdeMisNJZBm16HjNq6wlzVa0a1ioZD', 1, '2026-02-08 09:52:11', '2026-02-15 00:26:19'),
(5, 196, '176323895901450', 'Bmitltd technology service', 'EAAWZA8iZCPL3wBQtq660NE0ZB9TZAdjRGZAWe1aKFLjWwcbKY9rjTqkB13hA637NDxFLjW0uelS9XQLBwNiugS1bgZBDK8SDwZCxzaQ9TocujYMmVPUZAou8MdwpGHGpMYaStp5lG7XbvBahxh0LSk3ZCzj8bfmPawYsEZBR30ocV7oqiouyIey9J1OSuQPXzAT9AkDNpoeWWngE9oIGGawZBAcuZBcZD', 1, '2026-02-15 00:16:56', '2026-02-15 00:30:23');

-- --------------------------------------------------------

--
-- Table structure for table `follows`
--

CREATE TABLE `follows` (
  `id` int(11) NOT NULL,
  `admin_id` int(11) NOT NULL,
  `follower_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `follows`
--

INSERT INTO `follows` (`id`, `admin_id`, `follower_id`) VALUES
(3, 1, 6),
(4, 1, 3),
(5, 1, 7),
(6, 1, 2);

-- --------------------------------------------------------

--
-- Table structure for table `fonts`
--

CREATE TABLE `fonts` (
  `id` int(11) NOT NULL,
  `is_default` tinyint(4) NOT NULL DEFAULT 0,
  `font_family` varchar(50) DEFAULT NULL,
  `font_value` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `fonts`
--

INSERT INTO `fonts` (`id`, `is_default`, `font_family`, `font_value`) VALUES
(1, 0, 'Roboto', 'Roboto'),
(2, 0, 'Spartan', 'Spartan'),
(3, 0, 'Oxanium', 'Oxanium'),
(4, 0, 'Open Sans', 'Open Sans'),
(5, 0, 'Caladea', 'Caladea'),
(6, 0, 'Montserrat', 'Montserrat'),
(7, 0, 'Trade Winds', 'Trade+Winds'),
(8, 1, 'New Rocker', 'New+Rocker'),
(9, 0, 'Lacquer', 'Lacquer');

-- --------------------------------------------------------

--
-- Table structure for table `fraud_checks`
--

CREATE TABLE `fraud_checks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `phone` varchar(20) NOT NULL,
  `total_parcel` int(11) NOT NULL DEFAULT 0,
  `success_parcel` int(11) NOT NULL DEFAULT 0,
  `cancelled_parcel` int(11) NOT NULL DEFAULT 0,
  `success_ratio` decimal(5,2) NOT NULL DEFAULT 0.00,
  `details` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `fraud_checks`
--

INSERT INTO `fraud_checks` (`id`, `phone`, `total_parcel`, `success_parcel`, `cancelled_parcel`, `success_ratio`, `details`, `created_at`, `updated_at`) VALUES
(77, '01882565034', 86, 85, 1, '98.84', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":19,\"success_parcel\":18,\"cancelled_parcel\":1,\"success_ratio\":94.74},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":63,\"success_parcel\":\"63\",\"cancelled_parcel\":\"0\",\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":4,\"success_parcel\":4,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":86,\"success_parcel\":85,\"cancelled_parcel\":1,\"success_ratio\":98.84}}', '2026-01-31 02:14:18', '2026-01-31 02:14:18'),
(78, '01915711407', 10, 9, 1, '90.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":4,\"success_parcel\":4,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":6,\"success_parcel\":5,\"cancelled_parcel\":1,\"success_ratio\":83.33},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":10,\"success_parcel\":9,\"cancelled_parcel\":1,\"success_ratio\":90}}', NULL, '2026-02-20 08:59:26'),
(79, '01614628005', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-03 06:21:27'),
(80, '01857546174', 15, 15, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":5,\"success_parcel\":5,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":10,\"success_parcel\":\"10\",\"cancelled_parcel\":\"0\",\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":15,\"success_parcel\":15,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-06 05:16:28'),
(81, '01793868828', 18, 14, 4, '77.78', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":6,\"success_parcel\":5,\"cancelled_parcel\":1,\"success_ratio\":83.3299999999999982946974341757595539093017578125},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":10,\"success_parcel\":7,\"cancelled_parcel\":3,\"success_ratio\":70},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":18,\"success_parcel\":14,\"cancelled_parcel\":4,\"success_ratio\":77.780000000000001136868377216160297393798828125}}', NULL, '2026-02-01 07:05:00'),
(82, '01703808392', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-03 00:29:30'),
(83, '01857546171', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-02 01:04:30'),
(84, '01851166000', 62, 61, 1, '98.39', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":20,\"success_parcel\":20,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":31,\"success_parcel\":30,\"cancelled_parcel\":1,\"success_ratio\":96.7699999999999960209606797434389591217041015625},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":11,\"success_parcel\":11,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":62,\"success_parcel\":61,\"cancelled_parcel\":1,\"success_ratio\":98.3900000000000005684341886080801486968994140625}}', NULL, '2026-02-02 05:38:58'),
(85, '01400054000', 14, 14, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":9,\"success_parcel\":9,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":4,\"success_parcel\":\"4\",\"cancelled_parcel\":\"0\",\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":14,\"success_parcel\":14,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-16 06:57:57'),
(86, '01303383666', 10, 10, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":10,\"success_parcel\":10,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":10,\"success_parcel\":10,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-02 07:37:35'),
(87, '01879782299', 1, 1, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-02 08:29:17'),
(88, '01812726355', 13, 10, 3, '76.92', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":8,\"success_parcel\":5,\"cancelled_parcel\":3,\"success_ratio\":62.5},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":13,\"success_parcel\":10,\"cancelled_parcel\":3,\"success_ratio\":76.9200000000000017053025658242404460906982421875}}', NULL, '2026-02-02 09:57:05'),
(89, '01306649656', 6, 4, 2, '66.67', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":\"2\",\"cancelled_parcel\":\"1\",\"success_ratio\":66.6700000000000017053025658242404460906982421875},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":6,\"success_parcel\":4,\"cancelled_parcel\":2,\"success_ratio\":66.6700000000000017053025658242404460906982421875}}', NULL, '2026-02-02 12:03:20'),
(90, '01811212974', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":\"0\",\"cancelled_parcel\":\"0\",\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-02 23:16:47'),
(91, '01403130512', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-23 11:22:09'),
(92, '01741721440', 4, 4, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":4,\"success_parcel\":4,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-03 05:18:03'),
(93, '01635319564', 9, 9, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":6,\"success_parcel\":6,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":9,\"success_parcel\":9,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-03 05:19:02'),
(94, '01853577635', 15, 15, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":5,\"success_parcel\":5,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":8,\"success_parcel\":8,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":15,\"success_parcel\":15,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-03 05:19:55'),
(95, '01756707370', 6, 4, 2, '66.67', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":3,\"success_parcel\":2,\"cancelled_parcel\":1,\"success_ratio\":66.6700000000000017053025658242404460906982421875},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":2,\"cancelled_parcel\":1,\"success_ratio\":66.6700000000000017053025658242404460906982421875},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":6,\"success_parcel\":4,\"cancelled_parcel\":2,\"success_ratio\":66.6700000000000017053025658242404460906982421875}}', NULL, '2026-02-03 06:30:34'),
(96, '01612348438', 7, 7, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":7,\"success_parcel\":7,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-03 06:31:32'),
(97, '01922994949', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-03 06:32:11'),
(98, '01305069550', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-06 02:25:07'),
(99, '01611954617', 3, 3, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-03 11:58:44'),
(100, '01943119853', 6, 5, 1, '83.33', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":4,\"success_parcel\":\"4\",\"cancelled_parcel\":\"0\",\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":6,\"success_parcel\":5,\"cancelled_parcel\":1,\"success_ratio\":83.3299999999999982946974341757595539093017578125}}', NULL, '2026-02-03 13:24:11'),
(101, '01712745322', 49, 45, 4, '91.84', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":23,\"success_parcel\":22,\"cancelled_parcel\":1,\"success_ratio\":95.650000000000005684341886080801486968994140625},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":17,\"success_parcel\":17,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":9,\"success_parcel\":6,\"cancelled_parcel\":3,\"success_ratio\":66.6700000000000017053025658242404460906982421875},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":49,\"success_parcel\":45,\"cancelled_parcel\":4,\"success_ratio\":91.840000000000003410605131648480892181396484375}}', NULL, '2026-02-04 05:40:05'),
(102, '01972745322', 4, 4, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":4,\"success_parcel\":4,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-04 05:40:36'),
(103, '01973192029', 63, 62, 1, '98.41', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":23,\"success_parcel\":23,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":34,\"success_parcel\":\"33\",\"cancelled_parcel\":\"1\",\"success_ratio\":97.06000000000000227373675443232059478759765625},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":5,\"success_parcel\":5,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"summary\":{\"total_parcel\":63,\"success_parcel\":62,\"cancelled_parcel\":1,\"success_ratio\":98.409999999999996589394868351519107818603515625}}', NULL, '2026-02-04 07:11:18'),
(104, '01716321500', 1, 1, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-04 07:41:17'),
(105, '01837363637', 7, 7, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":5,\"success_parcel\":\"5\",\"cancelled_parcel\":\"0\",\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":7,\"success_parcel\":7,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-05 22:19:16'),
(106, '01608572489', 2, 0, 2, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":2,\"success_parcel\":0,\"cancelled_parcel\":2,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":0,\"cancelled_parcel\":2,\"success_ratio\":0}}', NULL, '2026-02-04 07:50:41'),
(107, '01711337542', 12, 9, 3, '75.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":5,\"success_parcel\":3,\"cancelled_parcel\":2,\"success_ratio\":60},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":4,\"success_parcel\":3,\"cancelled_parcel\":1,\"success_ratio\":75},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":12,\"success_parcel\":9,\"cancelled_parcel\":3,\"success_ratio\":75}}', NULL, '2026-02-04 11:40:07'),
(108, '01723192029', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-04 21:18:11'),
(109, '01643734728', 18, 18, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":12,\"success_parcel\":12,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":18,\"success_parcel\":18,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-05 00:18:42'),
(110, '01625796966', 6, 5, 1, '83.33', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":4,\"success_parcel\":3,\"cancelled_parcel\":1,\"success_ratio\":75},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":6,\"success_parcel\":5,\"cancelled_parcel\":1,\"success_ratio\":83.3299999999999982946974341757595539093017578125}}', NULL, '2026-02-05 00:20:27'),
(111, '01720834873', 27, 26, 1, '96.30', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":14,\"success_parcel\":14,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":10,\"success_parcel\":9,\"cancelled_parcel\":1,\"success_ratio\":90},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":27,\"success_parcel\":26,\"cancelled_parcel\":1,\"success_ratio\":96.2999999999999971578290569595992565155029296875}}', NULL, '2026-02-05 00:23:14'),
(112, '01816086326', 308, 306, 2, '99.35', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":23,\"success_parcel\":22,\"cancelled_parcel\":1,\"success_ratio\":95.650000000000005684341886080801486968994140625},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":16,\"success_parcel\":15,\"cancelled_parcel\":1,\"success_ratio\":93.75},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":268,\"success_parcel\":268,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"summary\":{\"total_parcel\":308,\"success_parcel\":306,\"cancelled_parcel\":2,\"success_ratio\":99.349999999999994315658113919198513031005859375}}', NULL, '2026-02-05 06:21:03'),
(113, '01831103848', 2, 2, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-05 06:21:46');
INSERT INTO `fraud_checks` (`id`, `phone`, `total_parcel`, `success_parcel`, `cancelled_parcel`, `success_ratio`, `details`, `created_at`, `updated_at`) VALUES
(114, '01830047640', 37, 36, 1, '97.30', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":13,\"success_parcel\":12,\"cancelled_parcel\":1,\"success_ratio\":92.31000000000000227373675443232059478759765625},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":21,\"success_parcel\":\"21\",\"cancelled_parcel\":\"0\",\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":37,\"success_parcel\":36,\"cancelled_parcel\":1,\"success_ratio\":97.2999999999999971578290569595992565155029296875}}', NULL, '2026-02-06 03:09:32'),
(115, '01830047440', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-06 03:02:05'),
(116, '01766126426', 5, 2, 3, '40.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":5,\"success_parcel\":2,\"cancelled_parcel\":3,\"success_ratio\":40},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":5,\"success_parcel\":2,\"cancelled_parcel\":3,\"success_ratio\":40}}', NULL, '2026-02-06 04:01:35'),
(117, '01612985269', 80, 65, 15, '81.25', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":14,\"success_parcel\":10,\"cancelled_parcel\":4,\"success_ratio\":71.43000000000000682121026329696178436279296875},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":42,\"success_parcel\":38,\"cancelled_parcel\":4,\"success_ratio\":90.4800000000000039790393202565610408782958984375},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":24,\"success_parcel\":17,\"cancelled_parcel\":7,\"success_ratio\":70.8299999999999982946974341757595539093017578125},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":80,\"success_parcel\":65,\"cancelled_parcel\":15,\"success_ratio\":81.25}}', NULL, '2026-02-06 05:48:44'),
(118, '01999416638', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-15 09:29:51'),
(119, '01757196849', 1, 1, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-11 00:40:58'),
(120, '01719329191', 6, 4, 2, '66.67', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":\"1\",\"cancelled_parcel\":\"2\",\"success_ratio\":33.3299999999999982946974341757595539093017578125},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":6,\"success_parcel\":4,\"cancelled_parcel\":2,\"success_ratio\":66.6700000000000017053025658242404460906982421875}}', NULL, '2026-02-16 07:59:41'),
(121, '01932640879', 2, 2, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-16 07:59:46'),
(122, '01854432212', 6, 5, 1, '83.33', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":6,\"success_parcel\":5,\"cancelled_parcel\":1,\"success_ratio\":83.33}}', '2026-02-18 00:28:56', '2026-02-23 15:34:08'),
(123, '01780325345', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-18 00:30:29'),
(124, '01947290646', 1, 1, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-18 00:43:06'),
(125, '01737394524', 6, 5, 1, '83.33', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":3,\"success_parcel\":2,\"cancelled_parcel\":1,\"success_ratio\":66.67},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":6,\"success_parcel\":5,\"cancelled_parcel\":1,\"success_ratio\":83.33}}', NULL, '2026-02-20 00:20:16'),
(126, '01963118042', 22, 22, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":18,\"success_parcel\":\"18\",\"cancelled_parcel\":\"0\",\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"summary\":{\"total_parcel\":22,\"success_parcel\":22,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-23 00:52:50'),
(127, '01410237738', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-18 08:08:30'),
(128, '01981660494', 2, 2, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-18 08:09:15'),
(129, '01613703940', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-18 21:36:50'),
(130, '01632041887', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-18 21:41:54'),
(131, '01720419235', 4, 3, 1, '75.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":3,\"success_parcel\":2,\"cancelled_parcel\":1,\"success_ratio\":66.67},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":4,\"success_parcel\":3,\"cancelled_parcel\":1,\"success_ratio\":75}}', NULL, '2026-02-18 21:42:18'),
(132, '01779647015', 1, 0, 1, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0}}', NULL, '2026-02-18 21:50:37'),
(133, '01928331135', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":\"0\",\"cancelled_parcel\":\"0\",\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-18 21:52:27'),
(134, '01712702946', 53, 50, 3, '94.34', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":21,\"success_parcel\":20,\"cancelled_parcel\":1,\"success_ratio\":95.24},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":24,\"success_parcel\":24,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":8,\"success_parcel\":6,\"cancelled_parcel\":2,\"success_ratio\":75},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":53,\"success_parcel\":50,\"cancelled_parcel\":3,\"success_ratio\":94.34}}', NULL, '2026-02-18 21:54:37'),
(135, '01703340423', 11, 2, 9, '18.18', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":4,\"success_parcel\":0,\"cancelled_parcel\":4,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":6,\"success_parcel\":2,\"cancelled_parcel\":4,\"success_ratio\":33.33},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"summary\":{\"total_parcel\":11,\"success_parcel\":2,\"cancelled_parcel\":9,\"success_ratio\":18.18}}', NULL, '2026-02-18 21:54:39'),
(136, '01761770368', 1, 0, 1, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0}}', NULL, '2026-02-19 04:25:19'),
(137, '01314281372', 1, 1, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 02:13:13'),
(138, '01910625501', 6, 3, 3, '50.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":4,\"success_parcel\":1,\"cancelled_parcel\":3,\"success_ratio\":25},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":6,\"success_parcel\":3,\"cancelled_parcel\":3,\"success_ratio\":50}}', NULL, '2026-02-18 21:58:18'),
(139, '01813669479', 13, 9, 4, '69.23', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":5,\"success_parcel\":2,\"cancelled_parcel\":3,\"success_ratio\":40},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":8,\"success_parcel\":7,\"cancelled_parcel\":1,\"success_ratio\":87.5},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":13,\"success_parcel\":9,\"cancelled_parcel\":4,\"success_ratio\":69.23}}', NULL, '2026-02-18 21:58:47'),
(140, '01784555439', 1, 1, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-18 21:59:43'),
(141, '01848657375', 4, 1, 3, '25.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":3,\"success_parcel\":0,\"cancelled_parcel\":3,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":4,\"success_parcel\":1,\"cancelled_parcel\":3,\"success_ratio\":25}}', NULL, '2026-02-18 22:01:13'),
(142, '01739517832', 6, 6, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":4,\"success_parcel\":4,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":6,\"success_parcel\":6,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-18 22:01:44'),
(143, '01797393042', 1, 1, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":\"1\",\"cancelled_parcel\":\"0\",\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-18 22:01:54'),
(144, '01771805887', 7, 5, 2, '71.43', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":2,\"cancelled_parcel\":1,\"success_ratio\":66.67},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":7,\"success_parcel\":5,\"cancelled_parcel\":2,\"success_ratio\":71.43}}', NULL, '2026-02-18 22:06:17'),
(145, '01339314735', 2, 2, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-18 22:06:26'),
(146, '01711247259', 5, 4, 1, '80.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"summary\":{\"total_parcel\":5,\"success_parcel\":4,\"cancelled_parcel\":1,\"success_ratio\":80}}', NULL, '2026-02-18 22:08:07'),
(147, '01710217579', 5, 5, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":5,\"success_parcel\":5,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-18 22:08:16'),
(148, '01912170901', 1, 1, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-18 22:11:39'),
(149, '01746997320', 4, 3, 1, '75.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":2,\"cancelled_parcel\":1,\"success_ratio\":66.67},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":4,\"success_parcel\":3,\"cancelled_parcel\":1,\"success_ratio\":75}}', NULL, '2026-02-18 22:13:13'),
(150, '01753650671', 5, 4, 1, '80.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":2,\"cancelled_parcel\":1,\"success_ratio\":66.67},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":5,\"success_parcel\":4,\"cancelled_parcel\":1,\"success_ratio\":80}}', NULL, '2026-02-18 22:13:43');
INSERT INTO `fraud_checks` (`id`, `phone`, `total_parcel`, `success_parcel`, `cancelled_parcel`, `success_ratio`, `details`, `created_at`, `updated_at`) VALUES
(151, '01712459312', 78, 78, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":37,\"success_parcel\":37,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":38,\"success_parcel\":38,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":78,\"success_parcel\":78,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-18 22:16:20'),
(152, '01637827210', 10, 4, 6, '40.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":8,\"success_parcel\":\"3\",\"cancelled_parcel\":\"5\",\"success_ratio\":37.5},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":10,\"success_parcel\":4,\"cancelled_parcel\":6,\"success_ratio\":40}}', NULL, '2026-02-19 00:37:27'),
(153, '01810010476', 13, 13, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":9,\"success_parcel\":9,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":4,\"success_parcel\":4,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":13,\"success_parcel\":13,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-20 07:03:53'),
(154, '01602474076', 2, 0, 2, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":0,\"cancelled_parcel\":2,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":0,\"cancelled_parcel\":2,\"success_ratio\":0}}', NULL, '2026-02-18 22:28:49'),
(155, '01908564144', 13, 13, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":6,\"success_parcel\":6,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":5,\"success_parcel\":\"5\",\"cancelled_parcel\":\"0\",\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":13,\"success_parcel\":13,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-18 22:29:21'),
(156, '01701017260', 11, 9, 2, '81.82', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":\"1\",\"cancelled_parcel\":\"0\",\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":8,\"success_parcel\":6,\"cancelled_parcel\":2,\"success_ratio\":75},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":11,\"success_parcel\":9,\"cancelled_parcel\":2,\"success_ratio\":81.82}}', NULL, '2026-02-18 23:09:53'),
(157, '01836965407', 2, 1, 1, '50.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50}}', NULL, '2026-02-18 22:33:51'),
(158, '01725870942', 4, 2, 2, '50.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":\"1\",\"cancelled_parcel\":\"2\",\"success_ratio\":33.33},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":4,\"success_parcel\":2,\"cancelled_parcel\":2,\"success_ratio\":50}}', NULL, '2026-02-18 23:26:42'),
(159, '01911799780', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-18 22:40:28'),
(160, '01712548847', 2, 1, 1, '50.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50}}', NULL, '2026-02-18 22:44:51'),
(161, '01719773053', 15, 9, 6, '60.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":7,\"success_parcel\":4,\"cancelled_parcel\":3,\"success_ratio\":57.14},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":8,\"success_parcel\":5,\"cancelled_parcel\":3,\"success_ratio\":62.5},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":15,\"success_parcel\":9,\"cancelled_parcel\":6,\"success_ratio\":60}}', NULL, '2026-02-18 22:50:06'),
(162, '01400040500', 12, 12, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":6,\"success_parcel\":6,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":6,\"success_parcel\":6,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":12,\"success_parcel\":12,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-18 22:51:54'),
(163, '01624864243', 2, 0, 2, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":0,\"cancelled_parcel\":2,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":0,\"cancelled_parcel\":2,\"success_ratio\":0}}', NULL, '2026-02-18 22:54:25'),
(164, '01321223876', 10, 8, 2, '80.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":10,\"success_parcel\":8,\"cancelled_parcel\":2,\"success_ratio\":80},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":10,\"success_parcel\":8,\"cancelled_parcel\":2,\"success_ratio\":80}}', NULL, '2026-02-18 22:54:43'),
(165, '01997552611', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-19 04:40:48'),
(166, '01710068331', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-18 22:57:46'),
(167, '01954937131', 3, 1, 2, '33.33', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":3,\"success_parcel\":1,\"cancelled_parcel\":2,\"success_ratio\":33.33}}', NULL, '2026-02-20 04:30:48'),
(168, '01607654921', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-18 22:59:03'),
(169, '01690101191', 11, 8, 3, '72.73', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":3,\"success_parcel\":1,\"cancelled_parcel\":2,\"success_ratio\":33.33},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":6,\"success_parcel\":5,\"cancelled_parcel\":1,\"success_ratio\":83.33},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":11,\"success_parcel\":8,\"cancelled_parcel\":3,\"success_ratio\":72.73}}', NULL, '2026-02-18 23:00:52'),
(170, '01943884056', 2, 1, 1, '50.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50}}', NULL, '2026-02-18 23:01:12'),
(171, '01892976819', 4, 2, 2, '50.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":2,\"cancelled_parcel\":1,\"success_ratio\":66.67},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"summary\":{\"total_parcel\":4,\"success_parcel\":2,\"cancelled_parcel\":2,\"success_ratio\":50}}', NULL, '2026-02-18 23:04:18'),
(172, '01740926121', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-18 23:05:12'),
(173, '01631249100', 9, 8, 1, '88.89', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":5,\"success_parcel\":4,\"cancelled_parcel\":1,\"success_ratio\":80},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":9,\"success_parcel\":8,\"cancelled_parcel\":1,\"success_ratio\":88.89}}', NULL, '2026-02-18 23:09:08'),
(174, '01581159844', 2, 2, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":\"0\",\"cancelled_parcel\":\"0\",\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-18 23:14:04'),
(175, '01721001010', 38, 38, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":16,\"success_parcel\":16,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":21,\"success_parcel\":21,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":38,\"success_parcel\":38,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-18 23:16:29'),
(176, '01778663633', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-18 23:17:31'),
(177, '01704591814', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-18 23:18:30'),
(178, '01762517251', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":\"0\",\"cancelled_parcel\":\"0\",\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-19 00:35:02'),
(179, '01317297242', 42, 26, 16, '61.90', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":6,\"success_parcel\":\"4\",\"cancelled_parcel\":\"2\",\"success_ratio\":66.67},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":34,\"success_parcel\":20,\"cancelled_parcel\":14,\"success_ratio\":58.82},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":42,\"success_parcel\":26,\"cancelled_parcel\":16,\"success_ratio\":61.9}}', NULL, '2026-02-18 23:40:28'),
(180, '01851257210', 15, 15, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":9,\"success_parcel\":9,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":5,\"success_parcel\":5,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"summary\":{\"total_parcel\":15,\"success_parcel\":15,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-18 23:37:37'),
(181, '01872341152', 1, 1, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-18 23:38:57'),
(182, '01741000311', 5, 3, 2, '60.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":4,\"success_parcel\":3,\"cancelled_parcel\":1,\"success_ratio\":75},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":5,\"success_parcel\":3,\"cancelled_parcel\":2,\"success_ratio\":60}}', NULL, '2026-02-18 23:41:25'),
(183, '01735934865', 4, 2, 2, '50.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":1,\"cancelled_parcel\":2,\"success_ratio\":33.33},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":4,\"success_parcel\":2,\"cancelled_parcel\":2,\"success_ratio\":50}}', NULL, '2026-02-20 00:17:52'),
(184, '01721120380', 7, 4, 3, '57.14', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":5,\"success_parcel\":2,\"cancelled_parcel\":3,\"success_ratio\":40},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":7,\"success_parcel\":4,\"cancelled_parcel\":3,\"success_ratio\":57.14}}', NULL, '2026-02-18 23:44:44'),
(185, '01320618295', 2, 2, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":\"1\",\"cancelled_parcel\":\"0\",\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 00:26:27'),
(186, '01915492452', 9, 6, 3, '66.67', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":6,\"success_parcel\":3,\"cancelled_parcel\":3,\"success_ratio\":50},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":9,\"success_parcel\":6,\"cancelled_parcel\":3,\"success_ratio\":66.67}}', NULL, '2026-02-18 23:47:03'),
(187, '01733133899', 5, 3, 2, '60.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":3,\"success_parcel\":1,\"cancelled_parcel\":2,\"success_ratio\":33.33},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":5,\"success_parcel\":3,\"cancelled_parcel\":2,\"success_ratio\":60}}', NULL, '2026-02-18 23:52:39');
INSERT INTO `fraud_checks` (`id`, `phone`, `total_parcel`, `success_parcel`, `cancelled_parcel`, `success_ratio`, `details`, `created_at`, `updated_at`) VALUES
(188, '01708117688', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-18 23:59:24'),
(189, '01734472020', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-19 00:02:21'),
(190, '01818716910', 4, 2, 2, '50.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":\"2\",\"cancelled_parcel\":\"1\",\"success_ratio\":66.67},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":4,\"success_parcel\":2,\"cancelled_parcel\":2,\"success_ratio\":50}}', NULL, '2026-02-19 00:03:55'),
(191, '01928106626', 14, 10, 4, '71.43', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":6,\"success_parcel\":6,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":8,\"success_parcel\":\"4\",\"cancelled_parcel\":\"4\",\"success_ratio\":50},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":14,\"success_parcel\":10,\"cancelled_parcel\":4,\"success_ratio\":71.43}}', NULL, '2026-02-19 00:05:21'),
(192, '01710094046', 17, 16, 1, '94.12', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":4,\"success_parcel\":4,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":13,\"success_parcel\":12,\"cancelled_parcel\":1,\"success_ratio\":92.31},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":17,\"success_parcel\":16,\"cancelled_parcel\":1,\"success_ratio\":94.12}}', NULL, '2026-02-19 00:06:27'),
(193, '01798822838', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-19 00:10:08'),
(194, '01856849209', 15, 12, 3, '80.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":7,\"success_parcel\":6,\"cancelled_parcel\":1,\"success_ratio\":85.71},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":7,\"success_parcel\":5,\"cancelled_parcel\":2,\"success_ratio\":71.43},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":15,\"success_parcel\":12,\"cancelled_parcel\":3,\"success_ratio\":80}}', NULL, '2026-02-19 00:12:46'),
(195, '01793126199', 9, 9, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":4,\"success_parcel\":4,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":5,\"success_parcel\":\"5\",\"cancelled_parcel\":\"0\",\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":9,\"success_parcel\":9,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 00:19:02'),
(196, '01865244692', 15, 4, 11, '26.67', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":6,\"success_parcel\":2,\"cancelled_parcel\":4,\"success_ratio\":33.33},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":9,\"success_parcel\":2,\"cancelled_parcel\":7,\"success_ratio\":22.22},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":15,\"success_parcel\":4,\"cancelled_parcel\":11,\"success_ratio\":26.67}}', NULL, '2026-02-19 00:20:35'),
(197, '01747510939', 23, 19, 4, '82.61', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":7,\"success_parcel\":5,\"cancelled_parcel\":2,\"success_ratio\":71.43},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":15,\"success_parcel\":13,\"cancelled_parcel\":2,\"success_ratio\":86.67},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"summary\":{\"total_parcel\":23,\"success_parcel\":19,\"cancelled_parcel\":4,\"success_ratio\":82.61}}', NULL, '2026-02-19 00:21:38'),
(198, '01740405103', 2, 1, 1, '50.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50}}', NULL, '2026-02-19 00:29:45'),
(199, '01815294125', 11, 10, 1, '90.91', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":5,\"success_parcel\":4,\"cancelled_parcel\":1,\"success_ratio\":80},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":4,\"success_parcel\":4,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":11,\"success_parcel\":10,\"cancelled_parcel\":1,\"success_ratio\":90.91}}', NULL, '2026-02-19 00:38:34'),
(200, '01813833263', 11, 10, 1, '90.91', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":8,\"success_parcel\":7,\"cancelled_parcel\":1,\"success_ratio\":87.5},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":11,\"success_parcel\":10,\"cancelled_parcel\":1,\"success_ratio\":90.91}}', NULL, '2026-02-19 00:40:12'),
(201, '01778355473', 1, 0, 1, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0}}', NULL, '2026-02-19 00:48:29'),
(202, '01986768692', 2, 1, 1, '50.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50}}', NULL, '2026-02-19 07:38:45'),
(203, '01879320459', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-19 00:58:22'),
(204, '01716902228', 1, 1, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 01:04:14'),
(205, '01941083200', 9, 3, 6, '33.33', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":6,\"success_parcel\":2,\"cancelled_parcel\":4,\"success_ratio\":33.33},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":1,\"cancelled_parcel\":2,\"success_ratio\":33.33},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":9,\"success_parcel\":3,\"cancelled_parcel\":6,\"success_ratio\":33.33}}', NULL, '2026-02-19 01:05:21'),
(206, '01825646265', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":\"0\",\"cancelled_parcel\":\"0\",\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-19 01:09:07'),
(207, '01861490121', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-19 01:11:48'),
(208, '01603759990', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-19 01:14:26'),
(209, '01726786184', 11, 2, 9, '18.18', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":6,\"success_parcel\":0,\"cancelled_parcel\":6,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":5,\"success_parcel\":2,\"cancelled_parcel\":3,\"success_ratio\":40},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":11,\"success_parcel\":2,\"cancelled_parcel\":9,\"success_ratio\":18.18}}', NULL, '2026-02-19 01:16:47'),
(210, '01847127486', 17, 11, 6, '64.71', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":6,\"success_parcel\":4,\"cancelled_parcel\":2,\"success_ratio\":66.67},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":11,\"success_parcel\":7,\"cancelled_parcel\":4,\"success_ratio\":63.64},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":17,\"success_parcel\":11,\"cancelled_parcel\":6,\"success_ratio\":64.71}}', NULL, '2026-02-19 01:19:59'),
(211, '01913062607', 5, 1, 4, '20.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":0,\"cancelled_parcel\":2,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":1,\"cancelled_parcel\":2,\"success_ratio\":33.33},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":5,\"success_parcel\":1,\"cancelled_parcel\":4,\"success_ratio\":20}}', NULL, '2026-02-19 01:25:08'),
(212, '01970077943', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-19 05:07:49'),
(213, '01879469207', 15, 10, 5, '66.67', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":14,\"success_parcel\":9,\"cancelled_parcel\":5,\"success_ratio\":64.29},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":15,\"success_parcel\":10,\"cancelled_parcel\":5,\"success_ratio\":66.67}}', NULL, '2026-02-19 01:31:30'),
(214, '01987568195', 3, 3, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 01:34:48'),
(215, '01619850207', 1, 1, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":\"0\",\"cancelled_parcel\":\"0\",\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 01:57:31'),
(216, '01735763727', 7, 2, 5, '28.57', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":3,\"success_parcel\":0,\"cancelled_parcel\":3,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":4,\"success_parcel\":2,\"cancelled_parcel\":2,\"success_ratio\":50},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":7,\"success_parcel\":2,\"cancelled_parcel\":5,\"success_ratio\":28.57}}', NULL, '2026-02-19 01:38:09'),
(217, '01712336443', 49, 41, 8, '83.67', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":19,\"success_parcel\":17,\"cancelled_parcel\":2,\"success_ratio\":89.47},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":26,\"success_parcel\":21,\"cancelled_parcel\":5,\"success_ratio\":80.77},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":4,\"success_parcel\":3,\"cancelled_parcel\":1,\"success_ratio\":75},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":49,\"success_parcel\":41,\"cancelled_parcel\":8,\"success_ratio\":83.67}}', NULL, '2026-02-20 04:22:46'),
(218, '01757099204', 8, 7, 1, '87.50', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":5,\"success_parcel\":5,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":\"2\",\"cancelled_parcel\":\"1\",\"success_ratio\":66.67},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":8,\"success_parcel\":7,\"cancelled_parcel\":1,\"success_ratio\":87.5}}', NULL, '2026-02-19 03:07:30'),
(219, '01715731997', 34, 25, 9, '73.53', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":16,\"success_parcel\":11,\"cancelled_parcel\":5,\"success_ratio\":68.75},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":15,\"success_parcel\":11,\"cancelled_parcel\":4,\"success_ratio\":73.33},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"summary\":{\"total_parcel\":34,\"success_parcel\":25,\"cancelled_parcel\":9,\"success_ratio\":73.53}}', NULL, '2026-02-19 02:05:16'),
(220, '01722728018', 39, 39, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":14,\"success_parcel\":14,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":22,\"success_parcel\":22,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":39,\"success_parcel\":39,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 02:07:05'),
(221, '01819446161', 18, 18, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":11,\"success_parcel\":11,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":7,\"success_parcel\":7,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":18,\"success_parcel\":18,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 02:11:14'),
(222, '01344605291', 1, 1, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 02:12:14'),
(223, '01750034652', 6, 2, 4, '33.33', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":3,\"success_parcel\":2,\"cancelled_parcel\":1,\"success_ratio\":66.67},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":\"0\",\"cancelled_parcel\":\"3\",\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":6,\"success_parcel\":2,\"cancelled_parcel\":4,\"success_ratio\":33.33}}', NULL, '2026-02-19 23:48:35'),
(224, '01979529384', 45, 40, 5, '88.89', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":14,\"success_parcel\":12,\"cancelled_parcel\":2,\"success_ratio\":85.71},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":20,\"success_parcel\":17,\"cancelled_parcel\":3,\"success_ratio\":85},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":11,\"success_parcel\":11,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":45,\"success_parcel\":40,\"cancelled_parcel\":5,\"success_ratio\":88.89}}', NULL, '2026-02-19 02:37:49');
INSERT INTO `fraud_checks` (`id`, `phone`, `total_parcel`, `success_parcel`, `cancelled_parcel`, `success_ratio`, `details`, `created_at`, `updated_at`) VALUES
(225, '01309608150', 2, 2, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 02:43:48'),
(226, '01730302358', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":\"0\",\"cancelled_parcel\":\"0\",\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-21 00:47:23'),
(227, '01312842212', 9, 8, 1, '88.89', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":8,\"success_parcel\":7,\"cancelled_parcel\":1,\"success_ratio\":87.5},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":9,\"success_parcel\":8,\"cancelled_parcel\":1,\"success_ratio\":88.89}}', NULL, '2026-02-19 02:57:22'),
(228, '01914778855', 13, 12, 1, '92.31', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":5,\"success_parcel\":5,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":8,\"success_parcel\":7,\"cancelled_parcel\":1,\"success_ratio\":87.5},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":13,\"success_parcel\":12,\"cancelled_parcel\":1,\"success_ratio\":92.31}}', NULL, '2026-02-19 03:00:09'),
(229, '01712824733', 8, 7, 1, '87.50', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":3,\"success_parcel\":2,\"cancelled_parcel\":1,\"success_ratio\":66.67},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":5,\"success_parcel\":5,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":8,\"success_parcel\":7,\"cancelled_parcel\":1,\"success_ratio\":87.5}}', NULL, '2026-02-19 03:02:51'),
(230, '01326923084', 17, 3, 14, '17.65', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":12,\"success_parcel\":2,\"cancelled_parcel\":10,\"success_ratio\":16.67},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":\"0\",\"cancelled_parcel\":\"2\",\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":3,\"success_parcel\":1,\"cancelled_parcel\":2,\"success_ratio\":33.33},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":17,\"success_parcel\":3,\"cancelled_parcel\":14,\"success_ratio\":17.65}}', NULL, '2026-02-19 03:12:15'),
(231, '01784197177', 4, 3, 1, '75.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":4,\"success_parcel\":3,\"cancelled_parcel\":1,\"success_ratio\":75}}', NULL, '2026-02-19 03:31:57'),
(232, '01875699337', 1, 1, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 04:02:58'),
(233, '01826012153', 7, 7, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":4,\"success_parcel\":4,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":7,\"success_parcel\":7,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 04:04:03'),
(234, '01970084145', 9, 9, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":6,\"success_parcel\":6,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":9,\"success_parcel\":9,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 04:06:44'),
(235, '01728889827', 1, 1, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 04:08:58'),
(236, '01918926885', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-19 04:11:01'),
(237, '01930780235', 1, 1, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 04:13:16'),
(238, '01511465363', 3, 2, 1, '66.67', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":3,\"success_parcel\":2,\"cancelled_parcel\":1,\"success_ratio\":66.67}}', NULL, '2026-02-19 04:20:53'),
(239, '01646886411', 2, 2, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 04:32:39'),
(240, '01811970112', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":\"0\",\"cancelled_parcel\":\"0\",\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-19 05:26:06'),
(241, '01718479421', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-19 05:25:02'),
(242, '01615938451', 4, 0, 4, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":4,\"success_parcel\":0,\"cancelled_parcel\":4,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":4,\"success_parcel\":0,\"cancelled_parcel\":4,\"success_ratio\":0}}', NULL, '2026-02-19 05:28:10'),
(243, '01842750250', 1, 1, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 06:36:37'),
(244, '01851849874', 14, 14, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":10,\"success_parcel\":10,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":14,\"success_parcel\":14,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 06:40:40'),
(245, '01911374702', 26, 21, 5, '80.77', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":8,\"success_parcel\":5,\"cancelled_parcel\":3,\"success_ratio\":62.5},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":17,\"success_parcel\":15,\"cancelled_parcel\":2,\"success_ratio\":88.24},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":26,\"success_parcel\":21,\"cancelled_parcel\":5,\"success_ratio\":80.77}}', NULL, '2026-02-19 06:43:59'),
(246, '01603432810', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-19 06:50:04'),
(247, '01736201335', 3, 1, 2, '33.33', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":0,\"cancelled_parcel\":2,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":\"1\",\"cancelled_parcel\":\"0\",\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":3,\"success_parcel\":1,\"cancelled_parcel\":2,\"success_ratio\":33.33}}', NULL, '2026-02-19 23:36:49'),
(248, '01736333841', 4, 2, 2, '50.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":4,\"success_parcel\":2,\"cancelled_parcel\":2,\"success_ratio\":50}}', NULL, '2026-02-19 23:29:09'),
(249, '01720958860', 5, 5, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":4,\"success_parcel\":4,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":5,\"success_parcel\":5,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 23:24:44'),
(250, '01690005408', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":\"0\",\"cancelled_parcel\":\"0\",\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-19 08:03:31'),
(251, '01754792636', 3, 2, 1, '66.67', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":\"1\",\"cancelled_parcel\":\"1\",\"success_ratio\":50},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":3,\"success_parcel\":2,\"cancelled_parcel\":1,\"success_ratio\":66.67}}', NULL, '2026-02-19 08:04:40'),
(252, '01682089630', 9, 9, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":\"0\",\"cancelled_parcel\":\"0\",\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":7,\"success_parcel\":7,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":9,\"success_parcel\":9,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 08:08:02'),
(253, '01701923047', 3, 3, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 08:11:26'),
(254, '01929840264', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-19 08:35:26'),
(255, '01791830189', 28, 27, 1, '96.43', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":23,\"success_parcel\":22,\"cancelled_parcel\":1,\"success_ratio\":95.65},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":5,\"success_parcel\":5,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":28,\"success_parcel\":27,\"cancelled_parcel\":1,\"success_ratio\":96.43}}', NULL, '2026-02-19 09:56:32'),
(256, '01977441533', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-19 09:57:28'),
(257, '01711998644', 8, 7, 1, '87.50', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":5,\"success_parcel\":4,\"cancelled_parcel\":1,\"success_ratio\":80},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":8,\"success_parcel\":7,\"cancelled_parcel\":1,\"success_ratio\":87.5}}', NULL, '2026-02-19 09:58:10'),
(258, '01767441536', 20, 9, 11, '45.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":7,\"success_parcel\":5,\"cancelled_parcel\":2,\"success_ratio\":71.43},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":10,\"success_parcel\":2,\"cancelled_parcel\":8,\"success_ratio\":20},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":3,\"success_parcel\":2,\"cancelled_parcel\":1,\"success_ratio\":66.67},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":20,\"success_parcel\":9,\"cancelled_parcel\":11,\"success_ratio\":45}}', NULL, '2026-02-21 13:51:05'),
(259, '01304037110', 27, 23, 4, '85.19', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":15,\"success_parcel\":13,\"cancelled_parcel\":2,\"success_ratio\":86.67},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":8,\"success_parcel\":7,\"cancelled_parcel\":1,\"success_ratio\":87.5},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":3,\"success_parcel\":2,\"cancelled_parcel\":1,\"success_ratio\":66.67},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"summary\":{\"total_parcel\":27,\"success_parcel\":23,\"cancelled_parcel\":4,\"success_ratio\":85.19}}', NULL, '2026-02-19 17:12:46'),
(260, '01605010552', 3, 0, 3, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":0,\"cancelled_parcel\":3,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":3,\"success_parcel\":0,\"cancelled_parcel\":3,\"success_ratio\":0}}', NULL, '2026-02-20 03:28:26'),
(261, '01743733059', 2, 2, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":\"1\",\"cancelled_parcel\":\"0\",\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 23:12:45');
INSERT INTO `fraud_checks` (`id`, `phone`, `total_parcel`, `success_parcel`, `cancelled_parcel`, `success_ratio`, `details`, `created_at`, `updated_at`) VALUES
(262, '01979584458', 10, 9, 1, '90.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":5,\"success_parcel\":4,\"cancelled_parcel\":1,\"success_ratio\":80},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":5,\"success_parcel\":5,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":10,\"success_parcel\":9,\"cancelled_parcel\":1,\"success_ratio\":90}}', NULL, '2026-02-19 23:18:08'),
(263, '01961096811', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":\"0\",\"cancelled_parcel\":\"0\",\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-19 23:23:02'),
(264, '01327205596', 14, 6, 8, '42.86', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":5,\"success_parcel\":3,\"cancelled_parcel\":2,\"success_ratio\":60},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":7,\"success_parcel\":\"2\",\"cancelled_parcel\":\"5\",\"success_ratio\":28.57},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":14,\"success_parcel\":6,\"cancelled_parcel\":8,\"success_ratio\":42.86}}', NULL, '2026-02-19 23:23:55'),
(265, '01918353285', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":\"0\",\"cancelled_parcel\":\"0\",\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-19 23:27:49'),
(266, '01317005541', 14, 2, 12, '14.29', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":6,\"success_parcel\":1,\"cancelled_parcel\":5,\"success_ratio\":16.67},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":7,\"success_parcel\":1,\"cancelled_parcel\":6,\"success_ratio\":14.29},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":14,\"success_parcel\":2,\"cancelled_parcel\":12,\"success_ratio\":14.29}}', NULL, '2026-02-19 23:28:15'),
(267, '01740962166', 1, 1, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":\"1\",\"cancelled_parcel\":\"0\",\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 23:42:22'),
(268, '01755023995', 1, 1, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":\"1\",\"cancelled_parcel\":\"0\",\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 23:37:24'),
(269, '01992706412', 7, 7, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":6,\"success_parcel\":6,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":7,\"success_parcel\":7,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 23:33:57'),
(270, '01995927383', 1, 1, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 23:34:17'),
(271, '01756664938', 1, 1, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 23:35:08'),
(272, '01849278289', 4, 4, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":4,\"success_parcel\":4,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 23:38:39'),
(273, '01717195578', 1, 1, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 23:38:50'),
(274, '01982446261', 2, 2, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-20 04:24:04'),
(275, '01788724494', 5, 4, 1, '80.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":5,\"success_parcel\":4,\"cancelled_parcel\":1,\"success_ratio\":80}}', NULL, '2026-02-19 23:41:11'),
(276, '01711952372', 10, 8, 2, '80.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":9,\"success_parcel\":7,\"cancelled_parcel\":2,\"success_ratio\":77.78},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":10,\"success_parcel\":8,\"cancelled_parcel\":2,\"success_ratio\":80}}', NULL, '2026-02-19 23:44:18'),
(277, '01777418436', 24, 24, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":21,\"success_parcel\":21,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":24,\"success_parcel\":24,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-19 23:44:34'),
(278, '01703006838', 35, 22, 13, '62.86', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":21,\"success_parcel\":14,\"cancelled_parcel\":7,\"success_ratio\":66.67},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":12,\"success_parcel\":8,\"cancelled_parcel\":4,\"success_ratio\":66.67},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":2,\"success_parcel\":0,\"cancelled_parcel\":2,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":35,\"success_parcel\":22,\"cancelled_parcel\":13,\"success_ratio\":62.86}}', NULL, '2026-02-19 23:47:41'),
(279, '01880619164', 27, 21, 6, '77.78', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":12,\"success_parcel\":12,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":12,\"success_parcel\":9,\"cancelled_parcel\":3,\"success_ratio\":75},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":3,\"success_parcel\":0,\"cancelled_parcel\":3,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":27,\"success_parcel\":21,\"cancelled_parcel\":6,\"success_ratio\":77.78}}', NULL, '2026-02-19 23:48:03'),
(280, '01960923026', 5, 2, 3, '40.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":0,\"cancelled_parcel\":2,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":2,\"cancelled_parcel\":1,\"success_ratio\":66.67},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":5,\"success_parcel\":2,\"cancelled_parcel\":3,\"success_ratio\":40}}', NULL, '2026-02-19 23:49:51'),
(281, '01719152360', 6, 4, 2, '66.67', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":4,\"success_parcel\":2,\"cancelled_parcel\":2,\"success_ratio\":50},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":6,\"success_parcel\":4,\"cancelled_parcel\":2,\"success_ratio\":66.67}}', NULL, '2026-02-19 23:50:01'),
(282, '01971735311', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":\"0\",\"cancelled_parcel\":\"0\",\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-20 03:00:42'),
(283, '01703423646', 3, 2, 1, '66.67', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":3,\"success_parcel\":2,\"cancelled_parcel\":1,\"success_ratio\":66.67}}', NULL, '2026-02-19 23:52:13'),
(284, '01828438107', 8, 5, 3, '62.50', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":5,\"success_parcel\":3,\"cancelled_parcel\":2,\"success_ratio\":60},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":8,\"success_parcel\":5,\"cancelled_parcel\":3,\"success_ratio\":62.5}}', NULL, '2026-02-19 23:54:53'),
(285, '01913385155', 56, 48, 8, '85.71', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":28,\"success_parcel\":25,\"cancelled_parcel\":3,\"success_ratio\":89.29},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":24,\"success_parcel\":19,\"cancelled_parcel\":5,\"success_ratio\":79.17},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":4,\"success_parcel\":4,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":56,\"success_parcel\":48,\"cancelled_parcel\":8,\"success_ratio\":85.71}}', NULL, '2026-02-19 23:57:14'),
(286, '01708384371', 3, 0, 3, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":3,\"success_parcel\":0,\"cancelled_parcel\":3,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":3,\"success_parcel\":0,\"cancelled_parcel\":3,\"success_ratio\":0}}', NULL, '2026-02-19 23:58:51'),
(287, '01712468896', 16, 16, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":13,\"success_parcel\":13,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":16,\"success_parcel\":16,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-20 00:00:32'),
(288, '01717980701', 20, 13, 7, '65.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":8,\"success_parcel\":4,\"cancelled_parcel\":4,\"success_ratio\":50},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":5,\"success_parcel\":\"3\",\"cancelled_parcel\":\"2\",\"success_ratio\":60},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":7,\"success_parcel\":6,\"cancelled_parcel\":1,\"success_ratio\":85.71},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":20,\"success_parcel\":13,\"cancelled_parcel\":7,\"success_ratio\":65}}', NULL, '2026-02-20 00:09:02'),
(289, '01675418871', 10, 7, 3, '70.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":8,\"success_parcel\":5,\"cancelled_parcel\":3,\"success_ratio\":62.5},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":10,\"success_parcel\":7,\"cancelled_parcel\":3,\"success_ratio\":70}}', NULL, '2026-02-20 00:04:54'),
(290, '01821429255', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-20 00:06:10'),
(291, '01771607060', 6, 5, 1, '83.33', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":\"1\",\"cancelled_parcel\":\"0\",\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":5,\"success_parcel\":4,\"cancelled_parcel\":1,\"success_ratio\":80},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":6,\"success_parcel\":5,\"cancelled_parcel\":1,\"success_ratio\":83.33}}', NULL, '2026-02-20 00:25:54'),
(292, '01312163332', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":\"0\",\"cancelled_parcel\":\"0\",\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-20 00:11:38'),
(293, '01342794618', 2, 2, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-20 00:15:15'),
(294, '01914627713', 33, 20, 13, '60.61', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":10,\"success_parcel\":4,\"cancelled_parcel\":6,\"success_ratio\":40},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":17,\"success_parcel\":15,\"cancelled_parcel\":2,\"success_ratio\":88.24},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":6,\"success_parcel\":1,\"cancelled_parcel\":5,\"success_ratio\":16.67},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":33,\"success_parcel\":20,\"cancelled_parcel\":13,\"success_ratio\":60.61}}', NULL, '2026-02-20 00:16:43'),
(295, '01749112611', 18, 11, 7, '61.11', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":10,\"success_parcel\":6,\"cancelled_parcel\":4,\"success_ratio\":60},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":1,\"cancelled_parcel\":2,\"success_ratio\":33.33},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":5,\"success_parcel\":4,\"cancelled_parcel\":1,\"success_ratio\":80},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":18,\"success_parcel\":11,\"cancelled_parcel\":7,\"success_ratio\":61.11}}', NULL, '2026-02-20 08:17:15'),
(296, '01824267775', 14, 7, 7, '50.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":7,\"success_parcel\":4,\"cancelled_parcel\":3,\"success_ratio\":57.14},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":7,\"success_parcel\":3,\"cancelled_parcel\":4,\"success_ratio\":42.86},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":14,\"success_parcel\":7,\"cancelled_parcel\":7,\"success_ratio\":50}}', NULL, '2026-02-20 00:17:55'),
(297, '01766082369', 1, 0, 1, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0}}', NULL, '2026-02-20 00:19:57'),
(298, '01781729222', 2, 2, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-20 00:21:10');
INSERT INTO `fraud_checks` (`id`, `phone`, `total_parcel`, `success_parcel`, `cancelled_parcel`, `success_ratio`, `details`, `created_at`, `updated_at`) VALUES
(299, '01766865718', 44, 20, 24, '45.45', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":19,\"success_parcel\":10,\"cancelled_parcel\":9,\"success_ratio\":52.63},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":23,\"success_parcel\":10,\"cancelled_parcel\":13,\"success_ratio\":43.48},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":2,\"success_parcel\":0,\"cancelled_parcel\":2,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":44,\"success_parcel\":20,\"cancelled_parcel\":24,\"success_ratio\":45.45}}', NULL, '2026-02-20 00:24:30'),
(300, '01898677798', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":\"0\",\"cancelled_parcel\":\"0\",\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-20 00:28:53'),
(301, '01730838886', 8, 7, 1, '87.50', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":5,\"success_parcel\":4,\"cancelled_parcel\":1,\"success_ratio\":80},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":8,\"success_parcel\":7,\"cancelled_parcel\":1,\"success_ratio\":87.5}}', NULL, '2026-02-20 00:33:01'),
(302, '01710577688', 3, 2, 1, '66.67', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":3,\"success_parcel\":2,\"cancelled_parcel\":1,\"success_ratio\":66.67}}', NULL, '2026-02-20 02:28:24'),
(303, '01705680901', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-20 02:32:50'),
(304, '01919913303', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-20 02:43:00'),
(305, '01727930302', 4, 4, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":\"3\",\"cancelled_parcel\":\"0\",\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":4,\"success_parcel\":4,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-20 02:43:29'),
(306, '01888444379', 6, 6, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":4,\"success_parcel\":4,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":6,\"success_parcel\":6,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-20 02:45:08'),
(307, '01778977874', 2, 2, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-20 02:46:00'),
(308, '01780674679', 1, 0, 1, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":\"0\",\"cancelled_parcel\":\"0\",\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0}}', NULL, '2026-02-20 05:05:15'),
(309, '01612640084', 9, 8, 1, '88.89', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":3,\"success_parcel\":2,\"cancelled_parcel\":1,\"success_ratio\":66.67},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":6,\"success_parcel\":6,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":9,\"success_parcel\":8,\"cancelled_parcel\":1,\"success_ratio\":88.89}}', NULL, '2026-02-20 02:47:56'),
(310, '01724953297', 4, 2, 2, '50.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":0,\"cancelled_parcel\":2,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":4,\"success_parcel\":2,\"cancelled_parcel\":2,\"success_ratio\":50}}', NULL, '2026-02-20 02:48:23'),
(311, '01711328100', 29, 24, 5, '82.76', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":11,\"success_parcel\":9,\"cancelled_parcel\":2,\"success_ratio\":81.82},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":18,\"success_parcel\":\"15\",\"cancelled_parcel\":\"3\",\"success_ratio\":83.33},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":29,\"success_parcel\":24,\"cancelled_parcel\":5,\"success_ratio\":82.76}}', NULL, '2026-02-20 02:48:41'),
(312, '01305118149', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-20 02:55:50'),
(313, '01728090396', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-20 02:57:59'),
(314, '01718907755', 3, 0, 3, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":0,\"cancelled_parcel\":2,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"summary\":{\"total_parcel\":3,\"success_parcel\":0,\"cancelled_parcel\":3,\"success_ratio\":0}}', NULL, '2026-02-20 02:58:06'),
(315, '01821541471', 2, 1, 1, '50.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":\"0\",\"cancelled_parcel\":\"1\",\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50}}', NULL, '2026-02-20 03:13:14'),
(316, '01717913911', 1, 1, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":\"0\",\"cancelled_parcel\":\"0\",\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-20 03:03:56'),
(317, '01817899757', 14, 4, 10, '28.57', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":4,\"success_parcel\":2,\"cancelled_parcel\":2,\"success_ratio\":50},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":8,\"success_parcel\":2,\"cancelled_parcel\":6,\"success_ratio\":25},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":2,\"success_parcel\":0,\"cancelled_parcel\":2,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":14,\"success_parcel\":4,\"cancelled_parcel\":10,\"success_ratio\":28.57}}', NULL, '2026-02-20 03:04:33'),
(318, '01704257796', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":\"0\",\"cancelled_parcel\":\"0\",\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-20 05:13:22'),
(319, '01864706725', 1, 1, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-20 03:06:31'),
(320, '01300874004', 29, 11, 18, '37.93', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":12,\"success_parcel\":3,\"cancelled_parcel\":9,\"success_ratio\":25},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":14,\"success_parcel\":6,\"cancelled_parcel\":8,\"success_ratio\":42.86},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":3,\"success_parcel\":2,\"cancelled_parcel\":1,\"success_ratio\":66.67},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":29,\"success_parcel\":11,\"cancelled_parcel\":18,\"success_ratio\":37.93}}', NULL, '2026-02-20 03:17:14'),
(321, '01888592793', 2, 2, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-20 03:18:26'),
(322, '01815268950', 1, 1, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-20 03:20:34'),
(323, '01825144902', 12, 9, 3, '75.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":11,\"success_parcel\":9,\"cancelled_parcel\":2,\"success_ratio\":81.82},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":12,\"success_parcel\":9,\"cancelled_parcel\":3,\"success_ratio\":75}}', NULL, '2026-02-20 03:23:06'),
(324, '01926490618', 6, 5, 1, '83.33', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":4,\"success_parcel\":\"4\",\"cancelled_parcel\":\"0\",\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":6,\"success_parcel\":5,\"cancelled_parcel\":1,\"success_ratio\":83.33}}', NULL, '2026-02-20 05:22:52'),
(325, '01736844261', 3, 3, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-20 03:26:11'),
(326, '01970463799', 2, 1, 1, '50.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50}}', NULL, '2026-02-20 03:36:21'),
(327, '01410463799', 1, 1, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-20 03:36:41'),
(328, '01314341452', 14, 12, 2, '85.71', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":8,\"success_parcel\":7,\"cancelled_parcel\":1,\"success_ratio\":87.5},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":5,\"success_parcel\":4,\"cancelled_parcel\":1,\"success_ratio\":80},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"summary\":{\"total_parcel\":14,\"success_parcel\":12,\"cancelled_parcel\":2,\"success_ratio\":85.71}}', NULL, '2026-02-20 03:44:17'),
(329, '01575705208', 3, 3, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-20 03:45:05'),
(330, '01602551116', 5, 4, 1, '80.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":5,\"success_parcel\":4,\"cancelled_parcel\":1,\"success_ratio\":80},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":5,\"success_parcel\":4,\"cancelled_parcel\":1,\"success_ratio\":80}}', NULL, '2026-02-20 03:46:29'),
(331, '01774511840', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-20 03:52:09'),
(332, '01823697040', 2, 1, 1, '50.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50}}', NULL, '2026-02-20 03:54:36'),
(333, '01761665011', 6, 5, 1, '83.33', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":5,\"success_parcel\":4,\"cancelled_parcel\":1,\"success_ratio\":80},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":6,\"success_parcel\":5,\"cancelled_parcel\":1,\"success_ratio\":83.33}}', NULL, '2026-02-20 03:55:54'),
(334, '01732026044', 3, 2, 1, '66.67', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":3,\"success_parcel\":2,\"cancelled_parcel\":1,\"success_ratio\":66.67},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":3,\"success_parcel\":2,\"cancelled_parcel\":1,\"success_ratio\":66.67}}', NULL, '2026-02-20 04:01:03'),
(335, '01614397113', 2, 2, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-20 04:03:16');
INSERT INTO `fraud_checks` (`id`, `phone`, `total_parcel`, `success_parcel`, `cancelled_parcel`, `success_ratio`, `details`, `created_at`, `updated_at`) VALUES
(336, '01725001185', 3, 3, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-20 04:04:06'),
(337, '01872280574', 10, 6, 4, '60.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":4,\"success_parcel\":4,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":6,\"success_parcel\":2,\"cancelled_parcel\":4,\"success_ratio\":33.33},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":10,\"success_parcel\":6,\"cancelled_parcel\":4,\"success_ratio\":60}}', NULL, '2026-02-20 04:04:41'),
(338, '01316875860', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-20 04:06:03'),
(339, '01751965441', 4, 4, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":4,\"success_parcel\":4,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-20 04:06:21'),
(340, '01300414539', 3, 2, 1, '66.67', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":3,\"success_parcel\":2,\"cancelled_parcel\":1,\"success_ratio\":66.67}}', NULL, '2026-02-20 04:07:51'),
(341, '01605035065', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":\"0\",\"cancelled_parcel\":\"0\",\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-20 05:28:12'),
(342, '01873714544', 1, 0, 1, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0}}', NULL, '2026-02-20 04:10:29'),
(343, '01642468094', 1, 0, 1, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0}}', NULL, '2026-02-20 04:10:40'),
(344, '01305221994', 3, 1, 2, '33.33', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":3,\"success_parcel\":1,\"cancelled_parcel\":2,\"success_ratio\":33.33}}', NULL, '2026-02-20 04:18:22'),
(345, '01714817902', 1, 0, 1, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0}}', NULL, '2026-02-20 04:18:46'),
(346, '01873074390', 11, 6, 5, '54.55', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":4,\"success_parcel\":2,\"cancelled_parcel\":2,\"success_ratio\":50},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":5,\"success_parcel\":4,\"cancelled_parcel\":1,\"success_ratio\":80},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":2,\"success_parcel\":0,\"cancelled_parcel\":2,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":11,\"success_parcel\":6,\"cancelled_parcel\":5,\"success_ratio\":54.55}}', NULL, '2026-02-20 04:21:39'),
(347, '01865740000', 4, 3, 1, '75.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":4,\"success_parcel\":3,\"cancelled_parcel\":1,\"success_ratio\":75}}', NULL, '2026-02-20 04:27:44'),
(348, '01316314222', 45, 38, 7, '84.44', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":18,\"success_parcel\":14,\"cancelled_parcel\":4,\"success_ratio\":77.78},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":27,\"success_parcel\":24,\"cancelled_parcel\":3,\"success_ratio\":88.89},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":45,\"success_parcel\":38,\"cancelled_parcel\":7,\"success_ratio\":84.44}}', NULL, '2026-02-20 22:19:19'),
(349, '01789279709', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-20 04:29:15'),
(350, '01722335676', 8, 1, 7, '12.50', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":4,\"success_parcel\":1,\"cancelled_parcel\":3,\"success_ratio\":25},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":4,\"success_parcel\":0,\"cancelled_parcel\":4,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":8,\"success_parcel\":1,\"cancelled_parcel\":7,\"success_ratio\":12.5}}', NULL, '2026-02-20 04:31:29'),
(351, '01863711403', 2, 1, 1, '50.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50}}', NULL, '2026-02-20 04:32:18'),
(352, '01941099935', 3, 3, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-20 04:37:37'),
(353, '01939878336', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-20 04:41:57'),
(354, '01624119058', 4, 2, 2, '50.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":4,\"success_parcel\":2,\"cancelled_parcel\":2,\"success_ratio\":50},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":4,\"success_parcel\":2,\"cancelled_parcel\":2,\"success_ratio\":50}}', NULL, '2026-02-20 04:46:04'),
(355, '01730952308', 4, 2, 2, '50.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":\"1\",\"cancelled_parcel\":\"1\",\"success_ratio\":50},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":4,\"success_parcel\":2,\"cancelled_parcel\":2,\"success_ratio\":50}}', NULL, '2026-02-20 06:57:37'),
(356, '01811111752', 2, 1, 1, '50.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50}}', NULL, '2026-02-20 04:59:45'),
(357, '01748900692', 1, 1, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-20 05:02:12'),
(358, '01611744372', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-20 05:07:58'),
(359, '01716641812', 4, 3, 1, '75.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":4,\"success_parcel\":3,\"cancelled_parcel\":1,\"success_ratio\":75},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":\"0\",\"cancelled_parcel\":\"0\",\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":4,\"success_parcel\":3,\"cancelled_parcel\":1,\"success_ratio\":75}}', NULL, '2026-02-20 05:09:46'),
(360, '01714205409', 30, 24, 6, '80.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":10,\"success_parcel\":9,\"cancelled_parcel\":1,\"success_ratio\":90},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":15,\"success_parcel\":10,\"cancelled_parcel\":5,\"success_ratio\":66.67},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":4,\"success_parcel\":4,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"summary\":{\"total_parcel\":30,\"success_parcel\":24,\"cancelled_parcel\":6,\"success_ratio\":80}}', NULL, '2026-02-20 05:16:55'),
(361, '01989876543', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-20 05:20:24'),
(362, '01962330752', 13, 5, 8, '38.46', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":5,\"success_parcel\":2,\"cancelled_parcel\":3,\"success_ratio\":40},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":8,\"success_parcel\":3,\"cancelled_parcel\":5,\"success_ratio\":37.5},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":13,\"success_parcel\":5,\"cancelled_parcel\":8,\"success_ratio\":38.46}}', NULL, '2026-02-20 05:22:22'),
(363, '01711613882', 1, 1, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-20 05:25:22'),
(364, '01610374993', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-20 06:58:30'),
(365, '01770802759', 3, 1, 2, '33.33', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":1,\"cancelled_parcel\":2,\"success_ratio\":33.33},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":3,\"success_parcel\":1,\"cancelled_parcel\":2,\"success_ratio\":33.33}}', NULL, '2026-02-20 07:01:10'),
(366, '01723794300', 1, 1, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":\"1\",\"cancelled_parcel\":\"0\",\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-20 07:14:59'),
(367, '01865115757', 1, 1, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-20 07:04:01'),
(368, '01768855756', 8, 7, 1, '87.50', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":7,\"success_parcel\":6,\"cancelled_parcel\":1,\"success_ratio\":85.71},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":8,\"success_parcel\":7,\"cancelled_parcel\":1,\"success_ratio\":87.5}}', NULL, '2026-02-20 07:06:52'),
(369, '01303058642', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-20 07:09:46'),
(370, '01721744280', 3, 3, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-20 07:13:20'),
(371, '01849310092', 6, 6, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":6,\"success_parcel\":6,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-20 07:16:51'),
(372, '01722707897', 18, 16, 2, '88.89', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":7,\"success_parcel\":5,\"cancelled_parcel\":2,\"success_ratio\":71.43},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":9,\"success_parcel\":9,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":18,\"success_parcel\":16,\"cancelled_parcel\":2,\"success_ratio\":88.89}}', NULL, '2026-02-20 07:22:00');
INSERT INTO `fraud_checks` (`id`, `phone`, `total_parcel`, `success_parcel`, `cancelled_parcel`, `success_ratio`, `details`, `created_at`, `updated_at`) VALUES
(373, '01914143541', 22, 6, 16, '27.27', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":10,\"success_parcel\":2,\"cancelled_parcel\":8,\"success_ratio\":20},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":11,\"success_parcel\":\"4\",\"cancelled_parcel\":\"7\",\"success_ratio\":36.36},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":22,\"success_parcel\":6,\"cancelled_parcel\":16,\"success_ratio\":27.27}}', NULL, '2026-02-20 17:04:46'),
(374, '01534234243', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-20 21:54:40'),
(375, '01327949940', 196, 175, 21, '89.29', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":80,\"success_parcel\":77,\"cancelled_parcel\":3,\"success_ratio\":96.25},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":94,\"success_parcel\":86,\"cancelled_parcel\":8,\"success_ratio\":91.49},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":18,\"success_parcel\":8,\"cancelled_parcel\":10,\"success_ratio\":44.44},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":4,\"success_parcel\":4,\"cancelled_parcel\":0,\"success_ratio\":100},\"summary\":{\"total_parcel\":196,\"success_parcel\":175,\"cancelled_parcel\":21,\"success_ratio\":89.29}}', NULL, '2026-02-21 00:08:14'),
(376, '01323762574', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-21 03:14:17'),
(377, '01944194940', 10, 10, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":5,\"success_parcel\":5,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":5,\"success_parcel\":\"5\",\"cancelled_parcel\":\"0\",\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":10,\"success_parcel\":10,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-21 22:13:17'),
(378, '01730302538', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-22 02:59:40'),
(379, '01966344500', 43, 8, 35, '18.60', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":20,\"success_parcel\":3,\"cancelled_parcel\":17,\"success_ratio\":15},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":16,\"success_parcel\":4,\"cancelled_parcel\":12,\"success_ratio\":25},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":7,\"success_parcel\":1,\"cancelled_parcel\":6,\"success_ratio\":14.29},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":43,\"success_parcel\":8,\"cancelled_parcel\":35,\"success_ratio\":18.6}}', NULL, '2026-02-22 03:31:49'),
(380, '01880002048', 11, 9, 2, '81.82', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":9,\"success_parcel\":7,\"cancelled_parcel\":2,\"success_ratio\":77.78},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":11,\"success_parcel\":9,\"cancelled_parcel\":2,\"success_ratio\":81.82}}', NULL, '2026-02-22 03:37:21'),
(381, '01873316876', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-22 12:47:00'),
(382, '01700000000', 9390, 7858, 1532, '83.68', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":8789,\"success_parcel\":7378,\"cancelled_parcel\":1411,\"success_ratio\":83.95},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":114,\"success_parcel\":46,\"cancelled_parcel\":68,\"success_ratio\":40.35},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":473,\"success_parcel\":426,\"cancelled_parcel\":47,\"success_ratio\":90.06},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":14,\"success_parcel\":8,\"cancelled_parcel\":6,\"success_ratio\":57.14},\"summary\":{\"total_parcel\":9390,\"success_parcel\":7858,\"cancelled_parcel\":1532,\"success_ratio\":83.68}}', NULL, '2026-02-22 07:45:45'),
(383, '01325419351', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-22 10:10:03'),
(384, '01745354478', 11, 9, 2, '81.82', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":4,\"success_parcel\":4,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":7,\"success_parcel\":5,\"cancelled_parcel\":2,\"success_ratio\":71.43},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":11,\"success_parcel\":9,\"cancelled_parcel\":2,\"success_ratio\":81.82}}', NULL, '2026-02-22 10:10:35'),
(385, '01873316706', 6, 6, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":6,\"success_parcel\":6,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-22 12:46:40'),
(386, '01785088532', 2, 2, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-22 21:34:01'),
(387, '01771394131', 93, 47, 46, '50.54', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":38,\"success_parcel\":20,\"cancelled_parcel\":18,\"success_ratio\":52.63},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":38,\"success_parcel\":15,\"cancelled_parcel\":23,\"success_ratio\":39.47},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":17,\"success_parcel\":12,\"cancelled_parcel\":5,\"success_ratio\":70.59},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":93,\"success_parcel\":47,\"cancelled_parcel\":46,\"success_ratio\":50.54}}', NULL, '2026-02-22 21:34:25'),
(388, '01719470866', 2, 2, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-22 21:36:55'),
(389, '01904726847', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":\"0\",\"cancelled_parcel\":\"0\",\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-22 21:38:34'),
(390, '01749795400', 22, 19, 3, '86.36', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":5,\"success_parcel\":5,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":7,\"success_parcel\":5,\"cancelled_parcel\":2,\"success_ratio\":71.43},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":10,\"success_parcel\":9,\"cancelled_parcel\":1,\"success_ratio\":90},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":22,\"success_parcel\":19,\"cancelled_parcel\":3,\"success_ratio\":86.36}}', NULL, '2026-02-22 21:40:48'),
(391, '01718044973', 6, 6, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":4,\"success_parcel\":4,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":6,\"success_parcel\":6,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-22 21:41:07'),
(392, '01627564265', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-22 21:41:40'),
(393, '01855307292', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-22 21:43:31'),
(394, '01720675007', 9, 8, 1, '88.89', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":3,\"success_parcel\":2,\"cancelled_parcel\":1,\"success_ratio\":66.67},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":6,\"success_parcel\":6,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":9,\"success_parcel\":8,\"cancelled_parcel\":1,\"success_ratio\":88.89}}', NULL, '2026-02-22 21:44:55'),
(395, '01711180028', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-22 21:45:29'),
(396, '01836998676', 1, 0, 1, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0}}', NULL, '2026-02-22 21:54:16'),
(397, '01882553560', 11, 4, 7, '36.36', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":9,\"success_parcel\":\"3\",\"cancelled_parcel\":\"6\",\"success_ratio\":33.33},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":11,\"success_parcel\":4,\"cancelled_parcel\":7,\"success_ratio\":36.36}}', NULL, '2026-02-22 21:54:56'),
(398, '01719644517', 2, 1, 1, '50.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50}}', NULL, '2026-02-22 21:57:42'),
(399, '01312188121', 2, 1, 1, '50.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":\"1\",\"cancelled_parcel\":\"1\",\"success_ratio\":50},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50}}', NULL, '2026-02-22 22:04:14'),
(400, '01721848134', 10, 4, 6, '40.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":7,\"success_parcel\":2,\"cancelled_parcel\":5,\"success_ratio\":28.57},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":10,\"success_parcel\":4,\"cancelled_parcel\":6,\"success_ratio\":40}}', NULL, '2026-02-22 22:02:57'),
(401, '01722793833', 1, 0, 1, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0}}', NULL, '2026-02-22 22:08:31'),
(402, '01761550456', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-22 22:09:44'),
(403, '01949373820', 2, 1, 1, '50.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50}}', NULL, '2026-02-22 22:15:33'),
(404, '01983501422', 4, 2, 2, '50.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":\"0\",\"cancelled_parcel\":\"2\",\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"summary\":{\"total_parcel\":4,\"success_parcel\":2,\"cancelled_parcel\":2,\"success_ratio\":50}}', NULL, '2026-02-22 22:18:15'),
(405, '01712849719', 3, 3, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-22 22:20:02'),
(406, '01819748298', 9, 6, 3, '66.67', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":5,\"success_parcel\":2,\"cancelled_parcel\":3,\"success_ratio\":40},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":9,\"success_parcel\":6,\"cancelled_parcel\":3,\"success_ratio\":66.67}}', NULL, '2026-02-22 22:20:32'),
(407, '01767651737', 2, 1, 1, '50.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50}}', NULL, '2026-02-23 21:47:45'),
(408, '01712009695', 33, 29, 4, '87.88', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":10,\"success_parcel\":9,\"cancelled_parcel\":1,\"success_ratio\":90},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":19,\"success_parcel\":16,\"cancelled_parcel\":3,\"success_ratio\":84.21},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":3,\"success_parcel\":3,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"summary\":{\"total_parcel\":33,\"success_parcel\":29,\"cancelled_parcel\":4,\"success_ratio\":87.88}}', NULL, '2026-02-22 22:23:53'),
(409, '01316008794', 6, 2, 4, '33.33', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":0,\"cancelled_parcel\":2,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":2,\"success_parcel\":0,\"cancelled_parcel\":2,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"summary\":{\"total_parcel\":6,\"success_parcel\":2,\"cancelled_parcel\":4,\"success_ratio\":33.33}}', NULL, '2026-02-22 22:25:15');
INSERT INTO `fraud_checks` (`id`, `phone`, `total_parcel`, `success_parcel`, `cancelled_parcel`, `success_ratio`, `details`, `created_at`, `updated_at`) VALUES
(410, '01319374889', 2, 2, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-22 22:26:21'),
(411, '01790449674', 4, 4, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":4,\"success_parcel\":4,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-22 22:28:37'),
(412, '01916669814', 1, 0, 1, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0}}', NULL, '2026-02-22 22:31:06'),
(413, '01345013286', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-22 23:15:24'),
(414, '01615406040', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-23 00:27:44'),
(415, '01895263674', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-23 00:53:06'),
(416, '01765288345', 31, 11, 20, '35.48', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":8,\"success_parcel\":2,\"cancelled_parcel\":6,\"success_ratio\":25},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":23,\"success_parcel\":9,\"cancelled_parcel\":14,\"success_ratio\":39.13},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":31,\"success_parcel\":11,\"cancelled_parcel\":20,\"success_ratio\":35.48}}', NULL, '2026-02-23 01:04:26'),
(417, '01715947779', 8, 5, 3, '62.50', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":5,\"success_parcel\":3,\"cancelled_parcel\":2,\"success_ratio\":60},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":2,\"cancelled_parcel\":0,\"success_ratio\":100},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":8,\"success_parcel\":5,\"cancelled_parcel\":3,\"success_ratio\":62.5}}', NULL, '2026-02-23 03:49:40'),
(418, '01786185002', 11, 8, 3, '72.73', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":3,\"success_parcel\":1,\"cancelled_parcel\":2,\"success_ratio\":33.33},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":4,\"success_parcel\":3,\"cancelled_parcel\":1,\"success_ratio\":75},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":4,\"success_parcel\":4,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":11,\"success_parcel\":8,\"cancelled_parcel\":3,\"success_ratio\":72.73}}', NULL, '2026-02-23 03:54:50'),
(419, '01615813898', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":\"0\",\"cancelled_parcel\":\"0\",\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-23 07:04:02'),
(420, '01775457008', 1, 0, 1, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0}}', NULL, '2026-02-23 11:20:07'),
(421, '01565784548', 0, 0, 0, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0}}', NULL, '2026-02-23 11:21:11'),
(422, '01796825863', 1, 0, 1, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0}}', NULL, '2026-02-23 11:21:30'),
(423, '01627464617', 1, 0, 1, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":1,\"success_parcel\":\"0\",\"cancelled_parcel\":\"1\",\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0}}', NULL, '2026-02-23 21:36:46'),
(424, '01883535474', 1, 0, 1, '0.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":1,\"success_parcel\":0,\"cancelled_parcel\":1,\"success_ratio\":0}}', NULL, '2026-02-23 21:39:12'),
(425, '01911476693', 5, 3, 2, '60.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":2,\"success_parcel\":1,\"cancelled_parcel\":1,\"success_ratio\":50},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":5,\"success_parcel\":3,\"cancelled_parcel\":2,\"success_ratio\":60}}', NULL, '2026-02-23 21:41:04'),
(426, '01309207104', 3, 2, 1, '66.67', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":3,\"success_parcel\":2,\"cancelled_parcel\":1,\"success_ratio\":66.67},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":3,\"success_parcel\":2,\"cancelled_parcel\":1,\"success_ratio\":66.67}}', NULL, '2026-02-23 21:42:50'),
(427, '01716204765', 45, 45, 0, '100.00', '{\"pathao\":{\"name\":\"Pathao\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/pathao-logo.png\",\"total_parcel\":1,\"success_parcel\":1,\"cancelled_parcel\":0,\"success_ratio\":100},\"steadfast\":{\"name\":\"SteadFast\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/steadfast-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"parceldex\":{\"name\":\"ParcelDex\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/parceldex-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"redx\":{\"name\":\"Redx\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/redx-logo.png\",\"total_parcel\":44,\"success_parcel\":44,\"cancelled_parcel\":0,\"success_ratio\":100},\"paperfly\":{\"name\":\"PaperFly\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/paperfly-logo.png\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"carrybee\":{\"name\":\"CarryBee\",\"logo\":\"https:\\/\\/api.bdcourier.com\\/c-logo\\/carrybee-logo.webp\",\"total_parcel\":0,\"success_parcel\":0,\"cancelled_parcel\":0,\"success_ratio\":0},\"summary\":{\"total_parcel\":45,\"success_parcel\":45,\"cancelled_parcel\":0,\"success_ratio\":100}}', NULL, '2026-02-23 21:44:38');

-- --------------------------------------------------------

--
-- Table structure for table `fraud_packages`
--

CREATE TABLE `fraud_packages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `price` double(8,2) NOT NULL DEFAULT 0.00,
  `limit` int(11) NOT NULL DEFAULT 0 COMMENT 'Total Search Limit',
  `duration` int(11) NOT NULL DEFAULT 30 COMMENT 'Validity in Days',
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `daily_limit` int(11) DEFAULT 10 COMMENT 'Per Day Limit'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fraud_packages`
--

INSERT INTO `fraud_packages` (`id`, `title`, `price`, `limit`, `duration`, `status`, `created_at`, `updated_at`, `daily_limit`) VALUES
(1, 'Silver', 10.00, 150, 30, 1, '2026-01-09 11:53:02', '2026-01-12 08:21:57', 5),
(2, 'Basic', 120.00, 6000, 30, 1, '2026-01-09 12:11:06', '2026-01-10 08:42:44', 200),
(3, 'Gold', 200.00, 12000, 30, 1, '2026-01-09 12:11:38', '2026-01-14 09:18:52', 400);

-- --------------------------------------------------------

--
-- Table structure for table `funds`
--

CREATE TABLE `funds` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `current_balance` decimal(15,2) DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `funds`
--

INSERT INTO `funds` (`id`, `current_balance`, `created_at`, `updated_at`) VALUES
(1, '34059.00', '2025-12-28 16:55:37', '2026-02-23 10:32:12');

-- --------------------------------------------------------

--
-- Table structure for table `fund_transactions`
--

CREATE TABLE `fund_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type` enum('income','expense','withdraw','due_collection') NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `reference_id` varchar(191) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `fund_transactions`
--

INSERT INTO `fund_transactions` (`id`, `type`, `amount`, `payment_method`, `reference_id`, `note`, `created_at`, `updated_at`) VALUES
(45, 'due_collection', '1900.00', NULL, 'INV-NXCZKWR5', 'বকেয়া কালেকশন: INV-NXCZKWR5', '2026-01-15 00:46:53', '2026-01-15 00:46:53'),
(46, 'due_collection', '3600.00', NULL, 'INV-DBR2LCOX', 'বকেয়া কালেকশন: INV-DBR2LCOX', '2026-01-15 00:57:42', '2026-01-15 00:57:42'),
(47, 'due_collection', '1900.00', NULL, 'INV-T9AXQZ8A', 'বকেয়া কালেকশন: INV-T9AXQZ8A', '2026-01-15 01:34:07', '2026-01-15 01:34:07'),
(48, 'due_collection', '1900.00', NULL, 'INV-DJJBNJBQ', 'বকেয়া কালেকশন: INV-DJJBNJBQ', '2026-01-15 02:03:15', '2026-01-15 02:03:15'),
(49, 'due_collection', '1900.00', NULL, 'INV-SLUWDMAN', 'বকেয়া কালেকশন: INV-SLUWDMAN', '2026-01-15 02:06:39', '2026-01-15 02:06:39'),
(50, 'due_collection', '1900.00', NULL, 'INV-AD7NBSAP', 'বকেয়া কালেকশন: INV-AD7NBSAP', '2026-01-15 02:10:51', '2026-01-15 02:10:51'),
(51, 'due_collection', '1900.00', NULL, 'INV-ZYBQFVZW', 'বকেয়া কালেকশন: INV-ZYBQFVZW', '2026-01-15 02:14:15', '2026-01-15 02:14:15'),
(52, 'due_collection', '1900.00', NULL, 'INV-TBYOAMHW', 'বকেয়া কালেকশন: INV-TBYOAMHW', '2026-01-15 02:17:46', '2026-01-15 02:17:46'),
(53, 'due_collection', '1900.00', NULL, 'INV-QVH4PEJH', 'বকেয়া কালেকশন: INV-QVH4PEJH', '2026-01-15 02:25:16', '2026-01-15 02:25:16'),
(54, 'due_collection', '2500.00', NULL, 'INV-TLCA5KKT', 'বকেয়া কালেকশন: INV-TLCA5KKT', '2026-01-15 02:28:50', '2026-01-15 02:28:50'),
(55, 'due_collection', '1900.00', NULL, 'INV-FFDYIS7M', 'বকেয়া কালেকশন: INV-FFDYIS7M', '2026-01-15 02:32:03', '2026-01-15 02:32:03'),
(56, 'due_collection', '1900.00', NULL, 'INV-GMRSSPF6', 'বকেয়া কালেকশন: INV-GMRSSPF6', '2026-01-15 02:48:45', '2026-01-15 02:48:45'),
(57, 'due_collection', '1900.00', NULL, 'INV-ECRPEZGX', 'বকেয়া কালেকশন: INV-ECRPEZGX', '2026-01-15 02:54:37', '2026-01-15 02:54:37'),
(58, 'withdraw', '27000.00', NULL, 'MANUAL_WITHDRAW', 'no info', '2026-01-15 06:29:57', '2026-01-15 06:29:57'),
(59, 'due_collection', '1900.00', NULL, 'INV-JB05E6FR', 'বকেয়া কালেকশন: INV-JB05E6FR', '2026-01-16 08:46:08', '2026-01-16 08:46:08'),
(60, 'due_collection', '50.00', NULL, 'REC-696DE66DC865E', 'বকেয়া কালেকশন: REC-696DE66DC865E', '2026-01-19 02:09:35', '2026-01-19 02:09:35'),
(61, 'due_collection', '120.00', NULL, 'FRD-69712679581C4', 'বকেয়া কালেকশন: FRD-69712679581C4', '2026-01-21 13:18:49', '2026-01-21 13:18:49'),
(62, 'due_collection', '170.00', NULL, 'REC-6979B75F535DD', 'বকেয়া কালেকশন: REC-6979B75F535DD', '2026-01-28 01:15:24', '2026-01-28 01:15:24'),
(63, 'due_collection', '1900.00', NULL, 'INV-DNJ8V4PR', 'বকেয়া কালেকশন: INV-DNJ8V4PR', '2026-02-04 02:30:02', '2026-02-04 02:30:02'),
(64, 'due_collection', '1900.00', NULL, 'INV-ZGE2XRTZ', 'বকেয়া কালেকশন: INV-ZGE2XRTZ', '2026-02-04 02:39:32', '2026-02-04 02:39:32'),
(65, 'due_collection', '120.00', NULL, 'CHATBOT-69846750A92E3', 'বকেয়া কালেকশন: CHATBOT-69846750A92E3', '2026-02-05 03:48:51', '2026-02-05 03:48:51'),
(66, 'due_collection', '1080.00', NULL, 'CHATBOT-69846750A92E3', 'বকেয়া কালেকশন: CHATBOT-69846750A92E3', '2026-02-05 03:49:30', '2026-02-05 03:49:30'),
(67, 'due_collection', '500.00', NULL, 'CHATBOT-698467ED29154', 'বকেয়া কালেকশন: CHATBOT-698467ED29154', '2026-02-05 03:50:48', '2026-02-05 03:50:48'),
(68, 'due_collection', '2500.00', NULL, 'CHATBOT-6984B3B0CC64F', 'বকেয়া কালেকশন: CHATBOT-6984B3B0CC64F', '2026-02-05 09:20:41', '2026-02-05 09:20:41'),
(69, 'due_collection', '1900.00', NULL, 'INV-EEDNIFSE', 'বকেয়া কালেকশন: INV-EEDNIFSE', '2026-02-06 03:04:15', '2026-02-06 03:04:15'),
(70, 'due_collection', '1900.00', NULL, 'INV-1OGXPL4F', 'বকেয়া কালেকশন: INV-1OGXPL4F', '2026-02-07 09:11:30', '2026-02-07 09:11:30'),
(71, 'due_collection', '1900.00', NULL, 'INV-NXWNNUBL', 'বকেয়া কালেকশন: INV-NXWNNUBL', '2026-02-08 09:45:34', '2026-02-08 09:45:34'),
(72, 'due_collection', '2500.00', NULL, 'CHATBOT-699160DBE5ED8', 'বকেয়া কালেকশন: CHATBOT-699160DBE5ED8', '2026-02-15 00:00:16', '2026-02-15 00:00:16'),
(73, 'due_collection', '1900.00', NULL, 'INV-EXL77JHF', 'বকেয়া কালেকশন: INV-EXL77JHF', '2026-02-15 10:04:05', '2026-02-15 10:04:05'),
(74, 'due_collection', '1900.00', NULL, 'INV-YUBOCXJX', 'বকেয়া কালেকশন: INV-YUBOCXJX', '2026-02-16 07:31:20', '2026-02-16 07:31:20'),
(75, 'due_collection', '1900.00', NULL, 'INV-R24IVODG', 'বকেয়া কালেকশন: INV-R24IVODG', '2026-02-17 10:29:20', '2026-02-17 10:29:20'),
(76, 'due_collection', '120.00', NULL, 'FRD-6996CA9258D04', 'বকেয়া কালেকশন: FRD-6996CA9258D04', '2026-02-19 02:34:56', '2026-02-19 02:34:56'),
(77, 'due_collection', '1900.00', NULL, 'INV-GYCAIXJY', 'বকেয়া কালেকশন: INV-GYCAIXJY', '2026-02-21 03:32:57', '2026-02-21 03:32:57'),
(78, 'due_collection', '2399.00', NULL, 'INV-UXFHPJ9I', 'বকেয়া কালেকশন: INV-UXFHPJ9I', '2026-02-21 04:25:23', '2026-02-21 04:25:23'),
(79, 'due_collection', '3600.00', NULL, 'INV-MWA3OJJY', 'বকেয়া কালেকশন: INV-MWA3OJJY', '2026-02-23 10:06:06', '2026-02-23 10:06:06'),
(80, 'due_collection', '1900.00', NULL, 'INV-EPGPBQHP', 'বকেয়া কালেকশন: INV-EPGPBQHP', '2026-02-23 10:32:12', '2026-02-23 10:32:12');

-- --------------------------------------------------------

--
-- Table structure for table `generalsettings`
--

CREATE TABLE `generalsettings` (
  `id` int(11) NOT NULL,
  `logo` varchar(100) NOT NULL,
  `footer_logo` varchar(100) NOT NULL,
  `lazy_baner` text DEFAULT NULL,
  `og_baner` text DEFAULT NULL,
  `favicon` varchar(191) DEFAULT NULL,
  `loader` varchar(100) DEFAULT NULL,
  `is_loader` tinyint(4) NOT NULL DEFAULT 0,
  `admin_loader` varchar(100) DEFAULT NULL,
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sms_api_key` varchar(255) DEFAULT NULL,
  `bd_courier_api_key` varchar(255) DEFAULT NULL,
  `uddoktapay_api_key` varchar(255) DEFAULT NULL,
  `uddoktapay_api_url` varchar(255) DEFAULT NULL,
  `sms_sender_id` varchar(100) DEFAULT NULL,
  `masking_sender_id` varchar(100) DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `theme_color` varchar(100) DEFAULT NULL,
  `footer_color` varchar(100) DEFAULT NULL,
  `tawk_to` varchar(100) DEFAULT NULL,
  `is_talkto` tinyint(4) NOT NULL DEFAULT 0,
  `disqus` varchar(100) DEFAULT NULL,
  `is_capcha` tinyint(4) NOT NULL DEFAULT 0,
  `is_notice` int(4) NOT NULL DEFAULT 0,
  `is_live_tv` int(4) NOT NULL DEFAULT 0,
  `is_disqus` tinyint(4) NOT NULL DEFAULT 0,
  `copyright_text` text DEFAULT NULL,
  `copyright_color` varchar(100) DEFAULT NULL,
  `footer_text` text DEFAULT NULL,
  `tags` text DEFAULT NULL,
  `error_photo` varchar(100) DEFAULT NULL,
  `error_title` varchar(191) DEFAULT NULL,
  `error_text` text DEFAULT NULL,
  `driver` varchar(100) DEFAULT NULL,
  `smtp_host` varchar(100) DEFAULT NULL,
  `smtp_port` varchar(100) DEFAULT NULL,
  `email_encryption` varchar(100) DEFAULT NULL,
  `smtp_user` varchar(100) DEFAULT NULL,
  `smtp_pass` varchar(100) DEFAULT NULL,
  `from_email` varchar(100) DEFAULT NULL,
  `from_name` varchar(100) DEFAULT NULL,
  `time_zone` varchar(100) DEFAULT NULL,
  `is_smtp` tinyint(4) NOT NULL DEFAULT 0,
  `is_verification_email` tinyint(4) NOT NULL DEFAULT 0,
  `version` varchar(255) DEFAULT NULL,
  `horizontal_adds1` longtext DEFAULT NULL,
  `header1_728` longtext DEFAULT NULL,
  `header2_728` longtext DEFAULT NULL,
  `header3_728` longtext DEFAULT NULL,
  `header4_728` longtext DEFAULT NULL,
  `homepageads1_970` longtext DEFAULT NULL,
  `homepageads2_970` longtext DEFAULT NULL,
  `homepageads3_970` longtext DEFAULT NULL,
  `homepageads4_970` longtext DEFAULT NULL,
  `sidebar_ads` longtext DEFAULT NULL,
  `live_tv` longtext CHARACTER SET utf8 COLLATE utf8_unicode_ci DEFAULT NULL,
  `notice_text` longtext CHARACTER SET utf8 COLLATE utf8_unicode_ci DEFAULT NULL,
  `adsense_code` longtext DEFAULT NULL,
  `search_console` longtext DEFAULT NULL,
  `captcha_site_key` varchar(255) DEFAULT NULL,
  `captcha_secret_key` varchar(255) DEFAULT NULL,
  `facebook_page_link` text DEFAULT NULL,
  `is_facebook` int(4) NOT NULL DEFAULT 0,
  `is_national` int(4) NOT NULL DEFAULT 0,
  `is_pool_on` int(4) NOT NULL DEFAULT 0,
  `photo_card` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `photo_card_logo` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `photo_card_ads` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `footer_details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `generalsettings`
--

INSERT INTO `generalsettings` (`id`, `logo`, `footer_logo`, `lazy_baner`, `og_baner`, `favicon`, `loader`, `is_loader`, `admin_loader`, `title`, `sms_api_key`, `bd_courier_api_key`, `uddoktapay_api_key`, `uddoktapay_api_url`, `sms_sender_id`, `masking_sender_id`, `email`, `phone`, `address`, `theme_color`, `footer_color`, `tawk_to`, `is_talkto`, `disqus`, `is_capcha`, `is_notice`, `is_live_tv`, `is_disqus`, `copyright_text`, `copyright_color`, `footer_text`, `tags`, `error_photo`, `error_title`, `error_text`, `driver`, `smtp_host`, `smtp_port`, `email_encryption`, `smtp_user`, `smtp_pass`, `from_email`, `from_name`, `time_zone`, `is_smtp`, `is_verification_email`, `version`, `horizontal_adds1`, `header1_728`, `header2_728`, `header3_728`, `header4_728`, `homepageads1_970`, `homepageads2_970`, `homepageads3_970`, `homepageads4_970`, `sidebar_ads`, `live_tv`, `notice_text`, `adsense_code`, `search_console`, `captcha_site_key`, `captcha_secret_key`, `facebook_page_link`, `is_facebook`, `is_national`, `is_pool_on`, `photo_card`, `photo_card_logo`, `photo_card_ads`, `footer_details`) VALUES
(1, '1771909906logo.png', '1771909897logo.png', '1762782987175982254417371365021726502582655003d27587f.png', '1771911679app.png', '1771911694fav.png', '1759667930o6m7b0l6h6pz.gif', 0, '1759667920o6m7b0l6h6pz.gif', 'Uddokta Pro', '#', '#', '#', '#', '8809648904744', NULL, 'info@uddoktapro.shop', '01876685711', 'House no 23, Road no 15, Section 3, Uttara C/A, Dhaka, 1230, Dhaka, Bangladesh, 1230', '#0a4466', '#012e48', '5e37fe76298c395d1ce5e8b1', 0, 'newspaper-7', 0, 0, 0, 0, 'Copyright © 2019. All Rights Reserved By GeniusOcean.com', '#212121', '<font size=\"3\">Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmid tempor incididunt ut labore et dolore magna aliqua.</font>', 'sports, national, worlds, usa, popular, politics, election, science, bollywood, hollywood, barcalona, justin, brazil, australia, cricket, football, google, facebook, linkedin, bangladesh', '1579421576banner_error_404.jpg', 'fgf', 'fgh', 'smtp', 'smtp.gmail.com', '587', 'tls', 'creativedesign.com.bd@gmail.com', 'myyj hmqg ysmn ochr', 'creativedesign.com.bd@gmail.com', 'Creative Design', 'Asia/Kolkata', 1, 0, '2.2', '<img alt=\"ad728\" border=\"0\" src=\"https://4.bp.blogspot.com/-0vjyWEgMv-I/V1qVpS7vbRI/AAAAAAAAB70/occVjbuxm14nKSpIOmEWh31q-FhJaXSPwCLcB/s1600/16715760738488333078.gif\" title=\"ad728\">', '<img alt=\"ad728\" border=\"0\" src=\"https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEgSe0pmVufLWngfz587r2D7dohUbe69gqMLZeZc86t-75TVmMbCQPgc7F9vc86JXH-vx1O3P9UNRfSRJ1AH7-uF_nzrP_MpuSPJOUYVT8djrXYBTHJNGM6u5lOxGDpE-aqoUghqofFB0pAFwPUfepMMOOpqTRAmkh0q75wKkCK1a1FEERfc5VJIIIlrOb7n/s728/horizontal5.jpg\" title=\"ad728\">', '<img alt=\"ad728\" border=\"0\" src=\"https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEjwXwG-gUMjN-ayvGlhS32qSGTVr14sRfdwxZtVyRGumfS1zYuhRqhBuxYU3JEjCAt8Lcn6vK8pR48IrElTGRhkiGRAyPpv2G8JRwjy0KVnSJG6M8IXue34tmmpPMPFQv1YeDWvhEVew1qibjtN57WpzL1YKG5QmhWcv3zwLwNsvCkUboJm_MC9dynRHF4y/s728/horizontal4.png\" title=\"ad728\">', '<img alt=\"ad728\" border=\"0\" src=\"https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEi2q3jvnSTtcartzHFv62aa2JW0F3yChDdIklOFz3BfEfTByNXVuxaN9zkLl2s_6a7tNfR0JLpa_2Gb1AtjHW7MPBMzJRAx3FpoErd8JMwEwINEGoUwdwkTX38dSL0sJPWsBxm5wQqiGgIE4nnmcBKwmN8gLXL-1puulgXbnQmNO-ZjP0XjMEJ7sXaAnSVL/s16000/horizontal2.png\" title=\"ad728\">', '<img alt=\"ad728\" border=\"0\" src=\"https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEjwXwG-gUMjN-ayvGlhS32qSGTVr14sRfdwxZtVyRGumfS1zYuhRqhBuxYU3JEjCAt8Lcn6vK8pR48IrElTGRhkiGRAyPpv2G8JRwjy0KVnSJG6M8IXue34tmmpPMPFQv1YeDWvhEVew1qibjtN57WpzL1YKG5QmhWcv3zwLwNsvCkUboJm_MC9dynRHF4y/s728/horizontal4.png\" title=\"ad728\">', '<img alt=\"ad728\" border=\"0\" src=\"https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEicpd5jHn65_nWN7eXEfKknexTEUL-OEyacKKUGvnn_KB4k-3XOvXxPWeb95oVt__vcf4qyYJq1DyslPixzYnbarJ_IihV5SJ7AkImmZoPWsH8_Af8Zr3GvVpkz_BsgApqctt3WAFYMUS4TUiFcBXESm6YKGBFJ1a7xyD9j3ZBYkBZbQRDvgy03XPppeI6D/s16000/horizontalbig1.jpg\" title=\"ad728\">', '<img alt=\"ad728\" border=\"0\" src=\"https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEhVgwki2O2ZzP5feducaTkhS3SJ7e5Yt-RrcKLFUd9ctWka1p9NZYnJJKix5gYdDFUGHsjEY0i227K2N2NZFFNUwRDu0I-u0cmmEn1wI4xvnrbOD9zKTckfa8_yYKXKbFbuj7kFQ9yPAclB21jbjlVBgIywPjNKpINoAaNQjp6eCrALCrfeGYl_S5jAv0XG/s970/horizontalbig2.gif\" title=\"ad728\">', '<img alt=\"ad728\" border=\"0\" src=\"https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEjj0Do2KlOu68ZtUdl-rNGytfTt1rSbBBI7KQvgqVmScO1HIdRkL83BQUDmhLmvhEyNdnrKqF2fr7LazECEz9R-sajtg6GN7VeI1LM4WOGK4oO18nF8BBR9skViqSWbF2cJuM7T9ksp8YMGHRqA_g8e-tw8U1zPO_RhKo9m1NLfHitpfMd0Ik4xQRDVQFFP/s970/horizontalbig3.gif\" title=\"ad728\">', '<img alt=\"ad728\" border=\"0\" src=\"https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEg37p8arzYJ3jLgzp9he0n4B3vRqt-VB5BC63EDHhvDvFM90BBoo4xDL5_29yqgnSInrev2cvSIZvalL5BShwvi0Vl4d1stMPpWKlcz_7PIpcK4UG4VLA-YoswL11EtInkB1YoshFLxhrlLbtgDk77bK2KJjrFpg5ugelAj1K47tHal971Z0WZK7uNgkQV5/s970/horizontalbig4.jpg\" title=\"ad728\">', '<img alt=\"ad728\" border=\"0\" src=\"https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEjJzjUlrsCObpKCcZVhpveAxQXG5s1Nv7C8mxpmZWdgluDF6z5m3aAF7Mth6ycqS-3igAJ7ABRrK4VmPyyb_bqiTyaZqxJEHQ-crCcbbSHF_4NkwF5x96RBTkVdIHroZ1coRw2GqKkuBcdVlxTg7Emga-xb7hX3ZXz035N6v-2P3tLwe8lJRpEucwXHO_zV/s500/vertical.gif\" title=\"ad728\">', '<iframe width=\"300\" height=\"220\" src=\"https://www.youtube.com/embed/w_jwubVsEdg\" title=\"ইমরানকে হটাতে বেইমানি, কড়ায়-গণ্ডায় হিসাব নিলো জনগণ | Pakistan | Election 2024 | BanglaVision News\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 'আমাদের ওয়েব সাইটের সার্বিক উন্নয়ন এর কাজ চলছে। কাজ চলাকালীন অবস্থায় , আপনাদের সাময়িকভাবে কিছুটা অসুবিধা হতে পারে এর জন্য আমরা আন্তরিকভাবে দুক্ষিত । আমাদের ওয়েবসাইট উন্নয়নের কাজটি আগামিকাল শেষ হবে। আমাদের সাথে থাকার জন্য ধন্যবাদ।', '<meta name=\"google-site-verification\" content=\"27TFL9sedPA39difsO1J02G4qVJMOtna3LZv_0K4w6A\" />', '<meta name=\"google-site-verification\" content=\"27TFL9sedPA39difsO1J02G4qVJMOtna3LZv_0K4w6A\" />', 'fsasdf', 'fsdgdfgd', 'uddoktaproshop', 1, 1, 1, '1762782945bg.png', '1762783604logo (2).png', '1762783698Al-Hera-Add.png', 'আমরা ছোট এবং মাঝারি ব্যবসার জন্য ডিজিটাল সমাধান প্রদান করি। আপনার ব্যবসার প্রসারে আমরা সর্বদা পাশে আছি।');

-- --------------------------------------------------------

--
-- Table structure for table `hosting_plans`
--

CREATE TABLE `hosting_plans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `server_id` bigint(20) UNSIGNED NOT NULL COMMENT 'কোন সার্ভারে একাউন্ট খুলবে',
  `name` varchar(255) NOT NULL COMMENT 'প্যাকেজের নাম (যেমন: Starter, Business)',
  `whm_package_name` varchar(255) NOT NULL COMMENT 'WHM এর ভেতর হুবহু যে প্যাকেজ নাম দেওয়া আছে',
  `description` text DEFAULT NULL,
  `price_monthly` decimal(10,2) DEFAULT 0.00,
  `price_yearly` decimal(10,2) DEFAULT 0.00,
  `status` tinyint(1) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `category` varchar(50) DEFAULT 'Shared' COMMENT 'Shared, Reseller, VPS',
  `free_domain` tinyint(1) DEFAULT 0 COMMENT '1 = Free Domain Available',
  `free_domain_extensions` text DEFAULT NULL COMMENT 'JSON array of allowed extension IDs'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hosting_plans`
--

INSERT INTO `hosting_plans` (`id`, `server_id`, `name`, `whm_package_name`, `description`, `price_monthly`, `price_yearly`, `status`, `created_at`, `updated_at`, `category`, `free_domain`, `free_domain_extensions`) VALUES
(3, 2, 'Basic', 'Basic', '<ul class=\"list-unstyled pricing-feature-list\">\r\n    <li><span>1</span> FREE domain</li>\r\n    <li><span>10 GB</span> NVMe SSD Disk Space</li>\r\n    <li><span>Free</span> SSL Certificate</li>\r\n    <li><span>Unlimited</span> Bandwidth</li>\r\n    <li><span>Unlimited</span> Email Accounts</li>\r\n    <li><span>2</span> Addon domain</li>\r\n    <li> 5 MySQL Database</li>\r\n    <li> Free &amp; Easy Site Migration</li>\r\n	<li> One Click WordPress Installs</li>\r\n<li> Free Website and Software Makeing</li>	\r\n<li> YES SSH Access</li>\r\n	<li> Raid-10 Storage</li>\r\n	<li> Speed Optimization</li>\r\n	<li> Ultra-Fast Web Server</li>\r\n	<li> Cloud Linux OS</li>\r\n</ul>', NULL, '1900.00', 1, '2026-01-13 09:02:10', '2026-01-14 11:25:04', 'Shared', 1, '\"[\\\"1\\\",\\\"6\\\",\\\"9\\\"]\"'),
(4, 2, 'Plus', 'Plus', '<ul class=\"list-unstyled pricing-feature-list\">\r\n    <li><span>1</span> FREE domain</li>\r\n    <li><span>10 GB</span> NVMe SSD Disk Space</li>\r\n    <li><span>Free</span> SSL Certificate</li>\r\n    <li><span>Unlimited</span> Bandwidth</li>\r\n    <li><span>Unlimited</span> Email Accounts</li>\r\n    <li><span>2</span> Addon domain</li>\r\n    <li> 5 MySQL Database</li>\r\n    <li> Free &amp; Easy Site Migration</li>\r\n	<li> One Click WordPress Installs</li>\r\n<li> Free Website and Software Makeing</li>	\r\n<li> YES SSH Access</li>\r\n	<li> Raid-10 Storage</li>\r\n	<li> Speed Optimization</li>\r\n	<li> Ultra-Fast Web Server</li>\r\n	<li> Cloud Linux OS</li>\r\n</ul>', NULL, '2400.00', 1, '2026-01-13 09:03:10', '2026-01-13 09:03:10', 'Shared', 1, '[\"1\",\"5\",\"6\"]'),
(5, 2, 'BUSINESS', 'BUSINESS', '<ul class=\"list-unstyled pricing-feature-list\">\r\n    <li><span>1</span> FREE domain</li>\r\n    <li><span>20 GB</span> NVMe SSD Disk Space</li>\r\n    <li><span>Free</span> SSL Certificate</li>\r\n    <li><span>Unlimited</span> Bandwidth</li>\r\n    <li><span>Unlimited</span> Email Accounts</li>\r\n    <li><span>5</span> Addon domain</li>\r\n    <li> 10 MySQL Database</li>\r\n    <li> Free &amp; Easy Site Migration</li>\r\n	<li> One Click WordPress Installs</li>\r\n<li> Free Website and Software Makeing</li>	\r\n	<li> YES SSH Access</li>\r\n	<li> Raid-10 Storage</li>\r\n	<li> Speed Optimization</li>\r\n	<li> Ultra-Fast Web Server</li>\r\n	<li> Cloud Linux OS</li>\r\n</ul>', NULL, '3600.00', 1, '2026-01-13 09:03:57', '2026-01-13 09:03:57', 'Shared', 1, '[\"1\",\"5\",\"6\",\"8\"]'),
(7, 2, 'RESELLER GO', 'RESELLERGO', '<ul class=\"list-unstyled pricing-feature-list\">\r\n    <li><span>20</span> cPanel Accounts</li>\r\n    <li><span>20GB</span> Pure NVMe SSD Disk Space</li>\r\n    <li><span>Free</span> SSL Certificate</li>\r\n    <li><span>Unlimited</span> Bandwidth</li>\r\n    <li><span>100%</span> White Labeled Hosting</li>\r\n    <li>Linux LiteSpeed Web Server</li>\r\n    <li>Free &amp; Easy Site Migration</li>\r\n	<li> 20X FASTER WEB HOSTING</li>\r\n    <li> Unlimited Databases</li>\r\n	<li> Unlimited Sub-Domains</li>\r\n	<li> Unlimited Email Accounts</li>\r\n	<li> cPanel &amp; WHM</li>\r\n	<li> Free SSL Certificates</li>\r\n	<li> Free Website Builder</li>\r\n	<li> Instant Script Installer</li>\r\n	<li> Cancel Anytime</li>\r\n	<li> money back guarantee</li>\r\n</ul>', '899.00', '10788.00', 1, '2026-01-14 11:39:14', '2026-01-14 11:39:14', 'Reseller', 0, NULL),
(8, 2, 'RESELLER PLUS', 'RESELLERPLUS', '<ul class=\"list-unstyled pricing-feature-list\">\r\n    <li><span>50</span> cPanel Accounts</li>\r\n    <li><span>50GB</span> Pure NVMe SSD Disk Space</li>\r\n    <li><span>Free</span> SSL Certificate</li>\r\n    <li><span>Unlimited</span> Bandwidth</li>\r\n    <li><span>100%</span> White Labeled Hosting</li>\r\n    <li>Linux LiteSpeed Web Server</li>\r\n    <li>Free &amp; Easy Site Migration</li>\r\n	<li> 20X FASTER WEB HOSTING</li>\r\n    <li> Unlimited Databases</li>\r\n	<li> Unlimited Sub-Domains</li>\r\n	<li> Unlimited Email Accounts</li>\r\n	<li> cPanel &amp; WHM</li>\r\n	<li> Free SSL Certificates</li>\r\n	<li> Free Website Builder</li>\r\n	<li> Instant Script Installer</li>\r\n	<li> Cancel Anytime</li>\r\n	<li> money back guarantee</li>\r\n</ul>', '1200.00', '1440.00', 1, '2026-01-14 11:40:24', '2026-01-14 11:40:24', 'Reseller', 0, NULL),
(9, 2, 'RESELLER PRO', 'RESELLERPRO', '<ul class=\"list-unstyled pricing-feature-list\">\r\n    <li><span>Unlimited</span> cPanel Accounts</li>\r\n    <li><span>100GB</span> Pure NVMe SSD Disk Space</li>\r\n    <li><span>Free</span> SSL Certificate</li>\r\n    <li><span>Unlimited</span> Bandwidth</li>\r\n    <li><span>100%</span> White Labeled Hosting</li>\r\n    <li>Linux LiteSpeed Web Server</li>\r\n    <li>Free &amp; Easy Site Migration</li>\r\n	<li> 20X FASTER WEB HOSTING</li>\r\n    <li> Unlimited Databases</li>\r\n	<li> Unlimited Sub-Domains</li>\r\n	<li> Unlimited Email Accounts</li>\r\n	<li> cPanel &amp; WHM</li>\r\n	<li> Free SSL Certificates</li>\r\n	<li> Free Website Builder</li>\r\n	<li> Instant Script Installer</li>\r\n	<li> Cancel Anytime</li>\r\n	<li> money back guarantee</li>\r\n</ul>', '2000.00', '24000.00', 1, '2026-01-14 11:43:09', '2026-01-14 11:43:09', 'Reseller', 0, NULL),
(10, 2, 'PRIVATE', 'PRIVATE', '<ul class=\"list-unstyled pricing-feature-list\">\r\n    <li><span>4GB</span> RAM</li>\r\n    <li><span>100GB</span> SSD-boosted</li>\r\n    <li><span>100 Mbit/s</span> port UNLIMITED Traffic</li>\r\n    <li><span>Root access</span></li>\r\n    <li><span>1 Dedicated IP addresses</span></li>\r\n    <li>IPv6 Support</li>\r\n    <li>DNS management</li>\r\n	<li> DDoS protection</li>\r\n    <li> USA / UK Location server</li>\r\n</ul>', '1000.00', '12000.00', 1, '2026-01-14 11:44:34', '2026-01-14 11:44:34', 'VPS', 0, NULL),
(11, 2, 'FIRM', 'FIRM', '<ul class=\"list-unstyled pricing-feature-list\">\r\n    <li><span>4GB</span> RAM</li>\r\n    <li><span>200GB</span> SSD-boosted</li>\r\n    <li><span>100 Mbit/s</span> port UNLIMITED Traffic</li>\r\n    <li><span>Root access</span></li>\r\n    <li><span>3 Dedicated IP addresses</span></li>\r\n    <li>IPv6 Support</li>\r\n    <li>DNS management</li>\r\n	<li> DDoS protection</li>\r\n    <li> USA / UK Location server</li>\r\n</ul>', '1500.00', '18000.00', 1, '2026-01-14 11:45:37', '2026-01-14 11:45:37', 'VPS', 0, NULL),
(12, 2, 'COMPANY', 'COMPANY', '<ul class=\"list-unstyled pricing-feature-list\">\r\n    <li><span>8GB</span> RAM</li>\r\n    <li><span>300GB</span> SSD-boosted</li>\r\n    <li><span>100 Mbit/s</span> port UNLIMITED Traffic</li>\r\n    <li><span>Root access</span></li>\r\n    <li><span>5 Dedicated IP addresses</span></li>\r\n    <li>IPv6 Support</li>\r\n    <li>DNS management</li>\r\n	<li> DDoS protection</li>\r\n    <li> USA / UK Location server</li>\r\n</ul>', '2000.00', '24000.00', 1, '2026-01-14 11:46:28', '2026-01-14 11:46:28', 'VPS', 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `hosting_renewal_orders`
--

CREATE TABLE `hosting_renewal_orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `user_hosting_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `invoice_id` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `paid_at` timestamp NULL DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hosting_servers`
--

CREATE TABLE `hosting_servers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL COMMENT 'সার্ভারের নাম (যেমন: USA Server 1)',
  `hostname` varchar(255) NOT NULL COMMENT 'সার্ভার আইপি বা হোস্টনেম (যেমন: server1.yourdomain.com)',
  `username` varchar(100) NOT NULL COMMENT 'WHM ইউজারনেম',
  `access_hash` longtext NOT NULL COMMENT 'WHM API টোকেন বা এক্সেস হ্যাশ',
  `port` int(5) NOT NULL DEFAULT 2087 COMMENT 'সাধারণত ২০৮৭ থাকে',
  `type` enum('cpanel','directadmin') DEFAULT 'cpanel',
  `ns1` varchar(255) DEFAULT NULL COMMENT 'ডিফল্ট নেমসার্ভার ১',
  `ns2` varchar(255) DEFAULT NULL COMMENT 'ডিফল্ট নেমসার্ভার ২',
  `status` tinyint(1) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hosting_servers`
--

INSERT INTO `hosting_servers` (`id`, `name`, `hostname`, `username`, `access_hash`, `port`, `type`, `ns1`, `ns2`, `status`, `created_at`, `updated_at`) VALUES
(2, 'BDIX', 'bdreseller1.hosttoweb.com', 'creative66', 'WU2G1835AHDMCLZ61K5FQ666', 2087, 'cpanel', NULL, NULL, 1, '2026-01-12 10:48:14', '2026-02-27 06:55:33');

-- --------------------------------------------------------

--
-- Table structure for table `languages`
--

CREATE TABLE `languages` (
  `id` int(11) NOT NULL,
  `is_default` tinyint(4) NOT NULL DEFAULT 0,
  `language` varchar(20) DEFAULT NULL,
  `file` varchar(100) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `rtl` varchar(100) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `languages`
--

INSERT INTO `languages` (`id`, `is_default`, `language`, `file`, `name`, `rtl`, `status`) VALUES
(1, 1, 'English', '1759964286CkPaO4f5.json', '1759964286CkPaO4f5', '0', 0);

-- --------------------------------------------------------

--
-- Table structure for table `licenses`
--

CREATE TABLE `licenses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `domain_name` varchar(255) NOT NULL,
  `license_key` varchar(255) NOT NULL,
  `validity_years` int(11) NOT NULL DEFAULT 1,
  `expiry_date` date NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `licenses`
--

INSERT INTO `licenses` (`id`, `user_id`, `domain_name`, `license_key`, `validity_years`, `expiry_date`, `status`, `created_at`, `updated_at`) VALUES
(17, NULL, 'zaazmart.com', 'LIC-X5QH-NVJC-LYDC', 3, '2029-01-04', 1, '2026-01-04 10:07:09', '2026-01-04 10:07:09'),
(18, NULL, 'topcity77.com', 'LIC-DCNF-BFJF-AUXY', 3, '2029-01-04', 1, '2026-01-04 10:41:47', '2026-01-04 10:41:47'),
(19, NULL, 'anwartvnews.com', 'LIC-77E4-Z9MF-GDEV', 1, '2027-01-04', 1, '2026-01-04 11:13:36', '2026-01-04 11:13:36'),
(20, NULL, 'tanjils.com', 'LIC-NPJG-XK90-NPEE', 3, '2029-01-05', 1, '2026-01-05 00:25:16', '2026-01-05 00:25:16'),
(21, NULL, 'easybazeer.com', 'LIC-ZQDS-DSOL-KGU5', 3, '2029-01-05', 1, '2026-01-05 01:15:15', '2026-01-05 01:15:15'),
(22, NULL, 'deargadget.com.bd', 'LIC-G5Y0-RBFR-PKGK', 1, '2027-01-05', 1, '2026-01-05 09:11:59', '2026-01-05 09:11:59'),
(27, 127, 'owlwo.store', 'LIC-YONZ-PDFU-WWWC', 1, '2029-01-07', 1, '2026-01-07 01:06:45', '2026-01-07 01:06:45'),
(28, 128, 'everyonesbazar.com', 'LIC-OSFP-9JGU-MTTO', 1, '2029-01-07', 1, '2026-01-07 01:13:31', '2026-01-07 01:13:31'),
(29, 129, 'relaxfoodbd.com', 'LIC-NSFY-D8XQ-XPA2', 1, '2029-01-07', 1, '2026-01-07 01:46:34', '2026-01-07 01:46:34'),
(31, 130, 'ksafoodservice.com', 'LIC-CGFH-7AUG-QBMC', 1, '2029-01-07', 1, '2026-01-07 03:00:56', '2026-01-07 03:01:30'),
(32, 130, 'organickhabar.com', 'LIC-W7JU-KOTA-EGCJ', 1, '2029-01-07', 1, '2026-01-07 03:22:41', '2026-01-07 03:22:41'),
(33, 123, 'ecommerce1.creativedesign.com.bd', 'LIC-9AXS-ACDS-TYWT', 1, '2027-01-31', 1, '2026-01-08 02:30:26', '2026-02-01 00:53:52'),
(34, 122, 'ecommerce2.creativedesign.com.bd', 'LIC-DOJR-XXMQ-ATVB', 1, '2027-01-08', 1, '2026-01-08 02:34:01', '2026-01-08 02:34:01'),
(35, 122, 'ecommerce3.creativedesign.com.bd', 'LIC-BUXI-IJFK-IKYR', 1, '2027-01-08', 1, '2026-01-08 02:35:02', '2026-01-08 02:35:02'),
(36, 122, 'ecommerce4.creativedesign.com.bd', 'LIC-AJFG-IWE5-YGTS', 1, '2027-01-08', 1, '2026-01-08 02:35:45', '2026-01-08 02:35:45'),
(37, 122, 'news1.creativedesign.com.bd', 'LIC-Z8ZR-VDRZ-VB3Q', 1, '2027-01-08', 1, '2026-01-08 02:53:17', '2026-01-08 02:53:17'),
(38, 122, 'news2.creativedesign.com.bd', 'LIC-TKDD-ESXT-IANL', 1, '2027-01-08', 1, '2026-01-08 02:53:32', '2026-01-08 02:53:32'),
(39, 122, 'news3.creativedesign.com.bd', 'LIC-WGWM-HB2O-KAZC', 1, '2027-01-08', 1, '2026-01-08 02:53:42', '2026-01-08 02:53:42'),
(42, 137, 'alaffanconsultancy.com', 'LIC-64MO-PHZ9-OFQY', 1, '2027-01-09', 1, '2026-01-08 22:52:24', '2026-01-08 22:52:24'),
(43, 123, 'kichaoo.com', 'LIC-FRQK-KTK7-PU3E', 1, '2027-01-10', 1, '2026-01-10 10:51:51', '2026-01-10 10:51:51'),
(44, 134, 'velinbd.com', 'LIC-PHSH-LL8H-FCVO', 1, '2029-01-10', 1, '2026-01-10 12:07:21', '2026-01-10 12:07:21'),
(45, 122, 'richkidsbd.com', 'LIC-YO0H-DXBB-TETQ', 1, '2029-01-11', 1, '2026-01-11 08:24:37', '2026-01-11 08:24:37'),
(46, 122, 'alizaclub.com.bd', 'LIC-N52B-T1Y9-UNHV', 1, '2027-01-12', 1, '2026-01-12 08:36:39', '2026-01-12 08:36:39'),
(47, 122, 'annurbd.shop', 'LIC-SVU1-7QBW-T6DQ', 1, '2029-01-16', 1, '2026-01-16 10:10:53', '2026-01-16 10:10:53'),
(48, 122, 'shobarshop.com', 'LIC-KHBO-WKQK-JNF5', 1, '2029-01-17', 1, '2026-01-17 00:36:50', '2026-01-17 00:36:50'),
(49, 122, 'company.creativedesign.com.bd', 'LIC-WTFH-DEUD-KLIB', 1, '2029-01-17', 1, '2026-01-17 07:52:53', '2026-01-17 07:52:53'),
(50, 122, 'bar.creativedesign.com.bd', 'LIC-IUV1-RYKM-1UMV', 1, '2029-01-17', 1, '2026-01-17 13:00:22', '2026-01-17 13:00:22'),
(51, 122, 'bargunabar.com', 'LIC-5H0I-S42M-1HUK', 1, '2029-01-17', 1, '2026-01-17 13:22:14', '2026-01-17 13:22:14'),
(53, 155, 'bdsmartponno.com', 'LIC-PR5M-X49T-C4SO', 1, '2029-01-17', 1, '2026-01-17 15:32:18', '2026-01-17 15:32:18'),
(54, 122, 'chhar.com', 'LIC-M37L-I5GQ-ZQPA', 1, '2029-01-18', 1, '2026-01-18 07:17:46', '2026-01-18 07:17:46'),
(55, 122, 'nooremart.com', 'LIC-Z6QR-U0MT-L73D', 1, '2029-01-21', 1, '2026-01-21 11:28:24', '2026-01-21 11:28:24'),
(56, 122, 'stylevaultbd.com', 'LIC-JCRJ-MXNR-ABAO', 1, '2029-01-23', 1, '2026-01-23 02:47:18', '2026-01-23 02:47:18'),
(57, 122, 'aurexafxtrade.com', 'LIC-TQGM-J7IU-RB5Y', 1, '2029-02-02', 1, '2026-02-01 23:24:40', '2026-02-01 23:24:40'),
(58, 122, 'zenzia.shop', 'LIC-BMKU-9VFS-LDCJ', 1, '2029-02-02', 1, '2026-02-02 08:41:03', '2026-02-02 08:41:03'),
(59, 175, 'bazarpoint24.com', 'LIC-NTVX-TYNW-RLDZ', 1, '2029-02-03', 1, '2026-02-03 06:11:39', '2026-02-03 06:11:39'),
(60, 178, 'thefactinsight.com', 'LIC-VRO7-Z6NP-VNZ0', 1, '2029-02-03', 1, '2026-02-03 07:19:55', '2026-02-03 07:19:55'),
(61, 179, 'dozobd.com', 'LIC-ROLG-RUXU-OEQY', 1, '2029-02-03', 1, '2026-02-03 07:27:19', '2026-02-03 07:27:19'),
(62, 177, 'zmrdesire.com', 'LIC-RTGG-PPRD-UJNW', 1, '2029-02-03', 1, '2026-02-03 07:29:24', '2026-02-03 07:29:24'),
(63, 180, 'gramerkhabor.com', 'LIC-SMG9-PPCT-LKR6', 1, '2029-02-03', 1, '2026-02-03 11:23:38', '2026-02-03 11:23:38'),
(64, 181, 'luxurybaghouse.xyz', 'LIC-ACMF-GWFA-ARV0', 1, '2029-02-04', 1, '2026-02-04 05:00:09', '2026-02-04 05:00:09'),
(65, 183, 'nimnimirza.com', 'LIC-KEUH-0YXO-5OZZ', 1, '2029-02-04', 1, '2026-02-04 07:19:23', '2026-02-04 07:19:23'),
(66, 122, 'kmcreationshop.com', 'LIC-YFHH-MNWP-MTLN', 1, '2029-02-04', 1, '2026-02-04 08:30:21', '2026-02-04 08:30:21'),
(67, 122, 'old.deshidokanbd.com', 'LIC-JCZ1-2N2B-TWAZ', 1, '2029-02-04', 1, '2026-02-04 09:29:37', '2026-02-14 23:29:18'),
(68, 122, 'bestdealbd.com', 'LIC-UA5B-OFA4-ZUZW', 1, '2029-02-04', 1, '2026-02-04 10:02:22', '2026-02-04 10:02:22'),
(69, 122, 'kenabikri.com', 'LIC-UALF-CWRJ-P1TI', 1, '2029-02-04', 1, '2026-02-04 10:24:46', '2026-02-04 10:24:46'),
(70, 122, 'ecommerce2.bmitltd.com', 'LIC-ZOOP-VDVJ-NCZF', 1, '2029-02-05', 1, '2026-02-05 01:03:54', '2026-02-05 01:03:54'),
(71, 122, 'ecommerce3.bmitltd.com', 'LIC-QFQZ-NLBN-POGS', 1, '2029-02-05', 1, '2026-02-05 01:08:58', '2026-02-05 01:08:58'),
(72, 122, 'ecommerce4.bmitltd.com', 'LIC-MMMO-LY2C-DCCC', 1, '2029-02-05', 1, '2026-02-05 03:53:59', '2026-02-05 03:53:59'),
(73, 122, 'news1.bmitltd.com', 'LIC-MWHF-FCZB-KLVU', 1, '2029-02-05', 1, '2026-02-05 03:58:35', '2026-02-05 03:58:35'),
(74, 122, 'news2.bmitltd.com', 'LIC-CDSV-ZPY9-LIZT', 1, '2029-02-05', 1, '2026-02-05 04:01:00', '2026-02-05 04:01:00'),
(75, 122, 'ecommerce5.bmitltd.com', 'LIC-SCZR-G5HO-JKWB', 1, '2029-02-05', 1, '2026-02-05 04:07:17', '2026-02-05 04:07:17'),
(76, 122, 'meghnapar.com', 'LIC-RB9P-XBUW-OXZI', 1, '2029-02-06', 1, '2026-02-06 00:00:27', '2026-02-06 00:00:27'),
(77, 122, 'buynowbd.online', 'LIC-EPRL-KKQA-O1BF', 1, '2029-02-06', 1, '2026-02-06 00:59:31', '2026-02-06 00:59:31'),
(78, 122, 'foamwireinsulationtechnology.com', 'LIC-BUWJ-RUMN-DQHB', 1, '2029-02-06', 1, '2026-02-06 12:09:34', '2026-02-06 12:09:34'),
(79, 122, 'buyzoobd.com', 'LIC-ALH3-PJ3B-YOMN', 1, '2029-02-07', 1, '2026-02-07 07:48:50', '2026-02-07 07:48:50'),
(80, 122, 'mastech-it.com', 'LIC-QS9D-ZBXI-TEEV', 1, '2029-02-07', 1, '2026-02-07 08:23:42', '2026-02-07 08:23:42'),
(81, 122, 'jinerbadsha.com', 'LIC-CQ7B-YZ1S-AV5W', 1, '2027-02-08', 1, '2026-02-08 06:54:54', '2026-02-08 06:54:54'),
(84, 122, 'easyshopping-bd.com', 'LIC-G7TM-J9KD-PYCE', 1, '2029-02-08', 1, '2026-02-08 10:16:17', '2026-02-08 10:16:17'),
(85, 122, 'e-selfie.shop', 'LIC-LVJT-4ERH-0LB2', 1, '2029-02-08', 1, '2026-02-08 11:14:44', '2026-02-09 00:34:59'),
(86, 122, 'foodkia.com.bd', 'LIC-YJFI-HDFQ-7Y5Y', 1, '2029-02-08', 1, '2026-02-08 11:22:23', '2026-02-20 06:20:35'),
(87, 122, 'efoodis.com.bd', 'LIC-KMLZ-XY30-ILLO', 1, '2029-02-09', 1, '2026-02-08 22:39:46', '2026-02-08 22:39:46'),
(88, 122, 'naharelegant.com', 'LIC-FENC-RIG1-OK1D', 1, '2029-02-09', 1, '2026-02-08 23:00:20', '2026-02-08 23:00:20'),
(89, 122, 'figureof8.com', 'LIC-1KZ4-BAC5-IQIO', 1, '2029-02-13', 1, '2026-02-13 00:17:10', '2026-02-13 00:17:10'),
(90, 122, 'pastechbd.com', 'LIC-CXWH-TNIG-ZAJV', 1, '2029-02-14', 1, '2026-02-13 23:29:14', '2026-02-13 23:29:14'),
(91, 122, 'bagherthaba.com', 'LIC-ILFP-R7GN-MV8F', 1, '2029-02-14', 1, '2026-02-14 00:09:19', '2026-02-14 00:09:19'),
(92, 122, 'bongoshaj.com', 'LIC-FHJX-ZLLH-XVEL', 1, '2029-02-14', 1, '2026-02-14 07:34:22', '2026-02-14 07:34:22'),
(93, 122, 'deshidokanbd.com', 'LIC-HHFR-AA1H-9NDK', 1, '2029-02-15', 1, '2026-02-14 23:35:31', '2026-02-14 23:35:31'),
(94, 122, 'victorscientificbd.com', 'LIC-2UUV-JH0J-DYBO', 1, '2029-02-15', 1, '2026-02-15 00:02:14', '2026-02-15 00:02:14'),
(95, 192, 'ecommerce1.bmitltd.com', 'LIC-OB4J-PU19-DICK', 1, '2029-02-15', 1, '2026-02-15 01:52:21', '2026-02-15 01:52:21'),
(96, 192, 'zenbaz.com', 'LIC-QR99-SPHJ-0KOQ', 1, '2029-02-15', 1, '2026-02-15 03:27:58', '2026-02-15 03:27:58'),
(97, 192, 'jannahsquare.com', 'LIC-7WIZ-SP0H-O4X4', 1, '2029-02-15', 1, '2026-02-15 07:20:42', '2026-02-15 07:20:42'),
(98, 198, 'akijmart.com', 'LIC-TZMA-63CS-39JL', 1, '2029-02-15', 1, '2026-02-15 10:19:08', '2026-02-15 10:19:08'),
(99, 122, 'colourepe.com', 'LIC-QR9I-AMCF-E0DF', 1, '2029-02-16', 1, '2026-02-16 07:44:49', '2026-02-16 07:44:49'),
(100, 192, 'zivorabd.com', 'LIC-PULZ-L3JW-FPWO', 1, '2029-02-16', 1, '2026-02-16 08:08:06', '2026-02-16 08:08:06'),
(101, 122, 'jujcollection.com', 'LIC-FCVF-ITBG-MHBS', 1, '2029-02-16', 1, '2026-02-16 08:12:19', '2026-02-16 08:12:19'),
(102, 161, 'easypaymart.com', 'LIC-0W3N-Q3GJ-SUMC', 1, '2029-02-16', 1, '2026-02-16 09:03:53', '2026-02-16 09:03:53'),
(103, 122, 'techzzlebd.com', 'LIC-5INS-IHAS-GCX1', 1, '2029-02-17', 1, '2026-02-17 06:43:18', '2026-02-17 06:43:18'),
(104, 122, 'amaardeal.com', 'LIC-JT5M-JHR3-6EAH', 1, '2029-02-18', 1, '2026-02-17 23:24:59', '2026-02-17 23:24:59'),
(105, 122, 'chinahousebd.com', 'LIC-UQMA-UVWG-HPUJ', 1, '2029-02-18', 1, '2026-02-18 03:59:17', '2026-02-18 03:59:17'),
(106, 122, 'kanakatashop.com', 'LIC-O06O-DKJC-ENJ9', 1, '2029-02-19', 1, '2026-02-18 23:46:37', '2026-02-18 23:46:37'),
(107, 122, 'pikobd.com', 'LIC-LCPC-B5QH-O2HD', 1, '2029-02-19', 1, '2026-02-19 04:45:28', '2026-02-19 04:45:28'),
(109, 122, 'eboibitan.com', 'LIC-QJAG-5IYH-DH5S', 1, '2029-02-20', 1, '2026-02-20 07:37:48', '2026-02-20 07:37:48'),
(110, 122, 'tsleatherwork.com', 'LIC-XCYJ-UR7O-JMR9', 1, '2029-02-20', 1, '2026-02-20 10:27:19', '2026-02-20 10:27:19'),
(111, 122, 'alhelalenterprise.com', 'LIC-ZKDS-YB4T-LVO4', 1, '2029-02-20', 1, '2026-02-20 12:12:40', '2026-02-20 12:12:40'),
(112, 122, 'digipro.xayans.com.bd', 'LIC-YUF6-DO0Y-KB2X', 1, '2029-02-20', 1, '2026-02-20 13:57:04', '2026-02-20 13:57:04'),
(113, 122, 'firstwavebd.com', 'LIC-GMYH-JTOL-WP0R', 1, '2029-02-21', 1, '2026-02-21 04:51:57', '2026-02-21 04:51:57'),
(114, 122, 'haterkace.shop', 'LIC-S5TX-NWCJ-NM0F', 1, '2029-02-21', 1, '2026-02-21 06:13:11', '2026-02-21 06:13:11'),
(115, 122, 'mahimartshop.com', 'LIC-6GGO-PEBI-0DYH', 1, '2029-02-21', 1, '2026-02-21 09:18:49', '2026-02-21 09:18:49'),
(116, 122, 'dhaliorganiclife.com', 'LIC-7KKX-3UJH-5MCJ', 1, '2029-02-21', 1, '2026-02-21 11:54:05', '2026-02-21 11:54:05'),
(117, 122, 'e-shop.bilozar.com', 'LIC-LJAO-SNZK-YWEJ', 1, '2029-02-23', 1, '2026-02-23 10:54:07', '2026-02-23 10:54:07'),
(118, 122, 'radionix.bd', 'LIC-MZSG-9TCC-GJE6', 1, '2029-02-23', 1, '2026-02-23 13:00:25', '2026-02-23 13:00:25');

-- --------------------------------------------------------

--
-- Table structure for table `license_renewal_orders`
--

CREATE TABLE `license_renewal_orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `license_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(10,2) NOT NULL DEFAULT 1000.00,
  `invoice_id` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `paid_at` timestamp NULL DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `license_renewal_orders`
--

INSERT INTO `license_renewal_orders` (`id`, `user_id`, `license_id`, `amount`, `invoice_id`, `status`, `paid_at`, `notes`, `created_at`, `updated_at`) VALUES
(1, 123, 33, '1000.00', '3zntEeiJWq3diQLyAPW4', 'paid', '2026-01-31 01:32:21', NULL, '2026-01-31 01:19:03', '2026-01-31 01:32:21'),
(2, 123, 33, '1000.00', 'QmOiXh6vPqL6ct2DjGaL', 'paid', '2026-01-31 01:31:29', NULL, '2026-01-31 01:23:12', '2026-01-31 01:31:29'),
(3, 123, 33, '1000.00', 'hbB2iqcmQiidWPZChgpK', 'paid', '2026-01-31 01:33:22', NULL, '2026-01-31 01:33:09', '2026-01-31 01:33:22');

-- --------------------------------------------------------

--
-- Table structure for table `logos`
--

CREATE TABLE `logos` (
  `id` int(11) NOT NULL,
  `language_id` int(11) NOT NULL,
  `header_logo` varchar(255) DEFAULT NULL,
  `footer_logo` varchar(255) DEFAULT NULL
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
(1, '2026_01_29_153416_create_bot_replies_table', 1),
(2, '2026_01_29_153416_create_comment_automations_table', 2),
(4, '2026_01_29_154804_add_chatbot_subscription_to_users_table', 3),
(5, '2026_01_29_153416_create_facebook_pages_table', 4),
(6, '2026_01_29_155752_create_chatbot_packages_table', 5),
(7, '2026_01_29_160641_create_facebook_app_settings_table', 6),
(9, '2026_01_30_000001_add_missing_url_columns_to_facebook_app_settings', 7),
(10, '2026_01_30_120000_create_chatbot_conversation_states_table', 8),
(11, '2026_02_01_100000_create_domain_renewal_orders_table', 9),
(12, '2026_02_02_100000_create_hosting_renewal_orders_table', 10),
(13, '2026_02_04_080000_add_status_to_orders_table', 11),
(14, '2026_02_11_000000_create_script_updates_table', 12),
(15, '2026_02_11_100000_add_script_name_to_script_updates_table', 13);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `description` text DEFAULT NULL,
  `support_note` text DEFAULT NULL,
  `order_number` varchar(191) NOT NULL,
  `total_amount` decimal(15,2) NOT NULL,
  `paid_amount` decimal(15,2) NOT NULL,
  `payment_method` varchar(100) DEFAULT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'Pending',
  `due_amount` decimal(15,2) NOT NULL,
  `hash_token` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `customer_id`, `description`, `support_note`, `order_number`, `total_amount`, `paid_amount`, `payment_method`, `status`, `due_amount`, `hash_token`, `created_at`, `updated_at`) VALUES
(118, 12, 'Hosting Order for: velinbd.com', '{\"domain\":\"velinbd.com\",\"plan_id\":\"3\",\"user_id\":134,\"domain_type\":\"existing\",\"total_price\":1900,\"domain_price\":0,\"customer_name\":\"Abdul Aziz\",\"hosting_price\":\"1900.00\",\"customer_phone\":\"01601601123\",\"customer_address\":\"Hazaribagh,Dhaka, Bangladesh\"}', 'INV-NXCZKWR5', '1900.00', '1900.00', 'Bkash Merchant', 'Pending', '0.00', '3180426f09da7d093f50bef5aa18445a', '2026-01-15 00:39:31', '2026-01-15 00:46:53'),
(119, 13, 'Hosting Order for: webgniuss.com', '{\"domain\":\"webgniuss.com\",\"plan_id\":\"5\",\"user_id\":144,\"domain_type\":\"existing\",\"total_price\":3600,\"domain_price\":0,\"customer_name\":\"TOUHIDUL ISLAM\",\"hosting_price\":\"3600.00\",\"customer_phone\":\"01711254142\",\"customer_address\":\"Rojakpur Marigold Para,Naogaon\"}', 'INV-DBR2LCOX', '3600.00', '3600.00', 'Bkash Merchant', 'Pending', '0.00', '69c6333d3268db96ceb56830efcdc455', '2026-01-15 00:54:22', '2026-01-15 00:57:42'),
(120, 14, 'Domain Reg: everyonesbazar1.com', '{\"domain\":\"everyonesbazar1.com\",\"plan_id\":\"3\",\"user_id\":128,\"domain_type\":\"new\",\"total_price\":1900,\"domain_price\":0,\"customer_name\":\"Md Moazzem\",\"hosting_price\":\"1900.00\",\"customer_phone\":\"01844992094\",\"customer_address\":\"1No.Ward:Golmunda,Joldhaka,Nilphamari\"}', 'INV-T9AXQZ8A', '1900.00', '1900.00', 'Bkash Merchant', 'Pending', '0.00', '4d8109fad22b65e82d27afda8ea0144b', '2026-01-15 01:33:36', '2026-01-15 01:34:07'),
(121, 15, 'Domain Reg: alifgadget1.com', '{\"domain\":\"alifgadget1.com\",\"plan_id\":\"3\",\"user_id\":145,\"domain_type\":\"new\",\"total_price\":1900,\"domain_price\":0,\"customer_name\":\"Salman Ahmed Sohel\",\"hosting_price\":\"1900.00\",\"customer_phone\":\"01329461408\",\"customer_address\":\"Dharmapur, Victoria College Road,\"}', 'INV-DJJBNJBQ', '1900.00', '1900.00', 'Bkash Merchant', 'Pending', '0.00', '627a11356d41b0cb296d7daa6b4d6859', '2026-01-15 02:02:41', '2026-01-15 02:03:15'),
(122, 16, 'Hosting Order for: shahinfashioncollection.xyz', '{\"domain\":\"shahinfashioncollection.xyz\",\"plan_id\":\"3\",\"user_id\":146,\"domain_type\":\"existing\",\"total_price\":1900,\"domain_price\":0,\"customer_name\":\"Shahin Khan\",\"hosting_price\":\"1900.00\",\"customer_phone\":\"01716831091\",\"customer_address\":\"Gala, Ghatail, Tangail 1980\"}', 'INV-SLUWDMAN', '1900.00', '1900.00', 'Bkash Merchant', 'Pending', '0.00', '69f2a06ebba334e8c8a89badc9177234', '2026-01-15 02:06:19', '2026-01-15 02:06:39'),
(123, 17, 'Domain Reg: alokitobtp1.com', '{\"domain\":\"alokitobtp1.com\",\"plan_id\":\"3\",\"user_id\":147,\"domain_type\":\"new\",\"total_price\":1900,\"domain_price\":0,\"customer_name\":\"Akteruzzaman Vai\",\"hosting_price\":\"1900.00\",\"customer_phone\":\"01750735993\",\"customer_address\":\"Borobari,Lalmonirhat\"}', 'INV-AD7NBSAP', '1900.00', '1900.00', 'Bkash Merchant', 'Pending', '0.00', 'bd5664991d34fab739e51b73cc3feec1', '2026-01-15 02:09:45', '2026-01-15 02:10:51'),
(124, 18, 'Hosting Order for: discountshopbd.xyz', '{\"domain\":\"discountshopbd.xyz\",\"plan_id\":\"3\",\"user_id\":148,\"domain_type\":\"existing\",\"total_price\":1900,\"domain_price\":0,\"customer_name\":\"Discount Shop\",\"hosting_price\":\"1900.00\",\"customer_phone\":\"01309338930\",\"customer_address\":\"167 West Shewrapara Mirpur\"}', 'INV-ZYBQFVZW', '1900.00', '1900.00', 'Bkash Merchant', 'Pending', '0.00', '2d9556eec727899fce29f42190865ba4', '2026-01-15 02:13:58', '2026-01-15 02:14:15'),
(125, 19, 'Domain Reg: nabannobd1.com', '{\"domain\":\"nabannobd1.com\",\"plan_id\":\"3\",\"user_id\":149,\"domain_type\":\"new\",\"total_price\":1900,\"domain_price\":0,\"customer_name\":\"Abul Kalam (Suruj)\",\"hosting_price\":\"1900.00\",\"customer_phone\":\"01710068673\",\"customer_address\":\"89, Sayed Grand Center,level-8\"}', 'INV-TBYOAMHW', '1900.00', '1900.00', 'Bkash Merchant', 'Pending', '0.00', '7d9d381c95e9003f2fedbbdb8534a7f2', '2026-01-15 02:17:27', '2026-01-15 02:17:46'),
(126, 20, 'Domain Reg: zaazmart1.com', '{\"domain\":\"zaazmart1.com\",\"plan_id\":\"3\",\"user_id\":150,\"domain_type\":\"new\",\"total_price\":1900,\"domain_price\":0,\"customer_name\":\"Mohammed Zahed\",\"hosting_price\":\"1900.00\",\"customer_phone\":\"01715381707\",\"customer_address\":\"1\\/1 Khaje Dol Shing Lane, Chawk Bazar\"}', 'INV-QVH4PEJH', '1900.00', '1900.00', 'Bkash Merchant', 'Pending', '0.00', '97faf1d655588ad0134aef742d712d0b', '2026-01-15 02:24:21', '2026-01-15 02:25:16'),
(127, 21, 'Domain Reg: asthaonlinnebd1.shop', '{\"domain\":\"asthaonlinnebd1.shop\",\"plan_id\":\"3\",\"user_id\":151,\"domain_type\":\"new\",\"total_price\":2500,\"domain_price\":\"600.00\",\"customer_name\":\"Muzahid Mridha\",\"hosting_price\":\"1900.00\",\"customer_phone\":\"01712289288\",\"customer_address\":\"Alfadanga.Faridpur\"}', 'INV-TLCA5KKT', '2500.00', '2500.00', 'Bkash Merchant', 'Pending', '0.00', '2285c5dcfd6a5aa2e7b409df832b5613', '2026-01-15 02:28:17', '2026-01-15 02:28:50'),
(128, 22, 'Domain Reg: sototamat1.com', '{\"domain\":\"sototamat1.com\",\"plan_id\":\"3\",\"user_id\":152,\"domain_type\":\"new\",\"total_price\":1900,\"domain_price\":0,\"customer_name\":\"MD RAJAN\",\"hosting_price\":\"1900.00\",\"customer_phone\":\"01322204569\",\"customer_address\":\"Chandpur, Bangladesh\"}', 'INV-FFDYIS7M', '1900.00', '1900.00', 'Bkash Merchant', 'Pending', '0.00', '91d95bb749e6c73a8124175a5cabe447', '2026-01-15 02:31:18', '2026-01-15 02:32:03'),
(129, 23, 'Domain Reg: veryviacom.com', '{\"domain\":\"veryviacom.com\",\"plan_id\":\"3\",\"user_id\":153,\"domain_type\":\"new\",\"total_price\":1900,\"domain_price\":0,\"customer_name\":\"Veryvia Bd\",\"hosting_price\":\"1900.00\",\"customer_phone\":\"01860474811\",\"customer_address\":\"kalnajani, bakta, fulbaria, mymensingh\"}', 'INV-GMRSSPF6', '1900.00', '1900.00', 'Bkash Merchant', 'Pending', '0.00', '524f16798dc25810185363e2733cf0c2', '2026-01-15 02:48:09', '2026-01-15 02:48:45'),
(130, 24, 'Hosting Order for: sheam.site', '{\"domain\":\"sheam.site\",\"plan_id\":\"3\",\"user_id\":154,\"domain_type\":\"existing\",\"total_price\":1900,\"domain_price\":0,\"customer_name\":\"Saifullah Ahamed\",\"hosting_price\":\"1900.00\",\"customer_phone\":\"01581649289\",\"customer_address\":\"Katpotty Road Barisal\"}', 'INV-ECRPEZGX', '1900.00', '1900.00', 'Bkash Merchant', 'Pending', '0.00', '2b06358a6e8ea1c2c1c8d5bc11c369b9', '2026-01-15 02:54:17', '2026-01-15 02:54:37'),
(131, 25, 'Domain Reg: rippetno.com', '{\"domain\":\"rippetno.com\",\"plan_id\":\"9\",\"user_id\":143,\"domain_type\":\"new\",\"total_price\":25300,\"domain_price\":\"1300.00\",\"customer_name\":\"\\u098f\\u0987 \\u09ae\\u09c7\\u0987\\u09b2\\u099f\\u09be \\u0995\\u09c7\\u09a8 \\u098f\\u09b8\\u09c7\\u099b\\u09c7?\",\"hosting_price\":\"24000.00\",\"customer_phone\":\"9174528890\",\"customer_address\":\"\\u098f\\u0987 \\u09ae\\u09c7\\u0987\\u09b2\\u099f\\u09be \\u0995\\u09c7\\u09a8 \\u098f\\u09b8\\u09c7\\u099b\\u09c7?\"}', 'INV-IIYTP9SK', '25300.00', '0.00', 'Bkash Merchant', 'Pending', '25300.00', 'f19aa464c73d547ef13c1fcccc21a0fb', '2026-01-15 02:56:19', '2026-01-15 02:56:19'),
(132, 25, 'Domain Reg: rippetno.com', '{\"domain\":\"rippetno.com\",\"plan_id\":\"9\",\"user_id\":143,\"domain_type\":\"new\",\"total_price\":25300,\"domain_price\":\"1300.00\",\"customer_name\":\"\\u098f\\u0987 \\u09ae\\u09c7\\u0987\\u09b2\\u099f\\u09be \\u0995\\u09c7\\u09a8 \\u098f\\u09b8\\u09c7\\u099b\\u09c7?\",\"hosting_price\":\"24000.00\",\"customer_phone\":\"9174528890\",\"customer_address\":\"\\u098f\\u0987 \\u09ae\\u09c7\\u0987\\u09b2\\u099f\\u09be \\u0995\\u09c7\\u09a8 \\u098f\\u09b8\\u09c7\\u099b\\u09c7?\"}', 'INV-F96UE3VI', '25300.00', '0.00', 'Bkash Merchant', 'Pending', '25300.00', 'be8a1baa7bbf25602e1054644443926b', '2026-01-15 03:31:36', '2026-01-15 03:31:36'),
(133, 7, 'Hosting Order for: extrabd0.com', '{\"user_id\":123,\"domain\":\"extrabd0.com\",\"plan_id\":\"4\",\"domain_price\":0,\"hosting_price\":\"2400.00\",\"total_price\":2400,\"customer_name\":\"md nayeem\",\"customer_phone\":\"01876685711\",\"customer_address\":\"House: Munshi Bari,Beside nayar Hat High School,Borobari,Lalmonir Hat Sadar\",\"domain_type\":\"existing\"}', 'INV-U6NCLFLD', '2400.00', '0.00', 'Bkash Merchant', 'Pending', '2400.00', '5b40c5d4ca7ce50870b6a51cc4d0a144', '2026-01-15 04:12:59', '2026-01-15 04:12:59'),
(134, 26, 'Domain Reg: bdsmartponno.com', '{\"user_id\":155,\"domain\":\"bdsmartponno.com\",\"plan_id\":\"3\",\"domain_price\":0,\"hosting_price\":\"1900.00\",\"total_price\":1900,\"customer_name\":\"Hasib Mahamud\",\"customer_phone\":\"01976616684\",\"customer_address\":\"223\\/1 East Kazipara, Mirpur-1216\",\"domain_type\":\"new\"}', 'INV-JB05E6FR', '1900.00', '1900.00', 'Bkash Merchant', 'Pending', '0.00', 'ebc9dea149ee81b0a57bff5491338726', '2026-01-16 08:45:42', '2026-01-16 08:46:08'),
(135, 7, 'SMS Wallet Recharge', 'TXNID: xtkRtBtsFx3UahjAKk4LzYVxuATnMAE4nkYBe0J2 | Status: PENDING', 'REC-696DE66DC865E', '50.00', '50.00', 'Other', 'Pending', '0.00', 'f5d17b18225f815b984cc547787441d3', '2026-01-19 02:08:13', '2026-01-19 02:09:35'),
(136, 27, 'Domain Reg: stylevaultbd.com', '{\"user_id\":164,\"domain\":\"stylevaultbd.com\",\"plan_id\":\"3\",\"domain_price\":0,\"hosting_price\":\"1900.00\",\"total_price\":1900,\"customer_name\":\"Md Faruk\",\"customer_phone\":\"01607773434\",\"customer_address\":\"Chakaria coxbazar\",\"domain_type\":\"new\"}', 'INV-ZKWOLMEE', '1900.00', '1900.00', 'Bkash Merchant', 'Pending', '0.00', '885f2e8487b09475c444f764a415f69c', '2026-01-21 08:48:48', '2026-01-21 08:48:48'),
(137, 7, 'Fraud Check Package: Basic', 'TXNID: vAawZbNjusjxx7aaYr2yvuEZTkkfWFKBGmV9AhFf | Status: PENDING', 'FRD-69712679581C4', '120.00', '120.00', 'Other', 'Pending', '0.00', '7f60fc5fde8cb7dc09d21d7b62907446', '2026-01-21 13:18:17', '2026-01-21 13:18:49'),
(138, 7, 'SMS Wallet Recharge', 'TXNID: nkuQAIRVouvHIidwXTbsp6t78P9eQo95mtgaBlBj | Status: PENDING', 'REC-6979B75F535DD', '170.00', '170.00', 'Other', 'Pending', '0.00', '434df5dbab0fc2524ed2f5d2b877509e', '2026-01-28 01:14:39', '2026-01-28 01:15:24'),
(139, 7, 'Chatbot Package: Premium', 'TXNID: KsTiW3ZJiTuNBX1oajnn | Status: COMPLETED | Type: chatbot_package', 'CHATBOT-697BBF5DE0C1F', '1200.00', '1200.00', 'Other', 'Pending', '0.00', 'ae9b926ef6fca64ffeeb8eaa2e0fef5e', '2026-01-29 14:13:17', '2026-01-29 14:13:17'),
(140, 7, 'Hosting Order for: extrabd0.com', '{\"user_id\":123,\"domain\":\"extrabd0.com\",\"plan_id\":\"4\",\"domain_price\":0,\"hosting_price\":\"2400.00\",\"total_price\":2400,\"customer_name\":\"md nayeem\",\"customer_phone\":\"01876685711\",\"customer_address\":\"House: Munshi Bari,Beside nayar Hat High School,Borobari,Lalmonir Hat Sadar\",\"domain_type\":\"existing\"}', 'INV-J1IZEH8L', '2400.00', '2400.00', 'bkash', 'Pending', '0.00', 'a5a08206d102a0bea42630c476cde926', '2026-01-30 00:29:30', '2026-01-30 00:29:30'),
(141, 7, 'SMS Wallet Recharge', 'TXNID: yFE98L5HQN3dzvb4ba62 | Status: COMPLETED', 'REC-697C526561DD0', '70.00', '70.00', 'Other', 'Pending', '0.00', 'eb424c7009fc3f9cea560f26f7f97bc4', '2026-01-30 00:40:37', '2026-01-30 00:40:37'),
(142, 7, 'Fraud Check Package: Gold', 'TXNID: KFGk6mPvpG1yEIOJ79kv | Status: COMPLETED', 'FRD-697C5277F02AA', '200.00', '200.00', 'Other', 'Pending', '0.00', '36707447a08f5806029f630a09545597', '2026-01-30 00:40:55', '2026-01-30 00:40:55'),
(143, 7, 'Fraud Check Package: Basic', 'TXNID: 7KUcHmdz7hgjts8z3ADa | Status: COMPLETED', 'FRD-697C528841B0D', '120.00', '120.00', 'Other', 'Pending', '0.00', '5dcbd203a3f1ecd49193e8d835191b4a', '2026-01-30 00:41:12', '2026-01-30 00:41:12'),
(144, 7, 'Domain Reg: rthhrhrhrhrrt.com', '{\"user_id\":123,\"domain\":\"rthhrhrhrhrrt.com\",\"plan_id\":null,\"domain_price\":\"1300.00\",\"hosting_price\":0,\"total_price\":1300,\"customer_name\":\"md nayeem\",\"customer_phone\":\"01876685711\",\"customer_address\":\"House: Munshi Bari,Beside nayar Hat High School,Borobari,Lalmonir Hat Sadar\",\"domain_type\":\"new\"}', 'INV-WYMIKFNM', '1300.00', '1300.00', 'bkash', 'Pending', '0.00', '2087073bdd7f1da6f4fe16d2a56b0640', '2026-01-30 00:41:37', '2026-01-30 00:41:37'),
(145, 7, 'Hosting Order for: wrrwerwerwewr.com', '{\"user_id\":123,\"domain\":\"wrrwerwerwewr.com\",\"plan_id\":\"4\",\"domain_price\":0,\"hosting_price\":\"2400.00\",\"total_price\":2400,\"customer_name\":\"md nayeem\",\"customer_phone\":\"01876685711\",\"customer_address\":\"House: Munshi Bari,Beside nayar Hat High School,Borobari,Lalmonir Hat Sadar\",\"domain_type\":\"existing\"}', 'INV-JLY7ED3I', '2400.00', '2400.00', 'bkash', 'Pending', '0.00', '6cbac1472952a2e8e80679fc564f3319', '2026-01-30 00:42:07', '2026-01-30 00:42:07'),
(146, 7, 'Chatbot Package: Pro', 'TXNID: 0nuJAPjhYEeFwcKvbOd1 | Status: COMPLETED | Type: chatbot_package', 'CHATBOT-697C52D9C4D64', '2500.00', '2500.00', 'Other', 'Pending', '0.00', '3098cbfbb3351980536bcef54b02dfbe', '2026-01-30 00:42:33', '2026-01-30 00:42:33'),
(147, 7, 'Domain Reg: 454656565645.com', '{\"user_id\":123,\"domain\":\"454656565645.com\",\"plan_id\":null,\"domain_price\":\"1300.00\",\"hosting_price\":0,\"total_price\":1300,\"customer_name\":\"md nayeem\",\"customer_phone\":\"01876685711\",\"customer_address\":\"House: Munshi Bari,Beside nayar Hat High School,Borobari,Lalmonir Hat Sadar\",\"domain_type\":\"new\"}', 'INV-1CV5GV8R', '1300.00', '1300.00', 'bkash', 'Pending', '0.00', 'd96cf5a31cc28215a1ba8cf060e4c5bf', '2026-01-31 02:11:41', '2026-01-31 02:11:41'),
(148, 7, 'Hosting Order for: extrabd0444.com', '{\"user_id\":123,\"domain\":\"extrabd0444.com\",\"plan_id\":\"3\",\"domain_price\":0,\"hosting_price\":\"1900.00\",\"total_price\":1900,\"customer_name\":\"md nayeem\",\"customer_phone\":\"01876685711\",\"customer_address\":\"House: Munshi Bari,Beside nayar Hat High School,Borobari,Lalmonir Hat Sadar\",\"domain_type\":\"existing\"}', 'INV-5CFOEGFI', '1900.00', '1900.00', 'bkash', 'Pending', '0.00', '5de086c5dd0e72ea1b282d9cef6b1292', '2026-01-31 02:12:19', '2026-01-31 02:12:19'),
(149, 7, 'Domain Reg: gffdfgfgfg554544.com', '{\"user_id\":123,\"domain\":\"gffdfgfgfg554544.com\",\"plan_id\":\"3\",\"domain_price\":0,\"hosting_price\":\"1900.00\",\"total_price\":1900,\"customer_name\":\"md nayeem\",\"customer_phone\":\"01876685711\",\"customer_address\":\"House: Munshi Bari,Beside nayar Hat High School,Borobari,Lalmonir Hat Sadar\",\"domain_type\":\"new\"}', 'INV-KUSTUGEN', '1900.00', '1900.00', 'bkash', 'Pending', '0.00', '02b788814450c2f41dd6018bed819c8c', '2026-01-31 02:13:05', '2026-01-31 02:13:05'),
(150, 7, 'Fraud Check Package: Silver', 'TXNID: QjdO64sUw3tcUrXLHEFq | Status: COMPLETED', 'FRD-697DB9F2A92D8', '10.00', '10.00', 'Other', 'Pending', '0.00', 'f02f6403dbe19408b23ba020c3e1353d', '2026-01-31 02:14:42', '2026-01-31 02:14:42'),
(151, 7, 'Chatbot Package: Basic', 'TXNID: 2PEzlUAgIdQjdDlSQbAA | Status: COMPLETED | Type: chatbot_package', 'CHATBOT-697DBA112CE10', '500.00', '500.00', 'Other', 'Pending', '0.00', '064df85a4588c8df889b043a754e5181', '2026-01-31 02:15:13', '2026-01-31 02:15:13'),
(152, 7, 'Fraud Check Package: Gold', 'TXNID: o7VIleXgbhkflPqtHiLUeTqkUhJwmFyREEZVnF2O | Status: PENDING', 'FRD-697DD91304A88', '200.00', '0.00', 'Other', 'Pending', '200.00', 'f2f5912de5025e9602d179dd5d19a8b9', '2026-01-31 04:27:31', '2026-01-31 04:27:31'),
(153, 28, 'Domain Reg: Bazarpoint24.com', '{\"user_id\":175,\"domain\":\"Bazarpoint24.com\",\"plan_id\":\"3\",\"domain_price\":0,\"hosting_price\":\"1900.00\",\"total_price\":1900,\"customer_name\":\"Khokan Bhuiyan\",\"customer_phone\":\"01715677191\",\"customer_address\":\"H-14\\/7\\/B.  Block -B. Babar Road.Mohammad Pur.Dhaka -1207.\",\"domain_type\":\"new\"}', 'INV-D4C40KBN', '1900.00', '1900.00', 'Bkash Merchant', 'Pending', '0.00', '1a01b7d7b67b105f1347bedaedcdfbf5', '2026-02-03 01:32:16', '2026-02-03 01:32:16'),
(154, 28, 'Domain Reg: Bazarpoint24.com', '{\"user_id\":175,\"domain\":\"Bazarpoint24.com\",\"plan_id\":\"3\",\"domain_price\":0,\"hosting_price\":\"1900.00\",\"total_price\":1900,\"customer_name\":\"Khokan Bhuiyan\",\"customer_phone\":\"01715677191\",\"customer_address\":\"H-14\\/7\\/B.  Block -B. Babar Road.Mohammad Pur.Dhaka -1207.\",\"domain_type\":\"new\"}', 'INV-GXMSVMAX', '1900.00', '1900.00', 'Bkash Merchant', 'Pending', '0.00', '251b317f83e8eedda1359e783e14921e', '2026-02-03 01:32:18', '2026-02-03 01:32:18'),
(155, 28, 'Domain Reg: Bazarpoint24.com', '{\"user_id\":175,\"domain\":\"Bazarpoint24.com\",\"plan_id\":\"3\",\"domain_price\":0,\"hosting_price\":\"1900.00\",\"total_price\":1900,\"customer_name\":\"Khokan Bhuiyan\",\"customer_phone\":\"01715677191\",\"customer_address\":\"H-14\\/7\\/B.  Block -B. Babar Road.Mohammad Pur.Dhaka -1207.\",\"domain_type\":\"new\"}', 'INV-IE2ZMZHU', '1900.00', '1900.00', 'Bkash Merchant', 'Pending', '0.00', '17b2e1f101edf0fc8bb96399195ccfda', '2026-02-03 04:16:34', '2026-02-03 04:16:34'),
(156, 33, 'Hosting Order for: luxurybaghouse.xyz', '{\"user_id\":181,\"domain\":\"luxurybaghouse.xyz\",\"plan_id\":\"3\",\"domain_price\":0,\"hosting_price\":\"1900.00\",\"total_price\":1900,\"customer_name\":\"Md. Kamal hossen\",\"customer_phone\":\"01973192029\",\"customer_address\":\"ggg\",\"domain_type\":\"existing\",\"_payment_invoice_id\":\"OWTlSgtDlIirypzWnrM2g3zds7NrpIvVk7qbQVHI\"}', 'INV-DNJ8V4PR', '1900.00', '1900.00', 'Nagad Personal', 'Active', '0.00', 'e61f029f78538ab1149918c943be4c19', '2026-02-04 02:29:29', '2026-02-04 02:30:02'),
(157, 34, 'Domain Reg: nimnimirza.com', '{\"user_id\":183,\"domain\":\"nimnimirza.com\",\"plan_id\":\"3\",\"domain_price\":0,\"hosting_price\":\"1900.00\",\"total_price\":1900,\"customer_name\":\"Nimni Akther\",\"customer_phone\":\"01976055795\",\"customer_address\":\"dhaka\",\"domain_type\":\"new\",\"_payment_invoice_id\":\"gxw1zFmxqsgcJuhQzctQOta2p520Iai28Xui63S4\"}', 'INV-ZGE2XRTZ', '1900.00', '1900.00', 'Nagad Personal', 'Active', '0.00', '71603220fd0118cf37579486b7c100c7', '2026-02-04 02:38:45', '2026-02-04 02:39:32'),
(158, 35, 'Chatbot Package: Premium', 'TXNID: SxqCMl63E1t5y0GSUnXQyEx1I2YBqoHFsDYSvzFy | Status: PENDING | Type: chatbot_package', 'CHATBOT-69846750A92E3', '1200.00', '1200.00', 'Other', 'Pending', '0.00', '0a635071ee4963bf988840ca4f057546', '2026-02-05 03:48:00', '2026-02-05 03:49:30'),
(159, 35, 'Chatbot Package: Basic', 'TXNID: fIwuADp7PCmH3lU4G2g9oMR8nLJYWc9edvAAQZ6p | Status: PENDING | Type: chatbot_package', 'CHATBOT-698467ED29154', '500.00', '500.00', 'Other', 'Pending', '0.00', '3f085c18bfbf61eeefde8391a2e30d49', '2026-02-05 03:50:37', '2026-02-05 03:50:48'),
(160, 2, 'Chatbot Package: Pro', '{\"txn_id\":\"iqGbhktKtSKMZM5314aSXHvhuyCUqmmHQdcqOj5J\",\"status\":\"PENDING\",\"type\":\"chatbot_package\",\"chatbot_package_id\":3,\"user_id\":122}', 'CHATBOT-6984B3B0CC64F', '2500.00', '2500.00', 'Other', 'Pending', '0.00', '40bc7ed57b5be8626f50fe4395334ee2', '2026-02-05 09:13:52', '2026-02-05 09:20:41'),
(161, 2, 'Chatbot Package: Basic', '{\"txn_id\":\"KS55h6mRZFFHy6sTbUCM79dM2dZTBlt9Fwa4gYLS\",\"status\":\"COMPLETED\",\"type\":\"chatbot_package\",\"chatbot_package_id\":1,\"user_id\":122}', 'CHATBOT-6984B5CB110A3', '500.00', '500.00', 'Other', 'Pending', '0.00', '3cf5756f87781ae5c61a22a8a2006ae3', '2026-02-05 09:22:51', '2026-02-05 09:22:51'),
(162, 36, 'Hosting Order for: Jinerbadsha.com', '{\"user_id\":186,\"domain\":\"Jinerbadsha.com\",\"plan_id\":\"3\",\"domain_price\":0,\"hosting_price\":\"1900.00\",\"total_price\":1900,\"customer_name\":\"Farhad Hossain\",\"customer_phone\":\"01978728487\",\"customer_address\":\"dhaka\",\"domain_type\":\"existing\",\"_payment_invoice_id\":\"weZnKiGK0R3zOC1DlCLTaNEyo7KtmWu0PwmY3pEt\"}', 'INV-EEDNIFSE', '1900.00', '1900.00', 'Nagad Personal', 'Active', '0.00', '0a2dc92f42cfab36b4a22908e6e77ef1', '2026-02-06 03:03:35', '2026-02-06 03:04:15'),
(163, 37, 'Hosting Order for: hatersodai.com.bd', '{\"user_id\":188,\"domain\":\"hatersodai.com.bd\",\"plan_id\":\"3\",\"domain_price\":0,\"hosting_price\":\"1900.00\",\"total_price\":1900,\"customer_name\":\"Humayun Kabir\",\"customer_phone\":\"01712642662\",\"customer_address\":\"humayunqu@gmail.com\",\"domain_type\":\"existing\",\"_payment_invoice_id\":\"CtziwaVIVm0m1mm4ExagBgoqnd3Ha8vw8PvLMtCI\"}', 'INV-1OGXPL4F', '1900.00', '1900.00', 'Nagad Personal', 'Active', '0.00', 'cee95c09e2995b920871dca209ec930d', '2026-02-07 06:53:41', '2026-02-07 09:11:30'),
(164, 38, 'Hosting Order for: primepostbd.com', '{\"user_id\":174,\"domain\":\"primepostbd.com\",\"plan_id\":\"3\",\"domain_price\":0,\"hosting_price\":\"1900.00\",\"total_price\":1900,\"customer_name\":\"AHAMMED IMTIAZ\",\"customer_phone\":\"01717692557\",\"customer_address\":\"hlw\",\"domain_type\":\"existing\",\"_payment_invoice_id\":\"rFm6mSPwnBdbavEAjWy7pOJesrwPWoE3rjoUzK2z\"}', 'INV-NXWNNUBL', '1900.00', '1900.00', 'Nagad Personal', 'Active', '0.00', 'd335e3a4fce48de39b8502a888f7d43f', '2026-02-08 09:42:37', '2026-02-08 09:45:34'),
(165, 33, 'SMS Wallet Recharge', 'TXNID: gMENuHivxW5P7qW9anVjmQZDBsy3KzJjj5BA7ket | Status: COMPLETED', 'REC-6988D000E3FCA', '20.00', '20.00', 'Other', 'Pending', '0.00', 'bd2fb887386821701e85c924a76a7e8c', '2026-02-08 12:03:44', '2026-02-08 12:03:44'),
(166, 39, 'SMS Wallet Recharge', 'TXNID: sTomnQIp2ITecNFvUctXto2SI3KPsJPfqgiqusPr | Status: COMPLETED', 'REC-6989618964793', '50.00', '50.00', 'Other', 'Pending', '0.00', 'd194a03da6e061721e288356e4893a01', '2026-02-08 22:24:41', '2026-02-08 22:24:41'),
(167, 39, 'Fraud Check Package: Silver', 'TXNID: do8fbxKh2zXtu05EOoU3xSjcwYJBac4VUXLFBe1W | Status: COMPLETED', 'FRD-698B39A569DF9', '10.00', '10.00', 'Other', 'Pending', '0.00', 'a06200dd737e9708f39eb152884f2677', '2026-02-10 07:59:01', '2026-02-10 07:59:01'),
(168, 40, 'Chatbot Package: Pro', '{\"txn_id\":\"AFyviCwyaWx84EPrqbRvFZYm914vT9e3zUxp9hTn\",\"status\":\"PENDING\",\"type\":\"chatbot_package\",\"chatbot_package_id\":3,\"user_id\":196}', 'CHATBOT-699160DBE5ED8', '2500.00', '2500.00', 'Other', 'Pending', '0.00', '1eacbfbc599b8667ba57a16c008f55ec', '2026-02-14 23:59:55', '2026-02-15 00:00:16'),
(169, 41, 'SMS Wallet Recharge', 'TXNID: v8QzC33e665ZT3SbjpJYkTIWcIdtzXA56mGAOVTo | Status: COMPLETED', 'REC-6991B3C829F3C', '100.00', '100.00', 'Other', 'Pending', '0.00', '75520bfed5210aa21194534c3947dec9', '2026-02-15 05:53:44', '2026-02-15 05:53:44'),
(170, 42, 'Hosting Order for: akijmart.com', '{\"user_id\":198,\"domain\":\"akijmart.com\",\"plan_id\":\"3\",\"domain_price\":0,\"hosting_price\":\"1900.00\",\"total_price\":1900,\"customer_name\":\"Farhad Chowdhury\",\"customer_phone\":\"01923609609\",\"customer_address\":\"Dhaka\",\"domain_type\":\"existing\",\"_payment_invoice_id\":\"hgp8KVaYgSfEdv8RYUlj7YWNjGj0OnpPoXZdCtIQ\"}', 'INV-EXL77JHF', '1900.00', '1900.00', 'Nagad Personal', 'Active', '0.00', 'a604f96937b0888193b5610e2d7c1221', '2026-02-15 10:03:42', '2026-02-15 10:04:05'),
(171, 41, 'Fraud Check Package: Silver', 'TXNID: r1Uwx9JfAl18Hc7jsoXEnMENWuorPyU7KHs9JzVn | Status: COMPLETED', 'FRD-69930B1F52ECC', '10.00', '10.00', 'Other', 'Pending', '0.00', '77151630478b97e0c23e5af1af434f61', '2026-02-16 06:18:39', '2026-02-16 06:18:39'),
(172, 43, 'Hosting Order for: zivorabd.com', '{\"user_id\":202,\"domain\":\"zivorabd.com\",\"plan_id\":\"3\",\"domain_price\":0,\"hosting_price\":\"1900.00\",\"total_price\":1900,\"customer_name\":\"Asiful Islam\",\"customer_phone\":\"01710484327\",\"customer_address\":\"\\u0997\\u09cd\\u09b0\\u09be\\u09ae: \\u099a\\u09b0 \\u09b9\\u09be\\u099c\\u09bf\\u0997\\u099e\\u09cd\\u099c \\u09ac\\u09be\\u099c\\u09be\\u09b0,,\\u09a1\\u09be\\u0995\\u0998\\u09b0: \\u099a\\u09b0 \\u09b9\\u09be\\u099c\\u09bf\\u0997\\u099e\\u09cd\\u099c-\\u09ed\\u09ee\\u09e6\\u09e6 ,\\u09a5\\u09be\\u09a8\\u09be: \\u099a\\u09b0 \\u09ad\\u09a6\\u09cd\\u09b0\\u09be\\u09b8\\u09a8, \\u099c\\u09c7\\u09b2\\u09be: \\u09ab\\u09b0\\u09bf\\u09a6\\u09aa\\u09c1\\u09b0\",\"domain_type\":\"existing\",\"_payment_invoice_id\":\"RzsXLUFuYVO01xz9WuJPH8uJtfpYjtxnKAZcP24H\"}', 'INV-YUBOCXJX', '1900.00', '1900.00', 'Bkash Merchant', 'Active', '0.00', '7af301899920ae9958f0c59412d91e95', '2026-02-16 07:30:31', '2026-02-16 07:31:20'),
(173, 47, 'Hosting Order for: chinahousebd.com', '{\"user_id\":206,\"domain\":\"chinahousebd.com\",\"plan_id\":\"3\",\"domain_price\":0,\"hosting_price\":\"1900.00\",\"total_price\":1900,\"customer_name\":\"Nur Mohammed\",\"customer_phone\":\"01327949948\",\"customer_address\":\"dhaka\",\"domain_type\":\"existing\",\"_payment_invoice_id\":\"b6ipXyEL7W3HMWe1ajFjjzBTP666Z36xV6ia0JM1\"}', 'INV-R24IVODG', '1900.00', '1900.00', 'Bkash Merchant', 'Active', '0.00', '956ea6d286d21b75350599211fac88f3', '2026-02-17 10:29:02', '2026-02-17 10:29:20'),
(174, 48, 'Fraud Check Package: Gold', 'TXNID: ZcI1IwTYKxdSpbVzvxeUS2l8PMtu5hlLjUe5dYIm | Status: COMPLETED', 'FRD-69955BF648C5E', '200.00', '200.00', 'Other', 'Pending', '0.00', 'b299c4378606355da1b458fc006c3539', '2026-02-18 00:28:06', '2026-02-18 00:28:06'),
(175, 49, 'Hosting Order for: sadikagro', '{\"user_id\":209,\"domain\":\"sadikagro\",\"plan_id\":\"3\",\"domain_price\":0,\"hosting_price\":\"1900.00\",\"total_price\":1900,\"customer_name\":\"Mahedi Hasan\",\"customer_phone\":\"01990561324\",\"customer_address\":\"Gazipur\",\"domain_type\":\"existing\",\"_payment_invoice_id\":\"HStP8lQfMGnJ4VFzCVlEoMPSQv44B4fucAT3KYyo\"}', 'INV-CEC1MJGR', '1900.00', '0.00', 'Bkash Merchant', 'Pending', '1900.00', '328f859354d0c1de40e92f09ad791200', '2026-02-18 22:40:55', '2026-02-18 22:40:55'),
(176, 50, 'Fraud Check Package: Basic', 'TXNID: jQlfWdAHJK5RcFBWSEo0ky2wbvzpD15Fdosj1epw | Status: PENDING', 'FRD-6996CA9258D04', '120.00', '120.00', 'Other', 'Pending', '0.00', 'c151037d8fb7dea3f3414dc2f304f693', '2026-02-19 02:32:18', '2026-02-19 02:34:56'),
(177, 51, 'Fraud Check Package: Silver', 'TXNID: h23EtmeDFnRgptB1u1cArRyUvyPpJHi9uOP8lAeu | Status: COMPLETED', 'FRD-69972F7598414', '10.00', '10.00', 'Other', 'Pending', '0.00', '7d4a83683cc939ec3a7ab156de8f7c42', '2026-02-19 09:42:45', '2026-02-19 09:42:45'),
(178, 52, 'Domain Reg: safapoint.shop', '{\"user_id\":213,\"domain\":\"safapoint.shop\",\"plan_id\":null,\"domain_price\":\"600.00\",\"hosting_price\":0,\"total_price\":600,\"customer_name\":\"Md Shakib Khan\",\"customer_phone\":\"01611858637\",\"customer_address\":\"Dhakka\",\"domain_type\":\"new\",\"_payment_invoice_id\":\"T18yC4hEo69WE1TaUyiTdc06WGCDBlLYUz2oKcpm\"}', 'INV-00S8NN6Y', '600.00', '600.00', 'Bkash Merchant', 'Active', '0.00', '878324bfabc555b4dfff5d9596917565', '2026-02-21 02:54:38', '2026-02-21 02:54:38'),
(179, 53, 'Hosting Order for: haterkace.shop', '{\"user_id\":219,\"domain\":\"haterkace.shop\",\"plan_id\":\"3\",\"domain_price\":0,\"hosting_price\":\"1900.00\",\"total_price\":1900,\"customer_name\":\"Rakib\",\"customer_phone\":\"01345696649\",\"customer_address\":\"dhaka\",\"domain_type\":\"existing\",\"_payment_invoice_id\":\"TLq5keCOWuhP27K6Yxa2iooVjQ0d0rnVEhYzE09Z\"}', 'INV-GYCAIXJY', '1900.00', '1900.00', 'Bkash Merchant', 'Active', '0.00', '7befba404cf2d84875b352e3cb7084d5', '2026-02-21 03:32:39', '2026-02-21 03:32:57'),
(180, 54, 'Domain Reg: Kiddyzone.online', '{\"user_id\":218,\"domain\":\"Kiddyzone.online\",\"plan_id\":\"3\",\"domain_price\":\"499.00\",\"hosting_price\":\"1900.00\",\"total_price\":2399,\"customer_name\":\"Antu Roy\",\"customer_phone\":\"01703439593\",\"customer_address\":\"Dhaka\",\"domain_type\":\"new\",\"_payment_invoice_id\":\"0cEoRmQNHRpiAD18Gdmzyo0cu4SLoYoHncSYXYDO\"}', 'INV-UXFHPJ9I', '2399.00', '2399.00', 'Bkash Merchant', 'Active', '0.00', '52fb4720d3ebf6a99abfe3f7b7859c61', '2026-02-21 04:24:49', '2026-02-21 04:25:23'),
(181, 55, 'Fraud Check Package: Silver', 'TXNID: GqmuWDgVsVp2BJKSfgjIRsbF1B23vo0J79Bd1zwR | Status: COMPLETED', 'FRD-699A81CBA975F', '10.00', '10.00', 'Other', 'Pending', '0.00', 'fef440659b03da084b67d60dea45694b', '2026-02-21 22:10:51', '2026-02-21 22:10:51'),
(182, 48, 'SMS Wallet Recharge', 'TXNID: a2x1yxn1sx5gQyy2YoHxtbRfFE5fXkoQMbhPKHUV | Status: COMPLETED', 'REC-699B65BC4E205', '50.00', '50.00', 'Other', 'Pending', '0.00', '374413e33d0ac520693094dc24e9de1e', '2026-02-22 14:23:24', '2026-02-22 14:23:24'),
(183, 56, 'Hosting Order for: msf.com.bd', '{\"user_id\":228,\"domain\":\"msf.com.bd\",\"plan_id\":\"5\",\"domain_price\":0,\"hosting_price\":\"3600.00\",\"total_price\":3600,\"customer_name\":\"Sazzad\",\"customer_phone\":\"01954213731\",\"customer_address\":\"dhaka\",\"domain_type\":\"existing\",\"_payment_invoice_id\":\"ivXlXksTsEtX2UzoQEVvaqnbHcYaXXnK75qdTUmq\"}', 'INV-MWA3OJJY', '3600.00', '3600.00', 'Bkash Merchant', 'Active', '0.00', '72207628e4423717dc48045ed0dae404', '2026-02-23 10:05:19', '2026-02-23 10:06:06'),
(184, 56, 'Hosting Order for: msf.com.bd', '{\"user_id\":228,\"domain\":\"msf.com.bd\",\"plan_id\":\"3\",\"domain_price\":0,\"hosting_price\":\"1900.00\",\"total_price\":1900,\"customer_name\":\"Sazzad\",\"customer_phone\":\"01954213731\",\"customer_address\":\"dhaka\",\"domain_type\":\"existing\",\"_payment_invoice_id\":\"hvE6vhh1XK2PNZEmCGj5WDeLxneqUDbVvXGwzoox\"}', 'INV-EPGPBQHP', '1900.00', '1900.00', 'Bkash Merchant', 'Active', '0.00', '6d29249f0697a2d49967aeb4fbc3ef4e', '2026-02-23 10:31:56', '2026-02-23 10:32:12');

-- --------------------------------------------------------

--
-- Table structure for table `portfolios`
--

CREATE TABLE `portfolios` (
  `id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `title` varchar(191) NOT NULL,
  `photo` varchar(191) NOT NULL,
  `url` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `portfolios`
--

INSERT INTO `portfolios` (`id`, `category_id`, `title`, `photo`, `url`, `created_at`, `updated_at`) VALUES
(1, 3, 'ই বই বিতান', '1766476853eboibitan.jpg', 'https://eboibitan.com', '2025-12-20 11:07:47', '2025-12-23 02:00:53'),
(2, 3, 'Bapjan.com', '1766476898bapjan.jpg', 'https://bapjan.com/', '2025-12-20 11:09:00', '2025-12-23 02:01:38'),
(4, 3, 'SJUS', '1766476939sjus.jpg', 'https://sjus.org.bd/', '2025-12-20 11:11:26', '2025-12-23 02:02:19'),
(5, 3, 'স্বাধীন একাত্তর', '1766476992shadinek.jpg', 'https://shadinekattor.news', '2025-12-20 11:12:05', '2025-12-23 02:03:12'),
(6, 3, 'Quick Pharma', '1766477053gro.jpg', 'https://quickpharma.com.bd/', '2025-12-20 11:12:36', '2025-12-23 02:04:13'),
(7, 3, 'Nabanno BD', '1766477105nobanno.jpg', 'https://nabannobd.com', '2025-12-20 11:13:08', '2025-12-23 02:05:05'),
(8, 3, 'Astha Online Shop', '17664771611.jpg', 'https://asthaonlinnebd.shop/', '2025-12-20 11:13:41', '2025-12-23 02:06:01'),
(9, 3, 'ফাকল পুলিশ লাইন্স স্কুল অ্যান্ড কলেজ', '1766477223phakal.jpg', 'https://phakal.edu.bd/', '2025-12-20 11:17:54', '2025-12-23 02:07:03');

-- --------------------------------------------------------

--
-- Table structure for table `portfolio_categories`
--

CREATE TABLE `portfolio_categories` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `slug` varchar(191) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `portfolio_categories`
--

INSERT INTO `portfolio_categories` (`id`, `name`, `slug`) VALUES
(3, 'ওয়েব ডিজান', 'web-dijan'),
(4, 'সফটওয়্যার ডেভেলোপমেন্ট', 'sftwzar-development'),
(5, 'এসইও', 'esioo');

-- --------------------------------------------------------

--
-- Table structure for table `pricing_plans`
--

CREATE TABLE `pricing_plans` (
  `id` int(11) NOT NULL,
  `title` varchar(191) NOT NULL,
  `price` varchar(100) NOT NULL,
  `currency` varchar(10) DEFAULT '৳',
  `duration` varchar(100) DEFAULT 'এককালীন পেমেন্ট',
  `features` text NOT NULL,
  `is_featured` tinyint(1) DEFAULT 0,
  `order_link` varchar(191) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pricing_plans`
--

INSERT INTO `pricing_plans` (`id`, `title`, `price`, `currency`, `duration`, `features`, `is_featured`, `order_link`) VALUES
(1, 'স্টার্টার', '৩৫০০', '৳', 'এককালীন পেমেন্ট', '১ পেজের ল্যান্ডিং পেজ,মোবাইল ফ্রেন্ডলি ডিজাইন,১০ জিবি ফাস্ট হোস্টিং,১ বছরের ডোমেইন ফ্রি,পেমেন্ট গেটওয়ে,এসইও অপ্টিমাইজেশন', 0, 'https://wa.me/8801849832178?text=Hello! আমি স্টার্টার প্যাকেজটি নিতে চাই।'),
(2, 'উদ্যোক্তা', '৮০০০', '৳', 'এককালীন পেমেন্ট', '৫ পেজের ডায়নামিক ওয়েবসাইট,প্রিমিয়াম ডিজাইন,আনলিমিটেড হোস্টিং স্পেস,ফ্রি .com ডোমেইন,সোশ্যাল মিডিয়া চ্যাট বট,১ মাসের ফ্রি সাপোর্ট', 1, 'https://wa.me/8801849832178?text=Hello! আমি উদ্যোক্তা প্যাকেজটি নিতে চাই।'),
(4, 'বিজনেস প্রো', '১৮৫০০', '৳', 'এককালীন পেমেন্ট', 'ফুল ই-কমার্স সলিউশন,ইনভেন্টরি ম্যানেজমেন্ট,পেমেন্ট গেটওয়ে (বিকাশ/নগদ),অন-পেজ এসইও (SEO),ফেসবুক পিক্সেল সেটআপ,৬ মাসের ফ্রি মেইনটেনেন্স', 0, 'https://wa.me/8801849832178?text=Hello! আমি বিজনেস প্রো প্যাকেজটি নিতে চাই।');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `photo` varchar(255) NOT NULL,
  `price` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `details` longtext DEFAULT NULL,
  `demo_link` varchar(255) DEFAULT NULL,
  `purchase_link` varchar(255) DEFAULT NULL,
  `status` tinyint(1) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_keyword` text DEFAULT NULL,
  `meta_description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `slug`, `photo`, `price`, `description`, `details`, `demo_link`, `purchase_link`, `status`, `created_at`, `updated_at`, `meta_title`, `meta_keyword`, `meta_description`) VALUES
(2, 'NGO 1 Laravel Script', 'ngo-1-laravel-script', '1766474290_ngo1.jpg', '10000', '\"NGO 1 হলো লারাভেল ফ্রেমওয়ার্কে তৈরি একটি আধুনিক চ্যারিটি ও ডোনেশন ম্যানেজমেন্ট স্ক্রিপ্ট। এটি এনজিও, ফাউন্ডেশন এবং ফান্ডরেইজিং ক্যাম্পেইনের জন্য একটি পূর্ণাঙ্গ সমাধান, যেখানে রয়েছে অটোমেটেড পেমেন্ট গেটওয়ে, ইভেন্ট ম্যানেজমেন্ট এবং ভলান্টিয়ার সিস্টেম।\"', '<h1><strong>NGO 1 - লারাভেল চ্যারিটি ও ফান্ডরেইজিং প্ল্যাটফর্ম</strong></h1>\r\n\r\n<p>NGO 1 হলো একটি শক্তিশালী এবং রেসপনসিভ লারাভেল স্ক্রিপ্ট যা বিশেষভাবে অলাভজনক সংস্থা (NGO), চ্যারিটি ফাউন্ডেশন এবং ক্রাউডফান্ডিং ক্যাম্পেইনের জন্য ডিজাইন করা হয়েছে। এটি ব্যবহার করে খুব সহজেই ডোনেশন সংগ্রহ এবং সামাজিক কার্যক্রম পরিচালনা করা সম্ভব।</p>\r\n\r\n<h2><u><strong>মূল ফিচারসমূহ:</strong></u></h2>\r\n\r\n<ul>\r\n	<li>ডায়নামিক ক্যাম্পেইন: আনলিমিটেড ফান্ডরেইজিং ক্যাম্পেইন তৈরি ও ম্যানেজ করার সুবিধা।</li>\r\n	<li>ডোনেশন সিস্টেম: দেশি-বিদেশি পেমেন্ট গেটওয়ে ইন্টিগ্রেশন এবং ডোনেশন হিস্ট্রি ট্র্যাকিং।</li>\r\n	<li>ইভেন্ট ম্যানেজমেন্ট: ইভেন্ট শিডিউল, টিকিট বুকিং এবং বিস্তারিত দেখানোর ব্যবস্থা।</li>\r\n	<li>ভলান্টিয়ার মডিউল: ভলান্টিয়ার রেজিস্ট্রেশন এবং ম্যানেজমেন্ট সিস্টেম।</li>\r\n	<li>এসইও ফ্রেন্ডলি: অটোমেটিক মেটা ট্যাগ জেনারেশন এবং এসইও অপ্টিমাইজড কোড।</li>\r\n	<li>আধুনিক ডিজাইন: ১০০% রেসপনসিভ এবং ইউজার-ফ্রেন্ডলি ইন্টারফেস।</li>\r\n</ul>\r\n\r\n<p>NGO 1 is a comprehensive Laravel-based solution designed for NGOs, non-profit organizations, and fundraising platforms. It comes with a robust donation system, campaign management, event scheduling, and volunteer registration modules. Built with performance and SEO in mind, NGO 1 ensures a seamless experience for donors and administrators alike.&nbsp;</p>', 'https://ngo1.creativedesign.com.bd/', 'https://wa.me/8801849832178?text=Hello! NGO 1 Laravel Script নিতে চাই', 1, '2025-12-22 15:21:52', '2025-12-23 06:42:33', 'NGO 1 Laravel Script', 'NGO 1, Laravel Script, Charity Script, Donation Management, Fundraising Platform, Non-Profit Website, NGO Software, Crowdfunding Script, Volunteer Management, Event System, PHP Script, এনজিও স্ক্রিপ্ট, চ্যারিটি ওয়েবসাইট, ডোনেশন সফটওয়্যার, লারাভেল প্রজেক্ট', '\"NGO 1 হলো লারাভেল ফ্রেমওয়ার্কে তৈরি একটি আধুনিক চ্যারিটি ও ডোনেশন ম্যানেজমেন্ট স্ক্রিপ্ট। এটি এনজিও, ফাউন্ডেশন এবং ফান্ডরেইজিং ক্যাম্পেইনের জন্য একটি পূর্ণাঙ্গ সমাধান, যেখানে রয়েছে অটোমেটেড পেমেন্ট গেটওয়ে, ইভেন্ট ম্যানেজমেন্ট এবং ভলান্টিয়ার সিস্টেম।\"'),
(3, 'News 24 Professional Laravel Newsprotal Script', 'news-24-professional-laravel-newsprotal-script', '1766474627_news24.jpg', '10500', '\"News 24 হলো লারাভেল ফ্রেমওয়ার্কে তৈরি একটি অত্যাধুনিক এবং সুপার ফাস্ট নিউজ পোর্টাল স্ক্রিপ্ট। এটি অনলাইন সংবাদপত্র, ম্যাগাজিন এবং ব্লগিং সাইটের জন্য একটি পূর্ণাঙ্গ সমাধান। এতে রয়েছে রেসপনসিভ ডিজাইন, শক্তিশালী অ্যাডমিন প্যানেল, অটোমেটেড এসইও এবং আনলিমিটেড অ্যাড ম্যানেজমেন্ট সুবিধা।\"', '<h1><strong>News 24 - প্রফেশনাল লারাভেল নিউজ পোর্টাল ও ম্যাগাজিন স্ক্রিপ্ট</strong></h1>\r\n\r\n<p>বর্তমান সময়ের ডিজিটাল সংবাদপত্রের চাহিদা পূরণ করতে <strong>News 24</strong> হলো একটি চমৎকার এবং শক্তিশালী সিএমএস (CMS)। এটি বিশ্বের সবচেয়ে জনপ্রিয় পিএইচপি ফ্রেমওয়ার্ক <strong>Laravel</strong> দিয়ে তৈরি করা হয়েছে, যা আপনার ওয়েবসাইটকে দিবে সর্বোচ্চ নিরাপত্তা এবং দ্রুত লোডিং স্পিড। কোনো কোডিং জ্ঞান ছাড়াই আপনি এই স্ক্রিপ্ট ব্যবহার করে একটি প্রফেশনাল নিউজ পোর্টাল বা ম্যাগাজিন ওয়েবসাইট পরিচালনা করতে পারবেন।</p>\r\n\r\n<h2><strong>মূল ফিচারসমূহ:</strong></h2>\r\n\r\n<ul>\r\n	<li>\r\n	<p><strong>লেটেস্ট লারাভেল ফ্রেমওয়ার্ক:</strong> সর্বোচ্চ নিরাপত্তা এবং পারফরম্যান্স নিশ্চিত করতে আধুনিক প্রযুক্তির ব্যবহার।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>১০০% রেসপনসিভ ডিজাইন:</strong> মোবাইল, ট্যাব এবং ডেস্কটপ&mdash;সকল ডিভাইসে চমৎকারভাবে প্রদর্শন করে।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>শক্তিশালী অ্যাডমিন প্যানেল:</strong> খুব সহজেই সংবাদ আপলোড, এডিট এবং ডিলিট করার ব্যবস্থা।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>মাল্টি-লেভেল ইউজার:</strong> অ্যাডমিন, এডিটর, রিপোর্টার এবং মডারেটর রোল ম্যানেজমেন্ট সিস্টেম।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>ব্রেকিং নিউজ সিস্টেম:</strong> হোমপেজে স্ক্রলিং ব্রেকিং নিউজ দেখানোর সুবিধা।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>মাল্টিমিডিয়া সাপোর্ট:</strong> ভিডিও গ্যালারি (YouTube/Vimeo), ফটো গ্যালারি এবং অডিও পোডকাস্ট যুক্ত করার অপশন।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>অ্যাডভারটাইজমেন্ট সিস্টেম:</strong> গুগল অ্যাডসেন্স বা কাস্টম ব্যানার অ্যাড বসানোর জন্য ডায়নামিক স্পেস।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>এসইও অপ্টিমাইজড:</strong> অটোমেটিক মেটা ট্যাগ জেনারেশন এবং স্কিমা মার্কআপ সাপোর্ট, যা গুগলে র&zwj;্যাংক করতে সাহায্য করে।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>সোশ্যাল শেয়ারিং:</strong> ফেসবুক, হোয়াটসঅ্যাপ, টুইটারসহ বিভিন্ন মাধ্যমে এক ক্লিকে সংবাদ শেয়ার করার সুবিধা।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>ডার্ক ও লাইট মোড:</strong> পাঠকদের সুবিধার জন্য আধুনিক ডার্ক মোড অপশন।</p>\r\n	</li>\r\n</ul>\r\n\r\n<p>News 24 ব্যবহার করে আজই আপনার স্বপ্নের অনলাইন নিউজ পোর্টাল চালু করুন!</p>', 'https://news2.creativedesign.com.bd/', 'https://wa.me/8801849832178?text=Hello! News 24 Professional Laravel Newsprotal Script নিতে চাই', 1, '2025-12-22 15:25:30', '2025-12-23 06:43:06', 'News 24 Professional Laravel Newsprotal Script', 'ews 24, Laravel News Script, News Portal CMS, Newspaper Script, Online Magazine, PHP News Script, Bangla News Portal, Laravel Newspaper, Responsive News Theme, SEO Friendly News Script, News Agency Website, News Website Source Code, লারাভেল নিউজ স্ক্রিপ্ট, অনলাইন নিউজ পোর্টাল, নিউজপেপার থিম', '\"News 24 হলো লারাভেল ফ্রেমওয়ার্কে তৈরি একটি অত্যাধুনিক এবং সুপার ফাস্ট নিউজ পোর্টাল স্ক্রিপ্ট। এটি অনলাইন সংবাদপত্র, ম্যাগাজিন এবং ব্লগিং সাইটের জন্য একটি পূর্ণাঙ্গ সমাধান। এতে রয়েছে রেসপনসিভ ডিজাইন, শক্তিশালী অ্যাডমিন প্যানেল, অটোমেটেড এসইও এবং আনলিমিটেড অ্যাড ম্যানেজমেন্ট সুবিধা।\"'),
(4, 'Songbad 71 Laravel Bangla Professional Newsprotal', 'songbad-71-laravel-bangla-professional-newsprotal', '1766474840_songbad71.jpg', '10500', '\"Songbad 71 হলো বাংলা সংবাদপত্রের জন্য বিশেষভাবে তৈরি একটি প্রফেশনাল লারাভেল নিউজ পোর্টাল স্ক্রিপ্ট। এটি সম্পূর্ণ ডায়নামিক, রেসপনসিভ এবং এসইও ফ্রেন্ডলি, যা আপনার অনলাইন নিউজ পোর্টালকে দিবে এক নতুন মাত্রা। এতে রয়েছে সহজ বাংলা টাইপিং সুবিধা, ভিডিও গ্যালারি এবং শক্তিশালী অ্যাড ম্যানেজমেন্ট সিস্টেম।\"', '<h1><strong>Songbad 71 - লারাভেল বাংলা প্রফেশনাল নিউজ পোর্টাল স্ক্রিপ্ট</strong></h1>\r\n\r\n<p>আপনি কি একটি আধুনিক এবং দ্রুতগতির বাংলা অনলাইন নিউজ পোর্টাল চালু করতে চাচ্ছেন? <strong>Songbad 71</strong> হতে পারে আপনার সেরা পছন্দ। এটি বিশ্বের অন্যতম জনপ্রিয় পিএইচপি ফ্রেমওয়ার্ক <strong>Laravel</strong> দিয়ে তৈরি, যা আপনার ওয়েবসাইটের নিরাপত্তা এবং সুপার ফাস্ট লোডিং স্পিড নিশ্চিত করে। এই স্ক্রিপ্টটি এমনভাবে ডিজাইন করা হয়েছে যাতে কোনো কোডিং জ্ঞান ছাড়াই একজন অ্যাডমিন খুব সহজে সংবাদ প্রকাশ এবং পরিচালনা করতে পারেন।</p>\r\n\r\n<h2><strong>মূল ফিচারসমূহ:</strong></h2>\r\n\r\n<ul>\r\n	<li>\r\n	<p><strong>বাংলা ফন্ট সাপোর্ট:</strong> ইউনিকোড সাপোর্টেড, তাই বাংলা ফন্ট ভেঙে যাওয়ার কোনো ভয় নেই।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>আধুনিক টেকনোলজি:</strong> লারাভেল (Laravel) ফ্রেমওয়ার্ক ও বুটস্ট্র্যাপ দিয়ে তৈরি।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>অ্যাডভান্সড অ্যাডমিন প্যানেল:</strong> ক্যাটাগরি, সাব-ক্যাটাগরি, ট্যাগ এবং সংবাদ ম্যানেজ করার সহজ ড্যাশবোর্ড।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>মাল্টিমিডিয়া সাপোর্ট:</strong> খবরের সাথে ফিচার ইমেজ, ভিডিও (YouTube) এবং ফটো গ্যালারি যুক্ত করার সুবিধা।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>আর্কাইভ সিস্টেম:</strong> তারিখ অনুযায়ী পুরনো খবর খুঁজে বের করার স্মার্ট আর্কাইভ অপশন।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>মনিটাইজেশন:</strong> গুগল অ্যাডসেন্স বা লোকাল বিজ্ঞাপনের জন্য নির্দিষ্ট অ্যাড স্পেস।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>সোশ্যাল মিডিয়া ইন্টিগ্রেশন:</strong> ফেসবুক, হোয়াটসঅ্যাপ এবং টুইটারে অটোমেটিক শেয়ার অপশন।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>ভোট বা পোলিং সিস্টেম:</strong> পাঠকদের মতামত নেওয়ার জন্য অনলাইন ভোটিং ব্যবস্থা।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>এসইও অপ্টিমাইজড:</strong> সার্চ ইঞ্জিনে দ্রুত র&zwj;্যাংক করার জন্য অটোমেটিক মেটা ট্যাগ জেনারেশন।</p>\r\n	</li>\r\n</ul>\r\n\r\n<p><strong>Songbad 71</strong> ব্যবহার করে আজই আপনার নিজস্ব নিউজ পোর্টাল তৈরি করুন এবং ডিজিটাল সংবাদমাধ্যমে নিজের অবস্থান শক্ত করুন।</p>', 'https://www.news1.creativedesign.com.bd/', 'https://wa.me/8801849832178?text=Hello! Songbad 71 Laravel Bangla Professional Newsprotal নিতে চাই', 1, '2025-12-22 15:29:23', '2025-12-23 06:43:36', 'Songbad 71 Laravel Bangla Professional Newsprotal', 'Songbad 71, Laravel Bangla News Script, Bangla News Portal, Online Newspaper Script, BD News Portal, Laravel News CMS, PHP News Script, Newspaper Theme, Bangla Khobor Script, Responsive News Site, Songbad 71 Script, লারাভেল নিউজ স্ক্রিপ্ট, বাংলা নিউজ পোর্টাল, অনলাইন পত্রিকা ডিজাইন', '\"Songbad 71 হলো বাংলা সংবাদপত্রের জন্য বিশেষভাবে তৈরি একটি প্রফেশনাল লারাভেল নিউজ পোর্টাল স্ক্রিপ্ট। এটি সম্পূর্ণ ডায়নামিক, রেসপনসিভ এবং এসইও ফ্রেন্ডলি, যা আপনার অনলাইন নিউজ পোর্টালকে দিবে এক নতুন মাত্রা। এতে রয়েছে সহজ বাংলা টাইপিং সুবিধা, ভিডিও গ্যালারি এবং শক্তিশালী অ্যাড ম্যানেজমেন্ট সিস্টেম।\"'),
(5, 'Songbad 52 Professional Laravel Newsprotal Script', 'songbad-52-professional-laravel-newsprotal-script', '1768568812_1766475634_news52.jpg', '10500', '\"Songbad 52 হলো লারাভেল ফ্রেমওয়ার্কে তৈরি একটি আধুনিক ও শক্তিশালী নিউজ পোর্টাল স্ক্রিপ্ট। এটি বিশেষ করে প্রফেশনাল মিডিয়া হাউস এবং অনলাইন সংবাদপত্রের জন্য ডিজাইন করা হয়েছে। এতে রয়েছে সুপার ফাস্ট লোডিং স্পিড, এসইও ফ্রেন্ডলি স্ট্রাকচার, অটোমেটিক ব্রেকিং নিউজ এবং অ্যাডভান্সড অ্যাডভারটাইজমেন্ট সিস্টেম।\"', '<h1><strong>Songbad 52 - প্রফেশনাল লারাভেল নিউজ পোর্টাল সলিউশন</strong></h1>\r\n\r\n<p>ডিজিটাল সংবাদমাধ্যমের এই যুগে <strong>Songbad 52</strong> আপনাকে দিচ্ছে একটি পূর্ণাঙ্গ এবং নিরাপদ নিউজ পোর্টাল তৈরির সুযোগ। বিশ্বের সবচেয়ে জনপ্রিয় ও সিকিউর ফ্রেমওয়ার্ক <strong>Laravel</strong> দিয়ে তৈরি এই স্ক্রিপ্টটি হ্যাকিং প্রতিরোধক এবং হাই-ট্রাফিক হ্যান্ডেল করতে সক্ষম। এটি এমনভাবে অপ্টিমাইজ করা হয়েছে যেন পাঠকরা যেকোনো ডিভাইস (মোবাইল, ট্যাব, ডেস্কটপ) থেকে স্বাচ্ছন্দ্যে খবর পড়তে পারেন।</p>\r\n\r\n<h2><strong>মূল ফিচারসমূহ:</strong></h2>\r\n\r\n<ul>\r\n	<li>\r\n	<p><strong>প্রফেশনাল ডিজাইন:</strong> আন্তর্জাতিক মানের ইউজার ইন্টারফেস (UI) যা পাঠকদের আকৃষ্ট করে।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>শক্তিশালী নিরাপত্তা:</strong> লারাভেল সিকিউরিটি ফিচার ব্যবহার করায় সাইট থাকে সুরক্ষিত।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>সহজ অ্যাডমিন প্যানেল:</strong> ড্র্যাগ-এন্ড-ড্রপ এবং ইউজার-ফ্রেন্ডলি ড্যাশবোর্ডের মাধ্যমে খুব সহজে সংবাদ আপলোড ও এডিট করা যায়।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>মনিটাইজেশন (Ads):</strong> গুগল অ্যাডসেন্স এবং কাস্টম বিজ্ঞাপনের জন্য নির্দিষ্ট জায়গা, যা আপনার আয় বাড়াতে সাহায্য করবে।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>মাল্টিমিডিয়া গ্যালারি:</strong> খবরের সাথে ভিডিও, অডিও এবং হাই-কোয়ালিটি ইমেজ গ্যালারি যুক্ত করার সুবিধা।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>রিপোর্টার প্যানেল:</strong> সংবাদদাতাদের জন্য আলাদা লগইন এবং সংবাদ পাঠানোর ব্যবস্থা।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>লাইভ টিভি ও স্ট্রিমিং:</strong> ইউটিউব বা ফেসবুক লাইভ ভিডিও এম্বেড করার সুবিধা।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>এসইও অপ্টিমাইজড:</strong> সার্চ ইঞ্জিনে দ্রুত র&zwj;্যাংক করার জন্য অটোমেটিক মেটা ট্যাগ এবং স্কিমা মার্কআপ।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>সোশ্যাল শেয়ার:</strong> এক ক্লিকে ফেসবুক, হোয়াটসঅ্যাপ, টুইটার এবং লিঙ্কডিনে সংবাদ শেয়ার করার অপশন।</p>\r\n	</li>\r\n</ul>\r\n\r\n<p>আপনার অনলাইন সংবাদপত্রের যাত্রা শুরু হোক <strong>Songbad 52</strong>-এর সাথে, যা আপনাকে দেবে প্রযুক্তিগত উৎকর্ষতা এবং আস্থার নিশ্চয়তা।</p>', 'https://news3.creativedesign.com.bd/', 'https://wa.me/8801849832178?text=Hello! Songbad 52 Professional Laravel Newsprotal Script নিতে চাই', 1, '2025-12-22 15:33:31', '2026-01-16 07:06:52', 'Songbad 52 Professional Laravel Newsprotal Script', 'Songbad 52, Laravel News Script, Professional News Portal, Bangla Newspaper Script, Online News CMS, PHP News Script, BD News Portal, Newspaper Theme, Media House Script, Responsive News Site, Magazine Script, সংবাদ ৫২, লারাভেল নিউজ স্ক্রিপ্ট, বাংলা নিউজ পোর্টাল, অনলাইন পত্রিকা', '\"Songbad 52 হলো লারাভেল ফ্রেমওয়ার্কে তৈরি একটি আধুনিক ও শক্তিশালী নিউজ পোর্টাল স্ক্রিপ্ট। এটি বিশেষ করে প্রফেশনাল মিডিয়া হাউস এবং অনলাইন সংবাদপত্রের জন্য ডিজাইন করা হয়েছে। এতে রয়েছে সুপার ফাস্ট লোডিং স্পিড, এসইও ফ্রেন্ডলি স্ট্রাকচার, অটোমেটিক ব্রেকিং নিউজ এবং অ্যাডভান্সড অ্যাডভারটাইজমেন্ট সিস্টেম।\"'),
(6, 'Songbad 72 Professional Laravel Newsprotal Script', 'songbad-72-professional-laravel-newsprotal-script', '1766475808_songbad-72.jpg', '10500', '\"Songbad 72 হলো লারাভেল ফ্রেমওয়ার্কে তৈরি একটি আল্ট্রা-মডার্ন নিউজ পোর্টাল স্ক্রিপ্ট। এটি বিশেষভাবে হাই-ট্রাফিক নিউজ সাইট এবং প্রফেশনাল অনলাইন পত্রিকার জন্য ডিজাইন করা হয়েছে। এতে রয়েছে ১০০% রেসপনসিভ ডিজাইন, অটোমেটিক এসইও ফিচার এবং হ্যাকিং প্রতিরোধক শক্তিশালী নিরাপত্তা ব্যবস্থা।\"', '<h1><strong>Songbad 72 - লারাভেল প্রফেশনাল অনলাইন নিউজপেপার সলিউশন</strong></h1>\r\n\r\n<p>বর্তমান বিশ্বের সাথে তাল মিলিয়ে একটি স্মার্ট এবং দ্রুতগতির নিউজ পোর্টাল তৈরি করতে <strong>Songbad 72</strong> আপনার জন্য সেরা পছন্দ। এটি বিশ্বের সবচেয়ে জনপ্রিয় ও নিরাপদ পিএইচপি ফ্রেমওয়ার্ক <strong>Laravel</strong> দিয়ে তৈরি, যা আপনার ওয়েবসাইটকে সুপার ফাস্ট এবং সুরক্ষিত রাখে। এই স্ক্রিপ্টটি এমনভাবে কোডিং করা হয়েছে যেন টেকনিক্যাল জ্ঞান ছাড়াই একজন অ্যাডমিন বা এডিটর খুব সহজে সংবাদ প্রকাশ এবং ওয়েবসাইট পরিচালনা করতে পারেন।</p>\r\n\r\n<h2><strong>মূল ফিচারসমূহ:</strong></h2>\r\n\r\n<ul>\r\n	<li>\r\n	<p><strong>স্মার্ট ইউজার ইন্টারফেস:</strong> পাঠকদের সুবিধার্থে ক্লিন এবং মডার্ন লেআউট, যা চোখের জন্য আরামদায়ক।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>শক্তিশালী অ্যাডমিন প্যানেল:</strong> খুব সহজেই সংবাদ, ক্যাটাগরি, মেনু এবং বিজ্ঞাপন নিয়ন্ত্রণ করার ড্যাশবোর্ড।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>রোল পারমিশন সিস্টেম:</strong> অ্যাডমিন, এডিটর, মডারেটর এবং সংবাদদাতাদের জন্য আলাদা আলাদা অ্যাক্সেস লেভেল।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>অ্যাডভারটাইজমেন্ট ফ্রেন্ডলি:</strong> গুগল অ্যাডসেন্স বা কাস্টম ব্যানারের জন্য হেডার, সাইডবার এবং নিউজের মাঝে বিজ্ঞাপনের জায়গা।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>মাল্টিমিডিয়া সাপোর্ট:</strong> সংবাদের সাথে ইউটিউব ভিডিও, অডিও ক্লিপ এবং হাই-রেজুলেশন ফটো গ্যালারি যুক্ত করার সুবিধা।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>আর্কাইভ ও সার্চ:</strong> তারিখ বা কিওয়ার্ড দিয়ে খুব সহজেই পুরনো সংবাদ খুঁজে বের করার অ্যাডভান্সড সার্চ অপশন।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>সোশ্যাল মিডিয়া অটো শেয়ার:</strong> সংবাদ প্রকাশের সাথে সাথেই সোশ্যাল মিডিয়ায় শেয়ার করার অপশন।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>এসইও অপ্টিমাইজড:</strong> গুগল নিউজ এবং সার্চ ইঞ্জিনে দ্রুত র&zwj;্যাংক করার জন্য অটোমেটিক মেটা ট্যাগ, সাইটম্যাপ এবং স্কিমা সাপোর্ট।</p>\r\n	</li>\r\n</ul>\r\n\r\n<p>আপনার অনলাইন পত্রিকার বিশ্বাসযোগ্যতা এবং জনপ্রিয়তা বাড়াতে আজই বেছে নিন <strong>Songbad 72</strong>।</p>', 'https://www.news5.creativedesign.com.bd/', 'https://wa.me/8801849832178?text=Hello! Songbad 72 Professional Laravel Newsprotal Script নিতে চাই', 1, '2025-12-22 15:38:33', '2025-12-23 06:44:28', 'Songbad 72 Professional Laravel Newsprotal Script', 'Songbad 72, Laravel News Script, Professional Newspaper, Bangla News Portal Script, Online News CMS, Secure News Script, BD News Site, PHP News Theme, Media Script, Responsive News Portal, Songbad 72 CMS, সংবাদ ৭২, লারাভেল নিউজ স্ক্রিপ্ট, বাংলা নিউজ পোর্টাল, অনলাইন পত্রিকা ডিজাইন', '\"Songbad 72 হলো লারাভেল ফ্রেমওয়ার্কে তৈরি একটি আল্ট্রা-মডার্ন নিউজ পোর্টাল স্ক্রিপ্ট। এটি বিশেষভাবে হাই-ট্রাফিক নিউজ সাইট এবং প্রফেশনাল অনলাইন পত্রিকার জন্য ডিজাইন করা হয়েছে। এতে রয়েছে ১০০% রেসপনসিভ ডিজাইন, অটোমেটিক এসইও ফিচার এবং হ্যাকিং প্রতিরোধক শক্তিশালী নিরাপত্তা ব্যবস্থা।\"'),
(7, 'Kalbela Clone Laravel Newsprotal Script', 'kalbela-clone-laravel-newsprotal-script', '1766475971_kalbela.jpg', '10500', '\"Kalbela Clone হলো জনপ্রিয় দৈনিক \'কালবেলা\' পত্রিকার আদলে তৈরি একটি প্রিমিয়াম লারাভেল নিউজ পোর্টাল স্ক্রিপ্ট। আপনার নিউজ পোর্টালকে একটি প্রফেশনাল এবং ব্র্যান্ডেড লুক দিতে এতে রয়েছে হুবহু কালবেলার মতো মডার্ন ডিজাইন, সুপার ফাস্ট লোডিং স্পিড এবং শক্তিশালী অ্যাডমিন প্যানেল।\"', '<h1><strong>Kalbela Clone - দৈনিক কালবেলার আদলে লারাভেল নিউজ পোর্টাল</strong></h1>\r\n\r\n<p>আপনি কি জনপ্রিয় দৈনিক কালবেলা পত্রিকার ডিজাইনে নিজের একটি নিউজ পোর্টাল তৈরি করতে চান? <strong>Kalbela Clone</strong> স্ক্রিপ্টটি ঠিক সেই চাহিদাই পূরণ করবে। এটি বিশ্বের সবচেয়ে সিকিউর ফ্রেমওয়ার্ক <strong>Laravel</strong> দিয়ে তৈরি, যা হুবহু মেইনস্ট্রিম মিডিয়ার মতো লুক এবং ফিল দেয়।</p>\r\n\r\n<p>এই স্ক্রিপ্টটি এমনভাবে অপ্টিমাইজ করা হয়েছে যে, প্রচুর ট্রাফিক আসলেও সাইট স্লো হবে না। এর ক্লিন এবং গোছানো লেআউট পাঠকদের দীর্ঘক্ষণ সাইটে ধরে রাখতে সাহায্য করে।</p>\r\n\r\n<h2><strong>মূল ফিচারসমূহ:</strong></h2>\r\n\r\n<ul>\r\n	<li>\r\n	<p><strong>প্রিমিয়াম ক্লোন ডিজাইন:</strong> কালবেলা পত্রিকার কালার কম্বিনেশন এবং লেআউট ফলো করে তৈরি করা দৃষ্টিনন্দন ডিজাইন।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>সুপার ফাস্ট পারফরম্যান্স:</strong> লারাভেল এবং অপ্টিমাইজড ডাটাবেস কোয়েরি ব্যবহারের ফলে সাইট লোড হয় নিমিষেই।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>অ্যাডভান্সড ক্যাটাগরি লেআউট:</strong> রাজনীতি, খেলাধুলা, বিনোদন বা আন্তর্জাতিক খবরের জন্য আলাদা আলাদা সেকশন ডিজাইন।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>ব্রেকিং নিউজ ও স্ক্রল:</strong> হেডলাইন এবং ব্রেকিং নিউজ হাইলাইট করার ডায়নামিক অপশন।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>মাল্টিমিডিয়া ইন্টিগ্রেশন:</strong> খবরের ভেতরে ইউটিউব ভিডিও, ফেসবুক ভিডিও এবং হাই-কোয়ালিটি ইমেজ গ্যালারি।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>বিজ্ঞাপন ব্যবস্থাপনা:</strong> প্রিমিয়াম ডিজাইনের সাথে সামঞ্জস্যপূর্ণ অ্যাড প্লেসমেন্ট (গুগল অ্যাডসেন্স বা লোকাল অ্যাড)।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>ই-পেপার অপশন:</strong> প্রতিদিনের পত্রিকার পিডিএফ বা ইমেজ ভার্সন আপলোড করার সুবিধা (অপশনাল)।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>এসইও ও সোশ্যাল শেয়ার:</strong> প্রতিটি খবরের জন্য অটোমেটিক মেটা ট্যাগ জেনারেশন এবং সোশ্যাল মিডিয়ায় স্মার্ট শেয়ারিং প্রিভিউ।</p>\r\n	</li>\r\n</ul>\r\n\r\n<p>আপনার অনলাইন পত্রিকাকে একটি জাতীয় মানের রূপ দিতে আজই সংগ্রহ করুন <strong>Kalbela Clone</strong> স্ক্রিপ্ট।</p>', 'https://www.news4.creativedesign.com.bd/', 'https://wa.me/8801849832178?text=Hello! Kalbela Clone Laravel Newsprotal Script নিতে চাই', 1, '2025-12-22 15:42:40', '2025-12-23 06:44:50', 'Kalbela Clone Laravel Newsprotal Script', 'Kalbela Clone Script, Laravel Newspaper Theme, Kalbela Design Script, Bangla News Portal Clone, Premium News Script, Laravel News CMS, BD Newspaper Script, Online Khobor Script, Responsive News Portal, Newspaper Clone, কালবেলা ক্লোন স্ক্রিপ্ট, লারাভেল নিউজ পোর্টাল, বাংলা নিউজ থিম, অনলাইন পত্রিকা ডিজাইন', '\"Kalbela Clone হলো জনপ্রিয় দৈনিক \'কালবেলা\' পত্রিকার আদলে তৈরি একটি প্রিমিয়াম লারাভেল নিউজ পোর্টাল স্ক্রিপ্ট। আপনার নিউজ পোর্টালকে একটি প্রফেশনাল এবং ব্র্যান্ডেড...'),
(8, 'Pos 2 Shop Management Software (মুদিওয়ালা ৮.৯)', 'pos-2-shop-management-software-mudiwala-89', '1766476179_pos1.jpg', '8000', '\"Pos 2 (মুদিওয়ালা ৮.৯) হলো মুদি দোকান ও সুপার শপ পরিচালনার জন্য একটি পূর্ণাঙ্গ ইনভেন্টরি ও পজ (POS) সফটওয়্যার। এর মাধ্যমে হাজার হাজার পণ্যের স্টক, বেচাকেনা, লাভ-ক্ষতি এবং বাকির হিসাব খুব সহজেই রাখা যায়। সাথে রয়েছে বারকোড স্ক্যানার সাপোর্ট এবং ফাস্ট বিলিং সুবিধা।\"', '<h1><strong>Pos 2 Shop Management Software (মুদিওয়ালা ৮.৯) - ব্যবসার হিসাব এখন হাতের মুঠোয়</strong></h1>\r\n\r\n<p>একটি মুদি দোকান বা সুপার শপে হাজার হাজার আইটেম থাকে, যার হিসাব ম্যানুয়ালি রাখা প্রায় অসম্ভব। আপনার এই কঠিন কাজকে সহজ করতেই তৈরি করা হয়েছে <strong>Pos 2 (মুদিওয়ালা ৮.৯)</strong>। এটি একটি অফলাইন/অনলাইন বেসড সফটওয়্যার যা আপনার দোকানের প্রতিটি পণ্যের স্টক, মেয়াদোত্তীর্ণের তারিখ এবং দৈনিক বিক্রির হিসাব পুঙ্খানুপুঙ্খভাবে সংরক্ষণ করে।</p>\r\n\r\n<p>ভার্সন ৮.৯-এ যুক্ত করা হয়েছে আরও আধুনিক ফিচার, যা আপনার ব্যবসাকে করবে গতিশীল এবং স্বচ্ছ।</p>\r\n\r\n<h2><strong>মূল ফিচারসমূহ:</strong></h2>\r\n\r\n<ul>\r\n	<li>\r\n	<p><strong>সুপার ফাস্ট বিলিং:</strong> বারকোড স্ক্যানার বা নাম সার্চ করে কয়েক সেকেন্ডের মধ্যে কাস্টমারকে মেমো দেওয়ার সুবিধা।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>ইনভেন্টরি/স্টক ম্যানেজমেন্ট:</strong> কোন পণ্য কতটুকু আছে, কোনটি শেষ হয়ে যাচ্ছে (Low Stock Alert) এবং কোনটির মেয়াদ শেষ&mdash;সব জানা যাবে এক ক্লিকে।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>বাকির খাতা (Due Management):</strong> কাস্টমার ও সাপ্লায়ারের বাকির হিসাব রাখা এবং কালেকশন রিপোর্ট দেখার ব্যবস্থা।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>লাভ-ক্ষতির হিসাব:</strong> দিন, মাস বা বছর শেষে আপনার নিট লাভ কত হলো, তার অটোমেটিক রিপোর্ট।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>রিটার্ন পলিসি:</strong> পণ্য ফেরত বা পরিবর্তনের (Sales Return) সহজ ব্যবস্থা।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>মাল্টি-ইউজার:</strong> মালিক এবং সেলসম্যানের জন্য আলাদা লগইন এবং পারমিশন সিস্টেম।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>সাপ্লায়ার লেজার:</strong> মহাজন বা সাপ্লায়ারের সাথে লেনদেনের বিস্তারিত ইতিহাস।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>খরচের হিসাব:</strong> দোকান ভাড়া, বিদ্যুৎ বিল বা কর্মচারীর বেতনসহ অন্যান্য খরচের হিসাব রাখার মডিউল।</p>\r\n	</li>\r\n</ul>\r\n\r\n<p>আপনার মুদি দোকান বা রিটেইল শপকে ডিজিটালাইজ করতে আজই বেছে নিন <strong>Pos 2 (মুদিওয়ালা ৮.৯)</strong>।</p>', 'https://pos2.creativedesign.com.bd/', 'https://wa.me/8801849832178?text=Hello! Pos 2 Shop Management Software (মুদিওয়ালা ৮.৯) নিতে চাই', 1, '2025-12-22 15:47:12', '2025-12-23 06:45:12', 'Pos 2 Shop Management Software (মুদিওয়ালা ৮.৯)', 'Pos 2 Software, Mudiwala 8.9, Grocery Shop Management System, Super Shop Software, Point of Sale Script, Inventory Management, Retail POS, Billing Software, Mudi Dokan Software, Shop Management PHP Script, পজ সফটওয়্যার, মুদি দোকানের সফটওয়্যার, ইনভেন্টরি সিস্টেম, বিলিং সফটওয়্যার', '\"Pos 2 (মুদিওয়ালা ৮.৯) হলো মুদি দোকান ও সুপার শপ পরিচালনার জন্য একটি পূর্ণাঙ্গ ইনভেন্টরি ও পজ (POS) সফটওয়্যার। এর মাধ্যমে হাজার হাজার পণ্যের স্টক, বেচাকেনা, লাভ-ক্ষতি এবং বাকির হিসাব খুব সহজেই রাখা যায়। সাথে রয়েছে বারকোড স্ক্যানার সাপোর্ট এবং ফাস্ট বিলিং সুবিধা।\"'),
(9, 'Pos 1 Shop Management Software (মুদিওয়ালা ৮.৮)', 'pos-1-shop-management-software-mudiwala-88', '1766476336_pos2.jpg', '8000', '\"Pos 1 (মুদিওয়ালা ৮.৮) হলো মুদি দোকানের জন্য সবচেয়ে সহজ এবং ইউজার ফ্রেন্ডলি পজ (POS) সফটওয়্যার। কম্পিউটার সম্পর্কে খুব বেশি ধারণা না থাকলেও এটি ব্যবহার করে খুব দ্রুত মেমো তৈরি, দৈনিক বিক্রির হিসাব এবং কাস্টমারের বাকির খাতা মেইনটেইন করা সম্ভব।\"', '<h1><strong>Pos 1 Shop Management Software (মুদিওয়ালা ৮.৮) - মুদি দোকানের স্মার্ট সহকারী</strong></h1>\r\n\r\n<p>আপনি কি এখনো খাতা-কলমে দোকানের হিসাব রাখেন? হিসাবের গরমিল আর বাকির খাতা খুঁজতে খুঁজতে ক্লান্ত? আপনার এই সমস্যার সমাধানে আমরা নিয়ে এসেছি <strong>Pos 1 (মুদিওয়ালা ৮.৮)</strong>। এটি বিশেষভাবে ডিজাইন করা হয়েছে সেই সব দোকানদার ভাইদের জন্য যারা খুব জটিল সফটওয়্যার ব্যবহার করতে চান না, কিন্তু ব্যবসার সঠিক হিসাব রাখতে চান।</p>\r\n\r\n<p>এর ইন্টারফেস এতটাই সহজ যে, যেকোনো বয়সের মানুষ এটি অনায়াসেই চালাতে পারবেন। পণ্য কেনা থেকে শুরু করে বিক্রি এবং লাভ-ক্ষতির হিসাব&mdash;সব হবে এক ক্লিকে।</p>\r\n\r\n<h2><strong>মূল ফিচারসমূহ:</strong></h2>\r\n\r\n<ul>\r\n	<li>\r\n	<p><strong>সহজ বিলিং সিস্টেম:</strong> কাস্টমারকে আর লাইনে দাঁড়িয়ে থাকতে হবে না, খুব দ্রুত মেমো প্রিন্ট করার সুবিধা।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>স্টক বা ইনভেন্টরি:</strong> আপনার দোকানে কোন মাল কতটুকু আছে এবং কোনটি ফুরিয়ে যাচ্ছে, তা সফটওয়্যারই আপনাকে জানিয়ে দেবে।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>নির্ভুল বাকির খাতা:</strong> কাস্টমারের নাম বা মোবাইল নম্বর দিয়ে সার্চ করলেই পুরনো বাকির সব হিসাব সামনে চলে আসবে।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>সাপ্লায়ার ও পারচেজ:</strong> মহাজনের পাওনা এবং পণ্য ক্রয়ের বিস্তারিত ইতিহাস সংরক্ষণ।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>দৈনিক রিপোর্ট:</strong> দিন শেষে কত টাকা বিক্রি হলো, কত টাকা লাভ হলো এবং ক্যাশে কত টাকা আছে&mdash;সব অটোমেটিক রিপোর্ট।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>বারকোড ও নন-বারকোড:</strong> বারকোড স্ক্যানার দিয়ে অথবা পণ্যের নাম লিখেও বিক্রি করার সুবিধা।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>ডাটা ব্যাকআপ:</strong> আপনার মূল্যবান হিসাব যেন হারিয়ে না যায়, সেজন্য রয়েছে সহজ ব্যাকআপ সিস্টেম।</p>\r\n	</li>\r\n</ul>\r\n\r\n<p>আপনার ব্যবসাকে স্মার্ট এবং ঝামেলামুক্ত করতে আজই ব্যবহার শুরু করুন <strong>Pos 1 (মুদিওয়ালা ৮.৮)</strong>।</p>', 'https://pos1.creativedesign.com.bd/', 'https://wa.me/8801849832178?text=Hello! Pos 1 Shop Management Software (মুদিওয়ালা ৮.৮) নিতে চাই', 1, '2025-12-22 15:50:42', '2025-12-23 06:45:41', 'Pos 1 Shop Management Software (মুদিওয়ালা ৮.৮)', 'Pos 1 Software, Mudiwala 8.8, Grocery Shop Software, Simple POS System, Shop Management Script, Inventory Software, Retail Billing System, Mudi Dokan Hisab, POS 1 Script, পজ সফটওয়্যার, মুদিওয়ালা ৮.৮, মুদি দোকানের সফটওয়্যার, সহজ হিসাব নিকাশ, ইনভেন্টরি সফটওয়্যার', '\"Pos 1 (মুদিওয়ালা ৮.৮) হলো মুদি দোকানের জন্য সবচেয়ে সহজ এবং ইউজার ফ্রেন্ডলি পজ (POS) সফটওয়্যার। কম্পিউটার সম্পর্কে খুব বেশি ধারণা না থাকলেও এটি ব্যবহার করে খুব দ্রুত মেমো তৈরি, দৈনিক বিক্রির হিসাব এবং কাস্টমারের বাকির খাতা মেইনটেইন করা সম্ভব।\"'),
(10, 'Organic Shop Ecommerce Laravel Script', 'organic-shop-ecommerce-laravel-script', '1766476474_ecom.jpg', '10000', '\"Organic Shop হলো লারাভেল ফ্রেমওয়ার্কে তৈরি একটি আধুনিক ই-কমার্স সলিউশন। এটি অর্গানিক ফুড, তাজা শাক-সবজি, ফলমূল এবং গ্রোসারি আইটেম অনলাইনে বিক্রির জন্য বিশেষভাবে ডিজাইন করা হয়েছে। এতে রয়েছে দৃষ্টিনন্দন ফ্রন্টএন্ড, শক্তিশালী অ্যাডমিন প্যানেল এবং সুরক্ষিত অনলাইন পেমেন্ট সিস্টেম।\"', '<h1><strong>Organic Shop - প্রফেশনাল লারাভেল গ্রোসারি ও অর্গানিক স্টোর স্ক্রিপ্ট</strong></h1>\r\n\r\n<p>মানুষ এখন স্বাস্থ্যসচেতন, তাই অর্গানিক বা কেমিক্যালমুক্ত খাবারের চাহিদা অনলাইনে বাড়ছে। আপনার এই চাহিদাকে ব্যবসার সুযোগে রূপান্তর করতে <strong>Organic Shop</strong> স্ক্রিপ্টটি একটি কমপ্লিট সলিউশন। বিশ্বের জনপ্রিয় ফ্রেমওয়ার্ক <strong>Laravel</strong> দিয়ে তৈরি হওয়ায় এটি যেমন সুপার ফাস্ট, তেমনি হ্যাকিং থেকেও নিরাপদ।</p>\r\n\r\n<p>এটি ব্যবহার করে আপনি খুব সহজেই একটি মাল্টি-ফাংশনাল ই-কমার্স ওয়েবসাইট চালু করতে পারেন, যেখানে কাস্টমাররা খুব সহজে পণ্য অর্ডার করতে পারবেন এবং আপনি অ্যাডমিন প্যানেল থেকে সবকিছু নিয়ন্ত্রণ করতে পারবেন।</p>\r\n\r\n<h2><strong>মূল ফিচারসমূহ:</strong></h2>\r\n\r\n<ul>\r\n	<li>\r\n	<p><strong>ফ্রেশ ও মডার্ন ডিজাইন:</strong> অর্গানিক পণ্যের সাথে মানানসই গ্রিন এবং ক্লিন ইউজার ইন্টারফেস (UI)।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>সহজ অর্ডার সিস্টেম:</strong> কাস্টমাররা খুব সহজেই কার্টে পণ্য যোগ করে চেকআউট করতে পারবেন।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>ইনভেন্টরি ম্যানেজমেন্ট:</strong> কোন পণ্য স্টকে আছে, কোনটি আউট অফ স্টক&mdash;সব অ্যাডমিন প্যানেল থেকে ট্র্যাক করা যাবে।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>পেমেন্ট গেটওয়ে:</strong> বিকাশ, নগদ, রকেট বা স্ট্রাইপ/পেপ্যাল ইন্টিগ্রেশনের সুবিধা এবং ক্যাশ অন ডেলিভারি (COD) অপশন।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>কুপন ও ডিসকাউন্ট:</strong> বেচাকেনা বাড়াতে প্রোমো কোড বা ডিসকাউন্ট অফার চালু করার সিস্টেম।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>অর্ডার ট্র্যাকিং:</strong> কাস্টমাররা তাদের অর্ডারের বর্তমান অবস্থা (Pending, Processing, Delivered) দেখতে পারবেন।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>মোবাইল রেসপনসিভ:</strong> মোবাইল, ট্যাবলেট বা কম্পিউটার&mdash;সব ডিভাইসে পারফেক্ট ভিউ।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>এসইও ফ্রেন্ডলি:</strong> গুগল সার্চে আপনার শপকে সবার উপরে আনতে অটোমেটিক এসইও অপ্টিমাইজেশন।</p>\r\n	</li>\r\n</ul>\r\n\r\n<p>আপনার অর্গানিক বা গ্রোসারি ব্যবসার ডিজিটাল যাত্রায় <strong>Organic Shop</strong> স্ক্রিপ্টটি হতে পারে আপনার সেরা সঙ্গী।</p>', 'https://www.ecommerce1.creativedesign.com.bd/', 'https://wa.me/8801849832178?text=Hello! Organic Shop Ecommerce Laravel Script নিতে চাই', 1, '2025-12-22 15:55:07', '2025-12-23 06:46:08', 'Organic Shop Ecommerce Laravel Script', 'Organic Shop Script, Laravel Ecommerce, Grocery Website Script, Organic Food Store, PHP Shopping Cart, Laravel Grocery Script, Online Vegetable Shop, Super Shop Software, Ecommerce CMS, Fresh Food Market, অর্গানিক শপ স্ক্রিপ্ট, লারাভেল ই-কমার্স, গ্রোসারি ওয়েবসাইট, অনলাইন বাজার, সবজি এবং ফল শপ', '\"Organic Shop হলো লারাভেল ফ্রেমওয়ার্কে তৈরি একটি আধুনিক ই-কমার্স সলিউশন। এটি অর্গানিক ফুড, তাজা শাক-সবজি, ফলমূল এবং গ্রোসারি আইটেম অনলাইনে বিক্রির জন্য বিশেষভাবে ডিজাইন করা হয়েছে। এতে রয়েছে দৃষ্টিনন্দন ফ্রন্টএন্ড, শক্তিশালী অ্যাডমিন প্যানেল এবং সুরক্ষিত অনলাইন পেমেন্ট সিস্টেম।\"'),
(11, 'Songbad 71 Laravel Epaper', 'songbad-71-laravel-epaper', '1766476616_ep.jpg', '10500', '\"Songbad 71 Epaper হলো লারাভেল ফ্রেমওয়ার্কে তৈরি একটি আধুনিক ই-পেপার পাবলিশিং স্ক্রিপ্ট। এর মাধ্যমে আপনার প্রিন্টেড পত্রিকার পিডিএফ (PDF) কপিকে খুব সহজেই ইন্টারেক্টিভ এবং ক্লিকেবল অনলাইন ই-পেপার হিসেবে প্রকাশ করতে পারবেন। এতে রয়েছে এরিয়া ম্যাপিং, ডেট-ওয়াইজ আর্কাইভ এবং বিজ্ঞাপন ব্যবস্থাপনা সুবিধা।\"', '<h1><strong>Songbad 71 Laravel Epaper - পত্রিকার স্মার্ট ডিজিটাল সংস্করণ</strong></h1>\r\n\r\n<p>আপনার দৈনিক বা সাপ্তাহিক প্রিন্টেড পত্রিকার পাঠকদের জন্য অনলাইন সংস্করণ বা ই-পেপার চালু করতে <strong>Songbad 71 Epaper</strong> একটি নির্ভরযোগ্য সলিউশন। বিশ্বের জনপ্রিয় ও নিরাপদ ফ্রেমওয়ার্ক <strong>Laravel</strong> দিয়ে তৈরি এই স্ক্রিপ্টটি ব্যবহার করে আপনি মুহূর্তেই আপনার পত্রিকার পিডিএফ ফাইলগুলোকে একটি ডায়নামিক ওয়েবসাইটে রূপান্তর করতে পারবেন।</p>\r\n\r\n<p>এটি কেবল ছবি আপলোড করা নয়, বরং প্রতিটি খবরের আলাদা আলাদা অংশ কেটে (Cropping/Area Mapping) পাঠকদের পড়ার সুযোগ করে দেয়। ফলে মোবাইল বা কম্পিউটার&mdash;যেকোনো ডিভাইস থেকে পাঠকরা খুব স্বাচ্ছন্দ্যে পত্রিকা পড়তে পারেন।</p>\r\n\r\n<h2><strong>মূল ফিচারসমূহ:</strong></h2>\r\n\r\n<ul>\r\n	<li>\r\n	<p><strong>পিডিএফ টু ই-পেপার:</strong> পত্রিকার পুরো পেজের ছবি বা পিডিএফ আপলোড করে পেজ অনুযায়ী সাজানোর ব্যবস্থা।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>এরিয়া ম্যাপিং (News Clipping):</strong> পত্রিকার পাতার নির্দিষ্ট খবর সিলেক্ট করে আলাদা পপ-আপ বা লিঙ্কে দেখানোর অ্যাডভান্সড টুল।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>আর্কাইভ সিস্টেম:</strong> ক্যালেন্ডার থেকে তারিখ সিলেক্ট করে পুরনো যেকোনো দিনের পত্রিকা পড়ার সুবিধা।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>বিজ্ঞাপন ম্যানেজমেন্ট:</strong> ই-পেপারের পাশে বা খবরের মাঝে বিজ্ঞাপন দেখিয়ে আয়ের সুযোগ।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>পেজ নেভিগেশন:</strong> খুব সহজেই এক পাতা থেকে অন্য পাতায় যাওয়ার স্লাইডার বা ড্রপডাউন অপশন।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>সোশ্যাল শেয়ার:</strong> নির্দিষ্ট কোনো খবর বা পুরো পেজটি ফেসবুক বা হোয়াটসঅ্যাপে শেয়ার করার ব্যবস্থা।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>রেসপনসিভ ভিউ:</strong> জুম-ইন এবং জুম-আউট সুবিধাসহ মোবাইলে পড়ার জন্য অপ্টিমাইজড ডিজাইন।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>শক্তিশালী অ্যাডমিন প্যানেল:</strong> খুব সহজেই দৈনিক পত্রিকা আপলোড এবং পুরনো পত্রিকা ম্যানেজ করার ড্যাশবোর্ড।</p>\r\n	</li>\r\n</ul>\r\n\r\n<p>আপনার পত্রিকার অনলাইন উপস্থিতি নিশ্চিত করতে এবং পাঠকদের কাছে জনপ্রিয় হতে আজই ব্যবহার করুন <strong>Songbad 71 Epaper</strong> স্ক্রিপ্ট।</p>', 'https://epaper.creativedesign.com.bd/', 'https://wa.me/8801849832178?text=Hello! Songbad 71 Laravel Epaper নিতে চাই', 1, '2025-12-22 15:59:21', '2025-12-23 06:46:38', 'Songbad 71 Laravel Epaper', 'Songbad 71 Epaper, Laravel Epaper Script, Digital Newspaper Script, Online Epaper CMS, PDF to Epaper, Newspaper Archive Script, Bangla Epaper Theme, Epaper Publishing Software, Responsive Epaper, News Clipping Script, সংবাদ ৭১ ই-পেপার, লারাভেল ই-পেপার স্ক্রিপ্ট, অনলাইন পত্রিকা আর্কাইভ, ডিজিটাল পত্রিকা', '\"Songbad 71 Epaper হলো লারাভেল ফ্রেমওয়ার্কে তৈরি একটি আধুনিক ই-পেপার পাবলিশিং স্ক্রিপ্ট। এর মাধ্যমে আপনার প্রিন্টেড পত্রিকার পিডিএফ (PDF) কপিকে খুব সহজেই ইন্টারেক্টিভ এবং ক্লিকেবল অনলাইন ই-পেপার হিসেবে প্রকাশ করতে পারবেন। এতে রয়েছে এরিয়া ম্যাপিং, ডেট-ওয়াইজ আর্কাইভ এবং বিজ্ঞাপন ব্যবস্থাপনা সুবিধা।\"'),
(12, 'Govt School Management Software and Website PHP Script.', 'govt-school-management-software-and-website-php-script', '1766475370_govt.jpg', '12500', '\"Govt School Management Software হলো সরকারি শিক্ষা প্রতিষ্ঠানের জন্য তৈরি একটি অত্যাধুনিক ডিজিটাল ম্যানেজমেন্ট সিস্টেম। এর মাধ্যমে ছাত্র-ছাত্রীদের তথ্য, সরকারি উপবৃত্তি, রেজাল্ট প্রসেসিং এবং শিক্ষকদের হাজিরা খুব সহজেই পরিচালনা করা যায়। সাথে রয়েছে সরকারি নির্দেশিকা মেনে তৈরি একটি ডায়নামিক ওয়েবসাইট।\"', '<h1><strong>Govt School Management Software - সরকারি স্কুলের ডিজিটাল রূপান্তর</strong></h1>\r\n\r\n<p>ডিজিটাল বাংলাদেশ গড়ার লক্ষ্যে প্রতিটি সরকারি বিদ্যালয়কে প্রযুক্তিবান্ধব করা এখন সময়ের দাবি। <strong>Govt School Management Software</strong> হলো এমন একটি পিএইচপি স্ক্রিপ্ট যা সরকারি স্কুলের দৈনন্দিন দাপ্তরিক কাজগুলোকে অটোমেটেড এবং পেপারলেস করে তোলে। এটি শিক্ষা মন্ত্রণালয় এবং বোর্ডের নির্দেশিকা অনুযায়ী রিপোর্ট তৈরি এবং ডাটা সংরক্ষণে সাহায্য করে।</p>\r\n\r\n<h2><strong>মূল ফিচারসমূহ:</strong></h2>\r\n\r\n<ul>\r\n	<li>\r\n	<p><strong>অফিসিয়াল ওয়েবসাইট:</strong> স্কুলের ইতিহাস, নোটিশ বোর্ড, শিক্ষক পরিচিতি এবং সরকারি ইভেন্ট গ্যালারি সম্বলিত একটি তথ্যবহুল ওয়েবসাইট।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>স্টুডেন্ট ডাটাবেস:</strong> ছাত্র-ছাত্রীদের বিস্তারিত তথ্য, ইউনিক আইডি এবং পিতা-মাতার এনআইডি (NID) সংরক্ষণের ব্যবস্থা।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>রেজাল্ট ম্যানেজমেন্ট:</strong> শিক্ষা বোর্ডের নিয়ম অনুযায়ী অটোমেটিক টেবুলেশন শিট এবং মার্কশিট তৈরির সুবিধা।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>উপবৃত্তি (Stipend) ম্যানেজমেন্ট:</strong> উপবৃত্তি প্রাপ্ত ছাত্র-ছাত্রীদের তালিকা তৈরি এবং বিতরণের হিসাব রাখা।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>ডিজিটাল হাজিরা:</strong> শিক্ষক ও কর্মচারীদের বায়োমেট্রিক বা ম্যানুয়াল হাজিরা এবং মাসিক রিপোর্ট জেনারেশন।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>ট্রান্সফার সার্টিফিকেট (TC):</strong> অটোমেটিক প্রশংসাপত্র এবং ছাড়পত্র (TC) জেনারেট করার সুবিধা।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>একাউন্টস ও ফান্ড:</strong> সরকারি অনুদান, সেশন ফি এবং বিবিধ ফান্ডের স্বচ্ছ হিসাব রাখার মডিউল।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>রিপোর্টিং:</strong> উর্ধ্বতন কর্তৃপক্ষের (শিক্ষা অফিসার) জন্য বিভিন্ন পরিসংখ্যানমূলক রিপোর্ট এক ক্লিকে প্রিন্ট করার ব্যবস্থা।</p>\r\n	</li>\r\n</ul>\r\n\r\n<p>আপনার সরকারি বিদ্যালয়কে স্মার্ট ক্যাম্পাসে রূপান্তর করতে আজই ব্যবহার করুন এই সফটওয়্যারটি।</p>', 'https://school2.creativedesign.com.bd/', 'https://wa.me/8801849832178?text=Hello! Govt School Management Software and Website PHP Script. নিতে চাই', 1, '2025-12-22 16:03:51', '2025-12-23 06:47:01', 'Govt School Management Software and Website PHP Script.', 'Govt School Management System, PHP School Script, Public School ERP, Government School Software, Student Stipend System, School Website Script, Board Result Software, Digital School BD, Govt Education Script, সরকারি স্কুল সফটওয়্যার, স্কুল ম্যানেজমেন্ট সিস্টেম, রেজাল্ট প্রসেসিং সফটওয়্যার, শিক্ষা প্রতিষ্ঠান ওয়েবসাইট', '\"Govt School Management Software হলো সরকারি শিক্ষা প্রতিষ্ঠানের জন্য তৈরি একটি অত্যাধুনিক ডিজিটাল ম্যানেজমেন্ট সিস্টেম। এর মাধ্যমে ছাত্র-ছাত্রীদের তথ্য, সরকারি উপবৃত্তি, রেজাল্ট প্রসেসিং এবং শিক্ষকদের হাজিরা খুব সহজেই পরিচালনা করা যায়। সাথে রয়েছে সরকারি নির্দেশিকা মেনে তৈরি একটি ডায়নামিক ওয়েবসাইট।\"'),
(13, 'Non Govt School Management Software and Website PHP Script.', 'non-govt-school-management-software-and-website-php-script', '1766475199_non.jpg', '12500', '\"আপনার শিক্ষা প্রতিষ্ঠানের জন্য একটি পূর্ণাঙ্গ ডিজিটাল সমাধান! এই সফটওয়্যারের মাধ্যমে ছাত্র-ছাত্রী ভর্তি, ফি কালেকশন, রেজাল্ট প্রসেসিং এবং হাজিরা খুব সহজেই ম্যানেজ করা যায়। সাথে থাকছে প্রতিষ্ঠানের জন্য একটি ডায়নামিক ওয়েবসাইট। ১০০% রেসপনসিভ এবং ব্যবহারবান্ধব ডিজাইন।\"', '<h1><strong>Non Govt School Management Software - শিক্ষা প্রতিষ্ঠানের স্মার্ট সমাধান</strong></h1>\r\n\r\n<p>বেসরকারি স্কুল, কলেজ, মাদ্রাসা বা কোচিং সেন্টারের যাবতীয় কার্যক্রমকে অটোমেশন করার জন্য <strong>Non Govt School Management Software</strong> একটি নির্ভরযোগ্য পিএইচপি স্ক্রিপ্ট। এটি এমনভাবে ডিজাইন করা হয়েছে যাতে কোনো টেকনিক্যাল জ্ঞান ছাড়াই শিক্ষক এবং অ্যাডমিনরা খুব সহজে এটি ব্যবহার করতে পারেন। এই সফটওয়্যারটি আপনার প্রতিষ্ঠানের সময় বাঁচাবে এবং কাজের স্বচ্ছতা নিশ্চিত করবে।</p>\r\n\r\n<h2><strong>মূল ফিচারসমূহ:</strong></h2>\r\n\r\n<ul>\r\n	<li>\r\n	<p><strong>ডায়নামিক ওয়েবসাইট:</strong> প্রতিষ্ঠানের নোটিশ, ইভেন্ট গ্যালারি এবং তথ্য দেখানোর জন্য একটি দৃষ্টিনন্দন ফ্রন্টএন্ড ওয়েবসাইট।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>স্টুডেন্ট ম্যানেজমেন্ট:</strong> খুব সহজে নতুন ছাত্র ভর্তি, প্রোফাইল আপডেট এবং আইডি কার্ড জেনারেট করার সুবিধা।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>ফি কালেকশন ও একাউন্টস:</strong> মাসিক বেতন, পরীক্ষার ফি আদায় এবং দৈনিক/মাসিক আয়-ব্যয়ের অটোমেটেড রিপোর্ট।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>রেজাল্ট প্রসেসিং:</strong> বিষয়ভিত্তিক মার্ক এন্ট্রি এবং অটোমেটিক মার্কশিট বা ট্রান্সক্রিপ্ট তৈরির ব্যবস্থা।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>অনলাইন ক্লাস ও এক্সাম:</strong> করোনাকালীন বা বিশেষ প্রয়োজনে অনলাইনে ক্লাস নেওয়া এবং পরীক্ষা নেওয়ার মডিউল।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>এসএমএস নোটিফিকেশন:</strong> ফি পেমেন্ট, রেজাল্ট বা ছুটির নোটিশ অভিভাবকদের মোবাইলে এসএমএস-এর মাধ্যমে পাঠানোর সুবিধা।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>হাজিরা (Attendance):</strong> ম্যানুয়াল বা বায়োমেট্রিক মেশিনের মাধ্যমে ছাত্র-শিক্ষকদের হাজিরা ট্র্যাকিং।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>মাল্টি-ইউজার রোল:</strong> অ্যাডমিন, শিক্ষক, ছাত্র, অভিভাবক এবং অ্যাকাউন্ট্যান্টদের জন্য আলাদা আলাদা লগইন প্যানেল।</p>\r\n	</li>\r\n</ul>\r\n\r\n<p>আপনার শিক্ষা প্রতিষ্ঠানকে আধুনিক ও পেপারলেস করতে আজই বেছে নিন এই সফটওয়্যারটি।</p>', 'https://school1.creativedesign.com.bd/', 'https://wa.me/8801849832178?text=Hello! Non Govt School Management Software and Website PHP Script. নিতে চাই', 1, '2025-12-22 16:09:52', '2025-12-23 06:47:30', 'Non Govt School Management Software and Website PHP Script.', 'chool Management System, PHP School Script, Non Govt School Software, Kindergarten Management, School ERP, Student Management System, Result Processing Software, Online Admission System, Coaching Center Script, School Website PHP, স্কুল ম্যানেজমেন্ট সফটওয়্যার, রেজাল্ট প্রসেসিং সিস্টেম, শিক্ষা প্রতিষ্ঠান অটোমেশন', '\"আপনার শিক্ষা প্রতিষ্ঠানের জন্য একটি পূর্ণাঙ্গ ডিজিটাল সমাধান! এই সফটওয়্যারের মাধ্যমে ছাত্র-ছাত্রী ভর্তি, ফি কালেকশন, রেজাল্ট প্রসেসিং এবং হাজিরা খুব সহজেই ম্যানেজ করা যায়। সাথে থাকছে প্রতিষ্ঠানের জন্য একটি ডায়নামিক ওয়েবসাইট। ১০০% রেসপনসিভ এবং ব্যবহারবান্ধব ডিজাইন।\"'),
(14, 'Union Porisodh Laravel Script', 'union-porisodh-laravel-script', '1766474998_union.jpg', '12500', '\"Union Porisodh হলো লারাভেল ফ্রেমওয়ার্কে তৈরি একটি আধুনিক ডিজিটাল ইউনিয়ন পরিষদ ম্যানেজমেন্ট সিস্টেম। এর মাধ্যমে নাগরিক সনদ, ওয়ারিশ সনদ, ট্রেড লাইসেন্স ইস্যু, হোল্ডিং ট্যাক্স আদায় এবং সম্পূর্ণ ইউনিয়ন পরিষদের কার্যক্রম অনলাইনে খুব সহজেই পরিচালনা করা যায়।\"', '<h1><strong>Union Porisodh - ডিজিটাল ইউনিয়ন পরিষদ ম্যানেজমেন্ট লারাভেল স্ক্রিপ্ট</strong></h1>\r\n\r\n<p>ডিজিটাল বাংলাদেশ গড়ার লক্ষ্যে স্থানীয় সরকার ব্যবস্থাকে আধুনিক ও প্রযুক্তিনির্ভর করতে <strong>Union Porisodh</strong> একটি পূর্ণাঙ্গ সমাধান। এটি বিশ্বের জনপ্রিয় ও নিরাপদ ফ্রেমওয়ার্ক <strong>Laravel</strong> দিয়ে তৈরি, যা ইউনিয়ন পরিষদের সকল দাপ্তরিক কাজকে পেপারলেস এবং অনলাইনভিত্তিক করতে সাহায্য করে।</p>\r\n\r\n<p>এই স্ক্রিপ্ট ব্যবহার করে একটি ইউনিয়ন পরিষদ তাদের নাগরিকদের খুব দ্রুত সেবা প্রদান করতে পারবে। নাগরিকরা ঘরে বসেই বিভিন্ন সনদের জন্য আবেদন করতে পারবেন এবং কর্তৃপক্ষ তা যাচাই করে ডিজিটাল স্বাক্ষর ও কিউআর কোডসহ সনদ ইস্যু করতে পারবেন।</p>\r\n\r\n<h2><strong>মূল ফিচারসমূহ:</strong></h2>\r\n\r\n<ul>\r\n	<li>\r\n	<p><strong>সনদ ম্যানেজমেন্ট:</strong> নাগরিক, চারিত্রিক, অবিবাহিত, ওয়ারিশ, এবং মৃত্যু সনদসহ সকল প্রকার সনদ অটোমেটিক জেনারেট করার সুবিধা।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>অনলাইন আবেদন ও ভেরিফিকেশন:</strong> নাগরিকরা অনলাইনের মাধ্যমে আবেদন করতে পারবেন এবং কিউআর কোড (QR Code) স্ক্যান করে সনদের সত্যতা যাচাই করা যাবে।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>ট্যাক্স ও লাইসেন্স:</strong> হোল্ডিং ট্যাক্স এবং ট্রেড লাইসেন্স ফি আদায়ের জন্য অটোমেটেড ক্যালকুলেশন এবং রসিদ প্রদানের ব্যবস্থা।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>শক্তিশালী ড্যাশবোর্ড:</strong> চেয়ারম্যান, সচিব এবং উদ্যোক্তাদের জন্য আলাদা প্যানেল এবং রিপোর্টিং সিস্টেম।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>পেমেন্ট গেটওয়ে:</strong> অনলাইন ফি পরিশোধের জন্য বিকাশ, নগদ বা রকেট ইন্টিগ্রেশন সুবিধা।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>নোটিশ বোর্ড ও খবর:</strong> ইউনিয়নের নোটিশ এবং উন্নয়নমূলক কাজের খবর প্রকাশের ব্যবস্থা।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>ডায়নামিক প্রিন্ট:</strong> সনদ এবং রসিদ সরাসরি এফোর (A4) সাইজে প্রিন্ট করার জন্য অপ্টিমাইজড ডিজাইন।</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>নিরাপত্তা:</strong> লারাভেল সিকিউরিটি ফিচার ব্যবহার করায় ডাটা হ্যাক বা লস হওয়ার ভয় নেই।</p>\r\n	</li>\r\n</ul>\r\n\r\n<p>আপনার ইউনিয়ন পরিষদকে সম্পূর্ণ ডিজিুলাইজ করতে আজই বেছে নিন <strong>Union Porisodh</strong> স্ক্রিপ্ট।</p>', 'https://union.creativedesign.com.bd/', 'https://wa.me/8801849832178?text=Hello! Union Porisodh Laravel Script নিতে চাই', 1, '2025-12-22 16:15:34', '2025-12-23 06:47:56', 'Union Porisodh Laravel Script', 'Union Porisodh Script, Union Parishad Management System, Digital Union Seba, Laravel UP Script, Online Certificate System, Warish Sonod Script, Trade License Software, Union Tax Management, BD Local Government Script, UP Seba Software, ইউনিয়ন পরিষদ সফটওয়্যার, ডিজিটাল ইউনিয়ন সেবা, নাগরিক সনদ স্ক্রিপ্ট, অনলাইন ট্রেড লাইসেন্স', '\"Union Porisodh হলো লারাভেল ফ্রেমওয়ার্কে তৈরি একটি আধুনিক ডিজিটাল ইউনিয়ন পরিষদ ম্যানেজমেন্ট সিস্টেম। এর মাধ্যমে নাগরিক সনদ, ওয়ারিশ সনদ, ট্রেড লাইসেন্স ইস্যু, হোল্ডিং ট্যাক্স আদায় এবং সম্পূর্ণ ইউনিয়ন পরিষদের কার্যক্রম অনলাইনে খুব সহজেই পরিচালনা করা যায়।\"');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` int(11) NOT NULL,
  `name` varchar(191) DEFAULT NULL,
  `section` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `section`) VALUES
(1, 'admin', '[\"menu_builder\",\"pages\",\"categories\",\"add_post\",\"add_gallery\",\"posts\",\"schedule_post\",\"drafts\",\"rss_feeds\",\"polls\",\"widgets\",\"create_ads\",\"newsLetter\",\"contact_messages\",\"languages\",\"general_settings\",\"social_settings\",\"seo_tools\",\"emails_settings\",\"role_management\",\"font_option\",\"user_management\",\"cache_management\",\"administration_management\"]');

-- --------------------------------------------------------

--
-- Table structure for table `script_updates`
--

CREATE TABLE `script_updates` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `script_name` varchar(100) DEFAULT NULL,
  `version` varchar(50) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `file_name` varchar(255) DEFAULT NULL,
  `release_notes` text DEFAULT NULL,
  `is_active` tinyint(4) NOT NULL DEFAULT 1 COMMENT '1=Latest available for download',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `section_contents`
--

CREATE TABLE `section_contents` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `section_key` varchar(255) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `subtitle` varchar(255) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `section_contents`
--

INSERT INTO `section_contents` (`id`, `section_key`, `title`, `subtitle`, `updated_at`) VALUES
(1, 'service_section', 'বাংলাদেশে এইবার আমরাই নিয়ে এসেছি সম্পূর্ণ ডিজিটাল ইকোসিস্টেম', 'ক্রিয়েটিভ ডিজাইন শুধুমাত্র একটি সার্ভিস প্রোভাইডার নয়, আমরা আপনার ব্যবসার গ্রোথ পার্টনার। ওয়েবসাইট থেকে শুরু করে মার্কেটিং - সব সমাধান এক ছাদের নিচে।', '2025-12-21 08:31:09');

-- --------------------------------------------------------

--
-- Table structure for table `seotools`
--

CREATE TABLE `seotools` (
  `id` int(11) NOT NULL,
  `google_analytics` varchar(100) DEFAULT NULL,
  `meta_keys` text DEFAULT NULL,
  `meta_description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `seotools`
--

INSERT INTO `seotools` (`id`, `google_analytics`, `meta_keys`, `meta_description`) VALUES
(1, '<meta name=\"google-site-verification\" content=\"27TFL9sedPA39difsO1J02G4qVJMOtna3LZv_0K4w6A\" />', 'Creative design,creativedesign,www.creativedesign.com.bd,creativedesign.com.bd,web designer in bd,web designer in bangladesh,web designer in lalmonir hat,web designer in rangpur,graphics design,graphics designer in bd,graphics designer in lalmonir hat,graphics designer in rangpur,seo expert in bd,seo expert in lalmonir hat,seo expert in rangpur,Laravel expert in bd,Laravel expert in lalmonir hat,Laravel expert in ranpur, news protal in lalmonir hat,Laravel expert in rangpur,news protal,newsprotal,laravel newsprotal in bd,news protal in bd,laravel bangla news protal,laravel ecommerce,laravel ecommerce in bd,ecommece,commerce,bd ecommerce,laravelecommerce,woocommerce,wordpress ecommerce,wordpress wocommerce,ecommerce website,ecommerce website in bd,ecommerce website inb lalmonir hat,wordpress news protal,news theme,laravel teme,laravel news protal theme,theme,bd theme,themebazar,epaper theme,laravel epaper,it solution bd.it solution,itsolutionbd,shadinitsolution,shadhin it solution,sadhinitsolution,www.shadinitsolution.com,shadhinitsolution.com,webdesigner in bhola,software developer in bhola,graphics designer in bhola', 'ক্রিয়েটিভ ডিজাইন বাংলাদেশের একটি আইটি সেবা প্রদানকারী প্রতিষ্ঠান। আমাদের সব ধরনের আইটি সেবা আছে। এছাড়াও রয়েছে ২৪ ঘন্টা কাস্টমার কেয়ার সার্ভিস।');

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `icon` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `title`, `description`, `icon`, `created_at`, `updated_at`) VALUES
(1, 'ওয়েব ডিজাইন', 'আমাদের ওয়েব ডিজাইন ও ডেভেলপমেন্ট প্যাকেজ শুরু ৮০০০ টাকা থেকে', 'fas fa-globe', '2025-12-21 07:56:49', '2025-12-21 08:20:34'),
(2, 'সফটওয়্যার ডেভেলপমেন্ট', 'আমাদের সফটওয়্যার ডেভেলপমেন্ট প্যাকেজ শুরু ১০০০০ টাকা থেকে', 'fas fa-laptop', '2025-12-21 07:57:40', '2025-12-21 08:21:24'),
(3, 'SEO সার্ভিস', 'আমাদের এসইও এর সকল সার্ভিস প্যাকেজ শুরু ৩০০০ টাকা থেকে', 'fas fa-chart-line', '2025-12-21 07:58:10', '2025-12-21 08:21:46'),
(5, 'ডোমেন, হোস্টিং ও সার্ভার', 'আমাদের ডোমেন এবং হোস্টিং এর প্যাকেজ শুরু ৩০০০ টাকা থেকে', 'fa fa-server', '2025-12-21 08:14:01', '2025-12-21 08:14:01'),
(6, 'সোশ্যাল মিডিয়া মার্কেটিং', 'আমাদের সোশ্যাল মিডিয়া মার্কেটিং প্যাকেজ শুরু ২০০০ টাকা থেকে', 'fab fa-facebook', '2025-12-21 08:14:56', '2025-12-21 08:15:35'),
(7, 'গ্রাফিক্স ডিজাইন এর সার্ভিস', 'আমাদের গ্রাফিক্স ডিজাইন এর সকল প্যাকেজ শুরু ৫০০০ টাকা থেকে', 'fas fa-crop', '2025-12-21 08:16:19', '2025-12-21 08:16:19'),
(8, 'UI/UX ডিজাইন এর সার্ভিস', 'আমাদের UI/UX ডিজাইন এর সার্ভিস এর প্যাকেজ শুরু ১০০০ টাকা থেকে', 'fas fa-paint-brush', '2025-12-21 08:17:00', '2025-12-21 08:19:13'),
(9, 'প্রোডাক্ট ব্রান্ডিং ও ডিজাইন', 'আমাদের প্রোডাক্ট ব্রান্ডিং ও ডিজাইন প্যাকেজ শুরু ৮০০০ টাকা থেকে', 'fas fa-lightbulb', '2025-12-21 08:17:48', '2025-12-21 08:19:46');

-- --------------------------------------------------------

--
-- Table structure for table `sitemaps`
--

CREATE TABLE `sitemaps` (
  `id` int(11) NOT NULL,
  `sitemap_url` varchar(255) DEFAULT NULL,
  `filename` varchar(255) DEFAULT NULL,
  `auto_update` tinyint(4) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sms_histories`
--

CREATE TABLE `sms_histories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `sender_type` varchar(50) NOT NULL DEFAULT 'non_masking',
  `message` text NOT NULL,
  `numbers` text NOT NULL,
  `total_sms_count` int(11) NOT NULL DEFAULT 1,
  `cost` decimal(10,2) NOT NULL DEFAULT 0.00,
  `status` varchar(50) NOT NULL DEFAULT 'success',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sms_histories`
--

INSERT INTO `sms_histories` (`id`, `user_id`, `sender_type`, `message`, `numbers`, `total_sms_count`, `cost`, `status`, `created_at`, `updated_at`) VALUES
(16, 123, 'non_masking', 'hlw', '01775457008', 1, '0.50', 'success', '2026-01-19 02:10:10', '2026-01-19 02:10:10'),
(17, 123, 'non_masking', '{message}', '8801775457008', 1, '0.50', 'success', '2026-01-19 02:11:28', '2026-01-19 02:11:28'),
(18, 123, 'non_masking', 'test from web', '8801775457008', 1, '0.50', 'success', '2026-01-19 02:43:50', '2026-01-19 02:43:50'),
(19, 123, 'non_masking', 'test from web', '8801775457008', 1, '0.50', 'success', '2026-01-19 02:48:47', '2026-01-19 02:48:47'),
(20, 123, 'non_masking', 'test from web', '8801775457008', 1, '0.50', 'success', '2026-01-19 02:49:08', '2026-01-19 02:49:08'),
(21, 123, 'non_masking', 'hello', '01775457008', 1, '0.50', 'success', '2026-01-19 02:54:24', '2026-01-19 02:54:24'),
(22, 123, 'non_masking', 'hlw', '01876685711', 1, '0.50', 'success', '2026-01-19 03:09:50', '2026-01-19 03:09:50'),
(23, 123, 'non_masking', 'Dear Jononi Madical Hall!\r\nYour forgot password verify OTP is 8688 \r\nThank you for using Gadget BD', '01775457008', 1, '0.50', 'success', '2026-01-19 03:17:21', '2026-01-19 03:17:21'),
(24, 123, 'non_masking', 'প্রিয় Jononi Madical Hall! আপনার অর্ডার #57721 সফলভাবে গ্রহণ করা হয়েছে। মোট: 200 Tk. Gadget BD', '01775457008', 1, '0.50', 'success', '2026-01-19 03:18:04', '2026-01-19 03:18:04'),
(25, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 57721\nকাস্টমার: Jononi Madical Hall\nমোবাইল: 01775457008\nমোট: 200 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-19 03:18:04', '2026-01-19 03:18:04'),
(26, 123, 'non_masking', '{message}', '8801775457009', 1, '0.50', 'success', '2026-01-19 03:57:07', '2026-01-19 03:57:07'),
(27, 123, 'non_masking', 'api check', '8801849832178', 1, '0.50', 'success', '2026-01-19 04:00:03', '2026-01-19 04:00:03'),
(28, 123, 'non_masking', 'test from whmcsShadin hOst', '8801712501238', 1, '0.50', 'success', '2026-01-19 04:27:51', '2026-01-19 04:27:51'),
(29, 123, 'non_masking', 'test from ecommerce', '01775457008', 1, '0.50', 'success', '2026-01-19 07:34:22', '2026-01-19 07:34:22'),
(30, 123, 'non_masking', 'test from ecommerce', '01775457008', 1, '0.50', 'success', '2026-01-19 13:47:32', '2026-01-19 13:47:32'),
(31, 123, 'non_masking', 'Dear Jdj!\r\nYour forgot password verify OTP is 1719 \r\nThank you for using Gadget BD', '01882565034', 1, '0.50', 'success', '2026-01-20 06:22:00', '2026-01-20 06:22:00'),
(32, 123, 'non_masking', 'Dear Md Nayeem!\r\nYour forgot password verify OTP is 9549 \r\nThank you for using Gadget BD', '01870829343', 1, '0.50', 'success', '2026-01-20 06:27:56', '2026-01-20 06:27:56'),
(33, 123, 'non_masking', 'প্রিয় Engineering Lab! আপনার অর্ডার #85972 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1870 Tk. Gadget BD', '01796825863', 1, '0.50', 'success', '2026-01-20 09:01:17', '2026-01-20 09:01:17'),
(34, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 85972\nকাস্টমার: Engineering Lab\nমোবাইল: 01796825863\nমোট: 1870 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-20 09:01:18', '2026-01-20 09:01:18'),
(35, 123, 'non_masking', 'প্রিয় Engineering Lab! আপনার অর্ডার #93508 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1420 Tk. Gadget BD', '01796825863', 1, '0.50', 'success', '2026-01-20 15:09:14', '2026-01-20 15:09:14'),
(36, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 93508\nকাস্টমার: Engineering Lab\nমোবাইল: 01796825863\nমোট: 1420 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-20 15:09:15', '2026-01-20 15:09:15'),
(37, 123, 'non_masking', 'প্রিয় Elite Design! আপনার অর্ডার #64004 সফলভাবে গ্রহণ করা হয়েছে। মোট: 2270 Tk. Gadget BD', '01614628005', 1, '0.50', 'success', '2026-01-20 15:09:49', '2026-01-20 15:09:49'),
(38, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 64004\nকাস্টমার: Elite Design\nমোবাইল: 01614628005\nমোট: 2270 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-20 15:09:50', '2026-01-20 15:09:50'),
(39, 123, 'non_masking', 'প্রিয় International Academy For Talents School! আপনার অর্ডার #35536 সফলভাবে গ্রহণ করা হয়েছে। মোট: 200 Tk. Gadget BD', '01896314508', 1, '0.50', 'success', '2026-01-21 00:33:19', '2026-01-21 00:33:19'),
(40, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 35536\nকাস্টমার: International Academy For Talents School\nমোবাইল: 01896314508\nমোট: 200 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-21 00:33:20', '2026-01-21 00:33:20'),
(41, 123, 'non_masking', 'Dear Md Nayeem!\r\nYour forgot password verify OTP is 4117 \r\nThank you for using Gadget BD', '01870829343', 1, '0.50', 'success', '2026-01-23 10:53:19', '2026-01-23 10:53:19'),
(42, 123, 'non_masking', 'Dear Md Nayeem!\r\nYour forgot password verify OTP is 9742 \r\nThank you for using Gadget BD', '01870829343', 1, '0.50', 'success', '2026-01-23 10:54:49', '2026-01-23 10:54:49'),
(43, 123, 'non_masking', 'প্রিয় Jononi Madical Hall! আপনার অর্ডার #35907 সফলভাবে গ্রহণ করা হয়েছে। মোট: 570 Tk. Gadget BD', '01775457008', 1, '0.50', 'success', '2026-01-23 12:34:50', '2026-01-23 12:34:50'),
(44, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 35907\nকাস্টমার: Jononi Madical Hall\nমোবাইল: 01775457008\nমোট: 570 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-23 12:34:51', '2026-01-23 12:34:51'),
(45, 123, 'non_masking', 'প্রিয় Engineering Lab! আপনার অর্ডার #33667 সফলভাবে গ্রহণ করা হয়েছে। মোট: 2947 Tk. Gadget BD', '01796825863', 1, '0.50', 'success', '2026-01-24 07:19:20', '2026-01-24 07:19:20'),
(46, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 33667\nকাস্টমার: Engineering Lab\nমোবাইল: 01796825863\nমোট: 2947 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-24 07:19:21', '2026-01-24 07:19:21'),
(47, 123, 'non_masking', 'প্রিয় Engineering Lab! আপনার অর্ডার #38689 সফলভাবে গ্রহণ করা হয়েছে। মোট: 190 Tk. Gadget BD', '01796825863', 1, '0.50', 'success', '2026-01-24 07:24:31', '2026-01-24 07:24:31'),
(48, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 38689\nকাস্টমার: Engineering Lab\nমোবাইল: 01796825863\nমোট: 190 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-24 07:24:32', '2026-01-24 07:24:32'),
(49, 123, 'non_masking', 'প্রিয় International Academy For Talents School! আপনার অর্ডার #62375 সফলভাবে গ্রহণ করা হয়েছে। মোট: 190 Tk. Gadget BD', '01896314508', 1, '0.50', 'success', '2026-01-24 07:28:34', '2026-01-24 07:28:34'),
(50, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 62375\nকাস্টমার: International Academy For Talents School\nমোবাইল: 01896314508\nমোট: 190 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-24 07:28:35', '2026-01-24 07:28:35'),
(51, 123, 'non_masking', 'Dear Md Nayeem Hossain!\r\nYour forgot password verify OTP is 9975 \r\nThank you for using Gadget BD', '01849832178', 1, '0.50', 'success', '2026-01-25 10:40:31', '2026-01-25 10:40:31'),
(52, 123, 'non_masking', 'Dear MD Nayeem Hossain!\r\nYour forgot password verify OTP is 5080 \r\nThank you for using Gadget BD', '01876685711', 1, '0.50', 'success', '2026-01-25 10:40:53', '2026-01-25 10:40:53'),
(53, 123, 'non_masking', 'Dear MD Nayeem Hossain!\r\nYour forgot password verify OTP is 4926 \r\nThank you for using Gadget BD', '01876685711', 1, '0.50', 'success', '2026-01-25 10:42:51', '2026-01-25 10:42:51'),
(54, 123, 'non_masking', 'Dear MD Nayeem Hossain!\r\nYour forgot password verify OTP is 4155 \r\nThank you for using Gadget BD', '01876685711', 1, '0.50', 'success', '2026-01-25 10:46:43', '2026-01-25 10:46:43'),
(55, 123, 'non_masking', 'Dear Md Nazrul Islam!\r\nYour forgot password verify OTP is 8132 \r\nThank you for using Gadget BD', '01870829343', 1, '0.50', 'success', '2026-01-25 10:54:21', '2026-01-25 10:54:21'),
(56, 123, 'non_masking', 'Dear Md Nayeem Hossain!\r\nYour forgot password verify OTP is 3650 \r\nThank you for using Gadget BD', '01849832178', 1, '0.50', 'success', '2026-01-25 10:55:45', '2026-01-25 10:55:45'),
(57, 123, 'non_masking', 'Dear Md Nazrul Islam!\r\nYour forgot password verify OTP is 1208 \r\nThank you for using Gadget BD', '01870829343', 1, '0.50', 'success', '2026-01-25 11:02:15', '2026-01-25 11:02:15'),
(58, 123, 'non_masking', 'Dear Md Nayeem Hossain!\r\nYour forgot password verify OTP is 2583 \r\nThank you for using Gadget BD', '01732079452', 1, '0.50', 'success', '2026-01-25 11:03:44', '2026-01-25 11:03:44'),
(59, 123, 'non_masking', 'Dear Md Nayeem Hossain!\r\nYour forgot password verify OTP is 3299 \r\nThank you for using Gadget BD', '01732079452', 1, '0.50', 'success', '2026-01-25 11:07:31', '2026-01-25 11:07:31'),
(60, 123, 'non_masking', 'Dear Md Nayeem Hossain!\r\nYour forgot password verify OTP is 8693 \r\nThank you for using Gadget BD', '01631843149', 1, '0.50', 'success', '2026-01-25 11:12:12', '2026-01-25 11:12:12'),
(61, 123, 'non_masking', 'প্রিয় Jononi Madical Hall! আপনার অর্ডার #13771 সফলভাবে গ্রহণ করা হয়েছে। মোট: 970 Tk. Gadget BD', '01775457008', 1, '0.50', 'success', '2026-01-26 03:43:29', '2026-01-26 03:43:29'),
(62, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 13771\nকাস্টমার: Jononi Madical Hall\nমোবাইল: 01775457008\nমোট: 970 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-26 03:43:30', '2026-01-26 03:43:30'),
(63, 123, 'non_masking', 'প্রিয় Elite Design! আপনার অর্ডার #92841 সফলভাবে গ্রহণ করা হয়েছে। মোট: 570 Tk. Gadget BD', '01614628005', 1, '0.50', 'success', '2026-01-26 04:13:45', '2026-01-26 04:13:45'),
(64, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 92841\nকাস্টমার: Elite Design\nমোবাইল: 01614628005\nমোট: 570 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-26 04:13:45', '2026-01-26 04:13:45'),
(65, 123, 'non_masking', 'hello', '01775457008', 1, '0.50', 'success', '2026-01-27 00:04:52', '2026-01-27 00:04:52'),
(66, 123, 'non_masking', 'প্রিয় Md Nahidur Rahman! আপনার অর্ডার #74243 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1370 Tk. Gadget BD', '01305069550', 1, '0.50', 'success', '2026-01-27 01:06:37', '2026-01-27 01:06:37'),
(67, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 74243\nকাস্টমার: Md Nahidur Rahman\nমোবাইল: 01305069550\nমোট: 1370 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-27 01:06:37', '2026-01-27 01:06:37'),
(68, 123, 'non_masking', 'প্রিয় Md Nahidur Rahman! আপনার অর্ডার #99056 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1370 Tk. Gadget BD', '01305069550', 1, '0.50', 'success', '2026-01-27 01:07:37', '2026-01-27 01:07:37'),
(69, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 99056\nকাস্টমার: Md Nahidur Rahman\nমোবাইল: 01305069550\nমোট: 1370 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-27 01:07:38', '2026-01-27 01:07:38'),
(70, 123, 'non_masking', 'প্রিয় Jononi Madical Hall! আপনার অর্ডার #69199 সফলভাবে গ্রহণ করা হয়েছে। মোট: 10620 Tk. Gadget BD', '01915711407', 1, '0.50', 'success', '2026-01-27 01:08:44', '2026-01-27 01:08:44'),
(71, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 69199\nকাস্টমার: Jononi Madical Hall\nমোবাইল: 01915711407\nমোট: 10620 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-27 01:08:45', '2026-01-27 01:08:45'),
(72, 123, 'non_masking', 'প্রিয় Md Nahidur Rahman! আপনার অর্ডার #41125 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1270 Tk. Gadget BD', '01305069550', 1, '0.50', 'success', '2026-01-27 01:12:50', '2026-01-27 01:12:50'),
(73, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 41125\nকাস্টমার: Md Nahidur Rahman\nমোবাইল: 01305069550\nমোট: 1270 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-27 01:12:51', '2026-01-27 01:12:51'),
(74, 123, 'non_masking', 'প্রিয় Jononi Madical Hall! আপনার অর্ডার #36140 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1270 Tk. Gadget BD', '01915711407', 1, '0.50', 'success', '2026-01-27 01:16:01', '2026-01-27 01:16:01'),
(75, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 36140\nকাস্টমার: Jononi Madical Hall\nমোবাইল: 01915711407\nমোট: 1270 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-27 01:16:02', '2026-01-27 01:16:02'),
(76, 123, 'non_masking', 'প্রিয় Md Nahidur Rahman! আপনার অর্ডার #88564 সফলভাবে গ্রহণ করা হয়েছে। মোট: 970 Tk. Gadget BD', '01305069550', 1, '0.50', 'success', '2026-01-27 01:19:15', '2026-01-27 01:19:15'),
(77, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 88564\nকাস্টমার: Md Nahidur Rahman\nমোবাইল: 01305069550\nমোট: 970 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-27 01:19:16', '2026-01-27 01:19:16'),
(78, 123, 'non_masking', 'প্রিয় Md Nahidur Rahman! আপনার অর্ডার #63610 সফলভাবে গ্রহণ করা হয়েছে। মোট: 2670 Tk. Gadget BD', '01305069550', 1, '0.50', 'success', '2026-01-27 01:19:55', '2026-01-27 01:19:55'),
(79, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 63610\nকাস্টমার: Md Nahidur Rahman\nমোবাইল: 01305069550\nমোট: 2670 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-27 01:19:56', '2026-01-27 01:19:56'),
(80, 123, 'non_masking', 'প্রিয় Jononi Madical Hall! আপনার অর্ডার #66830 সফলভাবে গ্রহণ করা হয়েছে। মোট: 2877 Tk. Gadget BD', '01915711407', 1, '0.50', 'success', '2026-01-27 01:45:52', '2026-01-27 01:45:52'),
(81, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 66830\nকাস্টমার: Jononi Madical Hall\nমোবাইল: 01915711407\nমোট: 2877 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-27 01:45:53', '2026-01-27 01:45:53'),
(82, 123, 'non_masking', 'প্রিয় Md Nahidur Rahman! আপনার অর্ডার #46329 সফলভাবে গ্রহণ করা হয়েছে। মোট: 2877 Tk. Gadget BD', '01305069550', 1, '0.50', 'success', '2026-01-27 01:46:45', '2026-01-27 01:46:45'),
(83, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 46329\nকাস্টমার: Md Nahidur Rahman\nমোবাইল: 01305069550\nমোট: 2877 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-27 01:46:46', '2026-01-27 01:46:46'),
(84, 123, 'non_masking', 'প্রিয় Md Nahidur Rahman! আপনার অর্ডার #22263 সফলভাবে গ্রহণ করা হয়েছে। মোট: 240 Tk. Gadget BD', '01305069550', 1, '0.50', 'success', '2026-01-27 03:28:29', '2026-01-27 03:28:29'),
(85, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 22263\nকাস্টমার: Md Nahidur Rahman\nমোবাইল: 01305069550\nমোট: 240 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-27 03:28:30', '2026-01-27 03:28:30'),
(86, 123, 'non_masking', 'প্রিয় Elite Design! আপনার অর্ডার #64203 সফলভাবে গ্রহণ করা হয়েছে। মোট: 190 Tk. Gadget BD', '01614628005', 1, '0.50', 'success', '2026-01-27 03:40:02', '2026-01-27 03:40:02'),
(87, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 64203\nকাস্টমার: Elite Design\nমোবাইল: 01614628005\nমোট: 190 Tk Gadget BD', '01849832178', 1, '0.50', 'success', '2026-01-27 03:40:03', '2026-01-27 03:40:03'),
(88, 123, 'non_masking', 'প্রিয় Jakir Hosain! আপনার অর্ডার #24905 সফলভাবে গ্রহণ করা হয়েছে। মোট: 670 Tk. Gadget BD', '01403130512', 1, '0.50', 'success', '2026-01-27 03:48:27', '2026-01-27 03:48:27'),
(89, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 24905\nকাস্টমার: Jakir Hosain\nমোবাইল: 01403130512\nমোট: 670 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-27 03:48:28', '2026-01-27 03:48:28'),
(90, 123, 'non_masking', 'প্রিয় Md Nahidur Rahman! আপনার অর্ডার #60402 সফলভাবে গ্রহণ করা হয়েছে। মোট: 10620 Tk. Gadget BD', '01305069550', 1, '0.50', 'success', '2026-01-27 03:53:00', '2026-01-27 03:53:00'),
(91, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 60402\nকাস্টমার: Md Nahidur Rahman\nমোবাইল: 01305069550\nমোট: 10620 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-27 03:53:01', '2026-01-27 03:53:01'),
(92, 123, 'non_masking', 'প্রিয় Elite Design! আপনার অর্ডার #51806 সফলভাবে গ্রহণ করা হয়েছে। মোট: 190 Tk. Gadget BD', '01614628005', 1, '0.50', 'success', '2026-01-27 13:42:22', '2026-01-27 13:42:22'),
(93, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 51806\nকাস্টমার: Elite Design\nমোবাইল: 01614628005\nমোট: 190 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-27 13:42:23', '2026-01-27 13:42:23'),
(94, 123, 'non_masking', 'প্রিয় Fdash! আপনার অর্ডার #89637 সফলভাবে গ্রহণ করা হয়েছে। মোট: 2270 Tk. Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-27 14:04:14', '2026-01-27 14:04:14'),
(95, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 89637\nকাস্টমার: Fdash\nমোবাইল: 01825428578\nমোট: 2270 Tk Gadget BD', '01775457008', 1, '0.50', 'success', '2026-01-27 14:04:14', '2026-01-27 14:04:14'),
(96, 123, 'non_masking', 'প্রিয় Jononi Madical Hall! আপনার অর্ডার #15716 সফলভাবে গ্রহণ করা হয়েছে। মোট: 23774 Tk. Gadget BD', '01775457008', 1, '0.50', 'success', '2026-01-27 16:27:41', '2026-01-27 16:27:41'),
(97, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 15716\nকাস্টমার: Jononi Madical Hall\nমোবাইল: 01775457008\nমোট: 23774 Tk Gadget BD', '01775457008', 1, '0.50', 'success', '2026-01-27 16:27:41', '2026-01-27 16:27:41'),
(98, 123, 'non_masking', 'প্রিয় Heh! আপনার অর্ডার #30134 সফলভাবে গ্রহণ করা হয়েছে। মোট: 2877 Tk. Gadget BD', '01853353273', 1, '0.50', 'success', '2026-01-27 16:31:31', '2026-01-27 16:31:31'),
(99, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 30134\nকাস্টমার: Heh\nমোবাইল: 01853353273\nমোট: 2877 Tk Gadget BD', '01775457008', 1, '0.50', 'success', '2026-01-27 16:31:32', '2026-01-27 16:31:32'),
(100, 123, 'non_masking', 'প্রিয় Io! আপনার অর্ডার #26928 সফলভাবে গ্রহণ করা হয়েছে। মোট: 2877 Tk. Gadget BD', '01864553644', 1, '0.50', 'success', '2026-01-27 16:36:56', '2026-01-27 16:36:56'),
(101, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 26928\nকাস্টমার: Io\nমোবাইল: 01864553644\nমোট: 2877 Tk Gadget BD', '01775457008', 1, '0.50', 'success', '2026-01-27 16:37:00', '2026-01-27 16:37:00'),
(102, 123, 'non_masking', 'প্রিয় Md Nahidur Rahman! আপনার অর্ডার #72575 সফলভাবে গ্রহণ করা হয়েছে। মোট: 190 Tk. Gadget BD', '01305069550', 1, '0.50', 'success', '2026-01-27 22:34:09', '2026-01-27 22:34:09'),
(103, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 72575\nকাস্টমার: Md Nahidur Rahman\nমোবাইল: 01305069550\nমোট: 190 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-27 22:34:13', '2026-01-27 22:34:13'),
(104, 123, 'non_masking', 'প্রিয় Md Nahidur Rahman! আপনার অর্ডার #69352 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1370 Tk. Gadget BD', '01305069550', 1, '0.50', 'success', '2026-01-27 22:51:26', '2026-01-27 22:51:26'),
(105, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 69352\nকাস্টমার: Md Nahidur Rahman\nমোবাইল: 01305069550\nমোট: 1370 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-27 22:51:27', '2026-01-27 22:51:27'),
(106, 123, 'non_masking', 'প্রিয় Elite Design! আপনার অর্ডার #68090 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1420 Tk. Gadget BD', '01614628005', 1, '0.50', 'success', '2026-01-27 22:57:00', '2026-01-27 22:57:00'),
(107, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 68090\nকাস্টমার: Elite Design\nমোবাইল: 01614628005\nমোট: 1420 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-27 22:57:01', '2026-01-27 22:57:01'),
(108, 123, 'non_masking', 'প্রিয় Jakir Hosain! আপনার অর্ডার #53131 সফলভাবে গ্রহণ করা হয়েছে। মোট: 2670 Tk. Gadget BD', '01403130512', 1, '0.50', 'success', '2026-01-27 23:08:28', '2026-01-27 23:08:28'),
(109, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 53131\nকাস্টমার: Jakir Hosain\nমোবাইল: 01403130512\nমোট: 2670 Tk Gadget BD', '01849832178', 1, '0.50', 'success', '2026-01-27 23:08:30', '2026-01-27 23:08:30'),
(110, 123, 'non_masking', 'প্রিয় Jakir Hosain! আপনার অর্ডার #41681 সফলভাবে গ্রহণ করা হয়েছে। মোট: 190 Tk. Gadget BD', '01403130512', 1, '0.50', 'success', '2026-01-27 23:14:34', '2026-01-27 23:14:34'),
(111, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 41681\nকাস্টমার: Jakir Hosain\nমোবাইল: 01403130512\nমোট: 190 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-27 23:14:35', '2026-01-27 23:14:35'),
(112, 123, 'non_masking', 'প্রিয় Jakir Hosain! আপনার অর্ডার #13027 সফলভাবে গ্রহণ করা হয়েছে। মোট: 190 Tk. Gadget BD', '01403130512', 1, '0.50', 'success', '2026-01-27 23:18:09', '2026-01-27 23:18:09'),
(113, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 13027\nকাস্টমার: Jakir Hosain\nমোবাইল: 01403130512\nমোট: 190 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-27 23:18:09', '2026-01-27 23:18:09'),
(114, 123, 'non_masking', 'প্রিয় Elite Design! আপনার অর্ডার #66770 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1370 Tk. Gadget BD', '01614628005', 1, '0.50', 'success', '2026-01-27 23:30:14', '2026-01-27 23:30:14'),
(115, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 66770\nকাস্টমার: Elite Design\nমোবাইল: 01614628005\nমোট: 1370 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-27 23:30:15', '2026-01-27 23:30:15'),
(116, 123, 'non_masking', 'Dear Jononi Madical Hall!\r\nYour forgot password verify OTP is 5539 \r\nThank you for using Gadget BD', '01775457008', 1, '0.50', 'success', '2026-01-28 01:15:45', '2026-01-28 01:15:45'),
(117, 123, 'non_masking', 'প্রিয় Elite Design! আপনার অর্ডার #89223 সফলভাবে গ্রহণ করা হয়েছে। মোট: 670 Tk. Gadget BD', '01614628005', 1, '0.50', 'success', '2026-01-31 04:40:29', '2026-01-31 04:40:29'),
(118, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 89223\nকাস্টমার: Elite Design\nমোবাইল: 01614628005\nমোট: 670 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-31 04:40:32', '2026-01-31 04:40:32'),
(119, 123, 'non_masking', 'প্রিয় Md Nahidur Rahman! আপনার অর্ডার #59398 সফলভাবে গ্রহণ করা হয়েছে। মোট: 670 Tk. Gadget BD', '01305069550', 1, '0.50', 'success', '2026-01-31 04:43:13', '2026-01-31 04:43:13'),
(120, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 59398\nকাস্টমার: Md Nahidur Rahman\nমোবাইল: 01305069550\nমোট: 670 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-31 04:43:14', '2026-01-31 04:43:14'),
(121, 123, 'non_masking', 'প্রিয় Jononi Madical Hall! আপনার অর্ডার #22894 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1370 Tk. Gadget BD', '01915711407', 1, '0.50', 'success', '2026-01-31 04:50:32', '2026-01-31 04:50:32'),
(122, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 22894\nকাস্টমার: Jononi Madical Hall\nমোবাইল: 01915711407\nমোট: 1370 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-31 04:50:33', '2026-01-31 04:50:33'),
(123, 123, 'non_masking', 'প্রিয় Md Nahidur Rahman! আপনার অর্ডার #75216 সফলভাবে গ্রহণ করা হয়েছে। মোট: 200 Tk. Gadget BD', '01305069550', 1, '0.50', 'success', '2026-01-31 04:53:58', '2026-01-31 04:53:58'),
(124, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 75216\nকাস্টমার: Md Nahidur Rahman\nমোবাইল: 01305069550\nমোট: 200 Tk Gadget BD', '01849832178', 1, '0.50', 'success', '2026-01-31 04:53:59', '2026-01-31 04:53:59'),
(125, 123, 'non_masking', 'প্রিয় Jakir Hosain! আপনার অর্ডার #12007 সফলভাবে গ্রহণ করা হয়েছে। মোট: 970 Tk. Gadget BD', '01403130512', 1, '0.50', 'success', '2026-01-31 04:57:18', '2026-01-31 04:57:18'),
(126, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 12007\nকাস্টমার: Jakir Hosain\nমোবাইল: 01403130512\nমোট: 970 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-31 04:57:22', '2026-01-31 04:57:22'),
(127, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 45353\nকাস্টমার: Elite Design\nমোবাইল: 01614628005\nমোট: 670 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-31 05:00:56', '2026-01-31 05:00:56'),
(128, 123, 'non_masking', 'প্রিয় Md Nahidur Rahman! আপনার অর্ডার #65167 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1270 Tk. Gadget BD', '01305069550', 1, '0.50', 'success', '2026-01-31 05:03:27', '2026-01-31 05:03:27'),
(129, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 65167\nকাস্টমার: Md Nahidur Rahman\nমোবাইল: 01305069550\nমোট: 1270 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-31 05:03:28', '2026-01-31 05:03:28'),
(130, 123, 'non_masking', 'প্রিয় Elite Design! আপনার অর্ডার #27731 সফলভাবে গ্রহণ করা হয়েছে। মোট: 190 Tk. Gadget BD', '01614628005', 1, '0.50', 'success', '2026-01-31 05:08:03', '2026-01-31 05:08:03'),
(131, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 27731\nকাস্টমার: Elite Design\nমোবাইল: 01614628005\nমোট: 190 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-31 05:08:04', '2026-01-31 05:08:04'),
(132, 123, 'non_masking', 'প্রিয় Jakir Hosain! আপনার অর্ডার #47790 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1370 Tk. Gadget BD', '01403130512', 1, '0.50', 'success', '2026-01-31 05:08:50', '2026-01-31 05:08:50'),
(133, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 47790\nকাস্টমার: Jakir Hosain\nমোবাইল: 01403130512\nমোট: 1370 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-01-31 05:08:51', '2026-01-31 05:08:51'),
(134, 123, 'non_masking', 'nsxkjsnxjks', '01987671928', 1, '0.50', 'success', '2026-02-01 09:08:06', '2026-02-01 09:08:06'),
(135, 123, 'non_masking', 'okkkkkk', '01857546174', 1, '0.50', 'success', '2026-02-01 09:08:31', '2026-02-01 09:08:31'),
(136, 123, 'non_masking', 'hi', '01766126426', 1, '0.50', 'success', '2026-02-01 11:17:33', '2026-02-01 11:17:33'),
(137, 123, 'non_masking', 'Dear : Mini Portable Ha,\r\nYour order (Order ID: 13418) status has been updated to: Cancelled.\r\nThank you for using Gadget BD!', '01857546171', 1, '0.50', 'success', '2026-02-02 05:55:04', '2026-02-02 05:55:04'),
(138, 123, 'non_masking', 'প্রিয় Shaki! আপনার অর্ডার #64843 সফলভাবে গ্রহণ করা হয়েছে। মোট: 250 Tk. Gadget BD', '01303383666', 1, '0.50', 'success', '2026-02-02 07:36:30', '2026-02-02 07:36:30'),
(139, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 64843\nকাস্টমার: Shaki\nমোবাইল: 01303383666\nমোট: 250 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-02-02 07:36:31', '2026-02-02 07:36:31'),
(140, 123, 'non_masking', 'প্রিয় Nasim! আপনার অর্ডার #30748 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1370 Tk. Gadget BD', '01879782299', 1, '0.50', 'success', '2026-02-02 08:28:28', '2026-02-02 08:28:28'),
(141, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 30748\nকাস্টমার: Nasim\nমোবাইল: 01879782299\nমোট: 1370 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-02-02 08:28:28', '2026-02-02 08:28:28'),
(142, 123, 'non_masking', 'Dear Torikul Islam Shawon,\r\nYour order (Order ID: 75455) status has been updated to: Completed.\r\nThank you for using Gadget BD!', '01306649656', 1, '0.50', 'success', '2026-02-02 11:56:47', '2026-02-02 11:56:47'),
(143, 123, 'non_masking', 'Hi', '01306649656', 1, '0.50', 'success', '2026-02-02 11:59:25', '2026-02-02 11:59:25'),
(144, 123, 'non_masking', 'I love You', '01306649656', 1, '0.50', 'success', '2026-02-02 11:59:54', '2026-02-02 11:59:54'),
(145, 123, 'non_masking', 'প্রিয় Faysal Mahamud! আপনার অর্ডার #94870 সফলভাবে গ্রহণ করা হয়েছে। মোট: 3 Tk. Gadget BD', '01811212974', 1, '0.50', 'success', '2026-02-02 21:12:55', '2026-02-02 21:12:55'),
(146, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 94870\nকাস্টমার: Faysal Mahamud\nমোবাইল: 01811212974\nমোট: 3 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-02-02 21:12:56', '2026-02-02 21:12:56'),
(147, 123, 'non_masking', 'প্রিয় Faysal Mahamud! আপনার অর্ডার #34360 সফলভাবে গ্রহণ করা হয়েছে। মোট: 3 Tk. Gadget BD', '01811212974', 1, '0.50', 'success', '2026-02-02 21:14:25', '2026-02-02 21:14:25'),
(148, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 34360\nকাস্টমার: Faysal Mahamud\nমোবাইল: 01811212974\nমোট: 3 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-02-02 21:14:26', '2026-02-02 21:14:26'),
(149, 123, 'non_masking', 'প্রিয় akbor  hossain! আপনার অর্ডার #48361 সফলভাবে গ্রহণ করা হয়েছে। মোট: 4002 Tk. Bazar Point 24', '01715677191', 1, '0.50', 'success', '2026-02-03 06:41:31', '2026-02-03 06:41:31'),
(150, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 48361\nকাস্টমার: akbor  hossain\nমোবাইল: 01715677191\nমোট: 4002 Tk Bazar Point 24', '01825428578', 1, '0.50', 'success', '2026-02-03 06:41:32', '2026-02-03 06:41:32'),
(151, 123, 'non_masking', 'প্রিয় Sheikh TamimMahmud! আপনার অর্ডার #70795 সফলভাবে গ্রহণ করা হয়েছে। মোট: 190 Tk. Gadget BD', '01611954617', 1, '0.50', 'success', '2026-02-03 11:55:47', '2026-02-03 11:55:47'),
(152, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 70795\nকাস্টমার: Sheikh TamimMahmud\nমোবাইল: 01611954617\nমোট: 190 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-02-03 11:55:48', '2026-02-03 11:55:48'),
(153, 123, 'non_masking', 'প্রিয় Jononi Madical Hall! আপনার অর্ডার #82078 সফলভাবে গ্রহণ করা হয়েছে। মোট: 71 Tk. Gadget BD', '01775457008', 1, '0.50', 'success', '2026-02-03 14:29:54', '2026-02-03 14:29:54'),
(154, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 82078\nকাস্টমার: Jononi Madical Hall\nমোবাইল: 01775457008\nমোট: 71 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-02-03 14:29:54', '2026-02-03 14:29:54'),
(155, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 68232\nকাস্টমার: Korim\nমোবাইল: 00000000000\nমোট: 2270 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-02-03 22:47:46', '2026-02-03 22:47:46'),
(156, 123, 'non_masking', 'Hello', '01816785895', 1, '0.50', 'success', '2026-02-04 00:47:27', '2026-02-04 00:47:27'),
(157, 123, 'non_masking', 'প্রিয় Mkh! আপনার অর্ডার #63652 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1320 Tk. Gadget BD', '01723192029', 1, '0.50', 'success', '2026-02-04 03:03:14', '2026-02-04 03:03:14'),
(158, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 63652\nকাস্টমার: Mkh\nমোবাইল: 01723192029\nমোট: 1320 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-02-04 03:03:15', '2026-02-04 03:03:15'),
(159, 123, 'non_masking', 'প্রিয় Nasim! আপনার অর্ডার #20235 সফলভাবে গ্রহণ করা হয়েছে। মোট: 837 Tk. Dozo BD', '01400054000', 1, '0.50', 'success', '2026-02-04 04:26:42', '2026-02-04 04:26:42'),
(160, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 20235\nকাস্টমার: Nasim\nমোবাইল: 01400054000\nমোট: 837 Tk Dozo BD', '01825428578', 1, '0.50', 'success', '2026-02-04 04:26:44', '2026-02-04 04:26:44'),
(161, 123, 'non_masking', 'প্রিয় JIboin Mahmud! আপনার অর্ডার #80582 সফলভাবে গ্রহণ করা হয়েছে। মোট: 4460 Tk. Dozo BD', '01400054000', 1, '0.50', 'success', '2026-02-04 04:56:34', '2026-02-04 04:56:34'),
(162, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 80582\nকাস্টমার: JIboin Mahmud\nমোবাইল: 01400054000\nমোট: 4460 Tk Dozo BD', '01825428578', 1, '0.50', 'success', '2026-02-04 04:56:36', '2026-02-04 04:56:36'),
(163, 123, 'non_masking', 'প্রিয় Abdur Rahman! আপনার অর্ডার #11302 সফলভাবে গ্রহণ করা হয়েছে। মোট: 2320 Tk. Luxury Bag House', '01973192029', 1, '0.50', 'success', '2026-02-04 05:31:45', '2026-02-04 05:31:45'),
(164, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 11302\nকাস্টমার: Abdur Rahman\nমোবাইল: 01973192029\nমোট: 2320 Tk Luxury Bag House', '01825428578', 1, '0.50', 'success', '2026-02-04 05:31:46', '2026-02-04 05:31:46'),
(165, 123, 'non_masking', 'প্রিয় লালন ব্যান্ড! আপনার অর্ডার #35204 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1420 Tk. Luxury Bag House', '01723192029', 1, '0.50', 'success', '2026-02-04 05:35:24', '2026-02-04 05:35:24'),
(166, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 35204\nকাস্টমার: লালন ব্যান্ড\nমোবাইল: 01723192029\nমোট: 1420 Tk Luxury Bag House', '01825428578', 1, '0.50', 'success', '2026-02-04 05:35:25', '2026-02-04 05:35:25'),
(167, 123, 'non_masking', 'gwgsrgshigshgshglshglshglshgsglshghslghhgs', '01712745322', 1, '0.50', 'success', '2026-02-04 05:41:05', '2026-02-04 05:41:05'),
(168, 123, 'non_masking', 'gwgsrgshigshgshglshglshglshgsglshghslghhgs', '01712745322', 1, '0.50', 'success', '2026-02-04 05:41:06', '2026-02-04 05:41:06'),
(169, 123, 'non_masking', 'প্রিয় ppp,0! আপনার অর্ডার #96621 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1320 Tk. Luxury Bag House', '01944777624', 1, '0.50', 'success', '2026-02-04 05:52:45', '2026-02-04 05:52:45'),
(170, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 96621\nকাস্টমার: ppp,0\nমোবাইল: 01944777624\nমোট: 1320 Tk Luxury Bag House', '01825428578', 1, '0.50', 'success', '2026-02-04 05:52:46', '2026-02-04 05:52:46'),
(171, 123, 'non_masking', 'প্রিয় Sheikh kamal! আপনার অর্ডার #64298 সফলভাবে গ্রহণ করা হয়েছে। মোট: 2110 Tk. Luxury Bag House', '01973192029', 1, '0.50', 'success', '2026-02-04 09:14:39', '2026-02-04 09:14:39'),
(172, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 64298\nকাস্টমার: Sheikh kamal\nমোবাইল: 01973192029\nমোট: 2110 Tk Luxury Bag House', '01825428578', 1, '0.50', 'success', '2026-02-04 09:14:40', '2026-02-04 09:14:40'),
(173, 123, 'non_masking', 'প্রিয় MD REZA ARIF CHANCHAL! আপনার অর্ডার #83525 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1270 Tk. ZMR Desir', '01720834873', 1, '0.50', 'success', '2026-02-04 10:20:39', '2026-02-04 10:20:39'),
(174, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 83525\nকাস্টমার: MD REZA ARIF CHANCHAL\nমোবাইল: 01720834873\nমোট: 1270 Tk ZMR Desir', '01825428578', 1, '0.50', 'success', '2026-02-04 10:20:40', '2026-02-04 10:20:40'),
(175, 123, 'non_masking', 'প্রিয় MD REZA ARIF CHANCHAL! আপনার অর্ডার #17417 সফলভাবে গ্রহণ করা হয়েছে। মোট: 2270 Tk. ZMR Desir', '01720834873', 1, '0.50', 'success', '2026-02-04 10:21:31', '2026-02-04 10:21:31'),
(176, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 17417\nকাস্টমার: MD REZA ARIF CHANCHAL\nমোবাইল: 01720834873\nমোট: 2270 Tk ZMR Desir', '01825428578', 1, '0.50', 'success', '2026-02-04 10:21:34', '2026-02-04 10:21:34'),
(177, 123, 'non_masking', 'প্রিয় Lamha! আপনার অর্ডার #65141 সফলভাবে গ্রহণ করা হয়েছে। মোট: 2110 Tk. Luxury Bag House', '01336585871', 1, '0.50', 'success', '2026-02-04 10:30:05', '2026-02-04 10:30:05'),
(178, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 65141\nকাস্টমার: Lamha\nমোবাইল: 01336585871\nমোট: 2110 Tk Luxury Bag House', '01825428578', 1, '0.50', 'success', '2026-02-04 10:30:06', '2026-02-04 10:30:06'),
(179, 123, 'non_masking', 'প্রিয় রাকিবুল হাসান! আপনার অর্ডার #50609 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1320 Tk. Bikroyhost', '01731995150', 1, '0.50', 'success', '2026-02-04 11:09:29', '2026-02-04 11:09:29'),
(180, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 50609\nকাস্টমার: রাকিবুল হাসান\nমোবাইল: 01731995150\nমোট: 1320 Tk Bikroyhost', '01825428578', 1, '0.50', 'success', '2026-02-04 11:09:30', '2026-02-04 11:09:30'),
(181, 123, 'non_masking', 'প্রিয় akkas! আপনার অর্ডার #36391 সফলভাবে গ্রহণ করা হয়েছে। মোট: 2110 Tk. Luxury Bag House', '01918648843', 1, '0.50', 'success', '2026-02-04 11:25:03', '2026-02-04 11:25:03'),
(182, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 36391\nকাস্টমার: akkas\nমোবাইল: 01918648843\nমোট: 2110 Tk Luxury Bag House', '01825428578', 1, '0.50', 'success', '2026-02-04 11:25:04', '2026-02-04 11:25:04'),
(183, 123, 'non_masking', 'Boss', '01711337542', 1, '0.50', 'success', '2026-02-04 12:29:15', '2026-02-04 12:29:15'),
(184, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 78942\nকাস্টমার: ami\nমোবাইল: 01234567891\nমোট: 10570 Tk Best Deal BD', '01825428578', 1, '0.50', 'success', '2026-02-04 14:12:45', '2026-02-04 14:12:45'),
(185, 123, 'non_masking', 'প্রিয় sd! আপনার অর্ডার #51962 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1420 Tk. Nimni Mirza', '01712642662', 1, '0.50', 'success', '2026-02-04 23:04:46', '2026-02-04 23:04:46'),
(186, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 51962\nকাস্টমার: sd\nমোবাইল: 01712642662\nমোট: 1420 Tk Nimni Mirza', '01825428578', 1, '0.50', 'success', '2026-02-04 23:04:47', '2026-02-04 23:04:47'),
(187, 123, 'non_masking', 'প্রিয় DDDDD! আপনার অর্ডার #60425 সফলভাবে গ্রহণ করা হয়েছে। মোট: 71 Tk. ZMR Desir', '01745454545', 1, '0.50', 'success', '2026-02-04 23:46:59', '2026-02-04 23:46:59'),
(188, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 60425\nকাস্টমার: DDDDD\nমোবাইল: 01745454545\nমোট: 71 Tk ZMR Desir', '01825428578', 1, '0.50', 'success', '2026-02-04 23:46:59', '2026-02-04 23:46:59'),
(189, 123, 'non_masking', 'প্রিয় Asif Anam Khan! আপনার অর্ডার #20224 সফলভাবে গ্রহণ করা হয়েছে। মোট: 21070 Tk. ZMR Desir', '01643734728', 1, '0.50', 'success', '2026-02-05 00:14:20', '2026-02-05 00:14:20'),
(190, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 20224\nকাস্টমার: Asif Anam Khan\nমোবাইল: 01643734728\nমোট: 21070 Tk ZMR Desir', '01825428578', 1, '0.50', 'success', '2026-02-05 00:14:21', '2026-02-05 00:14:21'),
(191, 123, 'non_masking', 'প্রিয় slfdkjsl! আপনার অর্ডার #23730 সফলভাবে গ্রহণ করা হয়েছে। মোট: 10621 Tk. Gadget BD', '01812294417', 1, '0.50', 'success', '2026-02-05 09:22:10', '2026-02-05 09:22:10'),
(192, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 23730\nকাস্টমার: slfdkjsl\nমোবাইল: 01812294417\nমোট: 10621 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-02-05 09:22:10', '2026-02-05 09:22:10'),
(193, 123, 'non_masking', 'প্রিয় Al MAMUN! আপনার অর্ডার #30955 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1400 Tk. NOOR eMART', '01725663525', 1, '0.50', 'success', '2026-02-05 10:34:26', '2026-02-05 10:34:26'),
(194, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 30955\nকাস্টমার: Al MAMUN\nমোবাইল: 01725663525\nমোট: 1400 Tk NOOR eMART', '01825428578', 1, '0.50', 'success', '2026-02-05 10:34:27', '2026-02-05 10:34:27'),
(195, 123, 'non_masking', 'প্রিয় MD JOWEL MIAH! আপনার অর্ডার #95509 সফলভাবে গ্রহণ করা হয়েছে। মোট: 710 Tk. NOOR eMART', '01716309316', 1, '0.50', 'success', '2026-02-05 11:03:10', '2026-02-05 11:03:10'),
(196, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 95509\nকাস্টমার: MD JOWEL MIAH\nমোবাইল: 01716309316\nমোট: 710 Tk NOOR eMART', '01825428578', 1, '0.50', 'success', '2026-02-05 11:03:11', '2026-02-05 11:03:11'),
(197, 123, 'non_masking', 'প্রিয় azim! আপনার অর্ডার #20531 সফলভাবে গ্রহণ করা হয়েছে। মোট: 2720 Tk. Gadget BD', '01830047440', 1, '0.50', 'success', '2026-02-06 03:00:15', '2026-02-06 03:00:15'),
(198, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 20531\nকাস্টমার: azim\nমোবাইল: 01830047440\nমোট: 2720 Tk Gadget BD', '01825428578', 1, '0.50', 'success', '2026-02-06 03:00:16', '2026-02-06 03:00:16'),
(199, 123, 'non_masking', 'Dear azim,\r\nYour order (Order ID: 53730) status has been updated to: Completed.\r\nThank you for using Gadget BD!', '01830047640', 1, '0.50', 'success', '2026-02-06 03:10:18', '2026-02-06 03:10:18'),
(200, 123, 'non_masking', 'প্রিয় Sagor! আপনার অর্ডার #28242 সফলভাবে গ্রহণ করা হয়েছে। মোট: 71 Tk. Gadget BD', '01711337542', 1, '0.50', 'success', '2026-02-06 03:29:38', '2026-02-06 03:29:38'),
(201, 123, 'non_masking', 'প্রিয় barik! আপনার অর্ডার #34840 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1370 Tk. Gadget BD', '01766126426', 1, '0.50', 'success', '2026-02-06 03:31:12', '2026-02-06 03:31:12'),
(202, 123, 'non_masking', 'প্রিয় Mini Multi Cooker! আপনার অর্ডার #30362 সফলভাবে গ্রহণ করা হয়েছে। মোট: 620 Tk. Kena Bikri', '01857546174', 1, '0.50', 'success', '2026-02-06 05:14:14', '2026-02-06 05:14:14'),
(203, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 30362\nকাস্টমার: Mini Multi Cooker\nমোবাইল: 01857546174\nমোট: 620 Tk Kena Bikri', '01825428578', 1, '0.50', 'success', '2026-02-06 05:14:14', '2026-02-06 05:14:14'),
(204, 181, 'non_masking', '55', '01973192029', 1, '0.50', 'success', '2026-02-08 12:04:34', '2026-02-08 12:04:34'),
(205, 181, 'non_masking', 'hi', '01973192029', 1, '0.50', 'success', '2026-02-08 12:10:11', '2026-02-08 12:10:11'),
(206, 181, 'non_masking', 'প্রিয় লালন ব্যান্ড! আপনার অর্ডার #79377 সফলভাবে গ্রহণ করা হয়েছে। মোট: 2070 Tk. Luxury Bag House', '01723192029', 1, '0.50', 'success', '2026-02-08 12:10:54', '2026-02-08 12:10:54'),
(207, 181, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 79377\nকাস্টমার: লালন ব্যান্ড\nমোবাইল: 01723192029\nমোট: 2070 Tk Luxury Bag House', '01973192029', 1, '0.50', 'success', '2026-02-08 12:10:55', '2026-02-08 12:10:55'),
(208, 190, 'non_masking', 'সেলফি নাও, স্মাইল বাড়াও!', '01754529810', 1, '0.50', 'success', '2026-02-08 22:49:07', '2026-02-08 22:49:07'),
(209, 190, 'non_masking', 'সেলফির জাদু, তোমার হাতের নাগালে!\r\n\r\nসব সেলফি হোক স্টানিং!\r\n\r\nতোমার নিজেকে আরও সুন্দরভাবে ধরো!\r\n\r\nহাল্কা, ঝকঝকে, সবসময় প্রস্তুত!\r\n\r\nফটো মোমেন্টগুলোকে স্মৃতি বানাও!\r\n\r\nসেলফির সেরা সাথী!\r\n\r\nএক ক্লিকে পারফেক্ট লুক!', '01754529810', 1, '0.50', 'success', '2026-02-08 23:16:43', '2026-02-08 23:16:43'),
(210, 190, 'non_masking', 'প্রিয় rana! আপনার অর্ডার #87677 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1320 Tk. E Selfie', '01999416638', 1, '0.50', 'success', '2026-02-09 00:41:27', '2026-02-09 00:41:27'),
(211, 190, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 87677\nকাস্টমার: rana\nমোবাইল: 01999416638\nমোট: 1320 Tk E Selfie', '01754529810', 1, '0.50', 'success', '2026-02-09 00:41:28', '2026-02-09 00:41:28'),
(212, 190, 'non_masking', 'Dear rana,\r\nYour order (Order ID: 87677) status has been updated to: Cancelled.\r\nThank you for using E Selfie!', '01999416638', 1, '0.50', 'success', '2026-02-09 00:44:17', '2026-02-09 00:44:17'),
(213, 190, 'non_masking', 'Dear rana,\r\nYour order (Order ID: 97913) status has been updated to: Cancelled.\r\nThank you for using E-selfie.shop!', '01999416638', 1, '0.50', 'success', '2026-02-09 07:22:29', '2026-02-09 07:22:29'),
(214, 190, 'non_masking', 'প্রিয় AMINUL Mia! আপনার অর্ডার #52502 সফলভাবে গ্রহণ করা হয়েছে। মোট: 2320 Tk. E-selfie.shop', '01757196849', 1, '0.50', 'success', '2026-02-10 09:19:05', '2026-02-10 09:19:05'),
(215, 190, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 52502\nকাস্টমার: AMINUL Mia\nমোবাইল: 01757196849\nমোট: 2320 Tk E-selfie.shop', '01754529810', 1, '0.50', 'success', '2026-02-10 09:19:06', '2026-02-10 09:19:06'),
(216, 190, 'non_masking', 'Dear AMINUL Mia,\r\nYour order (Order ID: 52502) status has been updated to: Processing.\r\nThank you for using E-selfie.shop!', '01757196849', 1, '0.50', 'success', '2026-02-10 09:24:38', '2026-02-10 09:24:38'),
(217, 181, 'non_masking', 'প্রিয় Lamha akter! আপনার অর্ডার #93605 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1770 Tk. Luxury Bag House', '01973192029', 1, '0.50', 'success', '2026-02-10 21:48:12', '2026-02-10 21:48:12'),
(218, 181, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 93605\nকাস্টমার: Lamha akter\nমোবাইল: 01973192029\nমোট: 1770 Tk Luxury Bag House', '01973192029', 1, '0.50', 'success', '2026-02-10 21:48:13', '2026-02-10 21:48:13'),
(219, 190, 'non_masking', 'প্রিয় Rahman! আপনার অর্ডার #76748 সফলভাবে গ্রহণ করা হয়েছে। মোট: 10620 Tk. E-selfie.shop', '01999416638', 1, '0.50', 'success', '2026-02-13 12:21:19', '2026-02-13 12:21:19'),
(220, 190, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 76748\nকাস্টমার: Rahman\nমোবাইল: 01999416638\nমোট: 10620 Tk E-selfie.shop', '01754529810', 1, '0.50', 'success', '2026-02-13 12:21:20', '2026-02-13 12:21:20'),
(221, 181, 'non_masking', 'প্রিয় Jannat! আপনার অর্ডার #84636 সফলভাবে গ্রহণ করা হয়েছে। মোট: 2300 Tk. Luxury Bag House', '01724013488', 1, '0.50', 'success', '2026-02-15 08:59:55', '2026-02-15 08:59:55'),
(222, 181, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 84636\nকাস্টমার: Jannat\nমোবাইল: 01724013488\nমোট: 2300 Tk Luxury Bag House', '01973192029', 1, '0.50', 'success', '2026-02-15 08:59:55', '2026-02-15 08:59:55'),
(223, 190, 'non_masking', 'Dear RANA,\r\nYour order (Order ID: 93196) status has been updated to: Cancelled.\r\nThank you for using Gadget BD!', '01999416638', 1, '0.50', 'success', '2026-02-15 09:30:02', '2026-02-15 09:30:02'),
(224, 190, 'non_masking', 'প্রিয় RANA! আপনার অর্ডার #51400 সফলভাবে গ্রহণ করা হয়েছে। মোট: 121 Tk. Gadget BD', '01999416638', 1, '0.50', 'success', '2026-02-15 09:31:46', '2026-02-15 09:31:46'),
(225, 190, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 51400\nকাস্টমার: RANA\nমোবাইল: 01999416638\nমোট: 121 Tk Gadget BD', '01754529810', 1, '0.50', 'success', '2026-02-15 09:31:50', '2026-02-15 09:31:50'),
(226, 190, 'non_masking', 'প্রিয় RANA! আপনার অর্ডার #65750 সফলভাবে গ্রহণ করা হয়েছে। মোট: 2320 Tk. E-selfie.shop', '01999416638', 1, '0.50', 'success', '2026-02-15 10:23:56', '2026-02-15 10:23:56'),
(227, 190, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 65750\nকাস্টমার: RANA\nমোবাইল: 01999416638\nমোট: 2320 Tk E-selfie.shop', '01754529810', 1, '0.50', 'success', '2026-02-15 10:23:57', '2026-02-15 10:23:57'),
(228, 190, 'non_masking', 'প্রিয় RANA! আপনার অর্ডার #20547 সফলভাবে গ্রহণ করা হয়েছে। মোট: 2320 Tk. E-selfie.shop', '01999416638', 1, '0.50', 'success', '2026-02-15 10:38:55', '2026-02-15 10:38:55'),
(229, 190, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 20547\nকাস্টমার: RANA\nমোবাইল: 01999416638\nমোট: 2320 Tk E-selfie.shop', '01754529810', 1, '0.50', 'success', '2026-02-15 10:38:58', '2026-02-15 10:38:58'),
(230, 190, 'non_masking', 'প্রিয় sdf! আপনার অর্ডার #63856 সফলভাবে গ্রহণ করা হয়েছে। মোট: 2320 Tk. E-selfie.shop', '01754529810', 1, '0.50', 'success', '2026-02-16 00:41:57', '2026-02-16 00:41:57'),
(231, 190, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 63856\nকাস্টমার: sdf\nমোবাইল: 01754529810\nমোট: 2320 Tk E-selfie.shop', '01754529810', 1, '0.50', 'success', '2026-02-16 00:41:57', '2026-02-16 00:41:57'),
(232, 190, 'non_masking', 'প্রিয় RANA! আপনার অর্ডার #30851 সফলভাবে গ্রহণ করা হয়েছে। মোট: 71 Tk. E-selfie.shop', '01999416638', 1, '0.50', 'success', '2026-02-16 00:43:00', '2026-02-16 00:43:00'),
(233, 190, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 30851\nকাস্টমার: RANA\nমোবাইল: 01999416638\nমোট: 71 Tk E-selfie.shop', '01754529810', 1, '0.50', 'success', '2026-02-16 00:43:01', '2026-02-16 00:43:01'),
(234, 190, 'non_masking', 'প্রিয় RANA! আপনার অর্ডার #96270 সফলভাবে গ্রহণ করা হয়েছে। মোট: 71 Tk. E-selfie.shop', '01999416638', 1, '0.50', 'success', '2026-02-16 00:44:10', '2026-02-16 00:44:10'),
(235, 190, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 96270\nকাস্টমার: RANA\nমোবাইল: 01999416638\nমোট: 71 Tk E-selfie.shop', '01754529810', 1, '0.50', 'success', '2026-02-16 00:44:11', '2026-02-16 00:44:11'),
(236, 190, 'non_masking', 'প্রিয় RANA! আপনার অর্ডার #57132 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1370 Tk. E-selfie.shop', '01999416638', 1, '0.50', 'success', '2026-02-16 00:45:08', '2026-02-16 00:45:08'),
(237, 190, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 57132\nকাস্টমার: RANA\nমোবাইল: 01999416638\nমোট: 1370 Tk E-selfie.shop', '01754529810', 1, '0.50', 'success', '2026-02-16 00:45:09', '2026-02-16 00:45:09'),
(238, 190, 'non_masking', 'প্রিয় RANA! আপনার অর্ডার #52175 সফলভাবে গ্রহণ করা হয়েছে। মোট: 2270 Tk. E-selfie.shop', '01999416638', 1, '0.50', 'success', '2026-02-16 00:59:14', '2026-02-16 00:59:14'),
(239, 190, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 52175\nকাস্টমার: RANA\nমোবাইল: 01999416638\nমোট: 2270 Tk E-selfie.shop', '01754529810', 1, '0.50', 'success', '2026-02-16 00:59:15', '2026-02-16 00:59:15'),
(240, 190, 'non_masking', 'প্রিয় RANA! আপনার অর্ডার #57766 সফলভাবে গ্রহণ করা হয়েছে। মোট: 10620 Tk. E-selfie.shop', '01999416638', 1, '0.50', 'success', '2026-02-16 01:39:26', '2026-02-16 01:39:26'),
(241, 190, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 57766\nকাস্টমার: RANA\nমোবাইল: 01999416638\nমোট: 10620 Tk E-selfie.shop', '01754529810', 1, '0.50', 'success', '2026-02-16 01:39:27', '2026-02-16 01:39:27'),
(242, 190, 'non_masking', 'প্রিয় RANA! আপনার অর্ডার #17726 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1370 Tk. E-selfie.shop', '01999416638', 1, '0.50', 'success', '2026-02-16 01:47:58', '2026-02-16 01:47:58'),
(243, 190, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 17726\nকাস্টমার: RANA\nমোবাইল: 01999416638\nমোট: 1370 Tk E-selfie.shop', '01754529810', 1, '0.50', 'success', '2026-02-16 01:47:59', '2026-02-16 01:47:59'),
(244, 190, 'non_masking', 'প্রিয় Juyel! আপনার অর্ডার #14087 সফলভাবে গ্রহণ করা হয়েছে। মোট: 2320 Tk. E-selfie.shop', '01754529810', 1, '0.50', 'success', '2026-02-16 12:22:15', '2026-02-16 12:22:15'),
(245, 190, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 14087\nকাস্টমার: Juyel\nমোবাইল: 01754529810\nমোট: 2320 Tk E-selfie.shop', '01754529810', 1, '0.50', 'success', '2026-02-16 12:22:17', '2026-02-16 12:22:17'),
(246, 181, 'non_masking', 'প্রিয় L016 Strone Party Purse! আপনার অর্ডার #17979 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1750 Tk. Luxury Bag House', '01724013488', 1, '0.50', 'success', '2026-02-19 01:25:57', '2026-02-19 01:25:57'),
(247, 181, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 17979\nকাস্টমার: L016 Strone Party Purse\nমোবাইল: 01724013488\nমোট: 1750 Tk Luxury Bag House', '01973192029', 1, '0.50', 'success', '2026-02-19 01:25:59', '2026-02-19 01:25:59'),
(248, 181, 'non_masking', 'প্রিয় Rasel! আপনার অর্ডার #75180 সফলভাবে গ্রহণ করা হয়েছে। মোট: 820 Tk. Luxury Bag House', '01727765776', 1, '0.50', 'success', '2026-02-20 09:08:34', '2026-02-20 09:08:34'),
(249, 181, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 75180\nকাস্টমার: Rasel\nমোবাইল: 01727765776\nমোট: 820 Tk Luxury Bag House', '01973192029', 1, '0.50', 'success', '2026-02-20 09:08:35', '2026-02-20 09:08:35'),
(250, 190, 'non_masking', 'E-selfie.shop অনলাইন শপে আপনাকে স্বাগতম ||\r\nঅনলাইনে আস্থা ও বিশ্বস্ততার সাথে  সারা বাংলাদেশে হোম ডেলিভারী দিয়ে থাকি\r\nঅর্ডার করতে অগ্রিম টাকা দিতে হবে না\r\nএ্যাডভান্স বিকাশ পেমেন্টে ৫% ডিসকাউন্ট\r\n৩-৫ দিনে সারাদেশে হোম ডেলিভারী দেওয়া হয়\r\nক্যাশঅন ডেলিভারীর সুবিধা রয়েছে, তাই অর্ডার করুন নিশ্চিন্তে\r\nধন্যবাদ', '01325419351,01745354478', 10, '5.00', 'success', '2026-02-22 10:27:57', '2026-02-22 10:27:57'),
(251, 190, 'non_masking', '52kNrI0K0FPgq2tSJb8iTpMJmeYNHOgyusFVAn2oDeRK6rilEnhTLbafNyAy', '01754529810', 1, '0.50', 'success', '2026-02-22 10:31:19', '2026-02-22 10:31:19'),
(252, 207, 'non_masking', 'প্রিয় Md.Touhidur Rahman test! আপনার অর্ডার #55185 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1070 Tk. AMAARDEAL', '01854432212', 1, '0.50', 'success', '2026-02-22 14:25:02', '2026-02-22 14:25:02'),
(253, 207, 'non_masking', 'প্রিয় Ayesha test! আপনার অর্ডার #53230 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1070 Tk. AMAARDEAL', '01895263674', 1, '0.50', 'success', '2026-02-22 14:38:16', '2026-02-22 14:38:16'),
(254, 207, 'non_masking', 'Dear Ayesha test,\r\nYour order (Order ID: 53230) status has been updated to: Processing.\r\nThank you for using AMAARDEAL!', '01895263674', 1, '0.50', 'success', '2026-02-22 14:53:26', '2026-02-22 14:53:26'),
(255, 207, 'non_masking', 'Dear Touhidur Rahman,\r\nYour order (Order ID: 55185) status has been updated to: Completed.\r\nThank you for using AMAARDEAL!', '01854432212', 1, '0.50', 'success', '2026-02-22 14:59:39', '2026-02-22 14:59:39'),
(256, 207, 'non_masking', 'Dear Touhidur Rahman,\r\nYour order (Order ID: 55185) status has been updated to: Completed.\r\nThank you for using AMAARDEAL!', '01854432212', 1, '0.50', 'success', '2026-02-22 15:02:23', '2026-02-22 15:02:23'),
(257, 207, 'non_masking', 'Dear Touhidur Rahman,\r\nYour order (Order ID: 85003) status has been updated to: Processing.\r\nThank you for using Amaardeal!', '01854432212', 1, '0.50', 'success', '2026-02-22 15:28:23', '2026-02-22 15:28:23'),
(258, 207, 'non_masking', 'Dear Touhidur Rahman,\r\nYour order (Order ID: 85003) status has been updated to: On The Way.\r\nThank you for using Amaardeal!', '01854432212', 1, '0.50', 'success', '2026-02-22 15:30:34', '2026-02-22 15:30:34'),
(259, 207, 'non_masking', 'Dear Touhidur Rahman,\r\nYour order (Order ID: 85003) status has been updated to: Completed.\r\nThank you for using Amaardeal!', '01854432212', 1, '0.50', 'success', '2026-02-22 15:31:31', '2026-02-22 15:31:31'),
(260, 207, 'non_masking', 'Dear Touhidur Rahman,\r\nYour order (Order ID: 85003) status has been updated to: Processing.\r\nThank you for using Amaardeal!', '01854432212', 1, '0.50', 'success', '2026-02-22 15:33:08', '2026-02-22 15:33:08'),
(261, 207, 'non_masking', 'প্রিয় Touhid tamim! আপনার অর্ডার #99672 সফলভাবে গ্রহণ করা হয়েছে। মোট: 819 Tk. Amaardeal', '01854432212', 1, '0.50', 'success', '2026-02-22 15:34:38', '2026-02-22 15:34:38');
INSERT INTO `sms_histories` (`id`, `user_id`, `sender_type`, `message`, `numbers`, `total_sms_count`, `cost`, `status`, `created_at`, `updated_at`) VALUES
(262, 207, 'non_masking', 'Dear Touhidur Rahman,\r\nYour order (Order ID: 99672) status has been updated to: Processing.\r\nThank you for using Amaardeal!', '01854432212', 1, '0.50', 'success', '2026-02-22 15:36:31', '2026-02-22 15:36:31'),
(263, 207, 'non_masking', 'Dear Touhidur Rahman,\r\nYour order (Order ID: 99672) status has been updated to: Processing.\r\nThank you for using Amaardeal!', '01854432212', 1, '0.50', 'success', '2026-02-22 16:58:05', '2026-02-22 16:58:05'),
(264, 207, 'non_masking', 'প্রিয় Md Khalid Hasan! আপনার অর্ডার #23564 সফলভাবে গ্রহণ করা হয়েছে। মোট: 849 Tk. Amaardeal', '01521540102', 1, '0.50', 'success', '2026-02-22 23:07:23', '2026-02-22 23:07:23'),
(265, 207, 'non_masking', 'Dear Md Khalid Hasan,\r\nYour order (Order ID: 23564) status has been updated to: Processing.\r\nThank you for using Amaardeal!', '01521540102', 1, '0.50', 'success', '2026-02-22 23:08:28', '2026-02-22 23:08:28'),
(266, 207, 'non_masking', 'প্রিয় Touhid test order! আপনার অর্ডার #87099 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1270 Tk. Amaardeal', '01854432212', 1, '0.50', 'success', '2026-02-22 23:20:23', '2026-02-22 23:20:23'),
(267, 207, 'non_masking', 'প্রিয় Sain! আপনার অর্ডার #61589 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1020 Tk. Amaardeal', '01963118042', 1, '0.50', 'success', '2026-02-23 00:04:55', '2026-02-23 00:04:55'),
(268, 207, 'non_masking', 'ভাই আপনি একটা ফোন অর্ডার করেছিলেন, ডেলিবারী ম্যান গিয়ে আপনাকে কল দিচ্ছে আপনি কল ধরছেনা না', '01580808457', 1, '0.50', 'success', '2026-02-23 00:18:19', '2026-02-23 00:18:19'),
(269, 207, 'non_masking', 'প্রিয় Tamim islam! আপনার অর্ডার #43465 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1320 Tk. Amaardeal', '01854432212', 1, '0.50', 'success', '2026-02-23 00:42:12', '2026-02-23 00:42:12'),
(270, 207, 'non_masking', 'প্রিয় Abu Saied Sain! আপনার অর্ডার #79360 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1000 Tk. Amaardeal', '01963118042', 1, '0.50', 'success', '2026-02-23 01:06:36', '2026-02-23 01:06:36'),
(271, 207, 'non_masking', 'রোজা রমজানের দিন এইসব ফাইজলামি করে কি লাভ হচ্ছে আপনার মানুষের ক্ষতি করলে তার ফল আপনি ও পাবেন মনে রাখিয়েন , 09647215215 নাম্বার ব্লক করে রাখছেন কেন এটা ।', '01735688368', 1, '0.50', 'success', '2026-02-23 01:29:50', '2026-02-23 01:29:50'),
(272, 207, 'non_masking', 'বিকাশ মার্চেন্ট / নগদ পারসোনাল - 01327316611\r\n\r\nবিকাশ থেকে পেমেন্ট করবেন আর নগদ থেকে দিলে সেণ্ড মানি করবেন', '01755458003', 1, '0.50', 'success', '2026-02-23 01:58:20', '2026-02-23 01:58:20'),
(273, 207, 'non_masking', 'মরার আগে মাফ চেয়ে নিয়েন রোজা রমজানের দিন মানুষ কে হয়রানি করেন মানুষের ক্ষতি করেন এগুলোর ফল পাবেন', '01965605583', 1, '0.50', 'success', '2026-02-23 04:09:59', '2026-02-23 04:09:59'),
(274, 207, 'non_masking', 'প্রিয় testPathaoOrder! আপনার অর্ডার #47157 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1020 Tk. Amaardeal', '01511111111', 1, '0.50', 'success', '2026-02-23 07:08:34', '2026-02-23 07:08:34'),
(275, 207, 'non_masking', 'Dear testPathaoOrder,\r\nYour order (Order ID: 47157) status has been updated to: In Courier.\r\nThank you for using Amaardeal!', '01511111111', 1, '0.50', 'success', '2026-02-23 07:15:07', '2026-02-23 07:15:07'),
(276, 207, 'non_masking', 'প্রিয় harun! আপনার অর্ডার #46561 সফলভাবে গ্রহণ করা হয়েছে। মোট: 8470 Tk. Amaardeal', '01873316706', 1, '0.50', 'success', '2026-02-23 10:48:36', '2026-02-23 10:48:36'),
(277, 207, 'non_masking', 'প্রিয় harun! আপনার অর্ডার #37638 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1420 Tk. Amaardeal', '01873316706', 1, '0.50', 'success', '2026-02-23 11:10:20', '2026-02-23 11:10:20'),
(278, 123, 'non_masking', 'test', '01775457008', 1, '0.50', 'success', '2026-02-23 11:17:27', '2026-02-23 11:17:27'),
(279, 123, 'non_masking', 'প্রিয় International Academy For Talents School! আপনার অর্ডার #54956 সফলভাবে গ্রহণ করা হয়েছে। মোট: 520 Tk. Organic Shop', '01775457008', 1, '0.50', 'success', '2026-02-23 11:18:12', '2026-02-23 11:18:12'),
(280, 123, 'non_masking', 'নতুন অর্ডার এসেছে!\nOrder#: 54956\nকাস্টমার: International Academy For Talents School\nমোবাইল: 01775457008\nমোট: 520 Tk Organic Shop', '01742196884', 1, '0.50', 'success', '2026-02-23 11:18:13', '2026-02-23 11:18:13'),
(281, 207, 'non_masking', 'প্রিয় harun! আপনার অর্ডার #64746 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1970 Tk. Amaardeal', '01873316706', 1, '0.50', 'success', '2026-02-23 11:56:20', '2026-02-23 11:56:20'),
(282, 207, 'non_masking', 'প্রিয় cashonview! আপনার অর্ডার #60303 সফলভাবে গ্রহণ করা হয়েছে। মোট: 920 Tk. Amaardeal', '01737323731', 1, '0.50', 'success', '2026-02-23 12:26:01', '2026-02-23 12:26:01'),
(283, 207, 'non_masking', 'প্রিয় Touhidur Rahman test! আপনার অর্ডার #99374 সফলভাবে গ্রহণ করা হয়েছে। মোট: 1720 Tk. Amaardeal', '01854432212', 1, '0.50', 'success', '2026-02-23 15:33:02', '2026-02-23 15:33:02'),
(284, 207, 'non_masking', 'Dear Touhidur Rahman,\r\nYour order (Order ID: 99374) status has been updated to: In Courier.\r\nThank you for using Amaardeal!', '01854432212', 1, '0.50', 'success', '2026-02-23 15:37:15', '2026-02-23 15:37:15');

-- --------------------------------------------------------

--
-- Table structure for table `socialsettings`
--

CREATE TABLE `socialsettings` (
  `id` int(11) NOT NULL,
  `fclient_id` varchar(100) DEFAULT NULL,
  `fclient_secret` varchar(100) DEFAULT NULL,
  `fredirect` varchar(100) DEFAULT NULL,
  `gclient_id` varchar(100) DEFAULT NULL,
  `gclient_secret` varchar(100) DEFAULT NULL,
  `gredirect` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `socialsettings`
--

INSERT INTO `socialsettings` (`id`, `fclient_id`, `fclient_secret`, `fredirect`, `gclient_id`, `gclient_secret`, `gredirect`) VALUES
(1, '560315224867834', 'ebcdaa2a847428152e8f254ea9f95bab', 'https://localhost/newspaper/auth/facebook/callback', '904681031719-sh1aolu42k7l93ik0bkiddcboghbpcfi.apps.googleusercontent.com', 'yGBWmUpPtn5yWhDAsXnswEX3', 'http://localhost/newspaper/auth/google/callback');

-- --------------------------------------------------------

--
-- Table structure for table `social_links`
--

CREATE TABLE `social_links` (
  `id` int(11) NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `link` varchar(100) DEFAULT NULL,
  `icon` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `social_links`
--

INSERT INTO `social_links` (`id`, `name`, `link`, `icon`) VALUES
(11, 'facebook', 'https://web.facebook.com/official.creativedesign', 'fab fa-facebook'),
(12, 'twitter', 'https://web.facebook.com/official.creativedesign', 'fab fa-twitter'),
(13, 'instagram', 'https://web.facebook.com/official.creativedesign', 'fab fa-instagram'),
(14, 'youtube', 'https://www.youtube.com/@official.creativedesign', 'fab fa-youtube');

-- --------------------------------------------------------

--
-- Table structure for table `social_providers`
--

CREATE TABLE `social_providers` (
  `id` int(11) NOT NULL,
  `admin_id` int(11) NOT NULL,
  `provider_id` varchar(191) NOT NULL,
  `provider` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `stolen_domains`
--

CREATE TABLE `stolen_domains` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `domain_name` varchar(255) NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `full_url` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `status` tinyint(1) DEFAULT 0 COMMENT '0: Pending, 1: Resolved'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `subscribers`
--

CREATE TABLE `subscribers` (
  `id` int(11) NOT NULL,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `subscribers`
--

INSERT INTO `subscribers` (`id`, `email`) VALUES
(16, 'mma.rifat66@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `teams`
--

CREATE TABLE `teams` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `designation` varchar(191) NOT NULL,
  `photo` varchar(191) NOT NULL,
  `facebook` varchar(191) DEFAULT NULL,
  `twitter` varchar(191) DEFAULT NULL,
  `linkedin` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `teams`
--

INSERT INTO `teams` (`id`, `name`, `designation`, `photo`, `facebook`, `twitter`, `linkedin`, `created_at`, `updated_at`) VALUES
(1, 'মোঃ নজরুল ইসলাম', 'সিইও', '1766477297Md-Nazrul.jpg', 'https://web.facebook.com/official.creativedesign', 'https://web.facebook.com/official.creativedesign', 'https://web.facebook.com/official.creativedesign', '2025-12-20 07:35:36', '2025-12-23 02:08:17'),
(2, 'মোঃ নাইম হোসেন', 'ম্যানেজিং ডিরেক্টর', '1766477332Md-Nayeem.jpg', 'https://web.facebook.com/official.creativedesign', 'https://web.facebook.com/official.creativedesign', 'https://web.facebook.com/official.creativedesign', '2025-12-20 07:36:59', '2025-12-23 02:08:52'),
(3, 'মোঃ জুনায়েদ আলি', 'ওয়েব ডিজাইনার', '1766477366juna.jpg', 'https://web.facebook.com/official.creativedesign', 'https://web.facebook.com/official.creativedesign', 'https://web.facebook.com/official.creativedesign', '2025-12-20 07:38:23', '2025-12-23 02:09:26'),
(5, 'মোঃ ফয়জার আলী', 'গ্রাফিক্স ডিজাইনার', '1766477404foyzer.jpg', 'https://web.facebook.com/official.creativedesign', 'https://web.facebook.com/official.creativedesign', 'https://web.facebook.com/official.creativedesign', '2025-12-20 07:56:50', '2025-12-23 02:10:04');

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

CREATE TABLE `testimonials` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `designation` varchar(191) NOT NULL,
  `photo` varchar(191) NOT NULL,
  `message` text NOT NULL,
  `rating` int(11) DEFAULT 5,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `testimonials`
--

INSERT INTO `testimonials` (`id`, `name`, `designation`, `photo`, `message`, `rating`, `created_at`, `updated_at`) VALUES
(1, 'নাসির শেখ', 'প্রেসিডেন্ট', '17662441141736235319620330853.png', 'তাদের কাজ আশ্চর্যজনক। কিছু দিন আগে আমি ক্রিয়েটিভ ডিজাইন থেকে একটি ই-কমার্স ওয়েবসাইট তৈরি করেছি। ক্রিয়েটিভ ডিজাইনকে ধন্যবাদ', 5, '2025-12-20 09:21:54', '2025-12-20 09:21:54'),
(2, 'নাজমুল হাসান', 'নির্বাহী পরিচালক', '1766244163173623517594248820.png', 'আমি আমার ওয়েবসাইটের জন্য তাদের কাছ থেকে SEO পরিষেবা নিয়েছিলাম। তাদের কাছ থেকে সেবা পাওয়ার পর আমার ওয়েবসাইটের ট্রাফিক অনেক বেড়ে গেছে', 5, '2025-12-20 09:22:43', '2025-12-20 09:22:43'),
(3, 'আকবর হোসেন', 'প্রেসিডেন্ট', '17662442291736235053786629294.png', 'আমি আমার নতুন PTC সাইট তৈরি করেছি, ক্রিয়েটিভ ডিজাইন থেকে আমি যা চেয়েছিলাম তা পেয়েছি। এটা খুব সুন্দর ছিল এর জন্য ক্রিয়েটিভ ডিজাইনকে ধন্যবাদ।', 5, '2025-12-20 09:23:49', '2025-12-20 09:23:49'),
(4, 'জিয়া হাসান', 'কো-সিইও', '176624429517362346181434000873.png', 'ক্রিয়েটিভ ডিজাইন এর সাথে কাজ করতে পেরে আমি খুবই খুশি। তারা খুব সহায়ক. তাদের কাস্টমার সাপোর্ট খুবই ভালো।', 5, '2025-12-20 09:24:55', '2025-12-20 09:24:55'),
(5, 'খালেদ মাহমুদ', 'ম্যানেজার', '176624433817362347301097715037.png', 'আমি ক্রিয়েটিভ ডিজাইনের সাথে কাজ করতে পেরে খুব খুশি। তারা খুব বন্ধুত্বপূর্ণ, তারা আমার কাজটি খুব সুন্দরভাবে করেছে। ধন্যবাদ ক্রিয়েটিভ ডিজাইন।', 5, '2025-12-20 09:25:38', '2025-12-20 09:25:38'),
(6, 'ফাতেমা আক্তার', 'উদ্যোক্তা', '176624437417362348801814731466.png', 'আমরা আমাদের নতুন ওয়েবসাইটের সমস্ত দিক নিয়ে খুব মুগ্ধ হয়েছি। আমরা একটি ওয়েবসাইট তৈরি করে ছিলাম  ক্রিয়েটিভ ডিজাইন থেকে, ধন্যবাদ।', 5, '2025-12-20 09:26:14', '2025-12-20 09:26:14');

-- --------------------------------------------------------

--
-- Table structure for table `tickets`
--

CREATE TABLE `tickets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `subject` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `status` enum('pending','open','replied','closed') NOT NULL DEFAULT 'pending',
  `priority` enum('low','medium','high') NOT NULL DEFAULT 'medium',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ticket_replies`
--

CREATE TABLE `ticket_replies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ticket_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `admin_id` bigint(20) UNSIGNED DEFAULT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `username` varchar(255) DEFAULT NULL,
  `photo` varchar(191) DEFAULT NULL,
  `zip` varchar(191) DEFAULT NULL,
  `city` varchar(191) DEFAULT NULL,
  `address` varchar(191) DEFAULT NULL,
  `phone` varchar(191) DEFAULT NULL,
  `fax` varchar(191) DEFAULT NULL,
  `email` varchar(191) NOT NULL,
  `password` varchar(191) DEFAULT NULL,
  `wallet_balance` decimal(10,2) NOT NULL DEFAULT 0.00,
  `non_masking_rate` decimal(8,2) NOT NULL DEFAULT 0.50,
  `masking_rate` decimal(8,2) NOT NULL DEFAULT 0.80,
  `active_plan` varchar(255) DEFAULT NULL COMMENT 'Active chatbot plan name',
  `plan_expiry` timestamp NULL DEFAULT NULL COMMENT 'Chatbot plan expiry date',
  `connected_pages_limit` int(11) NOT NULL DEFAULT 1 COMMENT 'Maximum Facebook pages allowed',
  `monthly_message_limit` int(11) NOT NULL DEFAULT 1000 COMMENT 'Monthly message limit',
  `messages_sent_this_month` int(11) NOT NULL DEFAULT 0 COMMENT 'Messages sent counter',
  `api_key` varchar(100) DEFAULT NULL,
  `api_status` tinyint(1) DEFAULT 1 COMMENT '1=Active, 0=Inactive',
  `allowed_domain` varchar(255) DEFAULT NULL COMMENT 'Whitelisted Domain',
  `remember_token` varchar(100) DEFAULT NULL,
  `is_provider` tinyint(10) NOT NULL DEFAULT 0,
  `status` tinyint(10) NOT NULL DEFAULT 0,
  `verification_link` text DEFAULT NULL,
  `email_verified` enum('Yes','No') NOT NULL DEFAULT 'No',
  `affilate_code` text DEFAULT NULL,
  `referral_id` tinyint(1) NOT NULL DEFAULT 0,
  `verified` tinyint(4) NOT NULL DEFAULT 0,
  `details` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `designation` varchar(255) DEFAULT NULL,
  `fraud_check_daily_limit` int(11) DEFAULT 0,
  `today_check_count` int(11) DEFAULT 0,
  `last_check_date` date DEFAULT NULL,
  `fraud_limit` int(11) DEFAULT 0,
  `package_id` int(11) DEFAULT NULL,
  `fraud_check_limit` int(11) DEFAULT 0,
  `fraud_check_expiry` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `username`, `photo`, `zip`, `city`, `address`, `phone`, `fax`, `email`, `password`, `wallet_balance`, `non_masking_rate`, `masking_rate`, `active_plan`, `plan_expiry`, `connected_pages_limit`, `monthly_message_limit`, `messages_sent_this_month`, `api_key`, `api_status`, `allowed_domain`, `remember_token`, `is_provider`, `status`, `verification_link`, `email_verified`, `affilate_code`, `referral_id`, `verified`, `details`, `created_at`, `updated_at`, `designation`, `fraud_check_daily_limit`, `today_check_count`, `last_check_date`, `fraud_limit`, `package_id`, `fraud_check_limit`, `fraud_check_expiry`) VALUES
(122, 'Creative Design', NULL, '1767718608creativedesign.png', NULL, NULL, NULL, '01775457008', NULL, 'creativedesign.com.bd@gmail.com', '$2y$10$taKpxabKbDc0ir6Ey9ocvua5/4zkMt7r0TGeuigmBb9gwZjxt8uQC', '0.00', '0.50', '0.80', 'Basic', '2026-04-06 09:20:41', 1, 1000, 0, 'QnQvAc8zLAg3om6TfQDJwbWGe4iJ8SWUabcRNw1GNcQscmsODz70SfH4JtFd', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-05 23:15:36', '2026-02-08 19:00:02', NULL, 200, 0, '2026-01-10', 0, NULL, 0, NULL),
(123, 'md nayeem', NULL, '1768056969saem.jpg', NULL, NULL, 'House: Munshi Bari,Beside nayar Hat High School,Borobari,Lalmonir Hat Sadar', '01876685711', NULL, '01876685711@noemail.com', '$2y$10$/XVVUlhYX0qRx0swABtto.Xrm7RmgK0BTJOPY68NGafbIN1GZjlsK', '194.50', '0.50', '0.80', 'Basic', '2026-05-29 11:50:10', 1, 1000, 0, 'QIWtMNJYQr9pUPCLILDLZVjdvkNi5WrcleyjOelVAgZLA8BZTzKtePCjXIfX', 1, NULL, NULL, 0, 1, NULL, 'No', NULL, 0, 0, NULL, '2026-01-06 12:16:25', '2026-02-23 11:35:20', 'CEO', 5, 1, '2026-01-31', 0, 1, 302167, '2030-03-19 22:09:17'),
(124, 'MD Nazrul Islam', NULL, NULL, NULL, NULL, NULL, '01849832178', NULL, '01849832178@noemail.com', '$2y$10$yb2yjze/WjHpEtox7PSxyeGk96GcW9dAw3gXly1MXqx2V8nYMyktW', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, 'bc13b09d6e086eb33881108530da4b0c', 1, NULL, NULL, 0, 1, NULL, 'No', NULL, 0, 0, NULL, '2026-01-06 12:41:36', '2026-01-06 12:41:36', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(125, 'Md jemi', NULL, '1767727861Screenshot_2.png', NULL, NULL, NULL, '01870829343', NULL, '01870829343@noemail.com', '$2y$10$gULntCpqu5DuZ0POgJyz7.VleXo4Z5wyJr4XAWFX3UwydZYnBAYF6', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, '683be929ec374c6ed6094db631bc3312', 1, NULL, NULL, 0, 1, NULL, 'No', NULL, 0, 0, NULL, '2026-01-06 12:45:36', '2026-01-06 13:31:01', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(126, 'Md Nahidur Rahman', NULL, NULL, NULL, NULL, NULL, '01305069550', NULL, 'info@dhakacoaching.com', '$2y$10$2ZvZaspB/huc.w7A3gQOu.PP1TbFcC1ImllHj76.63aVc3H/6sKKy', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, '3d9dd4b74b2a96740b1495be15479a41', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-06 14:38:13', '2026-01-06 14:38:13', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(127, 'Kafi', NULL, NULL, NULL, NULL, NULL, '01770423380', NULL, 'kafinajran13@gmail.com', '$2y$10$VpoQdwjzJl.B0.Ch2VnwKeZaqnxRF4AYWfsSfB0YpCtV/tg9LN93y', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, 'bb0b4599c7a6e61d504bd012c6135fce', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-07 00:59:06', '2026-01-07 00:59:06', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(128, 'Md Moazzem', NULL, NULL, NULL, NULL, '1No.Ward:Golmunda,Joldhaka,Nilphamari', '01844992094', NULL, 'mdmoazzemislam123@gmail.com', '$2y$10$iIEMh6tKSUrDjC0bczYoqeReiTNaHjLYDxPQwg09eiYUrQBX3g.JC', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, '8a0e681fb658892589781c5b813f4707', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-07 01:12:45', '2026-02-10 07:13:00', NULL, 0, 0, '2026-02-10', 0, NULL, 0, NULL),
(129, 'Salim Reza', NULL, NULL, NULL, NULL, NULL, '01647337272', NULL, 'piecbd@gmail.com', '$2y$10$VSoyXl8.I.lWNFhIX6K9a.uspsC4IOWqDU3pP8H5uUvvguEUkXJg.', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, '3e2132690b3dcb8f849d8e1eaa210775', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-07 01:38:41', '2026-01-07 01:38:41', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(130, 'K M Mamunur Rashid', NULL, NULL, NULL, NULL, NULL, '01711427481', NULL, 'kmmamunur3@gmailcom', '$2y$10$KcRIt8Htm9NgbGuh6Gdbn.lGmZyaM0VR5t9kHP9Hk2x/HAhRBRg9y', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, '7460ab2b5742d857e51392a9dd1c3b02', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-07 02:53:12', '2026-01-07 02:53:12', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(131, 'Aktaruzzaman', NULL, NULL, NULL, NULL, NULL, '01712030509', NULL, 'aruz09@gmail.com', '$2y$10$Och6e/p57if79aCEogdov.nq4irITC6bG5rfCvC9JeXgZDvQABB3i', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, '6a9cf24ad65309b0dbc6d01cec325218', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-07 03:11:45', '2026-01-07 03:11:45', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(132, 'Md.Atiqur Rahman', NULL, NULL, NULL, NULL, NULL, '01727367721', NULL, 'atiqbd2006@gmail.com', '$2y$10$oCEy8GwDX0oGaimggucWDuZwEjo7GgiJRlcRG3J93/WXqV6aKlx2i', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, '267f406d0a066825906274bdef546821', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-07 03:18:35', '2026-01-07 03:18:35', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(133, 'Md Safwan Nurr Rahman', NULL, NULL, NULL, NULL, NULL, '01825428578', NULL, 'mrsafwan63@gmail.com', '$2y$10$6iLmTmSrDE5O68vd78uDsON1xqVFJRSme6c84t9kNNR0lxjq7CNvC', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, 'NmDtD9xQJlHP9ohz3s3iZnGAaRexd12TygIJkR8m510tBIhneXGawhILYbmN', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-07 04:02:17', '2026-02-12 01:33:45', NULL, 0, 0, '2026-02-12', 0, NULL, 0, NULL),
(134, 'Abdul Aziz', NULL, '1767808945inbound1437107767742504594.jpg', NULL, NULL, 'Hazaribagh,Dhaka, Bangladesh', '01601601123', NULL, 'mdabdulaziz9005@gmail.com', '$2y$10$zgp2vSWaTFFnKRPjhGRtWuSch7m3BgPIFsFCE6AxevEe36HAFc5Jq', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, 'kVSQ6PYEjWnSZ9qyXyJ4BQXV4XqGEieCAeNjlzn7Dno1EOYwyaU9DxIKLZP5', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-07 11:59:11', '2026-02-12 23:24:55', NULL, 0, 0, '2026-02-13', 0, NULL, 0, NULL),
(135, 'Elite Design', NULL, NULL, NULL, NULL, NULL, '01614628005', NULL, '01614628005@noemail.com', '$2y$10$lixw2jsJZOcaPlwh9yfjmOf6keTPu5nPxkywYJqm40nmRjLgQdHiu', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, '7d97e21e1b909723176c5b034944497f', 1, NULL, NULL, 0, 1, NULL, 'No', NULL, 0, 0, NULL, '2026-01-08 02:49:13', '2026-01-08 02:49:13', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(136, 'মাহাদি ইসলাম', NULL, NULL, NULL, NULL, NULL, '01755003900', NULL, 'gsm.md.emran@gmail.com', '$2y$10$MPsIUJeUtrwIGNFIlsXlAOqlDR2nwQqNY9JNzk5yv3DJK/4.1AZdG', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, '77b4041b796d40edf68bcd188d1b5803', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-08 03:00:28', '2026-01-08 03:00:28', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(137, 'Md Sakib Al Hasan', NULL, NULL, NULL, NULL, NULL, '01581508999', NULL, 'info@alaffanconsultancy.com', '$2y$10$dYuEDWDL51YwN6KoSEyMv.YS5WFHJrkF/FjRQ5NbnD2nTBXmEfvU.', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, '572a733baab0eef665ea2243e7d733e7', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-08 22:50:17', '2026-01-08 22:50:17', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(138, 'Md Ripon', NULL, NULL, NULL, NULL, NULL, '01601424748', NULL, 'mail.softforests@gmail.com', '$2y$10$/Pw4miu4U73l9o5Qq1jvaOQMQl6OhvHn5AcdTy0p8dPhMHqBexXWO', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, '88d967b01c12e00cf22ffedd07651b88', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-08 23:30:41', '2026-01-08 23:30:41', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(139, 'SJUS', NULL, NULL, NULL, NULL, NULL, '01723453068', NULL, 'shadinekattor@gmail.com', '$2y$10$62DmzDIqIDYWz8gsbpU65uCYsrz3HZiY51eIEcn7bfsi6c.GSEBai', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, '5984c6cac10479d3116a8503921b904e', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-09 10:08:48', '2026-01-09 10:08:48', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(140, 'Redwan Ahmed', NULL, NULL, NULL, NULL, NULL, '01327949940', NULL, '01327949940@noemail.com', '$2y$10$3H6Keovcsd3YusqfRopcTOTmsrxvfN4Xfm1Zt5TfIfZb4hASFps8G', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 1, NULL, 'No', NULL, 0, 0, NULL, '2026-01-10 07:55:59', '2026-01-10 07:55:59', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(141, 'Ummah Islamic Institute', NULL, NULL, NULL, NULL, NULL, '01782295954', NULL, '01782295954@noemail.com', '$2y$10$zBFCrypKPmEnqO395YMrpOko7tCcPkNqCy0sOSE3tw4p7a7YgCGmi', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 1, NULL, 'No', NULL, 0, 0, NULL, '2026-01-10 08:16:05', '2026-01-10 08:16:05', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(142, 'adad Hossen', NULL, NULL, NULL, NULL, NULL, '01585455458', NULL, 'adad@gmail.com', '$2y$10$NIVesWXbJeglWizF89pln.U0T9BcPMoXI5/WMQ2hBUGQnfZRdfweW', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-14 12:54:43', '2026-01-14 12:56:24', NULL, 0, 0, '2026-01-14', 0, NULL, 0, NULL),
(143, 'Daniel Morgan', NULL, NULL, NULL, NULL, 'এই মেইলটা কেন এসেছে?', '9174528890', NULL, 'contact@empireappliancerepairny.com', '$2y$10$CjQdjV6Un0QnaMvBYccoxu2svDVEHFuHmP3SKLK4UEAt0H0srrHcm', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, 'YYpjUbfOUBDPBk2PMwK3bsfcqsfjsePB4sCfLTQhZJXXzeHwp3XMyi6fPAxq', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-14 20:33:23', '2026-01-15 02:56:19', NULL, 0, 0, '2026-01-15', 0, NULL, 0, NULL),
(144, 'TOUHIDUL ISLAM', NULL, NULL, NULL, NULL, 'Rojakpur Marigold Para,Naogaon', '01711254142', NULL, 'bangladock@gmail.com', '$2y$10$59pXwuapTyvOfJ.WYzdkGuqn3IdC9BuKnnwhnIQnCGa6OEt/1iZvC', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-15 00:53:26', '2026-02-05 22:54:47', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(145, 'Salman Ahmed Sohel', NULL, NULL, NULL, NULL, 'Dharmapur, Victoria College Road,', '01329461408', NULL, 'salman.spamcity@gmail.com', '$2y$10$gQg2GxUGC82TMCXAgdM5IOzWtfGvj8M07H3nqYY/V5aJP8csSMGm.', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-15 02:01:49', '2026-02-04 02:38:02', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(146, 'Shahin Khan', NULL, NULL, NULL, NULL, 'Gala, Ghatail, Tangail 1980', '01716831091', NULL, 'shahintelecom1091@gmail.com', '$2y$10$Z8s8IVmvRen9oSFwl9zQROqadqgwWttcBCZ.PC9frRcFqKaI4wZkS', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, 'MkHFMnkIRKcJfa6QQWNygouCu2fk7FqE5bS0Ha8Ervo8Qly9Vxgfq5ATRCwg', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-15 02:04:52', '2026-02-03 01:19:36', NULL, 0, 0, '2026-02-03', 0, NULL, 0, NULL),
(147, 'Akteruzzaman Vai', NULL, NULL, NULL, NULL, 'Borobari,Lalmonirhat', '01750735993', NULL, 'alokitobondhu9@gmail.com', '$2y$10$HHYaNX21Yh5BJ14cqJs8TO/FaOjN5zkJi3Wu0Klh8wyQCeBrvgSwC', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-15 02:08:45', '2026-01-15 02:09:45', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(148, 'Discount Shop', NULL, NULL, NULL, NULL, '167 West Shewrapara Mirpur', '01309338930', NULL, 'discountshopbdxyz@gmail.com', '$2y$10$oqtVlAw3gg3ZheRQvcMOIeUcVsUJQpfMcE7tnL/tjCqP.m5qzUUZS', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-15 02:13:11', '2026-01-15 02:13:58', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(149, 'Abul Kalam (Suruj)', NULL, NULL, NULL, NULL, '89, Sayed Grand Center,level-8', '01710068673', NULL, 'info.marketmind@gmail.com', '$2y$10$Fr0pbfNUp/OBpQL3XlF8U..LIqU7mY.J47Eo9C72z/9Iqu6q8UGEi', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-15 02:16:26', '2026-01-15 02:17:27', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(150, 'Mohammed Zahed', NULL, NULL, NULL, NULL, '1/1 Khaje Dol Shing Lane, Chawk Bazar', '01715381707', NULL, 'mohammed.zahed5@gmail.com', '$2y$10$uqUy5NoePPIfQmX1UBsxUusD5qkIlExHqj4BRiidzlc/gtoeYy7ge', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-15 02:23:37', '2026-01-15 02:24:21', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(151, 'Muzahid Mridha', NULL, NULL, NULL, NULL, 'Alfadanga.Faridpur', '01712289288', NULL, 'muzahid30bd@gmail.com', '$2y$10$KN9m9T8zekM9kj9dD6cnmetR4hEYjJ.Ptw/vm9wqhusf6pGRwfA/i', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-15 02:27:17', '2026-01-15 02:28:17', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(152, 'MD RAJAN', NULL, NULL, NULL, NULL, 'Chandpur, Bangladesh', '01322204569', NULL, 'mdrajan632535@gmail.com', '$2y$10$laKJqlwizR3sIKZw126WMOInqS9nKe6h6sJZFAizb4VLr5Uag2lea', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-15 02:30:31', '2026-02-08 09:37:52', NULL, 0, 0, '2026-02-08', 0, NULL, 0, NULL),
(153, 'Veryvia Bd', NULL, NULL, NULL, NULL, 'kalnajani, bakta, fulbaria, mymensingh', '01860474811', NULL, 'veryviabd@gmail.com', '$2y$10$.XFqA3T8t46l1hXegBK6Z.dRyGMXLVkg2wpJCQKHw.4nt.HiNfk12', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-15 02:47:22', '2026-01-15 02:48:09', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(154, 'Saifullah Ahamed', NULL, NULL, NULL, NULL, 'Katpotty Road Barisal', '01581649289', NULL, 'kb9751318@gmail.com', '$2y$10$SO8FOFJXwa/UW5Zc/lT62emy8e8EkgC6Z2lPyXdDi5oWs/lDXFad.', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-15 02:53:25', '2026-01-15 02:54:17', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(155, 'Hasib Mahamud', NULL, NULL, NULL, NULL, '223/1 East Kazipara, Mirpur-1216', '01976616684', NULL, 'smartponno25@gmail.com', '$2y$10$isTdDSy8MKD923FM1cwAquZvI0qPzzhnqhZf.8dhJcKvNMm70qcbu', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-16 08:13:43', '2026-01-16 08:45:42', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(156, 'Sumon', NULL, NULL, NULL, NULL, NULL, '01904879655', NULL, 'sumonss1213@gmail.com', '$2y$10$DizJxm7Gry4J6PQJ6XLoG.Ek5P2woABGKEV5vj5VIFbjVZtoe1vkm', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-16 11:40:43', '2026-01-16 11:40:43', NULL, 0, 0, '2026-01-16', 0, NULL, 0, NULL),
(157, 'admin2', NULL, NULL, NULL, NULL, NULL, '01853417060', NULL, 'admin@gmail.com', '$2y$10$/1gm0D9/Q1RUP8Emswn53OBw8XF3McV/I5G71W/LQhXq5yNhhyeVS', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, '4VtJbHI4b76mdlhCckV712tdLfEVynp6T7tLLoVQeBptnCs4fE5eSGv2CUbT', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-17 05:46:05', '2026-01-17 05:49:55', NULL, 0, 0, '2026-01-17', 0, NULL, 0, NULL),
(158, 'KHALID WALID', NULL, NULL, NULL, NULL, NULL, '01980531248', NULL, 'khalidwalidgg@gmail.com', '$2y$10$fpkKChGrrro5fTY1KeptBu7H6kZ6k2/1hONBr44d4EiFTJxxJ/SPi', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-18 05:08:26', '2026-01-18 05:09:21', NULL, 0, 0, '2026-01-18', 0, NULL, 0, NULL),
(159, 'akashy', NULL, NULL, NULL, NULL, NULL, '015652266552', NULL, 'mimogom852@lawicon.com', '$2y$10$X0BXCf/wKYuatqnqL1ETz.eZeLmTIKNj8/OqmM7iGAZUVYXiowaUi', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-19 00:28:48', '2026-01-19 00:29:07', NULL, 0, 0, '2026-01-19', 0, NULL, 0, NULL),
(160, 'M.S.H', NULL, NULL, NULL, NULL, NULL, '01111111111', NULL, 'abcbd@gmail.com', '$2y$10$oFiTkvsFGwIbwacufb11C.jJWjFVnGTFHkJnygFA7VMUvPNjFmBy.', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, 'M6PrpPnQYENbMbGDvVLZw2VUYdB4ByllPcUKYfSI1oa7kYJiEat2heHN00XG', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-19 02:54:14', '2026-01-19 02:55:00', NULL, 0, 0, '2026-01-19', 0, NULL, 0, NULL),
(161, 'BIPLOB HOSSEN', NULL, '1768834405IMG_20260111_173518_943.jpg', NULL, NULL, NULL, '01711337542', NULL, 'bsbiplob6426@gmail.com', '$2y$10$JhAs2yUH7jPR5xvxOmyXHu78Hj3ltvLy4LqJt7NchQ7ircOo15BIC', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, 'UlN2YoX6JX0hVKWDAt4gl3VittJkJh0M3UbZr6rLQzZx9J5DlBE89ynVMsk3', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-19 08:52:20', '2026-02-25 03:37:19', NULL, 0, 0, '2026-02-25', 0, NULL, 0, NULL),
(162, 'MD Sabbir Hossain', NULL, NULL, NULL, NULL, NULL, '01401913191', NULL, 'sabbirhasanofficial@gmail.com', '$2y$10$Xh14PMfRJm6Pm6eVg9K/neyywQue.Ob.3H3unxreEkGPyEQg3TljC', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-20 10:42:23', '2026-01-20 10:42:23', NULL, 0, 0, '2026-01-20', 0, NULL, 0, NULL),
(163, 'Md obaidullah', NULL, NULL, NULL, NULL, NULL, '01619659054', NULL, 'obaidullahm531@gmail.com', '$2y$10$3fzC/I5f3qv9WAy2VG7exOmqsJT7IWKnU/pX3IImm5qaPA8xaa3NK', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-20 17:42:43', '2026-01-20 17:42:43', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(164, 'Md Faruk', NULL, NULL, NULL, NULL, 'Chakaria coxbazar', '01607773434', NULL, 'mdfaruk83660@gmail.com', '$2y$10$uGiUQpmeRJCgsVP7baD70uEPjTnjjwYPhetG3OTKlev/EPxPbQRTe', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-21 08:32:08', '2026-01-21 08:48:48', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(165, 'Pranto', NULL, NULL, NULL, NULL, NULL, '01304680515', NULL, 'info@anpshop.com', '$2y$10$gVXsFDQE2wDNTDgR1aqGa.JqaqvZXOxYF573neTYEGZIAVrmCkpLy', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-24 06:15:09', '2026-01-24 06:15:58', NULL, 0, 0, '2026-01-24', 0, NULL, 0, NULL),
(166, 'akram', NULL, NULL, NULL, NULL, NULL, '01783571095', NULL, 'md.akramhossainjisan@gmail.com', '$2y$10$JkPpZleR0AnYGA/n5rvlAelz/24EtnIufDSZmnFhmwLh8wjByb8Nm', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, 'wXMWoHpCbhgv4FTML4vFyWieKgGwFd3oSTejRloyE456B4fJXz0942NxmVRi', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-24 07:41:45', '2026-01-24 07:47:00', NULL, 0, 0, '2026-01-24', 0, NULL, 0, NULL),
(167, 'Rk Redoan', NULL, NULL, NULL, NULL, NULL, '01957137157', NULL, 'commonshare24@gmail.com', '$2y$10$/YqjGNF1Pm6YPbWgO7AJSuwreWYiPG6Bv5kl0WXihZkLLx6YZjkmO', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-25 05:39:48', '2026-01-25 05:39:48', NULL, 0, 0, '2026-01-25', 0, NULL, 0, NULL),
(168, 'mazid', NULL, NULL, NULL, NULL, NULL, '01611940583', NULL, 'ronykhan20062006@gmail.com', '$2y$10$APWFoZ/XqULR7MW/00iZs.B0OVHy/F0LUN/E8sE51DqIxfVyZvqci', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-28 00:28:06', '2026-01-28 00:28:06', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(169, 'Muhammad Redoan Islam', NULL, NULL, NULL, NULL, NULL, '01631159968', NULL, 'info.redoanislam@gmail.com', '$2y$10$LASE4.ZeI7aY/.w.cvy8Huio0qqLGRl3KrYg1SdR5QYH2d1bUld1m', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-28 23:26:47', '2026-01-28 23:26:47', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(170, 'Muhammad Redoan Islam', NULL, NULL, NULL, NULL, NULL, '01631159968', NULL, 'info.redanislam@gmail.com', '$2y$10$lfySJoVgfFvzP1XaWPLc.eoYkNozQRRVu8TRu3BwpUObn8fx9aENy', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-29 02:21:52', '2026-01-29 02:27:40', NULL, 0, 0, '2026-01-29', 0, NULL, 0, NULL),
(171, 'Alom', NULL, NULL, NULL, NULL, NULL, '01763733092', NULL, 'alom@k.co', '$2y$10$54V/oVNB.gjqeN6FfybSvupMXJQ9k1hpsZ3sppZAQJ4FWgCxAsjQK', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-01-30 02:04:26', '2026-01-30 02:04:26', NULL, 0, 0, '2026-01-30', 0, NULL, 0, NULL),
(172, 'Nccc', NULL, NULL, NULL, NULL, NULL, '01588855', NULL, 'dsad@gg.vv', '$2y$10$76j3ggHZY1LrEWTCmRYzHuZcD2fICS.DdlJ0rsBbMC/ra1C86U.eq', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-01 07:41:44', '2026-02-01 07:41:44', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(173, 'Md Mamun Or Rashid', NULL, NULL, NULL, NULL, NULL, '01400054000', NULL, 'thikanavul@gmail.com', '$2y$10$MFDDZ4VNOKYMb7gyGQLcP.aAMU5mIqzmB1B3ERQzd.bmcvyaPBBui', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-02 07:44:20', '2026-02-02 07:44:20', NULL, 0, 0, '2026-02-02', 0, NULL, 0, NULL),
(174, 'AHAMMED IMTIAZ', NULL, NULL, NULL, NULL, 'hlw', '01717692557', NULL, 'imtiazpab@gmail.com', '$2y$10$PQJMr.C6chJlTtXdAvAhHOKmCyqzAweSqnAKThEjJxchBSuKWsnTu', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-02 23:57:02', '2026-02-08 09:42:37', NULL, 0, 0, '2026-02-03', 0, NULL, 0, NULL),
(175, 'Khokan Bhuiyan', NULL, NULL, NULL, NULL, 'H-14/7/B.  Block -B. Babar Road.Mohammad Pur.Dhaka -1207.', '01715677191', NULL, 'khokanbhuian91@gmail.com', '$2y$10$pwFEXoML4354w2W6uJRUX.kqKUctcb2UPyoc1YwnEI11NV0.gjHp.', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-03 00:57:30', '2026-02-10 12:26:45', NULL, 0, 0, '2026-02-10', 0, NULL, 0, NULL),
(176, 'Nayeem', NULL, NULL, NULL, NULL, NULL, '01915576860', NULL, 'nayeem1367@aol.com', '$2y$10$wnhb7/tCETOB41gVAhxuT.d4CIhuTBk.PxxpHoEn/3J/i2GVZnrYm', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-03 07:08:55', '2026-02-03 07:08:55', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(177, 'Asif Anam Khan', NULL, NULL, NULL, NULL, NULL, '01643734728', NULL, 'somuddro249@gmail.com', '$2y$10$N0.Q24QH/zvsyqhsFgx4Oum0gDPjkixpWYl7k3dZlvaGuRTcr/4F.', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, '2bEoYtXgOBqWF3zqwPJJSR2ZghZ943AATvD7lYxD38BEot67YABCEZ80yEo9', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-03 07:11:11', '2026-02-07 02:51:28', NULL, 0, 0, '2026-02-07', 0, NULL, 0, NULL),
(178, 'Md Tahsin Hossain', NULL, NULL, NULL, NULL, NULL, '01632547674', NULL, 'thefactinsight.bd@gmail.com', '$2y$10$JQZCHZapWRIAH0RS.jjm9OkV3O8Rnw1Xsclvl4HUNM0mNjB6ZE9F6', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-03 07:16:27', '2026-02-03 07:16:27', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(179, 'Mamun Or Rashid', NULL, '1770176935499227053_1313924596366090_8939404649199020455_n.jpg', NULL, NULL, NULL, '01400054000', NULL, 'mamunorrashiid@gmail.com', '$2y$10$hEbyVdkxFzvi1/zK5Cq3HOdr6N3eBDoe3W3CQ4bLj/VBsI//UOwDe', '100.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, '9eh5RvSqznu6ckmv1EQXdQ7JS3UJteGw7lpcpb5w05Ull9cXk6qAtaO5cupC', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-03 07:25:15', '2026-02-16 06:57:57', NULL, 5, 0, '2026-02-16', 0, 1, 148, '2026-03-18 12:18:39'),
(180, 'Md Mokarrom Hossain', NULL, NULL, NULL, NULL, NULL, '01713292445', NULL, 'mokarrom990@gmail.com', '$2y$10$tYHHtAuP/DDhaZNRIhEl8us0pey3odln1bRfMHjkqmcQxXhPKQxlG', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-03 11:18:50', '2026-02-03 11:18:50', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(181, 'Md. Kamal hossen', NULL, '177022465120241101_230518_0000.png', NULL, NULL, 'Luxury Bag House\r\n#shop-03, Lamiya complex, Kisukhon holl, Joypara bazar, doher, dhaka', '01973192029', NULL, 'pappusheikh066@gmail.com', '$2y$10$uOyy6tYEadCOaL0Go829CeG/O62JPKwodJ6x0M.FNKWHy4e7Oq8CG', '14.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, 'a3V2pao7o0ekS0pe0AiWcSE0btp963OTTPNbmFMSXZnCYAayyF4AZgn0WOZJ', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-03 23:31:22', '2026-02-21 04:50:15', NULL, 0, 0, '2026-02-04', 0, NULL, 0, NULL),
(182, 'Ahammedoul Hossain jonny', NULL, NULL, NULL, NULL, NULL, '01870870870', NULL, 'ahammedoul@gmail.com', '$2y$10$oblgDM12cX8yuIORgH.HxO4mFdaqavqs4qcsxp3xFUtfja.G2Og.e', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-04 00:21:29', '2026-02-04 00:21:29', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(183, 'Nimni Akther', NULL, NULL, NULL, NULL, 'dhaka', '01976055795', NULL, 'nimnimirza@gmail.com', '$2y$10$6cabExzOhrtyEVDutquzQeIb5PD4iQW5i8WHZSqWJ0Dqzo54PUzt2', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-04 01:14:06', '2026-02-04 02:38:45', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(184, 'Md nayeem', NULL, NULL, NULL, NULL, NULL, '01631843149', NULL, 'poke15craft@gmail.com', '$2y$10$DIDfrtLOzKplc2c/fb5FA.dqa7kJ18T1RFTCu.7Uc.WtIHoB3.6I2', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-05 03:47:28', '2026-02-05 03:47:28', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(185, 'baba', NULL, NULL, NULL, NULL, NULL, '019182828282', NULL, 'hajah@gmail.com', '$2y$10$PBuZNWA8pz5/EC/KSpUVyOeZmfI3w5sBXRQMCieGTzi1IaaOPIHJ.', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-05 12:46:59', '2026-02-05 12:47:00', NULL, 0, 0, '2026-02-05', 0, NULL, 0, NULL),
(186, 'Farhad Hossain', NULL, NULL, NULL, NULL, 'dhaka', '01978728487', NULL, 'jinerbadsha.com@gmail.com', '$2y$10$IzZxQeyA9BfgdOOKzON1fOzvhxNsOcdoVaw0vKfHniFfg0fIKHT0S', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-06 02:46:53', '2026-02-06 03:03:35', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(187, 'Almas ahmed', NULL, NULL, NULL, NULL, NULL, '01303560087', NULL, 'shuvosarker772@gmail.com', '$2y$10$gBiy2QcDNEvn4mnhkcDjD.tX0nE0ApmfgE9Hs3Ho1PdcU.EbZG4R6', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-07 03:43:56', '2026-02-07 03:45:14', NULL, 0, 0, '2026-02-07', 0, NULL, 0, NULL),
(188, 'Humayun Kabir', NULL, NULL, NULL, NULL, 'humayunqu@gmail.com', '01712642662', NULL, 'humayunqu@gmail.com', '$2y$10$YqKu7Tzn8An0oXPwf7hkeO9assutY0P3R845QqpVaPbnPkV7q1fEa', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-07 06:44:33', '2026-02-07 06:53:41', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(189, 'Moshiur', NULL, NULL, NULL, NULL, NULL, '01969411534', NULL, 'moshiurblock@gmail.com', '$2y$10$WB5cC97jDxZm54xHGG9SIO/B1a.7j/vW7AOncG8N1GAnzHbifm.YK', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-07 10:18:50', '2026-02-07 10:18:50', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(190, 'Juyel', NULL, NULL, NULL, NULL, NULL, '01754529810', NULL, 'juyelrana52@gmail.com', '$2y$10$0Bu2he91bScEi8ztRNaFWeb7ZTcgz2qvNopgFttK7ZjIiOAAT33.K', '27.50', '0.50', '0.80', NULL, NULL, 1, 1000, 0, '52kNrI0K0FPgq2tSJb8iTpMJmeYNHOgyusFVAn2oDeRK6rilEnhTLbafNyAy', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-08 11:38:49', '2026-02-22 10:31:19', NULL, 5, 0, '2026-02-15', 0, 1, 139, '2026-03-12 13:59:01'),
(191, 'Albi Hossen', NULL, NULL, NULL, NULL, NULL, '01715253629', NULL, 'hosainazij@gmail.com', '$2y$10$ttk9AiHvOEwMyre7T.EM0.EBq89YBz0K1cllZDyXL.Ocqd1vEYq9C', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-08 22:48:07', '2026-02-08 22:48:07', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(192, 'Mehedi Hasan', NULL, NULL, NULL, NULL, NULL, '01316314222', NULL, 'info@creativedesign.com.bd', '$2y$10$IkvEasVof7ru/RfGARvEn.fCI.K9OSSAtQPOXnUzOyuBlSBjRHM/G', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, 'H1VlHDKlKXwMSwjWw90L6wRDn0ef3gfWa4lOVH0B5WVv8sJ1Og9927xEtvgU', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-09 00:41:42', '2026-02-22 00:49:37', NULL, 0, 0, '2026-02-22', 0, NULL, 0, NULL),
(193, 'Abdulla al Mufed', NULL, NULL, NULL, NULL, NULL, '01315289787', NULL, 'freelanchermufid@gmail.com', '$2y$10$c0FIloBGOiyC9mIU7f1wgelNL5IouInqJG69PWB3Bhs5DDKzTX8/i', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-11 10:48:02', '2026-02-11 10:48:02', NULL, 0, 0, '2026-02-11', 0, NULL, 0, NULL),
(194, 'ABDULLAH AL NOMAN', NULL, NULL, NULL, NULL, NULL, '01883617637', NULL, 'febasoftltd@gmail.com', '$2y$10$wb9E.Wht5XCepgscwNsc/e7m5yl9ayWM0p50gQFgysBovzLooTMe6', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-13 09:59:43', '2026-02-13 09:59:43', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(195, 'Md Akteruzzaman', NULL, NULL, NULL, NULL, 'GABTALI UTTAR PARA, JAMEYA-E-KASHEMIA - 1600\r\nCHINISHPUR, NARSINGDI SADAR, NARSINGDI, DHAKA DIVISION', '01816599354', NULL, 'cvazaman@gmail.com', '$2y$10$NOuLMxFMWFn3CnE3r0rDXeZdG47gbkW.oeZFvPedMSAwhG1btM7wW', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-14 07:05:30', '2026-02-14 07:18:23', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(196, 'Mehedi Hasan', NULL, NULL, NULL, NULL, NULL, '01840144646', NULL, 'ghoreyboshe24@gmail.com', '$2y$10$wPtnJ26XhjnW6pKr6M6hR.tnFS/a69UGIl8iOr/KDswv01YC1eg2K', '0.00', '0.50', '0.80', 'Pro', '2026-03-17 00:00:16', 10, 20000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-14 23:58:39', '2026-02-15 00:00:16', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(197, 'ᴅᴇᴠWɪᴛʜMᴜꜰɪᴅ', NULL, NULL, NULL, NULL, NULL, '01315289787', NULL, 'quranofacademy2024@gmail.com', '$2y$10$PaEHUz1sZeTFqAYkFAPPnevwOZzL0ICotWR06ZWz4k53aHR2u0dHW', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-15 05:25:45', '2026-02-15 05:25:45', NULL, 0, 0, '2026-02-15', 0, NULL, 0, NULL),
(198, 'Farhad Chowdhury', NULL, NULL, NULL, NULL, 'Dhaka', '01923609609', NULL, 'akijmart@gmail.com', '$2y$10$RtGWUTPSwo03pCprWik9veHdCJNtSMNdSsbK9V3bD6IBRXVkkd35K', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-15 10:02:51', '2026-02-15 10:03:42', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(199, 'MD. MASUM', NULL, NULL, NULL, NULL, NULL, '01623120618', NULL, 'mdmasumbillah05jan20011@gmail.com', '$2y$10$6H4zGrco6ddTJCi00xaMAeBF.Owr5bm11qhDyrFTg51ec.39fOrz.', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-15 10:58:19', '2026-02-15 10:59:02', NULL, 0, 0, '2026-02-15', 0, NULL, 0, NULL),
(200, 'AYudh', NULL, NULL, NULL, NULL, NULL, '01772567783', NULL, 'ayushsagor05@gmail.com', '$2y$10$30B5nne3LyKhnacj1XZg9ujO084Xk67mr490mSv/EndW.Jyw6oKMO', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-15 13:24:24', '2026-02-15 13:24:24', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(201, 'Nizam Sehab', NULL, NULL, NULL, NULL, NULL, '01996229053', NULL, 'nizamsehab490@gmail.com', '$2y$10$ST6vO2N1f4g6.oDfmV7EGuzXSauelupAE1bchkrdzjN2C6mRGe9Iu', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-16 00:55:14', '2026-02-16 00:55:14', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(202, 'Asiful Islam', NULL, NULL, NULL, NULL, 'গ্রাম: চর হাজিগঞ্জ বাজার,,ডাকঘর: চর হাজিগঞ্জ-৭৮০০ ,থানা: চর ভদ্রাসন, জেলা: ফরিদপুর', '01710484327', NULL, 'asifulislamfrd35@gmail.com', '$2y$10$IE8gi0PGf1AIUoXz6OWLU.0wX887R6Qi5Am0j7yotrgXCPHEaBMoq', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-16 04:12:26', '2026-02-16 07:30:31', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(203, 'Abdur Rahman Khan Jehad', NULL, NULL, NULL, NULL, NULL, '01711152240', NULL, 'jehadbd@gmail.com', '$2y$10$mcjbbBlhIOde0/JUXNVycumZBSaa9/qzo5E1NPG2JomwWi697YP4O', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-16 04:58:33', '2026-02-16 04:58:33', NULL, 0, 0, '2026-02-16', 0, NULL, 0, NULL),
(204, 'Abir Ahmred', NULL, NULL, NULL, NULL, NULL, '+8801815280900', NULL, 'mdabirahmedanik@gmail.com', '$2y$10$73CQdMra5i004moMsYangO00fS2J76/uqqWou8h6hnbayzszexp.u', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, 'NvA0Mvw5gMyhGaIZgn3Y9lYOMPBTA3Ue8iimoHac6neO6YrxSz5vSdeP0qGg', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-17 08:56:05', '2026-02-18 04:23:22', NULL, 0, 0, '2026-02-18', 0, NULL, 0, NULL),
(205, 'Nur Mohammed', NULL, '1771348642my pic new.jpeg', NULL, NULL, '98/2 RK Mission Road Gopibagh Dhaka-1203', '01918938830', NULL, 'hello.chinahousebd@gmail.com', '$2y$10$tf1S/gNuf4ZvVQsUsXkALOdJgZHYzPOexF1DL5bbFN.TwD3YKzfl2', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-17 10:12:28', '2026-02-18 04:50:33', NULL, 0, 0, '2026-02-17', 0, NULL, 0, NULL),
(206, 'Nur Mohammed', NULL, '1771447547my pic new.jpeg', NULL, NULL, '98/2 RK MIssion Road Gopibagh Dhaka-1203', '01918938830', NULL, 'hello.chinahouhebd@gmail.com', '$2y$10$VUHrvR3hEyVbk27mLAXsxexJ5BxJoHIFIJrorqDNTbI3.Cx02teB2', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-17 10:26:23', '2026-02-18 14:45:47', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(207, 'Touhidur Rahman', NULL, NULL, NULL, NULL, NULL, '01854432212', NULL, 'onlinepark2019@gmail.com', '$2y$10$vSSjL5HwMJr37t8kACi30.h7CFahzHWgO7bBvuhHr0ucSaTcssJR6', '35.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, 'JacCGqJRxO9JirletcyKCOWNeBiHrob9AZDF9Ewx1iilQZOrbd7CcPyFiTip', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-17 13:47:21', '2026-02-23 21:47:45', NULL, 400, 1, '2026-02-18', 0, 3, 11627, '2026-03-20 06:28:06'),
(208, 'Rayhan Jabber', NULL, NULL, NULL, NULL, NULL, '01635491232', NULL, 'rayhanjabber@gmail.com', '$2y$10$73IW8SQ5LbnLk6bKXOLpYONBReffKk1W4KuAvVrE8P.8z5m9iocI.', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-18 08:09:40', '2026-02-18 08:09:40', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(209, 'Mahedi Hasan', NULL, NULL, NULL, NULL, 'Gazipur', '01990561324', NULL, 'bdshophand@gmail.com', '$2y$10$nZJ30sftfaTkCtOWXeyrZuMS1QCcmzHHFuJIDUlPh3k0MpIwRmzNC', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-18 22:39:04', '2026-02-18 22:40:55', NULL, 0, 0, '2026-02-19', 0, NULL, 0, NULL),
(210, 'Naharelegant', NULL, NULL, NULL, NULL, NULL, '01966344500', NULL, 'naharfashion7862025@gmail.com', '$2y$10$8YgfuMP8fplr8P5eqgfbvOWVpmwMmua6nUAvhmZ/umfiI01VSmJiS', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, 'nJaae4OwyORBnVDXmEjLRFY64F19MhSKJO5gXbhSWd5L1ThYJHtndgdavNzn', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-19 02:28:59', '2026-02-23 01:04:26', NULL, 200, 0, '2026-02-19', 0, 2, 5982, '2026-03-21 08:34:56'),
(211, 'Md Farid', NULL, NULL, NULL, NULL, NULL, '01767441536', NULL, 'colourepe@gmail.com', '$2y$10$OT77suHNeHosuxlPZoakJO8wz1.ruRMBHI/TcJAqrODhXoul4ZvZS', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, '3TJaMEw4344itCMvkYreKr6LqsTnLYBbLBPaUZ2JvBIDuDTE8s95XG1tC1HD', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-19 09:36:28', '2026-02-21 13:51:04', NULL, 5, 0, '2026-02-19', 0, 1, 143, '2026-03-21 15:42:45'),
(212, 'Muhammad Jasim Uddin', NULL, NULL, NULL, NULL, NULL, '01720024572', NULL, 'jasim14411@yahoo.com', '$2y$10$nk7byjFrHYN5CsVKfbEwWudqr.ZpRlDb3WyFvMpTtCjNAFdjs/0Cu', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-19 14:41:16', '2026-02-19 14:41:16', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(213, 'Md Shakib Khan', NULL, NULL, NULL, NULL, 'Dhakka', '01611858637', NULL, 'md.shakib88790@gmail.com', '$2y$10$.t..K.xG5tSaSgc.BLXYhucFRlxSmmaqYJTbZQ4xlybVvV7ttSAnm', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-20 03:51:40', '2026-02-21 02:54:38', NULL, 0, 0, '2026-02-20', 0, NULL, 0, NULL),
(214, 'moslim uddin', NULL, NULL, NULL, NULL, NULL, '01737323731', NULL, 'mosleemuddin@gmail.com', '$2y$10$t7U.e./tNuu/TXNzraZEB.W.0jhD9WKi5OuvKyxZZ/NCwk0fxSL6i', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, 'k0RtUp8A83jiO8pQkHSvV40RCD8cKh01NxSYIjsAIRZKBABMIob7awOXolmL', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-20 08:10:06', '2026-02-20 08:10:22', NULL, 0, 0, '2026-02-20', 0, NULL, 0, NULL),
(215, 'itnext.tt@gmail.com', NULL, NULL, NULL, NULL, NULL, '01711372759', NULL, 'xpossales@gmail.com', '$2y$10$SgQBtajoxEMApeqwIDlEge4PAhvMYAuLpBwc8LLdI.PKltDWc2ANm', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, 'YP0w2IDTT76J7Tx2u2Wfctht44upzVstXnGFpLwtcC5LTGdSIBmwaTy7ZWvu', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-20 10:08:15', '2026-02-23 08:17:23', NULL, 0, 0, '2026-02-23', 0, NULL, 0, NULL),
(216, 'AL AMIN', NULL, NULL, NULL, NULL, NULL, '01941513120', NULL, 'softneedit@gmail.com', '$2y$10$zDaxEJfg8yDKbHBFX2GdI.dlzj3CswBEB5sGQG0QANyeCwyKuH7Ma', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, 'mCsCirQIruvT9GAve9RbOegRYnVtG91paQo3I9r7v6Ezwcz8E4clJRXYPQl6', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-20 23:52:47', '2026-02-21 22:13:17', NULL, 5, 0, '2026-02-22', 0, 1, 148, '2026-03-24 04:10:51'),
(217, 'md roton', NULL, NULL, NULL, NULL, NULL, '01945236536', NULL, 'ratonsojib@gmail.com', '$2y$10$.50mG8rcDElDAj/oEaNaNOCpT/qyJlTAZVfVDb06RnDfzkbyAtgQW', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, 'bSvE1SabVbqG5DrwXV6StNTq9naXnh84qmIJftZ247rAP7oDhKwzAAfaMxiS', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-21 00:03:51', '2026-02-21 00:07:23', NULL, 0, 0, '2026-02-21', 0, NULL, 0, NULL),
(218, 'Antu Roy', NULL, NULL, NULL, NULL, 'Dhaka', '01703439593', NULL, 'anturoy792@gmail.com', '$2y$10$dsvhtkG0O3XVqaWR15fFwORWBCHHe0RbtFRFt1Tooma0RpEFttK8S', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-21 03:11:43', '2026-02-22 14:52:07', NULL, 0, 0, '2026-02-22', 0, NULL, 0, NULL),
(219, 'Rakib', NULL, NULL, NULL, NULL, 'dhaka', '01345696649', NULL, 'md01763966159@gmail.com', '$2y$10$PkInF5Xm6Axp6nVT3m3Tx.MJRLrUIlSnU2XEwdJHz.3qqlzI/WEIa', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-21 03:21:20', '2026-02-21 03:32:39', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(220, 'Junayet', NULL, NULL, NULL, NULL, NULL, '01540001284', NULL, 'junayetbp0998@gmail.com', '$2y$10$3Q7UtXfWQqg6pS9Fok3M6.UF4YzwUR9Yo3gwGk6qbJu3q3tgjUGAm', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-21 07:55:13', '2026-02-21 07:55:14', NULL, 0, 0, '2026-02-21', 0, NULL, 0, NULL),
(221, 'Salahuddin Ahmed Sumon', NULL, NULL, NULL, NULL, NULL, '01877697009', NULL, 'Sumonbd52@gmail.com', '$2y$10$5AnhitZnh0CUnqemFqds7OeINmNJ4.MP588iv2U9DV/kxMuIJI9H6', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, 'eCzrPGt9JjHWK6V0IlHGKzo9TtpdqTG3qfffDExAfA6pzLyQ670pYlxrnGyK', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-21 09:39:55', '2026-02-22 07:38:21', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(222, 'Md Mominul Islam', NULL, NULL, NULL, NULL, NULL, '01704003819', NULL, 'mdmominulislam310@gmail.com', '$2y$10$MKLJVGUHeJftnNV9CD5KQe7TOddHv3Z446nr6Al6aVoT1mkudHx2i', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-21 12:01:36', '2026-02-21 12:01:36', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(223, 'Faysal Mahamud', NULL, NULL, NULL, NULL, NULL, '01811212974', NULL, 'faysalmahmud.fm@gmail.com', '$2y$10$FHDcmMW7GNkqxBlIPCP0DOyF6gn7MDC2VJm1S37ejc7uY.1D//meK', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, 'WJKGoRKQ1iJPuu5vNY6ivqx9KUKgFN2Tecv27nEVrh0jJ5x8t0EDEomb6tW7', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-22 01:32:41', '2026-02-22 01:32:47', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(224, 'mdmostavir', NULL, NULL, NULL, NULL, NULL, '01701562855', NULL, 'mostavirrahi3@gmail.com', '$2y$10$vfjEziOiGp8A2aFNdWu5t.iL5x34rB5nd96KhMSUdTNyBY.MtTIue', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-22 06:27:11', '2026-02-22 06:27:11', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(225, 'Hasib Mahamud', NULL, NULL, NULL, NULL, NULL, '01976616684', NULL, 'hasibmahamud85@gmail.com', '$2y$10$F8fieMjcZFNKfz0aIcvCV.2dUofbuv4XFHuLL7vL0E5rxL61dto9a', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, 'VUXMEYMLh4TOHuge0dlF1prJm5e7r3ZIlo5SiQLLPoNu2PEsGrLQyRPS5YVr', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-22 11:43:33', '2026-02-22 11:45:25', NULL, 0, 0, '2026-02-22', 0, NULL, 0, NULL),
(226, 'Mr World', NULL, NULL, NULL, NULL, NULL, '01602308828', NULL, '0trustmaxworld@duck.com', '$2y$10$aZ/6bGVVK1thkYE7DhmNMe4VTwQ7VWSYD5CODiw/Jj5ddJt6Bhxte', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-22 15:26:40', '2026-02-22 15:26:40', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(227, 'Motaher', NULL, NULL, NULL, NULL, NULL, '+880 1850820992', NULL, 'motaherbot@gmail.com', '$2y$10$rMqWo.bqFD0wNvojvI8wNuh8g17GYhnA7CmlTZ6Galt3JHAj91TOK', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-23 08:54:15', '2026-02-23 08:54:15', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(228, 'Sazzad', NULL, NULL, NULL, NULL, 'dhaka', '01954213731', NULL, 'shrtcmsf@gmail.com', '$2y$10$FY/n6YeNd8waseKHV24u3e0BHL2WOEUknUQw7hnKxin/WQSqu7dz.', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, 'WjmqzjuDtBlATfQ9EfPWZSFbH5C8c0Q55hMVFASviR21slAQrnQaE6Rpge0R', 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-23 10:00:18', '2026-02-23 11:15:42', NULL, 0, 0, NULL, 0, NULL, 0, NULL),
(229, 'Forhad', NULL, NULL, NULL, NULL, NULL, '01844511900', NULL, 'mrbd2050@gmail.com', '$2y$10$tofi.YDxy5pg69gzUVYlpOhyAbUGGZG/x.7.o7BpMFnEcgLvwaH/e', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-23 14:28:12', '2026-02-23 14:29:37', NULL, 0, 0, '2026-02-23', 0, NULL, 0, NULL),
(230, 'Jy', NULL, NULL, NULL, NULL, NULL, '01741913060', NULL, 'example@gmail.com', '$2y$10$RgHsT4C/75SePGtmJ/UkEu7j7XH5tLqGOaojJpucN0Tnk4CyUlLPC', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-23 15:15:13', '2026-02-23 15:15:13', NULL, 0, 0, '2026-02-23', 0, NULL, 0, NULL),
(231, 'Mostakim Billah', NULL, NULL, NULL, NULL, NULL, '01641126810', NULL, 'bangladeshcybernews@gmail.com', '$2y$10$uM/yN0MERRSpdeQLOrbpCOC7nJtEKo8smb.IvWa8BIbczSsm.fwZu', '0.00', '0.50', '0.80', NULL, NULL, 1, 1000, 0, NULL, 1, NULL, NULL, 0, 0, NULL, 'No', NULL, 0, 0, NULL, '2026-02-23 17:35:00', '2026-02-23 17:35:00', NULL, 0, 0, NULL, 0, NULL, 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_chatbot_products`
--

CREATE TABLE `user_chatbot_products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `image` varchar(255) DEFAULT NULL,
  `product_url` varchar(255) DEFAULT NULL COMMENT 'Link to product page',
  `sort_order` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_chatbot_products`
--

INSERT INTO `user_chatbot_products` (`id`, `user_id`, `name`, `description`, `price`, `image`, `product_url`, `sort_order`, `status`, `created_at`, `updated_at`) VALUES
(1, 123, 'Men\'s T-Shirt', 'Men\'s Tshirt Items', '1000.00', 'screenshot-1-1769774779.png', 'https://www.youtube.com/', 1, 1, '2026-01-30 05:54:11', '2026-01-30 06:06:19');

-- --------------------------------------------------------

--
-- Table structure for table `user_domains`
--

CREATE TABLE `user_domains` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED DEFAULT NULL,
  `domain` varchar(255) NOT NULL,
  `extension` varchar(20) NOT NULL,
  `registration_date` date NOT NULL,
  `next_due_date` date NOT NULL,
  `recurring_amount` decimal(10,2) NOT NULL,
  `status` enum('Active','Pending','Suspended','Expired','Cancelled') NOT NULL DEFAULT 'Pending',
  `nameservers` text DEFAULT NULL COMMENT 'NS1, NS2 জেসন আকারে থাকবে',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `ns1` varchar(255) DEFAULT NULL,
  `ns2` varchar(255) DEFAULT NULL,
  `ns3` varchar(255) DEFAULT NULL,
  `ns4` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_hostings`
--

CREATE TABLE `user_hostings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED DEFAULT NULL,
  `server_id` bigint(20) UNSIGNED NOT NULL,
  `plan_id` bigint(20) UNSIGNED NOT NULL,
  `domain` varchar(255) NOT NULL,
  `username` varchar(50) DEFAULT NULL COMMENT 'cPanel ইউজারনেম',
  `password` varchar(255) DEFAULT NULL COMMENT 'cPanel পাসওয়ার্ড (Encrypted)',
  `ip_address` varchar(50) DEFAULT NULL,
  `billing_cycle` enum('Monthly','Yearly') NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `next_due_date` date NOT NULL COMMENT 'কবে এক্সপায়ার হবে',
  `status` enum('Pending','Active','Suspended','Terminated') DEFAULT 'Pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `views`
--

CREATE TABLE `views` (
  `id` int(11) NOT NULL,
  `post_id` int(11) NOT NULL,
  `ip_address` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `views`
--

INSERT INTO `views` (`id`, `post_id`, `ip_address`) VALUES
(26, 109, '::1'),
(27, 110, '::1'),
(28, 108, '::1'),
(29, 112, '::1'),
(31, 107, '::1'),
(50, 152, '::1'),
(54, 153, '::1'),
(82, 111, '::1'),
(84, 99, '::1'),
(85, 76, '::1'),
(87, 194, '::1'),
(93, 215, '::1'),
(131, 218, '::1'),
(132, 221, '::1'),
(134, 257, '::1'),
(135, 338, '::1'),
(151, 414, '103.54.150.47'),
(152, 414, '169.60.29.183'),
(153, 406, '103.54.150.47'),
(154, 406, '169.60.29.183'),
(159, 398, '103.54.150.47'),
(160, 398, '169.61.190.27'),
(161, 412, '103.54.150.47'),
(162, 412, '169.61.133.87'),
(163, 411, '103.54.150.47'),
(164, 411, '169.46.82.252'),
(167, 399, '203.189.227.70'),
(168, 399, '169.60.29.183'),
(169, 399, '173.252.83.120'),
(170, 399, '173.252.83.24'),
(171, 399, '173.252.83.1'),
(172, 399, '173.252.83.17'),
(173, 399, '173.252.83.12'),
(174, 399, '173.252.83.13'),
(175, 399, '173.252.83.3'),
(176, 403, '203.189.227.70'),
(177, 403, '169.46.82.252'),
(178, 419, '203.189.227.70'),
(179, 419, '169.63.251.251'),
(180, 420, '203.189.227.70'),
(181, 420, '169.63.251.251'),
(182, 434, '203.189.227.70'),
(183, 434, '169.46.82.252'),
(184, 406, '173.252.83.23'),
(185, 406, '173.252.83.21'),
(186, 406, '173.252.83.20'),
(187, 406, '173.252.95.9'),
(188, 406, '173.252.107.118'),
(189, 406, '173.252.95.16'),
(190, 406, '173.252.107.3'),
(191, 406, '173.252.95.26'),
(192, 406, '173.252.107.117'),
(193, 406, '173.252.83.12'),
(194, 406, '173.252.83.16'),
(195, 406, '69.171.251.11'),
(196, 423, '103.54.150.47'),
(197, 423, '169.61.133.87'),
(198, 423, '173.252.95.118'),
(199, 423, '173.252.95.11'),
(200, 423, '173.252.95.6'),
(201, 423, '173.252.107.14'),
(202, 423, '69.171.249.111'),
(203, 423, '173.252.107.7'),
(204, 423, '173.252.107.6'),
(205, 423, '69.171.249.15'),
(206, 423, '69.171.249.120'),
(207, 423, '173.252.95.18'),
(208, 423, '31.13.115.7'),
(209, 423, '74.114.154.10'),
(210, 423, '173.252.95.17'),
(211, 423, '173.252.95.116'),
(212, 423, '54.236.1.11'),
(213, 415, '103.54.150.47'),
(214, 415, '169.61.133.87'),
(215, 418, '103.54.150.47'),
(216, 418, '169.60.29.183'),
(217, 418, '69.171.251.117'),
(218, 418, '69.171.251.13'),
(219, 418, '69.171.251.22'),
(220, 418, '66.220.149.3'),
(221, 418, '173.252.83.20'),
(222, 418, '66.220.149.7'),
(223, 418, '66.220.149.23'),
(224, 418, '173.252.83.13'),
(225, 418, '173.252.83.22'),
(226, 418, '74.114.154.12'),
(227, 423, '66.220.149.21'),
(228, 418, '59.152.11.134'),
(229, 418, '173.252.83.18'),
(230, 418, '173.252.83.9'),
(231, 418, '173.252.83.8'),
(232, 418, '173.252.83.15'),
(233, 418, '173.252.83.6'),
(234, 398, '59.152.11.134'),
(237, 402, '59.152.11.134'),
(238, 402, '169.61.133.87'),
(239, 402, '173.252.83.7'),
(240, 402, '173.252.83.8'),
(241, 402, '173.252.127.120'),
(242, 402, '173.252.127.28'),
(243, 402, '173.252.127.12'),
(244, 402, '108.174.8.21'),
(245, 402, '173.252.83.5'),
(246, 402, '173.252.83.15'),
(247, 402, '173.252.83.12'),
(248, 402, '173.252.127.20'),
(249, 402, '173.252.95.19'),
(250, 414, '59.152.11.134'),
(251, 404, '59.152.11.134'),
(252, 404, '169.46.82.252'),
(253, 428, '59.152.11.134'),
(254, 428, '169.61.190.27'),
(255, 428, '54.236.1.11'),
(256, 403, '59.152.11.134'),
(257, 418, '66.220.149.116'),
(258, 418, '66.220.149.46'),
(259, 418, '66.220.149.36'),
(260, 418, '66.220.149.1'),
(261, 418, '66.220.149.26'),
(262, 418, '66.220.149.8'),
(263, 423, '66.220.149.30'),
(264, 423, '66.220.149.15'),
(265, 423, '66.220.149.36'),
(266, 418, '66.220.149.34'),
(267, 423, '66.220.149.20'),
(268, 423, '66.220.149.45'),
(269, 402, '173.252.83.17'),
(270, 402, '173.252.83.120'),
(271, 402, '173.252.83.117'),
(272, 402, '173.252.83.20'),
(273, 402, '173.252.83.117'),
(274, 402, '173.252.83.23'),
(275, 402, '173.252.83.20'),
(276, 402, '173.252.83.17'),
(277, 418, '173.252.95.20'),
(278, 418, '173.252.95.25'),
(279, 423, '173.252.95.119'),
(280, 406, '173.252.95.32'),
(281, 406, '173.252.95.111'),
(282, 423, '173.252.95.20'),
(283, 428, '66.249.79.41'),
(284, 402, '173.252.87.9'),
(285, 402, '173.252.87.6'),
(286, 423, '173.252.83.12'),
(287, 428, '54.236.1.13'),
(288, 427, '::1'),
(291, 421, '::1'),
(292, 402, '::1'),
(294, 461, '::1'),
(295, 467, '::1'),
(296, 466, '::1'),
(297, 415, '::1'),
(301, 415, '::1'),
(307, 412, '::1'),
(308, 110, '::1'),
(311, 109, '::1'),
(325, 110, '::1'),
(331, 112, '::1'),
(332, 112, '::1'),
(333, 112, '::1'),
(334, 110, '::1'),
(335, 110, '::1'),
(336, 110, '::1'),
(337, 110, '::1'),
(338, 110, '::1'),
(341, 406, '::1'),
(342, 406, '::1'),
(343, 406, '::1'),
(344, 406, '::1'),
(345, 406, '::1'),
(346, 406, '::1'),
(347, 406, '::1'),
(348, 406, '::1'),
(349, 406, '::1'),
(350, 406, '::1'),
(351, 406, '::1'),
(352, 406, '::1'),
(353, 406, '::1'),
(354, 406, '::1'),
(355, 406, '::1'),
(356, 110, '::1'),
(357, 110, '::1'),
(358, 399, '::1'),
(359, 398, '::1'),
(377, 416, '::1'),
(378, 112, '::1'),
(379, 112, '::1'),
(380, 112, '::1'),
(381, 112, '::1'),
(382, 112, '::1'),
(383, 112, '::1'),
(384, 112, '::1'),
(385, 112, '::1'),
(386, 112, '::1'),
(387, 112, '::1'),
(388, 112, '::1'),
(389, 112, '::1'),
(390, 112, '::1'),
(391, 112, '::1'),
(392, 112, '::1'),
(393, 112, '::1'),
(394, 112, '::1'),
(395, 112, '::1'),
(396, 112, '::1'),
(397, 112, '::1'),
(398, 112, '::1'),
(399, 112, '::1'),
(400, 112, '::1'),
(401, 110, '::1'),
(402, 112, '::1'),
(403, 112, '::1'),
(404, 112, '::1'),
(405, 112, '::1'),
(406, 112, '::1'),
(407, 112, '::1'),
(408, 110, '::1'),
(409, 110, '::1'),
(410, 110, '::1'),
(411, 110, '::1'),
(412, 110, '::1'),
(420, 111, '::1'),
(421, 111, '::1'),
(433, 112, '::1'),
(450, 531, '::1'),
(468, 564, '::1'),
(469, 561, '::1'),
(470, 561, '::1'),
(471, 561, '::1'),
(472, 561, '::1'),
(473, 561, '::1'),
(474, 561, '::1'),
(475, 561, '::1'),
(493, 568, '103.61.240.120'),
(494, 568, '173.252.87.6'),
(495, 568, '173.252.87.10'),
(496, 568, '173.252.87.18'),
(499, 568, '173.252.95.3'),
(500, 568, '103.61.240.120'),
(501, 568, '69.171.234.6'),
(526, 566, '103.60.175.32'),
(527, 566, '69.171.230.114'),
(528, 566, '69.171.230.3'),
(529, 566, '69.171.230.5'),
(530, 566, '31.13.103.114'),
(531, 566, '31.13.127.1'),
(532, 566, '69.171.234.9'),
(539, 569, '37.111.212.183'),
(540, 569, '173.252.83.37'),
(541, 569, '173.252.83.113'),
(542, 569, '173.252.83.10'),
(543, 569, '31.13.115.5'),
(544, 569, '69.63.184.40'),
(557, 569, '118.179.2.181'),
(558, 569, '69.171.230.116'),
(559, 569, '69.171.230.3'),
(560, 569, '118.179.2.181'),
(601, 527, '103.205.69.43'),
(602, 527, '173.252.83.33'),
(603, 527, '173.252.83.37'),
(604, 527, '173.252.83.28'),
(605, 527, '173.252.87.113'),
(606, 527, '173.252.79.10'),
(607, 527, '173.252.83.112'),
(627, 569, '173.252.83.7'),
(628, 569, '173.252.83.1'),
(629, 569, '173.252.83.15'),
(630, 569, '173.252.83.112'),
(640, 569, '36.255.82.232'),
(641, 569, '173.252.82.113'),
(642, 569, '173.252.82.2'),
(643, 569, '69.171.230.18'),
(644, 569, '69.171.230.9'),
(645, 569, '36.255.81.247'),
(646, 569, '173.252.83.3'),
(647, 569, '173.252.83.5'),
(648, 566, '36.255.81.247'),
(649, 566, '173.252.83.22'),
(650, 566, '173.252.83.3'),
(651, 569, '36.255.81.247'),
(652, 556, '36.255.81.247'),
(653, 556, '173.252.83.22'),
(654, 556, '173.252.83.116'),
(655, 556, '173.252.83.17'),
(656, 556, '173.252.83.9'),
(657, 556, '31.13.115.3'),
(663, 556, '66.220.149.22'),
(664, 569, '114.130.156.29'),
(665, 569, '114.130.156.29'),
(666, 566, '114.130.156.29'),
(667, 566, '173.252.83.1'),
(668, 566, '173.252.83.15'),
(669, 569, '103.129.210.146'),
(670, 569, '69.171.231.115'),
(671, 569, '69.171.231.6'),
(672, 568, '103.129.210.146'),
(673, 568, '69.171.231.25'),
(674, 568, '69.171.231.19'),
(675, 568, '103.129.210.146'),
(676, 568, '103.129.210.146'),
(677, 568, '103.129.210.146'),
(732, 569, '163.223.60.134'),
(733, 569, '173.252.87.3'),
(734, 569, '173.252.87.13'),
(735, 569, '173.252.87.115'),
(736, 567, '163.223.60.134'),
(737, 567, '173.252.87.9'),
(738, 567, '173.252.87.18'),
(739, 567, '173.252.87.114'),
(740, 569, '31.13.115.115'),
(741, 567, '69.171.231.7'),
(748, 569, '69.171.234.21'),
(749, 567, '69.63.189.1'),
(752, 568, '103.61.240.120'),
(753, 568, '69.171.230.116'),
(754, 568, '69.171.230.17'),
(755, 568, '69.171.230.9'),
(756, 568, '173.252.79.113'),
(757, 568, '69.171.230.12'),
(837, 567, '20.171.207.58'),
(838, 559, '20.171.207.58'),
(839, 564, '20.171.207.58'),
(840, 566, '20.171.207.58'),
(841, 569, '20.171.207.58'),
(842, 563, '20.171.207.58'),
(843, 562, '20.171.207.58'),
(844, 561, '20.171.207.58'),
(845, 564, '20.171.207.58'),
(846, 558, '20.171.207.58'),
(847, 567, '20.171.207.58'),
(848, 569, '20.171.207.58'),
(849, 545, '20.171.207.58'),
(850, 559, '20.171.207.58'),
(851, 535, '20.171.207.58'),
(852, 538, '20.171.207.58'),
(853, 536, '20.171.207.58'),
(854, 537, '20.171.207.58'),
(855, 562, '20.171.207.58'),
(856, 546, '20.171.207.58'),
(857, 568, '20.171.207.58'),
(858, 568, '20.171.207.58'),
(859, 566, '20.171.207.58'),
(860, 561, '20.171.207.58'),
(861, 529, '20.171.207.58'),
(862, 541, '20.171.207.58'),
(863, 530, '20.171.207.58'),
(864, 539, '20.171.207.58'),
(865, 540, '20.171.207.58'),
(866, 527, '20.171.207.58'),
(867, 542, '20.171.207.58'),
(868, 551, '20.171.207.58'),
(869, 560, '20.171.207.58'),
(870, 560, '20.171.207.58'),
(871, 563, '20.171.207.58'),
(872, 553, '20.171.207.58'),
(873, 557, '20.171.207.58'),
(874, 554, '20.171.207.58'),
(875, 532, '20.171.207.58'),
(876, 534, '20.171.207.58'),
(877, 552, '20.171.207.58'),
(878, 531, '20.171.207.58'),
(879, 550, '20.171.207.58'),
(880, 565, '20.171.207.58'),
(881, 549, '20.171.207.58'),
(882, 548, '20.171.207.58'),
(883, 556, '20.171.207.58'),
(884, 565, '20.171.207.58'),
(885, 528, '20.171.207.58'),
(886, 543, '20.171.207.58'),
(887, 555, '20.171.207.58'),
(898, 533, '20.171.207.58'),
(902, 547, '20.171.207.58'),
(910, 544, '20.171.207.58'),
(911, 569, '103.61.240.120'),
(912, 569, '69.171.234.114'),
(913, 569, '69.171.234.14'),
(914, 569, '69.171.234.8'),
(1040, 569, '106.196.1.107'),
(1041, 569, '69.171.230.114'),
(1042, 569, '69.171.230.15'),
(1043, 569, '69.171.230.114'),
(1080, 567, '103.165.115.173'),
(1081, 568, '103.165.115.173'),
(1082, 568, '173.252.87.5'),
(1083, 568, '173.252.87.16'),
(1084, 568, '103.165.115.173'),
(1093, 569, '103.165.115.173'),
(1094, 569, '173.252.87.7'),
(1095, 569, '173.252.87.25'),
(1096, 569, '103.165.115.173'),
(1102, 561, '116.204.143.41'),
(1103, 561, '173.252.83.7'),
(1104, 561, '173.252.83.31'),
(1105, 561, '173.252.83.47'),
(1106, 561, '69.171.231.3'),
(1107, 558, '103.134.255.103'),
(1108, 558, '173.252.83.115'),
(1109, 558, '173.252.83.16'),
(1110, 558, '173.252.83.115'),
(1111, 558, '66.220.149.23'),
(1112, 560, '103.165.115.173'),
(1113, 560, '173.252.79.114'),
(1114, 560, '173.252.79.10'),
(1115, 560, '173.252.79.10'),
(1116, 560, '31.13.115.8'),
(1117, 569, '103.165.115.173'),
(1118, 569, '173.252.79.2'),
(1119, 569, '173.252.79.116'),
(1120, 569, '173.252.79.115'),
(1121, 566, '59.153.16.103'),
(1122, 566, '173.252.83.22'),
(1123, 566, '173.252.83.26'),
(1124, 566, '173.252.83.27'),
(1125, 566, '31.13.127.36'),
(1129, 567, '103.118.85.136'),
(1130, 567, '173.252.95.12'),
(1131, 567, '173.252.95.3'),
(1132, 567, '173.252.95.16'),
(1133, 565, '103.118.85.136'),
(1134, 565, '69.171.230.1'),
(1135, 565, '69.171.230.114'),
(1136, 565, '69.171.230.6'),
(1137, 565, '31.13.115.112'),
(1138, 568, '66.249.75.37'),
(1139, 527, '74.7.227.20'),
(1140, 538, '74.7.227.20'),
(1141, 558, '74.7.227.20'),
(1142, 543, '74.7.227.20'),
(1143, 547, '74.7.227.20'),
(1144, 536, '74.7.227.20'),
(1145, 537, '74.7.227.20'),
(1146, 551, '74.7.227.20'),
(1147, 535, '74.7.227.20'),
(1148, 534, '74.7.227.20'),
(1149, 545, '74.7.227.20'),
(1150, 546, '74.7.227.169'),
(1151, 530, '74.7.227.169'),
(1152, 548, '74.7.227.169'),
(1153, 557, '74.7.227.169'),
(1154, 542, '74.7.227.169'),
(1155, 533, '74.7.227.169'),
(1156, 532, '74.7.227.169'),
(1157, 529, '74.7.227.169'),
(1158, 550, '74.7.227.169'),
(1159, 564, '74.7.227.145'),
(1160, 556, '74.7.227.169'),
(1161, 554, '74.7.227.169'),
(1162, 569, '74.7.227.145'),
(1163, 551, '74.7.227.145'),
(1164, 535, '74.7.227.145'),
(1165, 559, '74.7.227.145'),
(1166, 558, '74.7.227.145'),
(1167, 543, '74.7.227.145'),
(1168, 528, '74.7.227.169'),
(1169, 537, '74.7.227.145'),
(1170, 531, '74.7.227.169'),
(1171, 553, '74.7.227.169'),
(1172, 549, '74.7.227.169'),
(1173, 544, '74.7.227.169'),
(1174, 552, '74.7.227.169'),
(1175, 536, '74.7.227.197'),
(1176, 564, '74.7.227.197'),
(1177, 566, '74.7.227.197'),
(1178, 547, '74.7.227.197'),
(1179, 567, '74.7.227.197'),
(1180, 567, '74.7.227.197'),
(1181, 545, '74.7.227.197'),
(1182, 534, '74.7.227.197'),
(1183, 563, '173.252.83.2'),
(1184, 559, '74.7.227.166'),
(1185, 569, '74.7.227.166'),
(1186, 558, '74.7.227.166'),
(1187, 562, '74.7.227.166'),
(1188, 563, '74.7.227.166'),
(1189, 546, '74.7.227.166'),
(1190, 527, '74.7.227.166'),
(1191, 562, '74.7.227.166'),
(1192, 532, '74.7.227.166'),
(1194, 545, '74.7.227.166'),
(1197, 529, '74.7.227.166'),
(1203, 561, '74.7.227.120'),
(1204, 550, '74.7.227.120'),
(1205, 542, '74.7.227.120'),
(1207, 568, '74.7.227.120'),
(1233, 559, '74.7.227.119'),
(1239, 567, '74.7.227.212'),
(1241, 566, '74.7.227.212'),
(1243, 564, '74.7.227.212'),
(1248, 569, '74.7.227.212'),
(1250, 563, '74.7.227.212'),
(1255, 562, '74.7.227.212'),
(1263, 561, '74.7.227.212'),
(1291, 558, '74.7.227.46'),
(1301, 559, '74.7.227.46'),
(1303, 562, '74.7.227.46'),
(1304, 534, '74.7.227.46'),
(1306, 551, '74.7.227.46'),
(1307, 564, '74.7.227.46'),
(1308, 532, '74.7.227.46'),
(1310, 546, '74.7.227.46'),
(1311, 566, '74.7.227.46'),
(1314, 560, '74.7.227.46'),
(1318, 560, '74.7.227.46'),
(1319, 563, '74.7.227.46'),
(1327, 553, '74.7.227.46'),
(1334, 557, '74.7.227.46'),
(1345, 554, '74.7.227.46'),
(1348, 531, '74.7.227.46'),
(1350, 550, '74.7.227.46'),
(1352, 552, '74.7.227.46'),
(1357, 564, '114.250.50.210'),
(1358, 535, '220.181.90.162'),
(1359, 554, '111.13.117.78'),
(1360, 544, '39.156.169.135'),
(1361, 563, '111.13.117.200'),
(1362, 569, '39.156.173.181'),
(1363, 537, '220.181.90.202'),
(1364, 556, '111.13.116.155'),
(1365, 561, '111.13.118.183'),
(1366, 567, '39.156.173.183'),
(1367, 559, '114.250.44.173'),
(1368, 530, '114.250.49.74'),
(1369, 552, '114.250.43.114'),
(1370, 546, '114.250.48.20'),
(1371, 565, '114.250.50.233'),
(1372, 556, '49.7.149.57'),
(1373, 550, '114.250.59.100'),
(1374, 557, '106.38.180.94'),
(1375, 548, '106.38.180.221'),
(1376, 563, '114.250.48.201'),
(1377, 533, '106.38.188.93'),
(1378, 549, '114.250.50.208'),
(1379, 543, '220.181.90.131'),
(1380, 545, '49.7.245.72'),
(1381, 569, '114.250.49.148'),
(1382, 536, '111.13.118.71'),
(1383, 551, '114.250.59.47'),
(1384, 547, '114.250.50.93'),
(1385, 562, '114.250.44.187'),
(1386, 528, '111.13.118.38'),
(1387, 557, '114.250.49.39'),
(1388, 562, '114.250.44.51'),
(1389, 532, '39.156.172.136'),
(1390, 542, '114.250.49.45'),
(1391, 566, '114.250.48.26'),
(1392, 554, '39.156.172.57'),
(1393, 545, '111.13.116.52'),
(1394, 547, '106.38.188.152'),
(1395, 551, '111.13.117.161'),
(1396, 558, '114.250.49.164'),
(1424, 530, '39.156.169.80'),
(1427, 527, '220.181.90.160'),
(1431, 531, '111.13.117.24'),
(1434, 560, '220.181.90.229'),
(1436, 541, '111.13.118.79'),
(1437, 557, '114.250.44.197'),
(1444, 557, '111.13.117.100'),
(1447, 529, '111.13.117.143'),
(1453, 539, '220.181.90.135'),
(1455, 534, '106.38.188.72'),
(1484, 569, '103.96.105.159'),
(1485, 569, '173.252.79.43'),
(1486, 569, '173.252.79.51'),
(1487, 569, '173.252.79.25'),
(1488, 543, '103.96.105.159'),
(1489, 543, '173.252.79.17'),
(1490, 543, '173.252.79.3'),
(1491, 543, '173.252.79.30'),
(1492, 543, '66.220.149.45'),
(1493, 543, '103.96.105.159'),
(1494, 551, '57.141.14.12'),
(1495, 543, '103.96.105.159'),
(1496, 542, '111.13.117.21'),
(1502, 543, '106.38.188.160'),
(1503, 528, '39.156.169.25'),
(1507, 533, '39.156.169.158'),
(1509, 540, '39.156.172.48'),
(1512, 567, '57.141.14.3'),
(1535, 567, '57.141.14.49'),
(1572, 546, '57.141.14.55'),
(1573, 567, '57.141.14.83'),
(1574, 567, '57.141.14.15'),
(1576, 549, '57.141.14.15'),
(1581, 546, '57.141.14.37'),
(1582, 532, '57.141.14.7'),
(1587, 567, '57.141.14.61'),
(1588, 554, '57.141.14.7'),
(1589, 536, '57.141.14.6'),
(1596, 544, '57.141.14.15'),
(1597, 558, '57.141.14.47'),
(1602, 567, '103.111.224.25'),
(1603, 567, '173.252.83.114'),
(1604, 567, '173.252.83.4'),
(1605, 567, '173.252.83.9'),
(1606, 567, '173.252.87.115'),
(1607, 567, '103.111.224.25'),
(1675, 546, '66.249.77.72'),
(1676, 557, '66.249.77.73'),
(1677, 563, '66.249.77.72'),
(1678, 558, '66.249.77.71'),
(1679, 546, '66.249.77.72'),
(1680, 557, '66.249.77.71'),
(1681, 563, '66.249.77.72'),
(1686, 551, '66.249.77.73'),
(1698, 562, '66.249.77.73'),
(1871, 568, '66.249.75.37'),
(1877, 533, '66.249.75.39'),
(1909, 553, '66.249.75.38'),
(1910, 566, '66.249.75.39'),
(1915, 561, '66.249.75.39'),
(1917, 542, '66.249.75.39'),
(1925, 559, '66.249.75.39'),
(1927, 564, '66.249.75.37'),
(1928, 537, '66.249.75.37'),
(1929, 531, '66.249.75.39'),
(1932, 546, '66.249.75.39'),
(1933, 568, '66.249.75.37'),
(1934, 543, '66.249.75.39'),
(1937, 558, '66.249.75.39'),
(1938, 569, '66.249.75.37'),
(1939, 566, '66.249.75.39'),
(1950, 568, '103.148.52.246'),
(1951, 568, '173.252.95.20'),
(1952, 568, '173.252.95.115'),
(1953, 568, '173.252.95.22'),
(1954, 568, '173.252.95.45'),
(1955, 568, '103.148.52.246'),
(1957, 559, '66.249.77.73'),
(1958, 565, '66.249.69.135'),
(1967, 534, '66.249.69.135'),
(1969, 534, '66.249.69.133'),
(1972, 568, '66.249.69.135'),
(1973, 559, '66.249.69.133'),
(1986, 562, '66.249.69.133'),
(1987, 549, '66.249.69.133'),
(2040, 550, '66.249.77.194'),
(2041, 531, '66.249.77.194'),
(2042, 551, '66.249.77.196'),
(2046, 545, '66.249.77.194'),
(2047, 552, '66.249.77.194'),
(2048, 546, '66.249.77.194'),
(2049, 564, '66.249.77.194'),
(2050, 560, '66.249.77.194'),
(2051, 538, '66.249.77.194'),
(2052, 529, '66.249.77.194'),
(2053, 563, '66.249.77.196'),
(2054, 568, '66.249.77.194'),
(2056, 568, '66.249.77.196'),
(2058, 547, '66.249.77.195'),
(2059, 564, '66.249.77.194'),
(2060, 535, '66.249.77.194'),
(2061, 544, '66.249.77.196'),
(2063, 554, '66.249.77.194'),
(2064, 549, '66.249.77.194'),
(2065, 561, '66.249.77.195'),
(2066, 547, '66.249.77.194'),
(2068, 556, '66.249.77.194'),
(2070, 537, '66.249.77.194'),
(2074, 557, '66.249.77.194'),
(2075, 562, '66.249.77.194'),
(2076, 567, '66.249.77.196'),
(2078, 530, '66.249.77.194'),
(2079, 564, '66.249.77.196'),
(2081, 551, '66.249.77.195'),
(2082, 557, '66.249.77.194'),
(2084, 552, '66.249.77.196'),
(2085, 566, '66.249.77.195'),
(2091, 549, '66.249.77.194'),
(2092, 548, '66.249.77.194'),
(2095, 527, '66.249.77.194'),
(2096, 542, '66.249.77.195'),
(2098, 543, '66.249.77.194'),
(2101, 536, '66.249.77.194'),
(2104, 567, '66.249.77.194'),
(2105, 566, '66.249.77.194'),
(2107, 545, '66.249.77.194'),
(2109, 544, '66.249.77.194'),
(2110, 556, '66.249.77.195'),
(2111, 547, '66.249.77.194'),
(2112, 531, '66.249.77.196'),
(2114, 561, '66.249.77.194'),
(2116, 528, '66.249.77.194'),
(2117, 534, '66.249.77.194'),
(2120, 558, '66.249.77.194'),
(2125, 569, '66.249.77.194'),
(2126, 569, '66.249.77.194'),
(2128, 535, '66.249.77.195'),
(2130, 564, '66.249.77.194'),
(2131, 563, '66.249.77.194'),
(2132, 550, '66.249.77.194'),
(2134, 546, '66.249.77.194'),
(2136, 548, '66.249.77.194'),
(2137, 537, '66.249.77.195'),
(2138, 565, '66.249.77.194'),
(2141, 567, '66.249.77.194'),
(2143, 545, '66.249.77.195'),
(2148, 554, '66.249.77.195'),
(2151, 534, '66.249.77.194'),
(2154, 529, '66.249.77.194'),
(2155, 538, '66.249.77.196'),
(2158, 562, '66.249.77.194'),
(2159, 549, '66.249.77.194'),
(2160, 563, '66.249.77.196'),
(2167, 565, '66.249.77.194'),
(2171, 536, '66.249.77.194'),
(2172, 545, '66.249.77.194'),
(2175, 551, '66.249.77.195'),
(2178, 529, '66.249.77.194'),
(2180, 536, '66.249.77.194'),
(2192, 542, '66.249.77.199'),
(2193, 558, '66.249.77.194'),
(2204, 542, '66.249.77.194'),
(2206, 553, '57.141.14.44'),
(2209, 530, '66.249.77.195'),
(2215, 551, '4.196.198.94'),
(2216, 557, '66.249.69.133'),
(2217, 545, '66.249.69.133'),
(2218, 549, '66.249.69.133'),
(2220, 557, '66.249.69.134'),
(2224, 529, '66.249.77.194'),
(2225, 530, '66.249.77.194'),
(2226, 543, '66.249.77.196'),
(2227, 536, '66.249.77.194'),
(2230, 539, '66.249.77.195'),
(2231, 528, '66.249.77.195'),
(2235, 527, '66.249.77.195'),
(2236, 533, '66.249.77.194'),
(2238, 534, '66.249.69.133'),
(2242, 559, '66.249.77.194'),
(2276, 559, '74.7.227.17'),
(2281, 541, '74.7.227.17'),
(2282, 569, '74.7.227.17'),
(2283, 567, '74.7.227.17'),
(2284, 561, '74.7.227.17'),
(2285, 540, '74.7.227.17'),
(2286, 562, '74.7.227.17'),
(2287, 542, '74.7.227.17'),
(2288, 563, '74.7.227.17'),
(2289, 564, '74.7.227.17'),
(2290, 543, '74.7.227.17'),
(2291, 566, '74.7.227.17'),
(2292, 569, '74.7.227.17'),
(2293, 558, '74.7.227.17'),
(2294, 559, '74.7.227.17'),
(2295, 564, '74.7.227.17'),
(2296, 567, '74.7.227.17'),
(2297, 545, '74.7.227.17'),
(2298, 562, '74.7.227.17'),
(2299, 546, '74.7.227.17'),
(2300, 535, '74.7.227.17'),
(2301, 568, '74.7.227.17'),
(2302, 568, '74.7.227.17'),
(2303, 566, '74.7.227.17'),
(2304, 537, '74.7.227.17'),
(2305, 540, '74.7.227.17'),
(2306, 538, '74.7.227.17'),
(2307, 541, '74.7.227.17'),
(2308, 536, '74.7.227.17'),
(2309, 527, '74.7.227.17'),
(2310, 551, '74.7.227.17'),
(2311, 542, '74.7.227.17'),
(2312, 561, '74.7.227.17'),
(2313, 532, '74.7.227.17'),
(2314, 560, '74.7.227.17'),
(2315, 563, '74.7.227.17'),
(2316, 557, '74.7.227.17'),
(2317, 534, '74.7.227.17'),
(2318, 553, '74.7.227.17'),
(2319, 560, '74.7.227.17'),
(2320, 554, '74.7.227.17'),
(2321, 531, '74.7.227.17'),
(2322, 539, '74.7.227.17'),
(2323, 552, '74.7.227.17'),
(2324, 550, '74.7.227.17'),
(2325, 565, '74.7.227.17'),
(2326, 565, '74.7.227.17'),
(2327, 549, '74.7.227.17'),
(2328, 548, '74.7.227.17'),
(2329, 528, '74.7.227.17'),
(2330, 556, '74.7.227.17'),
(2331, 543, '74.7.227.17'),
(2332, 555, '74.7.227.17'),
(2335, 533, '74.7.227.17'),
(2345, 547, '74.7.227.17'),
(2347, 549, '74.7.227.17'),
(2348, 527, '74.7.227.17'),
(2353, 532, '74.7.227.17'),
(2360, 535, '74.7.227.17'),
(2361, 536, '74.7.227.17'),
(2363, 558, '74.7.227.17'),
(2365, 557, '74.7.227.17'),
(2366, 551, '74.7.227.17'),
(2368, 548, '74.7.227.17'),
(2370, 538, '74.7.227.17'),
(2371, 537, '74.7.227.17'),
(2372, 547, '74.7.227.17'),
(2373, 534, '74.7.227.17'),
(2379, 553, '74.7.227.17'),
(2380, 552, '74.7.227.17'),
(2381, 544, '74.7.227.17'),
(2382, 528, '74.7.227.17'),
(2383, 533, '74.7.227.17'),
(2385, 554, '74.7.227.17'),
(2386, 556, '74.7.227.17'),
(2387, 544, '74.7.227.17'),
(2404, 551, '20.194.157.189'),
(2405, 535, '66.249.69.133'),
(2406, 552, '66.249.69.133'),
(2409, 542, '66.249.69.134'),
(2411, 539, '66.249.69.134'),
(2418, 543, '66.249.69.133'),
(2419, 541, '66.249.69.134'),
(2421, 540, '66.249.69.134'),
(2428, 548, '66.249.69.134'),
(2429, 536, '66.249.69.135'),
(2430, 533, '66.249.69.135'),
(2431, 534, '66.249.69.133'),
(2433, 532, '66.249.69.133'),
(2434, 531, '66.249.69.135'),
(2438, 531, '66.249.69.133'),
(2442, 550, '66.249.69.133'),
(2447, 554, '66.249.69.133'),
(2448, 563, '66.249.69.133'),
(2453, 564, '66.249.69.134'),
(2459, 538, '66.249.69.134'),
(2460, 528, '66.249.69.133'),
(2463, 551, '66.249.72.32'),
(2464, 547, '66.249.72.40'),
(2466, 555, '66.249.72.40'),
(2469, 550, '172.204.16.77'),
(2470, 550, '74.7.243.38'),
(2475, 532, '66.249.72.39'),
(2479, 552, '192.178.6.103'),
(2480, 545, '192.178.6.104'),
(2482, 550, '192.178.6.104'),
(2483, 551, '74.7.229.184'),
(2484, 552, '192.178.6.104'),
(2485, 565, '192.178.6.104'),
(2486, 553, '192.178.6.104'),
(2488, 550, '4.196.198.91'),
(2489, 550, '74.7.229.220'),
(2490, 556, '192.178.6.104'),
(2502, 567, '192.178.6.104'),
(2504, 560, '192.178.6.103'),
(2506, 550, '4.196.198.85'),
(2509, 545, '172.204.16.65'),
(2510, 545, '74.7.229.238'),
(2511, 564, '192.178.6.105'),
(2513, 556, '192.178.6.104'),
(2537, 550, '69.63.189.44'),
(2538, 551, '103.96.104.213'),
(2539, 551, '69.171.230.114'),
(2540, 551, '69.171.230.1'),
(2541, 551, '173.252.69.2'),
(2542, 551, '69.171.230.4'),
(2543, 551, '31.13.127.10'),
(2544, 551, '173.252.79.8'),
(2547, 538, '192.178.6.104'),
(2556, 563, '72.14.201.130'),
(2557, 563, '69.171.234.62'),
(2558, 563, '69.171.234.12'),
(2559, 563, '69.171.234.44'),
(2560, 563, '173.252.95.115'),
(2561, 563, '173.252.127.0'),
(2585, 550, '20.235.75.208'),
(2601, 551, '20.194.157.189'),
(2602, 550, '20.235.75.222'),
(2623, 550, '20.235.75.210'),
(2625, 550, '66.220.149.59'),
(2632, 550, '172.204.16.66'),
(2633, 550, '162.120.184.34'),
(2634, 550, '162.120.184.35'),
(2636, 550, '20.194.157.186'),
(2637, 551, '4.196.198.85'),
(2641, 550, '172.204.16.74'),
(2673, 550, '173.252.87.112'),
(2674, 550, '20.169.73.178'),
(2678, 569, '103.145.113.38'),
(2679, 569, '173.252.87.46'),
(2680, 569, '103.145.113.38'),
(2681, 569, '173.252.87.4'),
(2682, 569, '173.252.87.46'),
(2683, 569, '31.13.127.6'),
(2684, 569, '69.63.184.1'),
(2719, 567, '57.141.2.88'),
(2740, 550, '4.196.198.87'),
(2741, 563, '74.7.229.74'),
(2757, 551, '20.169.78.165'),
(2758, 540, '203.76.222.186'),
(2775, 557, '20.194.157.188'),
(2776, 557, '74.7.228.201'),
(2798, 550, '173.252.107.10'),
(2918, 550, '74.7.242.131'),
(2963, 550, '31.13.127.1');

-- --------------------------------------------------------

--
-- Table structure for table `wallet_transactions`
--

CREATE TABLE `wallet_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `type` enum('income','expense') NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `payment_method` varchar(255) DEFAULT NULL,
  `reference_id` varchar(255) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `wallet_transactions`
--

INSERT INTO `wallet_transactions` (`id`, `user_id`, `type`, `amount`, `payment_method`, `reference_id`, `note`, `created_at`, `updated_at`) VALUES
(1, 123, 'expense', '0.50', 'SMS Panel', NULL, 'SMS Sent to 1 numbers', '2026-01-11 13:11:34', '2026-01-11 13:11:34'),
(2, 123, 'expense', '1.00', 'SMS Panel', NULL, 'SMS Sent to 2 numbers', '2026-01-11 13:15:26', '2026-01-11 13:15:26'),
(3, 123, 'expense', '0.50', 'SMS Panel', NULL, 'SMS Sent to 1 numbers', '2026-01-11 14:05:35', '2026-01-11 14:05:35'),
(4, 123, 'expense', '0.50', 'SMS Panel', NULL, 'SMS Sent to 1 numbers', '2026-01-11 14:56:07', '2026-01-11 14:56:07'),
(5, 123, 'expense', '0.50', 'SMS Panel', NULL, 'SMS Sent to 1 numbers', '2026-01-12 07:05:39', '2026-01-12 07:05:39'),
(6, 123, 'expense', '0.50', 'SMS Panel', NULL, 'SMS Sent to 1 numbers', '2026-01-14 04:12:50', '2026-01-14 04:12:50'),
(7, 123, 'expense', '0.50', 'SMS Panel', NULL, 'SMS Sent to 1 numbers', '2026-01-14 07:19:52', '2026-01-14 07:19:52'),
(8, 123, 'expense', '0.50', 'SMS Panel', NULL, 'SMS Sent to 1 numbers', '2026-01-14 09:40:49', '2026-01-14 09:40:49'),
(9, 123, 'expense', '0.50', 'SMS Panel', NULL, 'SMS Sent to 1 numbers', '2026-01-14 10:11:20', '2026-01-14 10:11:20'),
(10, 123, 'expense', '0.50', 'SMS Panel', NULL, 'SMS Sent to 1 numbers', '2026-01-14 10:24:00', '2026-01-14 10:24:00'),
(11, 123, 'expense', '0.50', 'SMS Panel', NULL, 'SMS Sent to 1 numbers', '2026-01-19 02:10:10', '2026-01-19 02:10:10'),
(12, 181, 'expense', '0.50', 'SMS Panel', NULL, 'SMS Sent to 1 numbers', '2026-02-08 12:04:34', '2026-02-08 12:04:34'),
(13, 190, 'expense', '0.50', 'SMS Panel', NULL, 'SMS Sent to 1 numbers', '2026-02-08 22:49:07', '2026-02-08 22:49:07'),
(14, 190, 'expense', '5.00', 'SMS Panel', NULL, 'SMS Sent to 2 numbers', '2026-02-22 10:27:57', '2026-02-22 10:27:57');

-- --------------------------------------------------------

--
-- Table structure for table `why_choose_us`
--

CREATE TABLE `why_choose_us` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `icon` varchar(100) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `why_choose_us`
--

INSERT INTO `why_choose_us` (`id`, `title`, `description`, `icon`, `image`, `created_at`, `updated_at`) VALUES
(13, 'অভিজ্ঞ টিম', 'আমাদের রয়েছে অভিজ্ঞ ডেভেলপার এবং মার্কেটারদের একটি দক্ষ টিম।', 'fas fa-users fa-2x text-primary', '1766477598_why.jpg', '2025-12-21 06:42:19', '2025-12-23 02:13:18'),
(14, 'সময়মত ডেলিভারি', 'আমরা প্রজেক্টের ডেডলাইন মেনে কাজ করতে প্রতিশ্রুতিবদ্ধ।', 'fas fa-clock fa-2x text-primary fa-2x text-primary', '1766477568_why.jpg', '2025-12-21 06:47:42', '2025-12-23 02:12:48'),
(15, 'সাশ্রয়ী মূল্য', 'সেরা মানের সেবা, কিন্তু বাজেটের মধ্যেই। কোনো গোপন চার্জ নেই।', 'fas fa-hand-holding-dollar fa-2x text-primary fa-2x text-primary', '1766477553_why.jpg', '2025-12-21 06:54:33', '2025-12-23 02:12:33');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `about_section_contents`
--
ALTER TABLE `about_section_contents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `admin_languages`
--
ALTER TABLE `admin_languages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bot_flows`
--
ALTER TABLE `bot_flows`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bot_replies`
--
ALTER TABLE `bot_replies`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bot_replies_facebook_page_id_foreign` (`facebook_page_id`);

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `chatbot_conversation_states`
--
ALTER TABLE `chatbot_conversation_states`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `chatbot_conversation_states_sender_id_facebook_page_id_unique` (`sender_id`,`facebook_page_id`),
  ADD KEY `chatbot_conversation_states_facebook_page_id_foreign` (`facebook_page_id`),
  ADD KEY `chatbot_conversation_states_flow_id_foreign` (`flow_id`);

--
-- Indexes for table `chatbot_packages`
--
ALTER TABLE `chatbot_packages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `comment_automations`
--
ALTER TABLE `comment_automations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `comment_automations_facebook_page_id_foreign` (`facebook_page_id`);

--
-- Indexes for table `consultancies`
--
ALTER TABLE `consultancies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `counters`
--
ALTER TABLE `counters`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `phone` (`phone`);

--
-- Indexes for table `deposits`
--
ALTER TABLE `deposits`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `domain_extensions`
--
ALTER TABLE `domain_extensions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `domain_renewal_orders`
--
ALTER TABLE `domain_renewal_orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `domain_renewal_orders_status_created_at_index` (`status`,`created_at`),
  ADD KEY `domain_renewal_orders_user_id_index` (`user_id`),
  ADD KEY `domain_renewal_orders_user_domain_id_index` (`user_domain_id`);

--
-- Indexes for table `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `facebook_app_settings`
--
ALTER TABLE `facebook_app_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `facebook_pages`
--
ALTER TABLE `facebook_pages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `follows`
--
ALTER TABLE `follows`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `fonts`
--
ALTER TABLE `fonts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `fraud_checks`
--
ALTER TABLE `fraud_checks`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `fraud_checks_phone_unique` (`phone`);

--
-- Indexes for table `fraud_packages`
--
ALTER TABLE `fraud_packages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `funds`
--
ALTER TABLE `funds`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `fund_transactions`
--
ALTER TABLE `fund_transactions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `generalsettings`
--
ALTER TABLE `generalsettings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `hosting_plans`
--
ALTER TABLE `hosting_plans`
  ADD PRIMARY KEY (`id`),
  ADD KEY `server_id` (`server_id`);

--
-- Indexes for table `hosting_renewal_orders`
--
ALTER TABLE `hosting_renewal_orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hosting_renewal_orders_status_created_at_index` (`status`,`created_at`),
  ADD KEY `hosting_renewal_orders_user_id_index` (`user_id`),
  ADD KEY `hosting_renewal_orders_user_hosting_id_index` (`user_hosting_id`);

--
-- Indexes for table `hosting_servers`
--
ALTER TABLE `hosting_servers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `languages`
--
ALTER TABLE `languages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `licenses`
--
ALTER TABLE `licenses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `licenses_domain_name_unique` (`domain_name`),
  ADD UNIQUE KEY `licenses_license_key_unique` (`license_key`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `license_renewal_orders`
--
ALTER TABLE `license_renewal_orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `logos`
--
ALTER TABLE `logos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_number` (`order_number`),
  ADD KEY `customer_id` (`customer_id`);

--
-- Indexes for table `portfolios`
--
ALTER TABLE `portfolios`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `portfolio_categories`
--
ALTER TABLE `portfolio_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pricing_plans`
--
ALTER TABLE `pricing_plans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_slug_unique` (`slug`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `script_updates`
--
ALTER TABLE `script_updates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `script_updates_version_unique` (`version`);

--
-- Indexes for table `section_contents`
--
ALTER TABLE `section_contents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `seotools`
--
ALTER TABLE `seotools`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sitemaps`
--
ALTER TABLE `sitemaps`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sms_histories`
--
ALTER TABLE `sms_histories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sms_histories_user_id_foreign` (`user_id`);

--
-- Indexes for table `socialsettings`
--
ALTER TABLE `socialsettings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `social_links`
--
ALTER TABLE `social_links`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `social_providers`
--
ALTER TABLE `social_providers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stolen_domains`
--
ALTER TABLE `stolen_domains`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subscribers`
--
ALTER TABLE `subscribers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `teams`
--
ALTER TABLE `teams`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tickets`
--
ALTER TABLE `tickets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tickets_user_id_foreign` (`user_id`);

--
-- Indexes for table `ticket_replies`
--
ALTER TABLE `ticket_replies`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ticket_replies_ticket_id_foreign` (`ticket_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `api_key` (`api_key`);

--
-- Indexes for table `user_chatbot_products`
--
ALTER TABLE `user_chatbot_products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_domains`
--
ALTER TABLE `user_domains`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `user_hostings`
--
ALTER TABLE `user_hostings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `server_id` (`server_id`);

--
-- Indexes for table `views`
--
ALTER TABLE `views`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wallet_transactions`
--
ALTER TABLE `wallet_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `wallet_transactions_user_id_foreign` (`user_id`);

--
-- Indexes for table `why_choose_us`
--
ALTER TABLE `why_choose_us`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `about_section_contents`
--
ALTER TABLE `about_section_contents`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `admin_languages`
--
ALTER TABLE `admin_languages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `bot_flows`
--
ALTER TABLE `bot_flows`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `bot_replies`
--
ALTER TABLE `bot_replies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `chatbot_conversation_states`
--
ALTER TABLE `chatbot_conversation_states`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=542;

--
-- AUTO_INCREMENT for table `chatbot_packages`
--
ALTER TABLE `chatbot_packages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `comment_automations`
--
ALTER TABLE `comment_automations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `consultancies`
--
ALTER TABLE `consultancies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `counters`
--
ALTER TABLE `counters`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT for table `deposits`
--
ALTER TABLE `deposits`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `domain_extensions`
--
ALTER TABLE `domain_extensions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `domain_renewal_orders`
--
ALTER TABLE `domain_renewal_orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `expenses`
--
ALTER TABLE `expenses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `facebook_app_settings`
--
ALTER TABLE `facebook_app_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `facebook_pages`
--
ALTER TABLE `facebook_pages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `follows`
--
ALTER TABLE `follows`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `fonts`
--
ALTER TABLE `fonts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `fraud_checks`
--
ALTER TABLE `fraud_checks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=428;

--
-- AUTO_INCREMENT for table `fraud_packages`
--
ALTER TABLE `fraud_packages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `funds`
--
ALTER TABLE `funds`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `fund_transactions`
--
ALTER TABLE `fund_transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=81;

--
-- AUTO_INCREMENT for table `generalsettings`
--
ALTER TABLE `generalsettings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `hosting_plans`
--
ALTER TABLE `hosting_plans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `hosting_renewal_orders`
--
ALTER TABLE `hosting_renewal_orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `hosting_servers`
--
ALTER TABLE `hosting_servers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `languages`
--
ALTER TABLE `languages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `licenses`
--
ALTER TABLE `licenses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=119;

--
-- AUTO_INCREMENT for table `license_renewal_orders`
--
ALTER TABLE `license_renewal_orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `logos`
--
ALTER TABLE `logos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=185;

--
-- AUTO_INCREMENT for table `portfolios`
--
ALTER TABLE `portfolios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `portfolio_categories`
--
ALTER TABLE `portfolio_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `pricing_plans`
--
ALTER TABLE `pricing_plans`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `script_updates`
--
ALTER TABLE `script_updates`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=56;

--
-- AUTO_INCREMENT for table `section_contents`
--
ALTER TABLE `section_contents`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `seotools`
--
ALTER TABLE `seotools`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `sitemaps`
--
ALTER TABLE `sitemaps`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sms_histories`
--
ALTER TABLE `sms_histories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=285;

--
-- AUTO_INCREMENT for table `socialsettings`
--
ALTER TABLE `socialsettings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `social_links`
--
ALTER TABLE `social_links`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `social_providers`
--
ALTER TABLE `social_providers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `stolen_domains`
--
ALTER TABLE `stolen_domains`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `subscribers`
--
ALTER TABLE `subscribers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `teams`
--
ALTER TABLE `teams`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `tickets`
--
ALTER TABLE `tickets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `ticket_replies`
--
ALTER TABLE `ticket_replies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=129;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=232;

--
-- AUTO_INCREMENT for table `user_chatbot_products`
--
ALTER TABLE `user_chatbot_products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `user_domains`
--
ALTER TABLE `user_domains`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- AUTO_INCREMENT for table `user_hostings`
--
ALTER TABLE `user_hostings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=75;

--
-- AUTO_INCREMENT for table `views`
--
ALTER TABLE `views`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3006;

--
-- AUTO_INCREMENT for table `wallet_transactions`
--
ALTER TABLE `wallet_transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `why_choose_us`
--
ALTER TABLE `why_choose_us`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bot_replies`
--
ALTER TABLE `bot_replies`
  ADD CONSTRAINT `bot_replies_facebook_page_id_foreign` FOREIGN KEY (`facebook_page_id`) REFERENCES `facebook_pages` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `chatbot_conversation_states`
--
ALTER TABLE `chatbot_conversation_states`
  ADD CONSTRAINT `chatbot_conversation_states_facebook_page_id_foreign` FOREIGN KEY (`facebook_page_id`) REFERENCES `facebook_pages` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `chatbot_conversation_states_flow_id_foreign` FOREIGN KEY (`flow_id`) REFERENCES `bot_flows` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `comment_automations`
--
ALTER TABLE `comment_automations`
  ADD CONSTRAINT `comment_automations_facebook_page_id_foreign` FOREIGN KEY (`facebook_page_id`) REFERENCES `facebook_pages` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hosting_plans`
--
ALTER TABLE `hosting_plans`
  ADD CONSTRAINT `hosting_plans_ibfk_1` FOREIGN KEY (`server_id`) REFERENCES `hosting_servers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sms_histories`
--
ALTER TABLE `sms_histories`
  ADD CONSTRAINT `sms_histories_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `ticket_replies`
--
ALTER TABLE `ticket_replies`
  ADD CONSTRAINT `ticket_replies_ticket_id_foreign` FOREIGN KEY (`ticket_id`) REFERENCES `tickets` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_domains`
--
ALTER TABLE `user_domains`
  ADD CONSTRAINT `user_domains_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_hostings`
--
ALTER TABLE `user_hostings`
  ADD CONSTRAINT `user_hostings_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_hostings_ibfk_2` FOREIGN KEY (`server_id`) REFERENCES `hosting_servers` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
