-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.4.3 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.8.0.6908
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for smartsip_db
CREATE DATABASE IF NOT EXISTS `smartsip_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `smartsip_db`;

-- Dumping structure for table smartsip_db.beverages
CREATE TABLE IF NOT EXISTS `beverages` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `category_id` bigint unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sugar_per_100ml` decimal(5,2) NOT NULL,
  `image_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `beverages_category_id_foreign` (`category_id`),
  CONSTRAINT `beverages_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `beverage_categories` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smartsip_db.beverages: ~20 rows (approximately)
INSERT INTO `beverages` (`id`, `category_id`, `name`, `sugar_per_100ml`, `image_url`, `created_at`, `updated_at`) VALUES
	(1, 1, 'Teh manis kemasan', 9.80, NULL, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(2, 1, 'Teh tarik', 11.20, NULL, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(3, 1, 'Thai tea', 13.50, NULL, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(4, 1, 'Matcha latte', 12.00, NULL, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(5, 2, 'Kopi susu', 12.40, NULL, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(6, 2, 'Cappuccino sachet', 10.50, NULL, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(7, 2, 'Es kopi gula aren', 12.40, NULL, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(8, 3, 'Boba', 14.20, NULL, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(9, 3, 'Bubble drink', 13.80, NULL, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(10, 3, 'Milkshake', 14.50, NULL, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(11, 3, 'Minuman jelly', 10.00, NULL, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(12, 4, 'Minuman soda', 10.60, NULL, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(13, 4, 'Minuman energi', 11.30, NULL, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(14, 4, 'Minuman isotonik', 6.40, NULL, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(15, 5, 'Susu rasa coklat', 9.50, NULL, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(16, 5, 'Yogurt manis', 11.00, NULL, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(17, 5, 'Minuman coklat', 12.80, NULL, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(18, 6, 'Jus kemasan', 10.80, NULL, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(19, 6, 'Sirup', 15.00, NULL, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(20, 6, 'Minuman kemasan lainnya', 10.00, NULL, '2026-08-16 11:46:42', '2026-08-16 11:46:42');

-- Dumping structure for table smartsip_db.beverage_categories
CREATE TABLE IF NOT EXISTS `beverage_categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smartsip_db.beverage_categories: ~6 rows (approximately)
INSERT INTO `beverage_categories` (`id`, `name`, `created_at`, `updated_at`) VALUES
	(1, 'Teh & Olahan Teh', '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(2, 'Kopi & Olahan Kopi', '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(3, 'Boba & Minuman Kekinian', '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(4, 'Minuman Bersoda & Olahraga', '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(5, 'Susu & Olahan Dairy', '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(6, 'Jus, Sirup & Kemasan Lain', '2026-08-16 11:46:42', '2026-08-16 11:46:42');

-- Dumping structure for table smartsip_db.cache
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smartsip_db.cache: ~2 rows (approximately)
INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
	('smartsip-cache-admin@example.com|127.0.0.1', 'i:1;', 1787321444),
	('smartsip-cache-admin@example.com|127.0.0.1:timer', 'i:1787321444;', 1787321444);

-- Dumping structure for table smartsip_db.cache_locks
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smartsip_db.cache_locks: ~0 rows (approximately)

-- Dumping structure for table smartsip_db.challenges
CREATE TABLE IF NOT EXISTS `challenges` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `reward_points` int NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smartsip_db.challenges: ~2 rows (approximately)
INSERT INTO `challenges` (`id`, `title`, `description`, `reward_points`, `is_active`, `created_at`, `updated_at`) VALUES
	(1, '3 Hari Tanpa Soda', 'Jangan minum minuman bersoda selama 3 hari berturut-turut.', 50, 1, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(2, 'Pejuang Air Putih', 'Ganti minuman manismu dengan air putih hari ini.', 20, 1, '2026-08-16 11:46:42', '2026-08-16 11:46:42');

-- Dumping structure for table smartsip_db.educations
CREATE TABLE IF NOT EXISTS `educations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('video','artikel','tips') COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `media_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_published` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smartsip_db.educations: ~3 rows (approximately)
INSERT INTO `educations` (`id`, `title`, `type`, `content`, `media_url`, `is_published`, `created_at`, `updated_at`) VALUES
	(1, 'Fakta Gula Tersembunyi pada Minuman Kekinian', 'artikel', 'Tahukah kamu? Segelas brown sugar boba bisa mengandung hingga 50-60 gram gula! Jumlah ini setara dengan dua kali lipat rekomendasi harian WHO untuk remaja. Gula berlebih yang masuk ke tubuh tidak langsung diubah menjadi energi, melainkan disimpan sebagai lemak. Dampak jangka panjangnya bisa memicu kegemukan (obesitas), kerusakan gigi, hingga diabetes tipe 2 di usia muda. Jadi, yuk mulai perhatikan apa yang kita teguk!', NULL, 1, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(2, 'Kenapa Gula Bikin Ketagihan?', 'video', 'Sebuah video animasi singkat yang menjelaskan efek gula di otak kita. Ketika kita mengonsumsi gula, otak melepaskan hormon dopamin yang membuat kita merasa senang sementara waktu, sehingga memicu keinginan untuk minum manis lagi. Pelajari cara memutus lingkaran kecanduan ini dengan membatasi asupan harianmu!', 'https://www.youtube.com/embed/epZtSnhEBg4', 1, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(3, '3 Langkah Praktis Kurangi Boba & Kopi Susu', 'tips', '1. Kurangi level kemanisan (less sugar): Mulailah dengan meminta kadar gula 50% atau 25% saat memesan.\n2. Perkecil ukuran gelas (size down): Pilih ukuran small daripada large untuk memangkas asupan gula secara drastis.\n3. Atur jadwal khusus (cheat day): Batasi konsumsi minuman manis hanya 1 kali dalam seminggu sebagai reward.', NULL, 1, '2026-08-16 11:46:42', '2026-08-16 11:46:42');

-- Dumping structure for table smartsip_db.failed_jobs
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smartsip_db.failed_jobs: ~0 rows (approximately)

-- Dumping structure for table smartsip_db.ffq_responses
CREATE TABLE IF NOT EXISTS `ffq_responses` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `student_id` bigint unsigned NOT NULL,
  `phase` enum('T0','T1','T2') COLLATE utf8mb4_unicode_ci NOT NULL,
  `items_data` json NOT NULL,
  `total_daily_sugar_grams` decimal(8,2) NOT NULL,
  `category` enum('Baik','Sedang','Tinggi') COLLATE utf8mb4_unicode_ci NOT NULL,
  `answered_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ffq_responses_student_id_foreign` (`student_id`),
  CONSTRAINT `ffq_responses_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smartsip_db.ffq_responses: ~0 rows (approximately)
INSERT INTO `ffq_responses` (`id`, `student_id`, `phase`, `items_data`, `total_daily_sugar_grams`, `category`, `answered_at`, `created_at`, `updated_at`) VALUES
	(1, 1, 'T0', '[{"name": "Teh manis kemasan", "freq_code": 2, "portion_ml": 350, "sugar_100ml": 9.8, "daily_sugar_grams": 17.15}, {"name": "Teh tarik", "freq_code": 3, "portion_ml": 350, "sugar_100ml": 11.2, "daily_sugar_grams": 30.8}, {"name": "Boba", "freq_code": 0, "portion_ml": 350, "sugar_100ml": 14.2, "daily_sugar_grams": 0}, {"name": "Kopi susu", "freq_code": 0, "portion_ml": 350, "sugar_100ml": 12.4, "daily_sugar_grams": 0}, {"name": "Cappuccino sachet", "freq_code": 0, "portion_ml": 350, "sugar_100ml": 10.5, "daily_sugar_grams": 0}, {"name": "Minuman soda", "freq_code": 1, "portion_ml": 350, "sugar_100ml": 10.6, "daily_sugar_grams": 7.95}, {"name": "Minuman energi", "freq_code": 0, "portion_ml": 350, "sugar_100ml": 11.3, "daily_sugar_grams": 0}, {"name": "Susu rasa coklat", "freq_code": 0, "portion_ml": 350, "sugar_100ml": 9.5, "daily_sugar_grams": 0}, {"name": "Yogurt manis", "freq_code": 0, "portion_ml": 350, "sugar_100ml": 11, "daily_sugar_grams": 0}, {"name": "Jus kemasan", "freq_code": 0, "portion_ml": 350, "sugar_100ml": 10.8, "daily_sugar_grams": 0}, {"name": "Sirup", "freq_code": 0, "portion_ml": 350, "sugar_100ml": 15, "daily_sugar_grams": 0}, {"name": "Minuman isotonik", "freq_code": 2, "portion_ml": 350, "sugar_100ml": 6.4, "daily_sugar_grams": 11.2}, {"name": "Thai tea", "freq_code": 0, "portion_ml": 350, "sugar_100ml": 13.5, "daily_sugar_grams": 0}, {"name": "Matcha latte", "freq_code": 0, "portion_ml": 350, "sugar_100ml": 12, "daily_sugar_grams": 0}, {"name": "Milkshake", "freq_code": 0, "portion_ml": 350, "sugar_100ml": 14.5, "daily_sugar_grams": 0}, {"name": "Minuman coklat", "freq_code": 2, "portion_ml": 350, "sugar_100ml": 12.8, "daily_sugar_grams": 22.4}, {"name": "Es kopi gula aren", "freq_code": 0, "portion_ml": 350, "sugar_100ml": 12.4, "daily_sugar_grams": 0}, {"name": "Minuman jelly", "freq_code": 0, "portion_ml": 350, "sugar_100ml": 10, "daily_sugar_grams": 0}, {"name": "Bubble drink", "freq_code": 2, "portion_ml": 350, "sugar_100ml": 13.8, "daily_sugar_grams": 24.15}, {"name": "Minuman kemasan lainnya", "freq_code": 0, "portion_ml": 350, "sugar_100ml": 10, "daily_sugar_grams": 0}]', 113.65, 'Tinggi', '2026-08-16 11:55:30', '2026-08-16 11:55:30', '2026-08-16 11:55:30');

-- Dumping structure for table smartsip_db.jobs
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smartsip_db.jobs: ~0 rows (approximately)

-- Dumping structure for table smartsip_db.job_batches
CREATE TABLE IF NOT EXISTS `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smartsip_db.job_batches: ~0 rows (approximately)

-- Dumping structure for table smartsip_db.knowledge_questions
CREATE TABLE IF NOT EXISTS `knowledge_questions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `question_text` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` json NOT NULL,
  `correct_option` varchar(1) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smartsip_db.knowledge_questions: ~10 rows (approximately)
INSERT INTO `knowledge_questions` (`id`, `question_text`, `options`, `correct_option`, `is_active`, `created_at`, `updated_at`) VALUES
	(1, 'WHO menganjurkan konsumsi gula bebas maksimal per hari untuk orang dewasa dan anak adalah....', '{"A": "25 gram (±6 sendok teh)", "B": "50 gram", "C": "75 gram", "D": "Tidak tahu"}', 'A', 1, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(2, 'Minuman berikut yang umumnya mengandung gula paling tinggi adalah....', '{"A": "Air putih", "B": "Teh tawar", "C": "Minuman bersoda", "D": "Air mineral"}', 'C', 1, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(3, 'Konsumsi gula berlebihan dapat meningkatkan risiko....', '{"A": "Obesitas", "B": "Diabetes melitus tipe 2", "C": "Penyakit jantung", "D": "Semua jawaban benar"}', 'D', 1, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(4, 'Minuman yang paling sehat untuk dikonsumsi setiap hari adalah....', '{"A": "Air putih", "B": "Minuman bersoda", "C": "Minuman energi", "D": "Bubble tea"}', 'A', 1, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(5, 'Salah satu cara mengetahui kandungan gula dalam minuman kemasan adalah dengan....', '{"A": "Melihat warna kemasan", "B": "Membaca label informasi nilai gizi", "C": "Melihat iklan di televisi", "D": "Menanyakan kepada teman"}', 'B', 1, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(6, 'Mengonsumsi minuman berpemanis setiap hari dapat menyebabkan....', '{"A": "Berat badan meningkat", "B": "Kerusakan gigi", "C": "Risiko diabetes meningkat", "D": "Semua jawaban benar"}', 'D', 1, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(7, 'Berikut yang termasuk Sugar-Sweetened Beverage (SSB) adalah....', '{"A": "Air putih", "B": "Teh tanpa gula", "C": "Minuman teh kemasan manis", "D": "Air mineral"}', 'C', 1, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(8, 'Jika merasa haus setelah beraktivitas, pilihan minuman terbaik adalah....', '{"A": "Air putih", "B": "Minuman bersoda", "C": "Minuman rasa buah dengan tambahan gula", "D": "Minuman energi"}', 'A', 1, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(9, 'Mengurangi konsumsi minuman manis dapat membantu....', '{"A": "Menjaga berat badan tetap ideal", "B": "Mengurangi risiko diabetes", "C": "Menjaga kesehatan tubuh", "D": "Semua jawaban benar"}', 'D', 1, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(10, 'Salah satu kebiasaan yang dapat membantu mengurangi konsumsi gula adalah....', '{"A": "Membawa botol air minum sendiri", "B": "Membeli minuman manis setiap hari", "C": "Menambahkan gula pada semua minuman", "D": "Mengonsumsi minuman bersoda saat haus"}', 'A', 1, '2026-08-16 11:46:42', '2026-08-16 11:46:42');

-- Dumping structure for table smartsip_db.knowledge_responses
CREATE TABLE IF NOT EXISTS `knowledge_responses` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `student_id` bigint unsigned NOT NULL,
  `phase` enum('T0','T1','T2') COLLATE utf8mb4_unicode_ci NOT NULL,
  `score` int NOT NULL,
  `category` enum('Baik','Cukup','Kurang') COLLATE utf8mb4_unicode_ci NOT NULL,
  `answers` json NOT NULL,
  `answered_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `knowledge_responses_student_id_foreign` (`student_id`),
  CONSTRAINT `knowledge_responses_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smartsip_db.knowledge_responses: ~0 rows (approximately)
INSERT INTO `knowledge_responses` (`id`, `student_id`, `phase`, `score`, `category`, `answers`, `answered_at`, `created_at`, `updated_at`) VALUES
	(1, 1, 'T0', 1, 'Kurang', '{"1": "C", "2": "D", "3": "C", "4": "D", "5": "C", "6": "D", "7": "A", "8": "B", "9": "C", "10": "D"}', '2026-08-16 11:55:30', '2026-08-16 11:55:30', '2026-08-16 11:55:30');

-- Dumping structure for table smartsip_db.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smartsip_db.migrations: ~0 rows (approximately)
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '0001_01_01_000000_create_users_table', 1),
	(2, '0001_01_01_000001_create_cache_table', 1),
	(3, '0001_01_01_000002_create_jobs_table', 1),
	(4, '2026_07_19_131407_create_schools_table', 1),
	(5, '2026_07_19_131436_create_beverage_categories_table', 1),
	(6, '2026_07_19_131449_create_challenges_table', 1),
	(7, '2026_07_19_131459_create_tpb_questions_table', 1),
	(8, '2026_07_19_131509_create_educations_table', 1),
	(9, '2026_07_19_131517_create_settings_table', 1),
	(10, '2026_07_19_131528_create_research_teams_table', 1),
	(11, '2026_07_19_131539_create_school_classes_table', 1),
	(12, '2026_07_19_131550_create_beverages_table', 1),
	(13, '2026_07_19_131558_create_students_table', 1),
	(14, '2026_07_19_131622_create_tpb_responses_table', 1),
	(15, '2026_07_19_131633_create_sugar_consumptions_table', 1),
	(16, '2026_07_19_133145_create_point_histories_table', 1),
	(17, '2026_08_01_150000_add_demographics_to_students_table', 1),
	(18, '2026_08_01_150100_create_ffq_responses_table', 1),
	(19, '2026_08_01_150200_create_knowledge_questions_table', 1),
	(20, '2026_08_01_150300_create_knowledge_responses_table', 1),
	(21, '2026_08_01_150400_create_usability_responses_table', 1),
	(22, '2026_08_01_174104_add_body_fat_percentage_to_students_table', 1),
	(23, '2026_08_01_175525_add_school_id_to_users_table', 1);

-- Dumping structure for table smartsip_db.password_reset_tokens
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smartsip_db.password_reset_tokens: ~0 rows (approximately)

-- Dumping structure for table smartsip_db.point_histories
CREATE TABLE IF NOT EXISTS `point_histories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `challenge_id` bigint unsigned DEFAULT NULL,
  `points_earned` int NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `point_histories_user_id_foreign` (`user_id`),
  KEY `point_histories_challenge_id_foreign` (`challenge_id`),
  CONSTRAINT `point_histories_challenge_id_foreign` FOREIGN KEY (`challenge_id`) REFERENCES `challenges` (`id`) ON DELETE SET NULL,
  CONSTRAINT `point_histories_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smartsip_db.point_histories: ~0 rows (approximately)
INSERT INTO `point_histories` (`id`, `user_id`, `challenge_id`, `points_earned`, `description`, `created_at`, `updated_at`) VALUES
	(1, 2, NULL, 60, 'Menyelesaikan Kuesioner Awal Siswa (Pengetahuan, TPB, & FFQ Fase T0)', '2026-08-16 11:55:30', '2026-08-16 11:55:30');

-- Dumping structure for table smartsip_db.research_teams
CREATE TABLE IF NOT EXISTS `research_teams` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `institution` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `photo_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `sort_order` tinyint NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smartsip_db.research_teams: ~0 rows (approximately)

-- Dumping structure for table smartsip_db.schools
CREATE TABLE IF NOT EXISTS `schools` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `group_type` enum('intervensi','kontrol') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smartsip_db.schools: ~3 rows (approximately)
INSERT INTO `schools` (`id`, `name`, `group_type`, `created_at`, `updated_at`) VALUES
	(3, 'SMPN 1 KARAWANG BARAT', 'intervensi', '2026-08-16 11:51:52', '2026-08-16 11:51:52'),
	(4, 'SMPN 3 KARAWANG BARAT', 'intervensi', '2026-08-16 11:52:00', '2026-08-16 11:52:00'),
	(5, 'SMPIT MENTARI ILMU KARAWANG', 'intervensi', '2026-08-16 11:52:09', '2026-08-16 11:52:09');

-- Dumping structure for table smartsip_db.school_classes
CREATE TABLE IF NOT EXISTS `school_classes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `school_classes_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smartsip_db.school_classes: ~3 rows (approximately)
INSERT INTO `school_classes` (`id`, `name`, `created_at`, `updated_at`) VALUES
	(1, 'KELAS VII', '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(2, 'KELAS VIII', '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(3, 'KELAS IX', '2026-08-16 11:46:42', '2026-08-16 11:46:42');

-- Dumping structure for table smartsip_db.sessions
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smartsip_db.sessions: ~3 rows (approximately)
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
	('9dp1TNRodLsMbpAwzqdPMUIKkYFWv6WmnfL3h5Zx', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJCRVlhUFpUM0ZtZzd1N0VUTG1GRGQ2VGVPNWRPYW9iVVVHSmc0WkZ3IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9hZG1pblwvdGVhbXMiLCJyb3V0ZSI6ImFkbWluLnRlYW1zLmluZGV4In0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfSwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjF9', 1787323475),
	('hRpLnWrCSRLH9fne7wYDvK2dCXbC8lsBaa3lmS1Q', NULL, '127.0.0.1', 'LenovoVantage/3.0.0.197', 'eyJfdG9rZW4iOiJwSExIUWtuWWEzcVhaVjBsOWdneDhLUEFlTmt4bGlZVXQ3WVNQZmw4IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2xvY2FsaG9zdDo4MDAwIiwicm91dGUiOm51bGx9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1787321368),
	('rCDFgPnBV2sbKen2JSIeuzLwoRLuIDch3vldj35f', NULL, '127.0.0.1', 'LenovoVantage/3.0.0.197', 'eyJfdG9rZW4iOiJmUTIwYTdQM2dxc3FSV29Cd3ZDemRzYVJOeUNhNnQ0Mm91d1Q2U0tXIiwidXJsIjp7ImludGVuZGVkIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2Rhc2hib2FyZCJ9LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1787321384);

-- Dumping structure for table smartsip_db.settings
CREATE TABLE IF NOT EXISTS `settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `settings_key_unique` (`key`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smartsip_db.settings: ~2 rows (approximately)
INSERT INTO `settings` (`id`, `key`, `value`, `updated_at`) VALUES
	(1, 'app_name', 'SmartSip Web', '2026-08-16 11:46:42'),
	(2, 'footer_text', '© 2026 Tim Peneliti Hibah Dikti - Theory of Planned Behavior', '2026-08-16 11:46:42');

-- Dumping structure for table smartsip_db.students
CREATE TABLE IF NOT EXISTS `students` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `informed_consent` tinyint(1) NOT NULL DEFAULT '1',
  `school_id` bigint unsigned NOT NULL,
  `class_id` bigint unsigned NOT NULL,
  `nickname` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `gender` enum('L','P') COLLATE utf8mb4_unicode_ci NOT NULL,
  `date_of_birth` date NOT NULL,
  `height_cm` decimal(5,2) NOT NULL,
  `weight_kg` decimal(5,2) NOT NULL,
  `bmi_score` decimal(5,2) DEFAULT NULL,
  `body_fat_percentage` decimal(5,2) DEFAULT NULL,
  `pocket_money` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `father_education` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mother_education` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `students_user_id_unique` (`user_id`),
  KEY `students_school_id_foreign` (`school_id`),
  KEY `students_class_id_foreign` (`class_id`),
  CONSTRAINT `students_class_id_foreign` FOREIGN KEY (`class_id`) REFERENCES `school_classes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `students_school_id_foreign` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON DELETE CASCADE,
  CONSTRAINT `students_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smartsip_db.students: ~0 rows (approximately)
INSERT INTO `students` (`id`, `user_id`, `informed_consent`, `school_id`, `class_id`, `nickname`, `gender`, `date_of_birth`, `height_cm`, `weight_kg`, `bmi_score`, `body_fat_percentage`, `pocket_money`, `father_education`, `mother_education`, `created_at`, `updated_at`) VALUES
	(1, 2, 1, 3, 2, 'Deny Septian', 'L', '2012-08-24', 165.00, 55.00, 20.20, NULL, '> Rp30.000', 'D3/S1/S2/S3', 'SMA/SMK', '2026-08-16 11:55:30', '2026-08-16 11:55:30');

-- Dumping structure for table smartsip_db.sugar_consumptions
CREATE TABLE IF NOT EXISTS `sugar_consumptions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `beverage_id` bigint unsigned NOT NULL,
  `volume_ml` int NOT NULL,
  `total_sugar_grams` decimal(6,2) NOT NULL,
  `consumed_at` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `sugar_consumptions_user_id_foreign` (`user_id`),
  KEY `sugar_consumptions_beverage_id_foreign` (`beverage_id`),
  CONSTRAINT `sugar_consumptions_beverage_id_foreign` FOREIGN KEY (`beverage_id`) REFERENCES `beverages` (`id`) ON DELETE CASCADE,
  CONSTRAINT `sugar_consumptions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smartsip_db.sugar_consumptions: ~0 rows (approximately)
INSERT INTO `sugar_consumptions` (`id`, `user_id`, `beverage_id`, `volume_ml`, `total_sugar_grams`, `consumed_at`, `created_at`, `updated_at`) VALUES
	(1, 2, 8, 350, 49.70, '2026-08-16 18:58:47', '2026-08-16 11:58:47', '2026-08-16 11:58:47');

-- Dumping structure for table smartsip_db.tpb_questions
CREATE TABLE IF NOT EXISTS `tpb_questions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `construct_type` enum('attitude','subjective_norm','pbc','intention') COLLATE utf8mb4_unicode_ci NOT NULL,
  `question_text` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smartsip_db.tpb_questions: ~23 rows (approximately)
INSERT INTO `tpb_questions` (`id`, `construct_type`, `question_text`, `is_active`) VALUES
	(1, 'attitude', 'Mengurangi konsumsi minuman manis bermanfaat bagi kesehatan saya.', 1),
	(2, 'attitude', 'Mengurangi konsumsi minuman manis merupakan keputusan yang baik.', 1),
	(3, 'attitude', 'Mengurangi konsumsi minuman manis membuat tubuh saya lebih sehat.', 1),
	(4, 'attitude', 'Mengurangi konsumsi minuman manis membantu mencegah obesitas.', 1),
	(5, 'attitude', 'Mengurangi konsumsi minuman manis layak saya lakukan.', 1),
	(6, 'attitude', 'Mengurangi konsumsi minuman manis penting bagi masa depan kesehatan saya.', 1),
	(7, 'subjective_norm', 'Orang tua saya mendukung saya mengurangi minuman manis.', 1),
	(8, 'subjective_norm', 'Guru saya menyarankan saya membatasi minuman manis.', 1),
	(9, 'subjective_norm', 'Teman saya mendukung saya memilih air putih.', 1),
	(10, 'subjective_norm', 'Orang penting bagi saya ingin saya mengurangi minuman manis.', 1),
	(11, 'subjective_norm', 'Saya merasa lingkungan sekolah mendukung konsumsi minuman sehat.', 1),
	(12, 'subjective_norm', 'Saya merasa keluarga saya memberi contoh yang baik.', 1),
	(13, 'pbc', 'Saya mampu menolak minuman manis.', 1),
	(14, 'pbc', 'Saya mampu memilih air putih.', 1),
	(15, 'pbc', 'Saya tetap dapat mengurangi minuman manis meskipun teman saya meminumnya.', 1),
	(16, 'pbc', 'Saya dapat mengontrol diri ketika ingin membeli minuman manis.', 1),
	(17, 'pbc', 'Saya memiliki kesempatan memilih minuman sehat.', 1),
	(18, 'pbc', 'Mengurangi minuman manis merupakan hal yang mudah bagi saya.', 1),
	(19, 'intention', 'Saya berniat mengurangi minuman manis mulai minggu ini.', 1),
	(20, 'intention', 'Saya akan memilih air putih lebih sering.', 1),
	(21, 'intention', 'Saya akan mengurangi membeli minuman kemasan.', 1),
	(22, 'intention', 'Saya akan membaca kandungan gula sebelum membeli minuman.', 1),
	(23, 'intention', 'Saya berkomitmen membatasi konsumsi minuman manis.', 1);

-- Dumping structure for table smartsip_db.tpb_responses
CREATE TABLE IF NOT EXISTS `tpb_responses` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `student_id` bigint unsigned NOT NULL,
  `question_id` bigint unsigned NOT NULL,
  `phase` enum('T0','T1','T2') COLLATE utf8mb4_unicode_ci NOT NULL,
  `score` tinyint NOT NULL,
  `answered_at` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tpb_responses_student_id_foreign` (`student_id`),
  KEY `tpb_responses_question_id_foreign` (`question_id`),
  CONSTRAINT `tpb_responses_question_id_foreign` FOREIGN KEY (`question_id`) REFERENCES `tpb_questions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `tpb_responses_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smartsip_db.tpb_responses: ~23 rows (approximately)
INSERT INTO `tpb_responses` (`id`, `student_id`, `question_id`, `phase`, `score`, `answered_at`, `created_at`, `updated_at`) VALUES
	(1, 1, 1, 'T0', 2, '2026-08-16 18:55:30', '2026-08-16 11:55:30', '2026-08-16 11:55:30'),
	(2, 1, 2, 'T0', 3, '2026-08-16 18:55:30', '2026-08-16 11:55:30', '2026-08-16 11:55:30'),
	(3, 1, 3, 'T0', 5, '2026-08-16 18:55:30', '2026-08-16 11:55:30', '2026-08-16 11:55:30'),
	(4, 1, 4, 'T0', 2, '2026-08-16 18:55:30', '2026-08-16 11:55:30', '2026-08-16 11:55:30'),
	(5, 1, 5, 'T0', 4, '2026-08-16 18:55:30', '2026-08-16 11:55:30', '2026-08-16 11:55:30'),
	(6, 1, 6, 'T0', 4, '2026-08-16 18:55:30', '2026-08-16 11:55:30', '2026-08-16 11:55:30'),
	(7, 1, 7, 'T0', 4, '2026-08-16 18:55:30', '2026-08-16 11:55:30', '2026-08-16 11:55:30'),
	(8, 1, 8, 'T0', 3, '2026-08-16 18:55:30', '2026-08-16 11:55:30', '2026-08-16 11:55:30'),
	(9, 1, 9, 'T0', 4, '2026-08-16 18:55:30', '2026-08-16 11:55:30', '2026-08-16 11:55:30'),
	(10, 1, 10, 'T0', 3, '2026-08-16 18:55:30', '2026-08-16 11:55:30', '2026-08-16 11:55:30'),
	(11, 1, 11, 'T0', 4, '2026-08-16 18:55:30', '2026-08-16 11:55:30', '2026-08-16 11:55:30'),
	(12, 1, 12, 'T0', 3, '2026-08-16 18:55:30', '2026-08-16 11:55:30', '2026-08-16 11:55:30'),
	(13, 1, 13, 'T0', 3, '2026-08-16 18:55:30', '2026-08-16 11:55:30', '2026-08-16 11:55:30'),
	(14, 1, 14, 'T0', 3, '2026-08-16 18:55:30', '2026-08-16 11:55:30', '2026-08-16 11:55:30'),
	(15, 1, 15, 'T0', 4, '2026-08-16 18:55:30', '2026-08-16 11:55:30', '2026-08-16 11:55:30'),
	(16, 1, 16, 'T0', 4, '2026-08-16 18:55:30', '2026-08-16 11:55:30', '2026-08-16 11:55:30'),
	(17, 1, 17, 'T0', 4, '2026-08-16 18:55:30', '2026-08-16 11:55:30', '2026-08-16 11:55:30'),
	(18, 1, 18, 'T0', 4, '2026-08-16 18:55:30', '2026-08-16 11:55:30', '2026-08-16 11:55:30'),
	(19, 1, 19, 'T0', 5, '2026-08-16 18:55:30', '2026-08-16 11:55:30', '2026-08-16 11:55:30'),
	(20, 1, 20, 'T0', 4, '2026-08-16 18:55:30', '2026-08-16 11:55:30', '2026-08-16 11:55:30'),
	(21, 1, 21, 'T0', 4, '2026-08-16 18:55:30', '2026-08-16 11:55:30', '2026-08-16 11:55:30'),
	(22, 1, 22, 'T0', 5, '2026-08-16 18:55:30', '2026-08-16 11:55:30', '2026-08-16 11:55:30'),
	(23, 1, 23, 'T0', 5, '2026-08-16 18:55:30', '2026-08-16 11:55:30', '2026-08-16 11:55:30');

-- Dumping structure for table smartsip_db.usability_responses
CREATE TABLE IF NOT EXISTS `usability_responses` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `student_id` bigint unsigned NOT NULL,
  `scores` json NOT NULL,
  `total_score` int NOT NULL,
  `category` enum('Sangat Baik','Baik','Cukup','Kurang') COLLATE utf8mb4_unicode_ci NOT NULL,
  `answered_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `usability_responses_student_id_foreign` (`student_id`),
  CONSTRAINT `usability_responses_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smartsip_db.usability_responses: ~0 rows (approximately)

-- Dumping structure for table smartsip_db.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `google_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` enum('siswa','guru','admin') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'siswa',
  `school_id` bigint unsigned DEFAULT NULL,
  `avatar_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  UNIQUE KEY `users_google_id_unique` (`google_id`),
  KEY `users_school_id_foreign` (`school_id`),
  CONSTRAINT `users_school_id_foreign` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smartsip_db.users: ~2 rows (approximately)
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `google_id`, `role`, `school_id`, `avatar_url`, `remember_token`, `created_at`, `updated_at`) VALUES
	(1, 'Administrator Peneliti', 'admin@smartsip.id', NULL, '$2y$12$LgcBI9liDV4oGlYcwhLUi.FQl8YqyizKNG/eC48AiLw8xv4vpahdG', NULL, 'admin', NULL, NULL, NULL, '2026-08-16 11:46:42', '2026-08-16 11:46:42'),
	(2, 'Deny Septian', 'siswa_smp1@smartsip.id', NULL, '$2y$12$I./3fHZj99XAOoq57tp3xOmmwKzq5NaEtBDGEH/lyb3cToME1hBsy', NULL, 'siswa', NULL, NULL, 'Sx4tEmJOv86Y2WrV87Kr9gnH9bl3UmgXvM2K0d90V4tS7t2ACHtOrrjeMMwE', '2026-08-16 11:55:30', '2026-08-16 11:55:30');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
