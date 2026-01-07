-- Email Data Management Database Setup for MySQL
-- Database: email_data_management
-- Run this script in your local MySQL database

-- Create database (if needed)
-- CREATE DATABASE IF NOT EXISTS email_data_management CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
-- USE email_data_management;

-- Drop tables if they exist (for clean setup)
DROP TABLE IF EXISTS `email_contacts`;
DROP TABLE IF EXISTS `journals`;
DROP TABLE IF EXISTS `brands`;

-- Create brands table
CREATE TABLE `brands` (
  `id` CHAR(36) PRIMARY KEY,
  `name` VARCHAR(150) NOT NULL,
  `code` VARCHAR(50) NOT NULL,
  `status` ENUM('ACTIVE', 'INACTIVE') NOT NULL DEFAULT 'ACTIVE',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  UNIQUE KEY `uk_brands_name` (`name`),
  UNIQUE KEY `uk_brands_code` (`code`),
  KEY `idx_brands_status` (`status`),
  KEY `idx_brands_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


-- Create journals table
CREATE TABLE `journals` (
  `id` CHAR(36) PRIMARY KEY,
  `name` VARCHAR(191) NOT NULL,
  `issn` VARCHAR(20) NULL,
  `subject` VARCHAR(150) NULL,
  `frequency` VARCHAR(50) NULL,
  `status` ENUM('ACTIVE', 'INACTIVE') NOT NULL DEFAULT 'ACTIVE',
  `brand_id` CHAR(36) NOT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

  KEY `idx_journals_brand_id` (`brand_id`),
  KEY `idx_journals_status` (`status`),
  KEY `idx_journals_created_at` (`created_at`),

  CONSTRAINT `fk_journals_brand`
    FOREIGN KEY (`brand_id`) REFERENCES `brands`(`id`)
    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


-- Create email_contacts table
CREATE TABLE `email_contacts` (
  `id` CHAR(36) PRIMARY KEY,
  `name` VARCHAR(150) NOT NULL,
  `email` VARCHAR(191) NOT NULL,
  `phone` VARCHAR(30) NULL,
  `article_title` TEXT NULL,
  `year` INT NULL,
  `journal_id` CHAR(36) NOT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

  UNIQUE KEY `uk_email_journal` (`email`, `journal_id`),
  KEY `idx_email_contacts_journal_id` (`journal_id`),
  KEY `idx_email_contacts_email` (`email`),
  KEY `idx_email_contacts_year` (`year`),
  KEY `idx_email_contacts_created_at` (`created_at`),

  CONSTRAINT `fk_email_contacts_journal`
    FOREIGN KEY (`journal_id`) REFERENCES `journals`(`id`)
    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


-- Insert sample brands
INSERT INTO `brands` (`id`, `name`, `code`, `status`) VALUES
('brand_gmx_001', 'GMX Publications', 'GMX', 'ACTIVE'),
('brand_cm_002', 'Clinical Medicine', 'CM', 'ACTIVE'),
('brand_sci_003', 'Science Direct', 'SCI', 'ACTIVE');

-- Insert sample journals
INSERT INTO `journals` (`id`, `name`, `issn`, `subject`, `frequency`, `brand_id`, `status`) VALUES
('journal_001', 'Journal of Medical Research', '1234-5678', 'Medicine', 'Monthly', 'brand_gmx_001', 'ACTIVE'),
('journal_002', 'Clinical Studies Quarterly', '2345-6789', 'Clinical Medicine', 'Quarterly', 'brand_cm_002', 'ACTIVE'),
('journal_003', 'Science & Technology Review', '3456-7890', 'Technology', 'Bi-monthly', 'brand_sci_003', 'ACTIVE'),
('journal_004', 'Advanced Medical Sciences', '4567-8901', 'Medicine', 'Monthly', 'brand_gmx_001', 'ACTIVE');

-- Verify setup
SELECT 'Brands:' as 'Table', COUNT(*) as 'Count' FROM brands
UNION ALL
SELECT 'Journals:', COUNT(*) FROM journals
UNION ALL
SELECT 'Email Contacts:', COUNT(*) FROM email_contacts;

SELECT 'Setup complete!' as 'Status';
