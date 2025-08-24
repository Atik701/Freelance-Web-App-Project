
-- Freelance Platform Schema (fixed FK order & types)
-- -------------------------------------------------

-- 0) Create DB and use it
CREATE DATABASE IF NOT EXISTS `Freelance`
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE `Freelance`;

-- 1) Drop tables in dependency order (children first)
DROP TABLE IF EXISTS `job_applications`;
DROP TABLE IF EXISTS `jobs`;
DROP TABLE IF EXISTS `contact_us`;
DROP TABLE IF EXISTS `users`;

-- 2) Users table
CREATE TABLE `users` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `fullname` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NOT NULL UNIQUE,
  `password` VARCHAR(255) NOT NULL,           -- password_hash() value
  `role` ENUM('buyer','seller') NOT NULL,
  `bio` TEXT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 3) Jobs table (make user_id NULLable from the start if using ON DELETE SET NULL)
CREATE TABLE `jobs` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `user_id` INT NULL,                          -- poster (buyer); nullable to allow ON DELETE SET NULL
  `title` VARCHAR(255) NOT NULL,
  `category` VARCHAR(100) NOT NULL,
  `skills` TEXT NULL,
  `description` TEXT NOT NULL,
  `budget` INT NOT NULL,
  `deadline` DATE NOT NULL,
  `status` ENUM('open','closed') DEFAULT 'open',
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_jobs_user_id` (`user_id`),
  KEY `idx_jobs_created_at` (`created_at`),
  CONSTRAINT `fk_jobs_user`
    FOREIGN KEY (`user_id`) REFERENCES `users`(`id`)
    ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 4) Job Applications table
CREATE TABLE `job_applications` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `job_id` INT NOT NULL,
  `full_name` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NOT NULL,
  `phone` VARCHAR(50) NOT NULL,
  `message` TEXT NOT NULL,
  `resume_path` VARCHAR(500) NULL,
  `status` ENUM('submitted','reviewed','accepted','rejected') DEFAULT 'submitted',
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_app_job_id` (`job_id`),
  KEY `idx_app_created_at` (`created_at`),
  CONSTRAINT `fk_app_job`
    FOREIGN KEY (`job_id`) REFERENCES `jobs`(`id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 5) Contact messages table
CREATE TABLE `contact_us` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NOT NULL,
  `message` TEXT NOT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
