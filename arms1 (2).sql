-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 28, 2024 at 04:39 AM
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
-- Database: `arms1`
--

-- --------------------------------------------------------

--
-- Table structure for table `ad_agency_adtype`
--

CREATE TABLE `ad_agency_adtype` (
  `id` bigint(20) NOT NULL,
  `title` varchar(50) NOT NULL,
  `description` longtext NOT NULL,
  `price` int(11) NOT NULL,
  `adpage` int(11) NOT NULL,
  `logo` varchar(255) NOT NULL,
  `size` varchar(10) NOT NULL,
  `mode` varchar(20) NOT NULL,
  `agency_id_id` bigint(20) DEFAULT NULL,
  `category_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ad_agency_adtype`
--

INSERT INTO `ad_agency_adtype` (`id`, `title`, `description`, `price`, `adpage`, `logo`, `size`, `mode`, `agency_id_id`, `category_id`) VALUES
(7, 'Unaudited Financial Results Notice', 'For notice financial results of company', 500, 7, 'finance.jpeg', '2x2', 'Online newspaper', 14, 1),
(8, 'Inviting Fixed Deposits Notice', 'Notice of companies', 450, 9, 'deposit.jpeg', '2x2', 'Both', 14, 1),
(9, 'Legal Notice', 'Notice of company', 300, 11, 'law.jpeg', '2x2', 'Online newspaper', 14, 1),
(10, 'Insolvency Notice', 'Notice of company', 500, 9, 'bankrupt.jpeg', '2x2', 'Offline newspaper', 14, 1),
(11, 'Board Meeting', 'Notice of company', 430, 8, 'meeting.jpeg', '2x2', 'Both', 14, 1),
(12, 'Annual General Meeting Notice', 'Notice of company', 400, 8, 'speech.jpeg', '2x2', 'Offline newspaper', 14, 1),
(13, 'Tender Notice', 'Notice of company', 250, 9, 'tender.jpeg', '2x2', 'Online newspaper', 14, 1),
(14, 'Mergers Notice', 'Notice of company', 500, 3, 'notice.jpeg', '2x2', 'Both', 14, 1),
(15, 'E-Voting Notice', 'Notice of company', 600, 7, 'vote.jpeg', '2x2', 'Both', 14, 1),
(16, 'Change in Registration Address Notice', 'Notice of company', 400, 9, 'company.jpeg', '2x2', 'Both', 14, 1),
(17, 'Change in Branch Address Notice', 'Notice of company', 400, 17, 'company.jpeg', '2x2', 'Both', 14, 1),
(18, 'Public Notice', 'Notice of company', 350, 8, 'public notice.jpeg', '2x2', 'Online newspaper', 14, 1),
(19, 'Result of Postal Ballot Notice', 'Company notice', 300, 7, 'vote.jpeg', '2x2', 'Online newspaper', 14, 1),
(20, 'IPO Notice', 'Shares notice', 600, 17, 'ipo.jpeg', '4x4', 'Both', 14, 2),
(21, 'Rights Issue Notice', 'Share related notices', 500, 10, 'notice.jpeg', '4x4', 'Online newspaper', 14, 2),
(22, 'Buyback of shares', 'Shares related notices', 600, 5, 'notice.jpeg', '4x4', 'Offline newspaper', 14, 2),
(23, 'Home selling', 'Property related notices', 300, 8, 'home.jpeg', '6x6', 'Both', 14, 3),
(24, 'Land verification', 'Property related notice', 400, 14, 'notice.jpeg', '4x4', 'Online newspaper', 14, 3),
(25, 'Vehicles selling', 'Property related notice', 250, 18, 'vehicle.jpeg', '3x3', 'Offline newspaper', 14, 3),
(26, 'Auction Notice', 'Notice', 700, 4, 'auction.jpeg', '6x6', 'Both', 14, 4),
(27, 'Possession Notice', 'Notice', 600, 12, 'notice.jpeg', '2x2', 'Online newspaper', 14, 4),
(28, 'Demand Notice', 'Notice', 300, 23, 'notice.jpeg', '3x3', 'Offline newspaper', 14, 4),
(29, 'Inviting Fixed Deposits Notice', 'Notice of companies', 450, 9, 'deposit.jpeg', '2x2', 'Both', 13, 1),
(30, 'Legal Notice', 'Notice of company', 300, 10, 'law.jpeg', '2x2', 'Online newspaper', 13, 1),
(31, 'Insolvency Notice', 'Notice of company', 500, 9, 'bankrupt.jpeg', '5x5', 'Online newspaper', 13, 1),
(32, 'Board Meeting', 'Notice of company', 400, 8, 'meeting.jpeg', '2x3', 'Both', 13, 1),
(33, 'Annual General Meeting Notice', 'Notice of company', 580, 8, 'speech.jpeg', '2x2', 'Offline newspaper', 13, 1),
(34, 'Tender Notice', 'Notice of company', 250, 19, 'tender.jpeg', '3x3', 'Offline newspaper', 13, 1),
(35, 'Mergers Notice', 'Notice of company', 580, 13, 'notice.jpeg', '2x2', 'Both', 13, 1),
(36, 'E-Voting Notice', 'Notice of company', 650, 17, 'vote.jpeg', '2x2', 'Both', 13, 1),
(37, 'Change in Registration Address Notice', 'Notice of company', 400, 9, 'company.jpeg', '2x2', 'Both', 13, 1),
(38, 'Change in Branch Address Notice', 'Notice of company', 400, 17, 'company.jpeg', '2x2', 'Both', 13, 1),
(39, 'Public Notice', 'Notice of company', 350, 8, 'public notice.jpeg', '4x4', 'Online newspaper', 13, 1),
(40, 'Result of Postal Ballot Notice', 'Company notice', 400, 6, 'vote.jpeg', '2x2', 'Both', 13, 1),
(41, 'Unaudited Financial Results Notice', 'For notice financial results of company', 500, 7, 'finance.jpeg', '2x2', 'Online newspaper', 13, 1),
(42, 'IPO Notice', 'Share notice', 800, 4, 'ipo.jpeg', '3x3', 'Both', 13, 2),
(43, 'Rights Issue Notice', 'Share notice', 560, 10, 'notice.jpeg', '2x2', 'Online newspaper', 13, 2),
(44, 'Buyback of shares', 'Share notice', 670, 17, 'finance.jpeg', '4x4', 'Offline newspaper', 13, 2),
(45, 'Home selling', 'Property notice', 500, 10, 'home.jpeg', '3x3', 'Both', 13, 3),
(46, 'Land verification', 'Property notice', 350, 17, 'home.jpeg', '4x4', 'Online newspaper', 13, 3),
(47, 'Vehicles selling', 'Property notice', 550, 8, 'vehicle.jpeg', '4x4', 'Online newspaper', 13, 3),
(48, 'Auction Notice', 'Notice', 760, 7, 'auction.jpeg', '4x4', 'Both', 13, 4),
(49, 'Possession Notice', 'Notice', 400, 12, 'meeting.jpeg', '3x3', 'Offline newspaper', 13, 4),
(50, 'Demand Notice', 'Notice', 900, 10, 'notice.jpeg', '4x4', 'Offline newspaper', 13, 4),
(51, 'Matrimonial', 'Book wanted bride/groom ads by picking specific sub categories like religion, cast, community, language.', 600, 10, 'groombride.jpeg', '3x3', 'Offline newspaper', 14, 5),
(52, 'Recruitment', 'Hire employees by advertising in newspapers', 550, 2, 'job.jpeg', '3x3', 'Both', 14, 1),
(53, 'Business', 'For offering the business proposals', 520, 3, 'business.jpeg', '6x4', '	Online newspaper', 14, 1),
(54, 'Vehicles', 'Buy or sell your vehicles by placing ads', 550, 9, 'vehicle.jpeg', '4x4', 'Both', 14, 5),
(55, 'Looking for a Job', 'If you are looking for a job then you can place an ad in this ad type', 300, 15, 'job.jpeg', '3x3', 'Both', 14, 5),
(56, 'Lost and Found', 'You can advertise your ad if you lost your personal things', 560, 10, 'find.jpeg', '3x3', 'Both', 14, 5),
(57, 'Wedding Arrangements', 'Book ads for providing services related wedding management, decorations, events.', 620, 12, 'marraige.jpeg', '4x4', 'Online newspaper', 14, 1),
(58, 'Travel', 'Advertise tour package, hotels and resort, agents, tour planners and travelling agencies.', 640, 7, 'airplan.jpeg', '6x6', 'Both', 14, 1),
(59, 'To Rent', 'If you want to give your properties like house, lands, shops to the rent, you can place ads', 450, 10, 'rent.jpeg', '3x3', 'Offline newspaper', 14, 3),
(60, 'Marriage Bureau', 'Advertise marriage bureau and agency ads, wedding planning and event management ads under this category in different formats.', 620, 20, 'company.jpeg', '3x3', 'Offline newspaper', 14, 1),
(61, 'Education', 'Book ads for professional courses, abroad courses.', 500, 8, 'education.jpeg', '4x4', 'Both', 14, 5),
(62, 'Astrology', 'Book astrology ads under various sub-categories which includes numerologist, palmistry, poojas, personal problems etc.', 500, 14, 'astrology.jpeg', '3x3', 'Both', 14, 5),
(63, 'Matrimonial', 'Book wanted bride/groom ads by picking specific sub categories like religion, cast, community, language.', 570, 10, 'groombride.jpeg', '3x3', 'Offline newspaper', 13, 5),
(64, 'Recruitment', 'Hire employees by advertising in newspapers', 510, 10, 'job.jpeg', '2x2', 'Offline newspaper', 13, 1),
(65, 'Business', 'For offering the business proposals', 530, 3, 'business.jpeg', '4x4', 'Online newspaper', 13, 1),
(66, 'Vehicles', 'Buy or sell your vehicles by placing ads', 520, 9, 'vehicle.jpeg', '4x4', 'Both', 13, 5),
(67, 'Looking for a Job', 'If you are looking for a job then you can place an ad in this ad type', 320, 15, 'job.jpeg', '3x3', 'Both', 13, 5),
(68, 'Lost and Found', 'You can advertise your ad if you lost your personal things', 500, 10, 'find.jpeg', '3x3', 'Both', 13, 5),
(69, 'Wedding Arrangements', 'Book ads for providing services related wedding management, decorations, events.', 500, 17, 'marraige.jpeg', '4x4', 'Both', 13, 1),
(70, 'Travel', 'Advertise tour package, hotels and resort, agents, tour planners and travelling agencies.', 600, 7, 'airplan.jpeg', '5x5', 'Both', 13, 1),
(71, 'To Rent', 'If you want to give your properties like house, lands, shops to the rent, you can place ads', 400, 10, 'rent.jpeg', '3x3', 'Offline newspaper', 13, 3),
(72, 'Marriage Bureau', 'Advertise marriage bureau and agency ads, wedding planning and event management ads under this category in different formats.', 640, 20, 'company.jpeg', '4x4', 'Offline newspaper', 13, 1),
(73, 'Education', 'Book ads for professional courses, abroad courses.', 560, 20, 'education.jpeg', '4x4', 'Both', 13, 5),
(74, 'Astrology', 'Book astrology ads under various sub-categories which includes numerologist, palmistry, poojas, personal problems etc.', 600, 14, 'astrology.jpeg', '3x3', 'Both', 13, 5),
(75, 'Unaudited Financial Results Notice', 'For notice financial results of company', 500, 7, 'finance.jpeg', '3x3', 'Ofline newspaper', 12, 1),
(76, 'Inviting Fixed Deposits Notice', 'Notice of companies', 450, 9, 'deposit.jpeg', '2x2', 'Both', 12, 1),
(77, 'Legal Notice', 'Notice of company', 300, 11, 'law.jpeg', '2x4', 'Online newspaper', 12, 1),
(78, 'Insolvency Notice', 'Notice of company', 450, 24, 'bankrupt.jpeg', '4x2', 'Both', 12, 1),
(79, 'Board Meeting', 'Notice of company', 460, 4, 'meeting.jpeg', '4x4', 'Both', 12, 1),
(80, 'Annual General Meeting Notice', 'Notice of company', 400, 8, 'speech.jpeg', '5x5', 'Offline newspaper', 12, 1),
(81, 'Tender Notice', 'Notice of company', 290, 9, 'tender.jpeg', '5x3', 'Offline newspaper', 12, 1),
(82, 'Mergers Notice', 'Notice of company', 560, 3, 'notice.jpeg', '4x2', 'Both', 12, 1),
(83, 'E-Voting Notice', 'Notice of company', 800, 7, 'vote.jpeg', '6x6', 'Both', 12, 1),
(84, 'Change in Registration Address Notice', 'Notice of company', 450, 19, 'company.jpeg', '2x2', 'Both', 12, 1),
(85, 'Change in Branch Address Notice', 'Notice of company', 300, 7, 'company.jpeg', '2x2', 'Both', 12, 1),
(86, 'Public Notice', 'Notice of company', 390, 8, 'public notice.jpeg', '4x2', 'Ofline newspaper', 12, 1),
(87, 'Result of Postal Ballot Notice', 'Company notice', 350, 17, 'vote.jpeg', '5x2', 'Online newspaper', 12, 1),
(88, 'IPO Notice', 'Shares notice', 550, 17, 'ipo.jpeg', '4x4', 'Both', 12, 2),
(89, 'Rights Issue Notice', 'Share related notices', 600, 10, 'notice.jpeg', '4x4', 'Online newspaper', 12, 2),
(90, 'Buyback of shares', 'Shares related notices', 620, 5, 'notice.jpeg', '4x4', 'Offline newspaper', 12, 2),
(91, 'Home selling', 'Property related notices', 360, 8, 'home.jpeg', '6x6', 'Both', 12, 3),
(92, 'Land verification', 'Property related notice', 300, 14, 'notice.jpeg', '2x2', 'Online newspaper', 12, 3),
(93, 'Vehicles selling', 'Property related notice', 220, 18, 'vehicle.jpeg', '2x2', 'Offline newspaper', 12, 3),
(94, 'Auction Notice', 'Notice', 600, 21, 'auction.jpeg', '6x6', 'Both', 12, 4),
(95, 'Possession Notice', 'Notice', 550, 12, 'notice.jpeg', '2x2', 'Online newspaper', 12, 4),
(96, 'Demand Notice', 'Notice', 400, 3, 'notice.jpeg', '3x3', 'Offline newspaper', 12, 4),
(97, 'Matrimonial', 'Book wanted bride/groom ads by picking specific sub categories like religion, cast, community, language.', 600, 10, 'groombride.jpeg', '3x3', 'Offline newspaper', 12, 5),
(98, 'Recruitment', 'Hire employees by advertising in newspapers', 520, 10, 'job.jpeg', '2x2', 'Offline newspaper', 12, 1),
(99, 'Business', 'For offering the business proposals', 550, 3, 'business.jpeg', '4x4', 'Online newspaper', 12, 1),
(100, 'Vehicles', 'Buy or sell your vehicles by placing ads', 500, 23, 'vehicle.jpeg', '4x4', 'Both', 12, 5),
(101, 'Looking for a Job', 'If you are looking for a job then you can place an ad in this ad type', 300, 15, 'job.jpeg', '3x3', 'Both', 12, 5),
(102, 'Lost and Found', 'You can advertise your ad if you lost your personal things', 560, 10, 'find.jpeg', '3x3', 'Both', 12, 5),
(103, 'Wedding Arrangements', 'Book ads for providing services related wedding management, decorations, events.', 600, 7, 'marraige.jpeg', '4x4', 'Both', 12, 1),
(104, 'Travel', 'Advertise tour package, hotels and resort, agents, tour planners and travelling agencies.', 610, 7, 'airplan.jpeg', '5x5', 'Both', 12, 1),
(105, 'To Rent', 'If you want to give your properties like house, lands, shops to the rent, you can place ads', 400, 12, 'rent.jpeg', '3x3', 'Offline newspaper', 12, 3),
(106, 'Marriage Bureau', 'Advertise marriage bureau and agency ads, wedding planning and event management ads under this category in different formats.', 620, 20, 'company.jpeg', '4x4', 'Offline newspaper', 12, 1),
(107, 'Education', 'Book ads for professional courses, abroad courses.', 500, 8, 'education.jpeg', '4x4', 'Both', 12, 5),
(108, 'Astrology', 'Book astrology ads under various sub-categories which includes numerologist, palmistry, poojas, personal problems etc.', 500, 14, 'astrology.jpeg', '3x3', 'Both', 12, 5),
(109, 'Unaudited Financial Results Notice', 'For notice financial results of company', 500, 7, 'finance.jpeg', '2x2', 'Online newspaper', 15, 1),
(110, 'Inviting Fixed Deposits Notice', 'Notice of companies', 450, 9, 'deposit.jpeg', '2x2', 'Both', 15, 1),
(111, 'Legal Notice', 'Notice of company', 300, 11, 'law.jpeg', '2x2', 'Online newspaper', 15, 1),
(112, 'Insolvency Notice', 'Notice of company', 500, 9, 'bankrupt.jpeg', '2x2', 'Offline newspaper', 15, 1),
(113, 'Board Meeting', 'Notice of company', 430, 8, 'meeting.jpeg', '2x2', 'Both', 15, 1),
(114, 'Annual General Meeting Notice', 'Notice of company', 400, 8, 'speech.jpeg', '2x2', 'Offline newspaper', 15, 1),
(115, 'Tender Notice', 'Notice of company', 250, 9, 'tender.jpeg', '2x2', 'Online newspaper', 15, 1),
(116, 'Mergers Notice', 'Notice of company', 500, 3, 'notice.jpeg', '2x2', 'Both', 15, 1),
(117, 'E-Voting Notice', 'Notice of company', 600, 7, 'vote.jpeg', '2x2', 'Both', 15, 1),
(118, 'Change in Registration Address Notice', 'Notice of company', 400, 9, 'company.jpeg', '2x2', 'Both', 15, 1),
(119, 'Change in Branch Address Notice', 'Notice of company', 400, 17, 'company.jpeg', '2x2', 'Both', 15, 1),
(120, 'Public Notice', 'Notice of company', 350, 8, 'public notice.jpeg', '2x2', 'Online newspaper', 15, 1),
(121, 'Result of Postal Ballot Notice', 'Company notice', 300, 7, 'vote.jpeg', '2x2', 'Online newspaper', 15, 1),
(122, 'IPO Notice', 'Shares notice', 600, 17, 'ipo.jpeg', '4x4', 'Both', 15, 2),
(123, 'Rights Issue Notice', 'Share related notices', 500, 10, 'notice.jpeg', '4x4', 'Online newspaper', 15, 2),
(124, 'Buyback of shares', 'Shares related notices', 600, 5, 'notice.jpeg', '4x4', 'Offline newspaper', 15, 2),
(125, 'Home selling', 'Property related notices', 300, 8, 'home.jpeg', '6x6', 'Both', 15, 3),
(126, 'Land verification', 'Property related notice', 400, 14, 'notice.jpeg', '4x4', 'Online newspaper', 15, 3),
(127, 'Vehicles selling', 'Property related notice', 250, 18, 'vehicle.jpeg', '3x3', 'Offline newspaper', 15, 3),
(128, 'Auction Notice', 'Notice', 700, 4, 'auction.jpeg', '6x6', 'Both', 15, 4),
(129, 'Possession Notice', 'Notice', 600, 12, 'notice.jpeg', '2x2', 'Online newspaper', 15, 4),
(130, 'Demand Notice', 'Notice', 300, 23, 'notice.jpeg', '3x3', 'Offline newspaper', 15, 4),
(131, 'Matrimonial', 'Book wanted bride/groom ads by picking specific sub categories like religion, cast, community, language.', 600, 10, 'groombride.jpeg', '3x3', 'Offline newspaper', 15, 5),
(132, 'Recruitment', 'Hire employees by advertising in newspapers', 500, 8, 'job.jpeg', '3x3', 'Both', 15, 1),
(133, 'Business', 'For offering the business proposals', 500, 3, 'business.jpeg', '4x4', 'Offline newspaper', 15, 1),
(134, 'Vehicles', 'Buy or sell your vehicles by placing ads', 550, 9, 'vehicle.jpeg', '4x4', 'Both', 15, 5),
(135, 'Looking for a Job', 'If you are looking for a job then you can place an ad in this ad type', 300, 15, 'job.jpeg', '3x3', 'Both', 15, 5),
(136, 'Lost and Found', 'You can advertise your ad if you lost your personal things', 560, 10, 'find.jpeg', '3x3', 'Both', 15, 5),
(137, 'Wedding Arrangements', 'Book ads for providing services related wedding management, decorations, events.', 600, 10, 'marraige.jpeg', '4x4', 'Offline newspaper', 15, 1),
(138, 'Travel', 'Advertise tour package, hotels and resort, agents, tour planners and travelling agencies.', 660, 7, 'airplan.jpeg', '6x6', 'Both', 15, 1),
(139, 'To Rent', 'If you want to give your properties like house, lands, shops to the rent, you can place ads', 450, 10, 'rent.jpeg', '3x3', 'Offline newspaper', 15, 3),
(140, 'Marriage Bureau', 'Advertise marriage bureau and agency ads , wedding planning and event management ads under this category in different formats.', 600, 20, 'company.jpeg', '3x3', 'Online newspaper', 15, 1),
(141, 'Education', 'Book ads for professional courses, abroad courses.', 500, 8, 'education.jpeg', '4x4', 'Both', 15, 5),
(142, 'Astrology', 'Book astrology ads under various sub-categories which includes numerologist, palmistry, poojas, personal problems etc.', 500, 14, 'astrology.jpeg', '3x3', 'Both', 15, 5),
(143, 'Unaudited Financial Results Notice', 'For notice financial results of company', 540, 7, 'finance.jpeg', '2x4', 'Online newspaper', 16, 1),
(144, 'Inviting Fixed Deposits Notice', 'Notice of companies', 550, 5, 'deposit.jpeg', '2x4', 'Both', 16, 1),
(145, 'Legal Notice', 'Notice of company', 330, 10, 'law.jpeg', '2x4', 'Online newspaper', 16, 1),
(146, 'Insolvency Notice', 'Notice of company', 520, 9, 'bankrupt.jpeg', '2x2', 'Offline newspaper', 16, 1),
(147, 'Board Meeting', 'Notice of company', 430, 8, 'meeting.jpeg', '2x2', 'Both', 16, 1),
(148, 'Annual General Meeting Notice', 'Notice of company', 400, 8, 'speech.jpeg', '2x2', 'Offline newspaper', 16, 1),
(149, 'Tender Notice', 'Notice of company', 400, 5, 'tender.jpeg', '2x2', 'Online newspaper', 16, 1),
(150, 'Mergers Notice', 'Notice of company', 540, 3, 'notice.jpeg', '3x3', 'Both', 16, 1),
(151, 'E-Voting Notice', 'Notice of company', 630, 6, 'vote.jpeg', '3x3', 'Both', 16, 1),
(152, 'Change in Registration Address Notice', 'Notice of company', 430, 9, 'company.jpeg', '3x3', 'Both', 16, 1),
(153, 'Change in Branch Address Notice', 'Notice of company', 430, 17, 'company.jpeg', '3x3', 'Both', 16, 1),
(154, 'Public Notice', 'Notice of company', 350, 8, 'public notice.jpeg', '2x2', 'Online newspaper', 16, 1),
(155, 'Result of Postal Ballot Notice', 'Company notice', 300, 7, 'vote.jpeg', '2x2', 'Online newspaper', 16, 1),
(156, 'IPO Notice', 'Shares notice', 600, 17, 'ipo.jpeg', '4x4', 'Both', 16, 2),
(157, 'Rights Issue Notice', 'Share related notices', 500, 10, 'notice.jpeg', '4x4', 'Online newspaper', 16, 2),
(158, 'Buyback of shares', 'Shares related notices', 600, 5, 'notice.jpeg', '4x2', 'Offline newspaper', 16, 2),
(159, 'Home selling', 'Property related notices', 300, 8, 'home.jpeg', '6x6', 'Both', 16, 3),
(160, 'Land verification', 'Property related notice', 400, 14, 'notice.jpeg', '4x2', 'Online newspaper', 16, 3),
(161, 'Vehicles selling', 'Property related notice', 250, 18, 'vehicle.jpeg', '3x3', 'Offline newspaper', 16, 3),
(162, 'Auction Notice', 'Notice', 700, 4, 'auction.jpeg', '6x6', 'Both', 16, 4),
(163, 'Possession Notice', 'Notice', 600, 12, 'notice.jpeg', '2x2', 'Online newspaper', 16, 4),
(164, 'Demand Notice', 'Notice', 300, 23, 'notice.jpeg', '3x3', 'Offline newspaper', 16, 4),
(165, 'Matrimonial', 'Book wanted bride/groom ads by picking specific sub categories like religion, cast, community, language.', 600, 10, 'groombride.jpeg', '3x3', 'Offline newspaper', 16, 5),
(166, 'Recruitment', 'Hire employees by advertising in newspapers', 500, 8, 'job.jpeg', '3x3', 'Both', 16, 1),
(167, 'Business', 'For offering the business proposals', 500, 3, 'business.jpeg', '4x2', 'Offline newspaper', 16, 1),
(168, 'Vehicles', 'Buy or sell your vehicles by placing ads', 550, 9, 'vehicle.jpeg', '4x2', 'Both', 16, 5),
(169, 'Looking for a Job', 'If you are looking for a job then you can place an ad in this ad type', 320, 15, 'job.jpeg', '3x3', 'Both', 16, 5),
(170, 'Lost and Found', 'You can advertise your ad if you lost your personal things', 550, 10, 'find.jpeg', '3x3', 'Both', 16, 5),
(171, 'Wedding Arrangements', 'Book ads for providing services related wedding management, decorations, events.', 650, 10, 'marraige.jpeg', '4x4', 'Offline newspaper', 16, 1),
(172, 'Travel', 'Advertise tour package, hotels and resort, agents, tour planners and travelling agencies.', 650, 7, 'airplan.jpeg', '6x6', 'Both', 16, 1),
(173, 'To Rent', 'If you want to give your properties like house, lands, shops to the rent, you can place ads', 400, 15, 'rent.jpeg', '3x3', 'Offline newspaper', 16, 3),
(174, 'Marriage Bureau', 'Advertise marriage bureau and agency ads , wedding planning and event management ads under this category in different formats.', 600, 20, 'company.jpeg', '3x3', 'Online newspaper', 16, 1),
(175, 'Education', 'Book ads for professional courses, abroad courses.', 550, 4, 'education.jpeg', '4x4', 'Both', 16, 5),
(176, 'Astrology', 'Book astrology ads under various sub-categories which includes numerologist, palmistry, poojas, personal problems etc.', 500, 14, 'astrology.jpeg', '3x3', 'Both', 16, 5),
(177, 'Unaudited Financial Results Notice', 'For notice financial', 540, 7, 'finance.jpeg', '2x4', 'Online newspaper', 17, 1),
(178, 'Inviting Fixed Deposits Notice', 'Notice of companies', 550, 5, 'deposit.jpeg', '2x4', 'Both', 17, 1),
(179, 'Legal Notice', 'Notice of company', 330, 10, 'law.jpeg', '2x4', 'Online newspaper', 17, 1),
(180, 'Insolvency Notice', 'Notice of company', 520, 9, 'bankrupt.jpeg', '2x2', 'Offline newspaper', 17, 1),
(181, 'Board Meeting', 'Notice of company', 430, 8, 'meeting.jpeg', '2x2', 'Both', 17, 1),
(182, 'Annual General Meeting Notice', 'Notice of company', 400, 8, 'speech.jpeg', '2x2', 'Offline newspaper', 17, 1),
(183, 'Tender Notice', 'Notice of company', 400, 5, 'tender.jpeg', '2x2', 'Online newspaper', 17, 1),
(184, 'Mergers Notice', 'Notice of company', 540, 3, 'notice.jpeg', '3x3', 'Both', 17, 1),
(185, 'E-Voting Notice', 'Notice of company', 630, 6, 'vote.jpeg', '3x3', 'Both', 17, 1),
(186, 'Change in Registration Address Notice', 'Notice of company', 430, 9, 'company.jpeg', '3x3', 'Both', 17, 1),
(187, 'Change in Branch Address Notice', 'Notice of company', 430, 17, 'company.jpeg', '3x3', 'Both', 17, 1),
(188, 'Public Notice', 'Notice of company', 350, 8, 'public notice.jpeg', '2x2', 'Online newspaper', 17, 1),
(189, 'Result of Postal Ballot Notice', 'Company notice', 300, 7, 'vote.jpeg', '2x2', 'Online newspaper', 17, 1),
(190, 'IPO Notice', 'Shares notice', 600, 17, 'ipo.jpeg', '4x4', 'Both', 17, 2),
(191, 'Rights Issue Notice', 'Share related notices', 500, 10, 'notice.jpeg', '4x4', 'Online newspaper', 17, 2),
(192, 'Buyback of shares', 'Shares related', 600, 5, 'notice.jpeg', '4x2', 'Offline newspaper', 17, 2),
(193, 'Home selling', 'Property related', 300, 8, 'home.jpeg', '6x6', 'Both', 17, 3),
(194, 'Land verification', 'Property related', 400, 14, 'notice.jpeg', '4x2', 'Online newspaper', 17, 3),
(195, 'Vehicles selling', 'Property related', 250, 18, 'vehicle.jpeg', '3x3', 'Offline newspaper', 17, 3),
(196, 'Auction Notice', 'Notice', 700, 4, 'auction.jpeg', '6x6', 'Both', 17, 4),
(197, 'Possession Notice', 'Notice', 600, 12, 'notice.jpeg', '2x2', 'Online newspaper', 17, 4),
(198, 'Demand Notice', 'Notice', 300, 23, 'notice.jpeg', '3x3', 'Offline newspaper', 17, 4),
(199, 'Matrimonial', 'Book wanted', 600, 10, 'groombride.jpeg', '3x3', 'Offline newspaper', 17, 5),
(200, 'Recruitment', 'Hire employees by', 500, 8, 'job.jpeg', '3x3', 'Both', 17, 1),
(201, 'Business', 'For offering the', 500, 3, 'business.jpeg', '4x2', 'Offline newspaper', 17, 1),
(202, 'Vehicles', 'Buy or sell your', 550, 9, 'vehicle.jpeg', '4x2', 'Both', 17, 5),
(203, 'Looking for a Job', 'If you are', 320, 15, 'job.jpeg', '3x3', 'Both', 17, 5),
(204, 'Lost and Found', 'You can', 550, 10, 'find.jpeg', '3x3', 'Both', 17, 5),
(205, 'Wedding Arrangements', 'Book ads for', 650, 10, 'marraige.jpeg', '4x4', 'Offline newspaper', 17, 1),
(206, 'Travel', 'Advertise tour', 650, 7, 'airplan.jpeg', '6x6', 'Both', 17, 1),
(207, 'To Rent', 'If you want to', 400, 15, 'rent.jpeg', '3x3', 'Offline newspaper', 17, 3),
(208, 'Marriage Bureau', 'Advertise marriage', 600, 20, 'company.jpeg', '3x3', 'Online newspaper', 17, 1),
(209, 'Education', 'Book ads for', 550, 4, 'education.jpeg', '4x4', 'Both', 17, 5),
(210, 'Astrology', 'Book astrology', 500, 14, 'astrology.jpeg', '3x3', 'Both', 17, 5),
(211, 'Unaudited Financial Results Notice', 'For notice financial', 540, 7, 'finance.jpeg', '2x4', 'Online newspaper', 18, 1),
(212, 'Inviting Fixed Deposits Notice', 'Notice of companies', 550, 5, 'deposit.jpeg', '2x4', 'Both', 18, 1),
(213, 'Legal Notice', 'Notice of company', 330, 10, 'law.jpeg', '2x4', 'Online newspaper', 18, 1),
(214, 'Insolvency Notice', 'Notice of company', 510, 9, 'bankrupt.jpeg', '2x2', 'Offline newspaper', 18, 1),
(215, 'Board Meeting', 'Notice of company', 420, 8, 'meeting.jpeg', '3x3', 'Both', 18, 1),
(216, 'Annual General Meeting Notice', 'Notice of company', 400, 8, 'speech.jpeg', '4x4', 'Offline newspaper', 18, 1),
(217, 'Tender Notice', 'Notice of company', 450, 3, 'tender.jpeg', '3x3', 'Online newspaper', 18, 1),
(218, 'Mergers Notice', 'Notice of company', 600, 2, 'notice.jpeg', '3x3', 'Both', 18, 1),
(219, 'E-Voting Notice', 'Notice of company', 600, 8, 'vote.jpeg', '3x3', 'Both', 18, 1),
(220, 'Change in Registration Address Notice', 'Notice of company', 430, 9, 'company.jpeg', '3x3', 'Both', 18, 1),
(221, 'Change in Branch Address Notice', 'Notice of company', 630, 7, 'company.jpeg', '3x3', 'Both', 18, 1),
(222, 'Public Notice', 'Notice of company', 450, 8, 'public notice.jpeg', '2x2', 'Online newspaper', 18, 1),
(223, 'Result of Postal Ballot Notice', 'Company notice', 300, 7, 'vote.jpeg', '2x2', 'Online newspaper', 18, 1),
(224, 'IPO Notice', 'Shares notice', 600, 17, 'ipo.jpeg', '4x4', 'Both', 18, 2),
(225, 'Rights Issue Notice', 'Share related notices', 500, 10, 'notice.jpeg', '4x4', 'Online newspaper', 18, 2),
(226, 'Buyback of shares', 'Shares related', 600, 5, 'notice.jpeg', '4x2', 'Offline newspaper', 18, 2),
(227, 'Home selling', 'Property related', 300, 8, 'home.jpeg', '6x6', 'Both', 18, 3),
(228, 'Land verification', 'Property related', 450, 10, 'notice.jpeg', '4x2', 'Online newspaper', 18, 3),
(229, 'Vehicles selling', 'Property related', 550, 10, 'vehicle.jpeg', '3x3', 'Offline newspaper', 18, 3),
(230, 'Auction Notice', 'Notice', 800, 3, 'auction.jpeg', '6x6', 'Both', 18, 4),
(231, 'Possession Notice', 'Notice', 600, 12, 'notice.jpeg', '2x2', 'Online newspaper', 18, 4),
(232, 'Demand Notice', 'Notice', 300, 23, 'notice.jpeg', '3x3', 'Offline newspaper', 18, 4),
(233, 'Matrimonial', 'Book wanted', 600, 10, 'groombride.jpeg', '3x3', 'Offline newspaper', 18, 5),
(234, 'Recruitment', 'Hire employees by', 500, 8, 'job.jpeg', '3x3', 'Both', 18, 1),
(235, 'Business', 'For offering the', 500, 3, 'business.jpeg', '4x2', 'Offline newspaper', 18, 1),
(236, 'Vehicles', 'Buy or sell your', 550, 9, 'vehicle.jpeg', '4x2', 'Both', 18, 5),
(237, 'Looking for a Job', 'If you are', 320, 15, 'job.jpeg', '3x3', 'Both', 18, 5),
(238, 'Lost and Found', 'You can', 550, 10, 'find.jpeg', '3x3', 'Both', 18, 5),
(239, 'Wedding Arrangements', 'Book ads for', 650, 10, 'marraige.jpeg', '4x4', 'Offline newspaper', 18, 1),
(240, 'Travel', 'Advertise tour', 650, 7, 'airplan.jpeg', '6x6', 'Both', 18, 1),
(241, 'To Rent', 'If you want to', 400, 15, 'rent.jpeg', '3x3', 'Offline newspaper', 18, 3),
(242, 'Marriage Bureau', 'Advertise marriage', 600, 20, 'company.jpeg', '3x3', 'Online newspaper', 18, 1),
(243, 'Education', 'Book ads for', 450, 14, 'education.jpeg', '4x4', 'Both', 18, 5),
(244, 'Astrology', 'Book astrology', 550, 10, 'astrology.jpeg', '3x3', 'Both', 18, 5),
(245, 'Unaudited Financial Results Notice', 'For notice financial', 590, 9, 'finance.jpeg', '2x4', 'Online newspaper', 19, 1),
(246, 'Inviting Fixed Deposits Notice', 'Notice of companies', 600, 7, 'deposit.jpeg', '2x4', 'Both', 19, 1),
(247, 'Legal Notice', 'Notice of company', 380, 12, 'law.jpeg', '2x4', 'Online newspaper', 19, 1),
(248, 'Insolvency Notice', 'Notice of company', 560, 11, 'bankrupt.jpeg', '2x2', 'Offline newspaper', 19, 1),
(249, 'Board Meeting', 'Notice of company', 470, 10, 'meeting.jpeg', '3x3', 'Both', 19, 1),
(250, 'Annual General Meeting Notice', 'Notice of company', 450, 10, 'speech.jpeg', '4x4', 'Offline newspaper', 19, 1),
(251, 'Tender Notice', 'Notice of company', 500, 5, 'tender.jpeg', '3x3', 'Online newspaper', 19, 1),
(252, 'Mergers Notice', 'Notice of company', 650, 4, 'notice.jpeg', '3x3', 'Both', 19, 1),
(253, 'E-Voting Notice', 'Notice of company', 650, 10, 'vote.jpeg', '3x3', 'Both', 19, 1),
(254, 'Change in Registration Address Notice', 'Notice of company', 480, 11, 'company.jpeg', '3x3', 'Both', 19, 1),
(255, 'Change in Branch Address Notice', 'Notice of company', 680, 9, 'company.jpeg', '3x3', 'Both', 19, 1),
(256, 'Public Notice', 'Notice of company', 500, 10, 'public notice.jpeg', '2x2', 'Online newspaper', 19, 1),
(257, 'Result of Postal Ballot Notice', 'Company notice', 350, 9, 'vote.jpeg', '2x2', 'Online newspaper', 19, 1),
(258, 'IPO Notice', 'Shares notice', 650, 19, 'ipo.jpeg', '4x4', 'Both', 19, 2),
(259, 'Rights Issue Notice', 'Share related notices', 550, 12, 'notice.jpeg', '4x4', 'Online newspaper', 19, 2),
(260, 'Buyback of shares', 'Shares related', 650, 7, 'notice.jpeg', '4x2', 'Offline newspaper', 19, 2),
(261, 'Home selling', 'Property related', 350, 10, 'home.jpeg', '6x6', 'Both', 19, 3),
(262, 'Land verification', 'Property related', 500, 12, 'notice.jpeg', '4x2', 'Online newspaper', 19, 3),
(263, 'Vehicles selling', 'Property related', 600, 12, 'vehicle.jpeg', '3x3', 'Offline newspaper', 19, 3),
(264, 'Auction Notice', 'Notice', 850, 5, 'auction.jpeg', '6x6', 'Both', 19, 4),
(265, 'Possession Notice', 'Notice', 650, 14, 'notice.jpeg', '2x2', 'Online newspaper', 19, 4),
(266, 'Demand Notice', 'Notice', 350, 25, 'notice.jpeg', '3x3', 'Offline newspaper', 19, 4),
(267, 'Matrimonial', 'Book wanted', 650, 12, 'groombride.jpeg', '3x3', 'Offline newspaper', 19, 5),
(268, 'Recruitment', 'Hire employees by', 550, 10, 'job.jpeg', '3x3', 'Both', 19, 1),
(269, 'Business', 'For offering the', 550, 5, 'business.jpeg', '4x2', 'Offline newspaper', 19, 1),
(270, 'Vehicles', 'Buy or sell your', 600, 11, 'vehicle.jpeg', '4x2', 'Both', 19, 5),
(271, 'Looking for a Job', 'If you are', 370, 17, 'job.jpeg', '3x3', 'Both', 19, 5),
(272, 'Lost and Found', 'You can', 600, 12, 'find.jpeg', '3x3', 'Both', 19, 5),
(273, 'Wedding Arrangements', 'Book ads for', 700, 12, 'marraige.jpeg', '4x4', 'Offline newspaper', 19, 1),
(274, 'Travel', 'Advertise tour', 700, 9, 'airplan.jpeg', '6x6', 'Both', 19, 1),
(275, 'To Rent', 'If you want to', 450, 17, 'rent.jpeg', '3x3', 'Offline newspaper', 19, 3),
(276, 'Marriage Bureau', 'Advertise marriage', 650, 22, 'company.jpeg', '3x3', 'Online newspaper', 19, 1),
(277, 'Education', 'Book ads for', 500, 16, 'education.jpeg', '4x4', 'Both', 19, 5),
(278, 'Astrology', 'Book astrology', 600, 12, 'astrology.jpeg', '3x3', 'Both', 19, 5);

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add ad_agency', 7, 'add_ad_agency'),
(26, 'Can change ad_agency', 7, 'change_ad_agency'),
(27, 'Can delete ad_agency', 7, 'delete_ad_agency'),
(28, 'Can view ad_agency', 7, 'view_ad_agency'),
(29, 'Can add customer', 8, 'add_customer'),
(30, 'Can change customer', 8, 'change_customer'),
(31, 'Can delete customer', 8, 'delete_customer'),
(32, 'Can view customer', 8, 'view_customer'),
(33, 'Can add inquiry', 9, 'add_inquiry'),
(34, 'Can change inquiry', 9, 'change_inquiry'),
(35, 'Can delete inquiry', 9, 'delete_inquiry'),
(36, 'Can view inquiry', 9, 'view_inquiry'),
(37, 'Can add feedback', 10, 'add_feedback'),
(38, 'Can change feedback', 10, 'change_feedback'),
(39, 'Can delete feedback', 10, 'delete_feedback'),
(40, 'Can view feedback', 10, 'view_feedback'),
(41, 'Can add adtype', 11, 'add_adtype'),
(42, 'Can change adtype', 11, 'change_adtype'),
(43, 'Can delete adtype', 11, 'delete_adtype'),
(44, 'Can view adtype', 11, 'view_adtype'),
(45, 'Can add order', 12, 'add_order'),
(46, 'Can change order', 12, 'change_order'),
(47, 'Can delete order', 12, 'delete_order'),
(48, 'Can view order', 12, 'view_order'),
(49, 'Can add ad_category', 13, 'add_ad_category'),
(50, 'Can change ad_category', 13, 'change_ad_category'),
(51, 'Can delete ad_category', 13, 'delete_ad_category'),
(52, 'Can view ad_category', 13, 'view_ad_category'),
(53, 'Can add ad_category', 14, 'add_ad_category'),
(54, 'Can change ad_category', 14, 'change_ad_category'),
(55, 'Can delete ad_category', 14, 'delete_ad_category'),
(56, 'Can view ad_category', 14, 'view_ad_category'),
(57, 'Can add customize_size', 15, 'add_customize_size'),
(58, 'Can change customize_size', 15, 'change_customize_size'),
(59, 'Can delete customize_size', 15, 'delete_customize_size'),
(60, 'Can view customize_size', 15, 'view_customize_size'),
(61, 'Can add state', 16, 'add_state'),
(62, 'Can change state', 16, 'change_state'),
(63, 'Can delete state', 16, 'delete_state'),
(64, 'Can view state', 16, 'view_state'),
(65, 'Can add city', 17, 'add_city'),
(66, 'Can change city', 17, 'change_city'),
(67, 'Can delete city', 17, 'delete_city'),
(68, 'Can view city', 17, 'view_city');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$720000$yKDpkYB2JEzIr1ImzRKotw$Vq7UNrgzeFdBatEuwXOsb9Zx2dR3O6rYlexBB3aTvYI=', '2024-04-05 08:30:25.757197', 1, 'meet', '', '', '', 1, 1, '2024-03-23 13:42:46.419360'),
(2, 'pbkdf2_sha256$720000$RGtvlwpNEZxmxEAdfcxYCD$JdMid9d5a9URUAc4RhlNzmxYhELyhMVwt5d/ykHeXhQ=', '2024-04-02 07:43:02.060489', 1, 'bhumi', '', '', '', 1, 1, '2024-04-02 07:41:41.789494'),
(3, 'pbkdf2_sha256$720000$6wmZ09tvc2XTlEouaRJ9FV$4VT6/8nUz3WfHydu6uXl36zFH1FGoxe0p2bT5RiaiMo=', '2024-04-05 11:52:42.740461', 1, 'juli', '', '', 'juli@gmail.com', 1, 1, '2024-04-05 08:33:50.587113');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(13, 'ad_agency', 'ad_category'),
(11, 'ad_agency', 'adtype'),
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(7, 'myadmin', 'ad_agency'),
(14, 'myadmin', 'ad_category'),
(17, 'myadmin', 'city'),
(8, 'myadmin', 'customer'),
(15, 'myadmin', 'customize_size'),
(10, 'myadmin', 'feedback'),
(9, 'myadmin', 'inquiry'),
(12, 'myadmin', 'order'),
(16, 'myadmin', 'state'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2024-03-19 10:15:53.234555'),
(2, 'auth', '0001_initial', '2024-03-19 10:15:53.694778'),
(3, 'admin', '0001_initial', '2024-03-19 10:15:53.816743'),
(4, 'admin', '0002_logentry_remove_auto_add', '2024-03-19 10:15:53.824580'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2024-03-19 10:15:53.834491'),
(6, 'contenttypes', '0002_remove_content_type_name', '2024-03-19 10:15:53.912086'),
(7, 'auth', '0002_alter_permission_name_max_length', '2024-03-19 10:15:53.969771'),
(8, 'auth', '0003_alter_user_email_max_length', '2024-03-19 10:15:53.994067'),
(9, 'auth', '0004_alter_user_username_opts', '2024-03-19 10:15:54.002209'),
(10, 'auth', '0005_alter_user_last_login_null', '2024-03-19 10:15:54.058623'),
(11, 'auth', '0006_require_contenttypes_0002', '2024-03-19 10:15:54.062977'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2024-03-19 10:15:54.071598'),
(13, 'auth', '0008_alter_user_username_max_length', '2024-03-19 10:15:54.136640'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2024-03-19 10:15:54.189824'),
(15, 'auth', '0010_alter_group_name_max_length', '2024-03-19 10:15:54.210954'),
(16, 'auth', '0011_update_proxy_permissions', '2024-03-19 10:15:54.219088'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2024-03-19 10:15:54.280103'),
(18, 'myadmin', '0001_initial', '2024-03-19 10:15:54.306238'),
(19, 'sessions', '0001_initial', '2024-03-19 10:15:54.334514'),
(20, 'myadmin', '0002_customer', '2024-03-19 16:02:58.245968'),
(21, 'myadmin', '0003_customer_is_created', '2024-03-19 16:05:46.267289'),
(22, 'myadmin', '0004_feedback', '2024-03-23 05:40:57.407720'),
(23, 'myadmin', '0005_inquiry', '2024-03-23 05:40:57.509064'),
(24, 'myadmin', '0006_remove_feedback_agency_id', '2024-03-23 05:40:57.609760'),
(25, 'ad_agency', '0001_initial', '2024-03-23 13:37:29.797534'),
(26, 'ad_agency', '0002_adtype_size', '2024-03-23 13:37:29.858263'),
(27, 'ad_agency', '0003_alter_adtype_logo', '2024-03-23 13:37:29.869401'),
(28, 'ad_agency', '0004_alter_adtype_logo', '2024-03-23 13:37:29.953816'),
(29, 'ad_agency', '0005_adtype_mode', '2024-03-23 13:37:29.968727'),
(30, 'ad_agency', '0006_adtype_agency_id', '2024-03-23 13:37:30.037986'),
(31, 'myadmin', '0007_order', '2024-03-23 17:12:03.558720'),
(32, 'myadmin', '0008_remove_inquiry_agency_id_inquiry_user_object', '2024-03-24 09:41:35.247778'),
(33, 'ad_agency', '0007_ad_category', '2024-03-24 11:19:39.984792'),
(34, 'ad_agency', '0008_adtype_category', '2024-03-24 11:20:46.966233'),
(35, 'ad_agency', '0009_remove_adtype_category_delete_ad_category', '2024-03-24 11:44:42.440125'),
(36, 'myadmin', '0009_ad_category', '2024-03-24 11:45:10.026557'),
(37, 'ad_agency', '0010_adtype_category', '2024-03-24 11:45:31.414715'),
(38, 'ad_agency', '0011_alter_adtype_description', '2024-03-25 04:47:07.648609'),
(39, 'myadmin', '0010_customize_size', '2024-03-25 12:26:51.465339'),
(40, 'myadmin', '0011_customize_size_agency', '2024-03-29 09:50:32.937240'),
(41, 'myadmin', '0012_state_city', '2024-03-29 09:50:33.003195'),
(42, 'myadmin', '0013_delete_city_delete_state', '2024-03-29 09:50:33.022384'),
(43, 'myadmin', '0014_state_city', '2024-03-29 09:53:19.000253'),
(44, 'myadmin', '0015_order_cancel_reason_order_is_canceled', '2024-04-05 03:05:44.308705');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('58s5vibmeq0a2lck8nd7ackpkr66nmpp', '.eJyrVsoszslPz8xTsiopKk3VUUpMT81LrozPS8xNVbJSCk7MS0ktzlCCi2emKFkZmugopeYmZuYAFRRDFDikg_h6yfm5SrUAvB8cnA:1rp32n:VfRLfhRJxJC7F6ST1xRPcitVI-mkv8CUh4NzZirEYDY', '2024-04-09 09:24:33.740653'),
('5bdmeujc6de22ivcfevh58flm353l84t', '.eJwtyjEKgDAMQNG7ZC5CB0E7OTt5A4kaazRpwdpJvLsVHB__3zDndEWlc-QFnDWwBlQCB30WBgPyc8CLpJgUWYr3ko-s04aB67axnf9CNUctEyeJngO4FSXR8wKqaCHx:1roHrv:SINquCzAoIAGQWh01W9KnCj0UCSbZQh-TJ47xH1pCmk', '2024-04-07 07:02:11.274679'),
('5lg8cqq75grkiuhl60vakbm2xnu3hcpp', '.eJwtyrEKgCAQgOF3uVkCh6Ccmpt6gzC77OpOIXWK3j2Dxo__v8GVlKPgNdMKRivYghUEA2NhAgX8c7IZuRrFElcfNZ9Flt0GavtOD_4LjYtSJ0ocPQUw-Sr4vIkYIaY:1roFmS:LyTFAAuXHIV28A6dLH-cfwsR8aqZ72ON5IKgUFHfsDs', '2024-04-07 04:48:24.693370'),
('5uhjo6c9cq4s2jfiazm8335okjr0mw2w', '.eJxVjEEOgyAQRe_CuiGiItBl957BDMxMoa2YiK6a3r2SuGi3_73_3mKCfYvTXmidEoqraMXld_MQnpQrwAfk-yLDkrc1eVkVedIixwXpdTvdv0CEEo-319h2jljrfgiqN4N1YDk0ltGooL2zB-deDd4oQiYibgxq04HqmK07ojWXYaZai_ucxOcLVWk-ug:1rrYnO:ms2h-tqbLc3vvy2mdMcs8jFIYpXlGcXXYwRZMt3W9aA', '2024-04-16 07:43:02.145174'),
('5w6rw8sjyopi5c8kb36f4cwp8resrwoz', '.eJxVjDsOwyAQBe9CHaEYWDAp0_sMaPlsbMcByTZVlLvHSC6S9s28eTOHdR9d3dLqpshuTLLL7-YxPFNuIM6YH4WHkvd18rwp_KQbH0pMy_10_wIjbuPxVmiwt7EXiEBXKShZCejJ2B6M1MEKDVoqI6IlIOOlB1JWpa7ThkRo0ZbL-EpHba7LxD5f-yg9mw:1rsi7e:dBeUBvdlNxvthDZj_ccTOVs9-EfaMltqWiD-LeF86QM', '2024-04-19 11:52:42.746454'),
('5yctz1lkczq0ze6rgs0zkzlzrb2u6rt1', '.eJxNjrsOwjAMRX-l8hwhNRJLJoSYWOAPKtO6xSIvJSlQEP-OgzowHp97df2Gfs4lOEodD2BaBaNHR2DgOFsGBXbFMxaywuSQrfDA9wUvV8w3SrupHjd9cBLgbMPEHkxJMynI_Kp1_dTiIk7kg2C7FXJhqOo0jpY9NZ4eOWKkJKrm-qVbtw91q9nXMfyzv4f15wuk5kBV:1ro4MC:Nk2XELx7B7Lfn8MIyp8FVZErDu6sYQl4ryjpw6egk70', '2024-04-06 16:36:32.657945'),
('7cim8r9ybned6o3ohua9fljh9v1dm0n2', '.eJyrVsoszslPz8xTsiopKk3VUUpMT81LrozPS8xNVbJSci_NSixKLFEITsxNTM5ILFKCK8hMUbIyNNZRSs1NzMwBqkyHqCyGKnRIB4nrJefnKtUCAO0pIys:1roOwd:4dj3Qg4pnxDkbd-UzrK-pijGKpEVju-sXAowJJuZWMw', '2024-04-07 14:35:31.507774'),
('9wkjqzk15mfydpow0ibpaua93v7a72qq', '.eJyrVsoszslPz8xTsiopKk3VUUpMT81LrozPS8xNVbJScsksq0xUcMpILM5OLFKCy2amKFkZGukopeYmZuYAlaWAlCWBVKUWOaSDBPWS83OVagEUTiDE:1rq8ui:BaTFtgSWJhgETHqMIXdzo8z_GPF-0Pb26Ru31unEDFs', '2024-04-12 09:52:44.021323'),
('bj0i8mqumnx7eqwo82c7msihv6zhszo7', '.eJyrVsoszslPz8xTsiopKk3VUUpMT81LrozPS8xNVbJSci_NSixKLFEITsxNTM5ILFKCK8hMUbIyNNZRSs1NzMwBqkyHqCyGKnRIB4nrJefnKtUCAO0pIys:1ro25k:VH4wmN8Sk1VMgSA11pcnX03N5tUhRmsVoObDYZIusLI', '2024-04-06 14:11:24.522134'),
('cecwa5irb8pam92z2822ngxychqijvv6', '.eJwtyrEKgCAQgOF3uVkCh6Ccmpt6gzC77OpOIXWK3j2Dxo__v8GVlKPgNdMKRivYghUEA2NhAgX8c7IZuRrFElcfNZ9Flt0GavtOD_4LjYtSJ0ocPQUw-Sr4vIkYIaY:1rnuCf:MDKTmHuWY8r1gRSDyqNsj-gEc4bspnc2FyvcWyl5K38', '2024-04-06 05:46:01.854255'),
('fk7rfsvw173vrpv8kgzhx4nt001yhz1j', '.eJyrVsoszslPz8xTsiopKk3VUUpMT81LrozPS8xNVbJSci_NSixKLFEITsxNTM5ILFKCK8hMUbIyNNZRSs1NzMwBqkyHqCyGKnRIB4nrJefnKtUCAO0pIys:1rp5mx:66WpAuZjRf3UzvKzqIQEJ1Bc0a0NcKQXox-PfH30-t4', '2024-04-09 12:20:23.492547'),
('i06c3lezexixmatiqotwfqynhcfd7dhk', '.eJyrVsoszslPz8xTsiopKk3VUUpMT81LrozPS8xNVbJS8sxLyUzMU3CtKChKLS5WgktnpihZGZrqKKXmJmbmANVlgtWlQpQ5pINE9ZLzc5VqAWJ9Ics:1roe7w:NwsP511Sx6E1wLN1wcD55Go29vdWfphKV8kRPEy_92k', '2024-04-08 06:48:12.210910'),
('ir9vonkuuduw3qvq8hurqjic4pbejxas', '.eJyrVsoszslPz8xTsiopKk3VUUpMT81LrozPS8xNVbJSCk7MS0ktzlCCi2emKFkZmugopeYmZuYAFRRDFDikg_h6yfm5SrUAvB8cnA:1rqZDD:c0OpftZpnFdRg3QuzGOR37TKmMJYqRdL4TQRVyDiGyQ', '2024-04-13 13:57:35.452026'),
('jplirtumcj5r3121m4jdag9x32s31wrb', '.eJyrVsoszslPz8xTskpLzClO1VFKLi0uyc9NLYrPTFGyMtRRSstLzE1VslLyKs3JVNJRyoFyAxJLUnOA_NTcxMwcIL84MS8ltTjDIR3E10vOzwXKJaan5iVXxkN1BENUIMTBFpjUAgBjdCva:1ro779:bu5NKGU_YXIqoY6FA6I4WEDR71aVB2sBe0YXCUYn8z4', '2024-04-06 19:33:11.888776'),
('l2goah6g5bq4uklk5co8ub2dtktu27pw', '.eJwtjksOwjAMBa-CvK5QU6gEWbFmAzdAIXWLwfkoacRP3B0HsRzNPMtvsCXPwWE60QC6b2D0xiFo2BcmaID_eDQzsjA6Qyx8FX0r7nwxnvrtRu2mKpY2OIkoc5jIg55TwQYyveqJ7tGJi2ZCHwSVgAtDNYdxZPK48HjP0URMompmn7-v1Fpmiaykq7b9fAHQijoV:1rqa5i:KTeI9Ma7vMX9Zu4K-RKTypNeE3i7peoZYti7UNiDJXE', '2024-04-13 14:53:54.956965'),
('mztl1bp4jf9cthqn000uw4irhye5982p', '.eJyrVkouLS7Jz00tis9MUbIy1FFKy0vMTVWyUvIqzclU0lHKgXIDEktSc4D81NzEzBwgPwsonV2am5SRmJdpauiQDhLWS87PBSrJLM7JT8_MU7IqKSpNrQUATXQhNQ:1rmp4K:2kT2wmKnaDnTTvbpJe4NsUPhn1eGtwqR7eDOy-Wziuw', '2024-04-03 06:04:56.035328'),
('pzp7q8vy2509xds7oao00dsrpomzxyng', '.eJxVjE0OgjAYBe_StWnaUqi6dM8ZyPeHoNImFFbGu9smLHT7Zt681QD7Ng17lnWYWV2VVaffDYGeEivgB8R70pTits6oq6IPmnWfWF63w_0LTJCn8gYiQgi-wYZN2xnG8SLGGec9jw0EY22gULh1Z-eBscidkAvA3DqEEq25CIuU2iKyqc8XI-o-XQ:1roHWg:SL_8GnuGsSOoqaCWebhEkFB7JWF_-Y-7xgoRv_L6H3c', '2024-04-07 06:40:14.521649'),
('qsezc6fvg0tj2t622xb2ib45uzbtqrqg', '.eJxFkN1u2zAMhV9FMHIXI3Ud_zXAgBW9SIotGdDMG3pVMJZiK5VEQZLjusPefRSGrbrjdw4pHv5Kzga0SDbJXoiQpIn6V4LpHSo5A0GhQSqCmjz6v5AXn_sorDrUZLIDmth5d9c0dV1VZUkQOHfC-1viDzdllqdPoK9SKWA7Ifsh-JShtSt2hDCDZqfR9Aonolu0oFg34PTKArJWA7tKPsygYAbmEPjqY3xO4w9iYo-GS2APqNDMKfPgZCCv8NHqA4S43na8gIMYtZNhJnA_aMHhBJzQu7Qd8mhbN_m6zAhhsMmmqPOaEoL3EzpOsj298nP-4gfIy2pRZfEtjtV6X8MXf2zXj42V908_Ls87u-hHdTFj3eq2BZMdDsdnfyOb6-lt116L5X6L-XL_0-H8fdl8imuNPqAW7kXSR1WaSK-wlybZBDcKyiHf437FWxFvDr0wSOUtFUEGFaWvoqfTHTDITsQbkaWbP5LTrTV0AzjS9N-w385nJY1gRkzeghVRsi62b8os-_0HQXyweA:1rq9Vq:EU1TK7wH7KcldeeyaxnKqFLpimRKUqwdkFiGkM2zAUM', '2024-04-12 10:31:06.505464'),
('s6n5z07mmaaif1y7cpoao1il32lnqk51', '.eJwtybEOQDAQBuB3-edGYpDQyWzyBlIcjrs2oZ3Eu6vE-OW7wZeElT1sPBMZTOmKQekceIYtDRbvlGDRJWEYyM_eRZJsUseSvec-ko6b81w1ddmuXxRTUDwvsB4hpg:1roHsG:T8q6yepEjyZzxem_JtInTDMd1JYmDnxsVqzt_om-IYY', '2024-04-07 07:02:32.088013'),
('ut2tqj598uaaxgg3277fdqb6odzo7ehx', '.eJwtzMsKwkAMheFXKVkXsYqoXYkbwY2CDyDpNG1j51Lmglbx3c2Ay58vOR9QKURnyN-5hboqobNoCGo4J81Qgv7nFSNpaTLIWvohPCbTDGh5s99Vhz7DQjkjRxy069lCHX2iEgK_88TqtRKbsCfrJCsJ49osl67TbKmw9AwTTuSFIked7ZjmBtVYuK4IA3oKYnlCzYKn9ECPsbihQSWa9z0r-Vtvl98fYR5IRQ:1rp32L:zhNT0x0ezVn3WyEinNPSicuv992HxLMWcIdJJGT1QaU', '2024-04-09 09:24:05.504922'),
('v7n1qfzppze26mqdexo10y3npn4vaxva', '.eJyrVsoszslPz8xTsiopKk3VUUpMT81LrozPS8xNVbJS8sjMSyktLknMUwjJzE0tVoLLZ6YoWRma6yil5iZm5gAVZsAUloDUOaSDhPWS83OVagGwyCKz:1rshaV:bYkQ28hxGI0lMfO6oByAvYDA9affaOqZInj0AoijJlE', '2024-04-19 11:18:27.905037'),
('ytbmm4yt5mr7dv8wpde3jxvo9sufrcm4', '.eJwtjTkOwjAQRa-CprYQCUECV9Q04QbIOBMz4E1exCbuzlhQPr2_vEHXXILDdKIJZCdg9sohSDhUSyDA_vGoClpmdIos85X1rbrzRXna7Lbd3jSx1MFxiLINhjzIkioKUAa9fv4O1gJiIs2Tw7ASkOnV1vtHz7XYgoGxY3BhamacZ0seFx7vOaqICT5fvCM6FQ:1rolVB:0Ucn1iQPyCV5nLzWquTEJ7tStI2Qs77z_vbrz9-Fppc', '2024-04-08 14:40:41.196942'),
('yyqdz64thq882z04td7jvf5og2pfsy9m', '.eJxVjDsOwyAQBe9CHaEYWDAp0_sMaPlsbMcByTZVlLvHSC6S9s28eTOHdR9d3dLqpshuTLLL7-YxPFNuIM6YH4WHkvd18rwp_KQbH0pMy_10_wIjbuPxVmiwt7EXiEBXKShZCejJ2B6M1MEKDVoqI6IlIOOlB1JWpa7ThkRo0ZbL-EpHba7LxD5f-yg9mw:1rsf1j:PGHNNQ5ko-ebb5AvTCyLyeqlqsSwJSKh_mxc9e5bkk0', '2024-04-19 08:34:23.149142'),
('zfvsk8ttv5yc9iik5dkzxkeuou65nnl2', '.eJyrVsoszslPz8xTsiopKk3VUUpMT81LrozPS8xNVbJSCk7MS0ktzlCCi2emKFkZmugopeYmZuYAFRRDFDikg_h6yfm5SrUAvB8cnA:1rpLiN:JIdMsTU2Ow3ZQOL4wMsjKD2ckGTuLYJmKKK2H_cpVRA', '2024-04-10 05:20:43.050286');

-- --------------------------------------------------------

--
-- Table structure for table `myadmin_ad_agency`
--

CREATE TABLE `myadmin_ad_agency` (
  `id` bigint(20) NOT NULL,
  `agency_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `contact` varchar(10) NOT NULL,
  `address` longtext NOT NULL,
  `e_year` date NOT NULL,
  `staff_member` int(11) NOT NULL,
  `image` varchar(250) DEFAULT NULL,
  `owner_name` varchar(50) NOT NULL,
  `gst_no` varchar(50) NOT NULL,
  `reg_no` varchar(50) NOT NULL,
  `reg_date` date NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `myadmin_ad_agency`
--

INSERT INTO `myadmin_ad_agency` (`id`, `agency_name`, `email`, `contact`, `address`, `e_year`, `staff_member`, `image`, `owner_name`, `gst_no`, `reg_no`, `reg_date`, `password`) VALUES
(12, 'Divya Bhaskar', 'divyabhasker@gmail.com', '7766889999', 'c-502, JK App.', '2024-03-23', 55, 'agencies/divyabhaskar_yybnaCq.jpeg', 'Ashish Patel', 'abcd12345', 'xyz123455', '2024-03-23', 'divyabhaskar1234'),
(13, 'Gujarat Samachar', 'gujaratsamachar@gmail.com', '8899887766', 'A-34, Anand Complx., Naroda', '2024-03-04', 33, 'agencies/gujaratsamachar_7Ug7kDX.jpeg', 'Akash shah', 'abcd12345', 'xyz123455', '2024-03-20', 'gujarat1234'),
(14, 'Sandesh', 'sandesh@gmail.com', '7788989888', 'D-99, GTR complx', '2024-03-29', 77, 'agencies/sandesh_VlQyqVP.jpeg', 'Ashish Patel', 'abcd12345', 'xyz123455', '2024-04-05', 'sandesh1234'),
(15, 'Indian Express', 'indianexpress@gmail.com', '9988787866', '80, Real Estate, Nr. Naroda road, SP ring road, Ahmedabad.', '2016-10-18', 66, 'agencies/indianexpress_KBEQg1G.jpeg', 'Gaurav Patel', 'abcd123456', 'xsdr123445', '2016-10-27', 'indianexpress1234'),
(16, 'The Times of India', 'thetimesofindia@gmail.com', '7766767688', 'C-09, JK Complex, Nikol, Ahmedabad.', '2021-07-22', 34, 'agencies/timesofindia_fclrRjX.jpeg', 'Suresh Patel', 'abcd1234', 'xyzs12345', '2021-08-03', 'thetimesofindia1234'),
(17, 'Hindustan Times', 'hindustantimes@gmail.com', '7766767688', '12, Kiran House, Naroda, Ahmedabad', '2018-11-22', 34, 'agencies/hindustantimes_WaljiOB.jpeg', 'Gopal Lakkad', 'abcd1234', 'xyzs12345', '2018-11-26', 'hindustantimes1234'),
(18, 'Gujarat Today', 'gujarattoday@gmail.com', '8877665544', '100, Yogi Bhavan, Narol, Ahmedabad.', '2013-06-11', 66, 'agencies/gujarattoday_gWmDfPt.jpeg', 'Umakant Patel', 'abcd12345', 'xyz1234', '2013-11-14', 'gujarattoday1234'),
(19, 'Economic Times', 'economictimes@gmail.com', '7788998899', '44, LJ recides, SG highway, Ahmedabad.', '2018-01-01', 44, 'agencies/economic_times.jpeg', 'Harsh Patel', 'abcd1234', 'xyz12345', '2018-01-10', 'economictimes1234'),
(20, 'ogilvy', 'aogilvy@gmail.com', '1234567812', 'andheri east , mumbai', '1996-08-21', 5000, 'agencies/ogilvy_BC6BAal.jpg', 'rajesh', '22AAAAA0000A1Z5', '123', '2016-06-08', '1234');

-- --------------------------------------------------------

--
-- Table structure for table `myadmin_ad_category`
--

CREATE TABLE `myadmin_ad_category` (
  `id` bigint(20) NOT NULL,
  `category_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `myadmin_ad_category`
--

INSERT INTO `myadmin_ad_category` (`id`, `category_name`) VALUES
(1, 'Company'),
(2, 'Shares'),
(3, 'Property'),
(4, 'Notice'),
(5, 'Personal ads');

-- --------------------------------------------------------

--
-- Table structure for table `myadmin_city`
--

CREATE TABLE `myadmin_city` (
  `id` bigint(20) NOT NULL,
  `city_name` varchar(50) NOT NULL,
  `state_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `myadmin_city`
--

INSERT INTO `myadmin_city` (`id`, `city_name`, `state_id`) VALUES
(1, 'Ahmedabad', 1),
(2, 'Surat', 1),
(3, 'Baroda', 1),
(4, 'Gandhinagar', 1),
(5, 'Vapi', 1),
(6, 'Mumbai', 2),
(7, 'Pune', 2),
(8, 'jaypur', 3);

-- --------------------------------------------------------

--
-- Table structure for table `myadmin_customer`
--

CREATE TABLE `myadmin_customer` (
  `id` bigint(20) NOT NULL,
  `firstname` varchar(50) NOT NULL,
  `lastname` varchar(50) NOT NULL,
  `email` varchar(60) NOT NULL,
  `phone` varchar(10) NOT NULL,
  `address1` longtext NOT NULL,
  `address2` longtext NOT NULL,
  `city` varchar(40) NOT NULL,
  `state` varchar(40) NOT NULL,
  `zipcode` varchar(6) NOT NULL,
  `password` varchar(255) NOT NULL,
  `is_created` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `myadmin_customer`
--

INSERT INTO `myadmin_customer` (`id`, `firstname`, `lastname`, `email`, `phone`, `address1`, `address2`, `city`, `state`, `zipcode`, `password`, `is_created`) VALUES
(5, 'Juli', 'Patel', 'julikumbhani5981@gmail.com', '8899776655', 'A-104, Narnarayana Soc.', 'Nr. Khodiyar temple, Nikol.', 'Gujarat', 'Gujarat', '382350', 'pbkdf2_sha256$600000$hDoGup6TEOjGrxum14WKXE$ZYmuk7qG2xqaDBbvsc9ErFfxjSMFD6Kuqd5Q0P1MGQk=', '2024-03-29 15:46:35.463845'),
(6, 'Meet', 'Mangroliya', 'meetmangroliya24@gmail.com', '9988776655', 'C/502,Ramvilla Heights, opp. Satyam bunglows, Gopal chowk to Uma vidhyalaya road.', 'New India Colony, sarita res.', 'Ahmedabad', 'Gujarat', '382350', 'pbkdf2_sha256$600000$S63M7aKsSU3I8piARVjYHp$guljnu7UmUUan0NNSYs/i8vbxHUv4+MGo2+MWroyT+8=', '2024-03-29 15:48:46.759785'),
(9, 'Bhumi', 'patel', 'bhumipatel2108@gmail.com', '8799181566', 'a-104', 'kanchanmahal apartment , commerce six road', 'Ahmedabad', 'Gujarat', '382240', 'pbkdf2_sha256$720000$0DaATgAAQNV2gZc13mCwI0$rKqXd6zae6uTwpD0uxbc49m9b87reT+gpbkO9nmGDrI=', '2024-04-05 16:19:44.069271');

-- --------------------------------------------------------

--
-- Table structure for table `myadmin_customize_size`
--

CREATE TABLE `myadmin_customize_size` (
  `id` bigint(20) NOT NULL,
  `size` varchar(10) NOT NULL,
  `price` int(11) NOT NULL,
  `agency_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `myadmin_customize_size`
--

INSERT INTO `myadmin_customize_size` (`id`, `size`, `price`, `agency_id`) VALUES
(1, '2x2', 370, 12),
(2, '3x3', 400, 12),
(3, '4x4', 490, 12),
(4, '5x5', 500, 12),
(5, '6x6', 550, 12),
(6, '2x3', 400, 12),
(7, '2x4', 600, 12),
(8, '2x5', 600, 12),
(9, '3x4', 570, 12),
(10, '3x6', 780, 12),
(11, '4x2', 460, 12),
(12, '4x3', 500, 12),
(13, '4x6', 790, 12),
(14, '2x2', 350, 13),
(15, '3x3', 450, 13),
(16, '4x4', 500, 13),
(17, '5x5', 530, 13),
(18, '6x6', 530, 13),
(19, '2x3', 450, 13),
(20, '2x4', 500, 13),
(21, '2x5', 560, 13),
(22, '3x4', 600, 13),
(23, '3x6', 800, 13),
(24, '4x2', 440, 13),
(25, '4x3', 540, 13),
(26, '4x6', 800, 13),
(27, '2x2', 400, 14),
(28, '3x3', 500, 14),
(29, '4x4', 550, 14),
(30, '5x5', 580, 14),
(31, '6x6', 550, 14),
(32, '2x3', 470, 14),
(33, '2x4', 530, 14),
(34, '2x5', 590, 14),
(35, '3x4', 640, 14),
(36, '3x6', 830, 14),
(37, '4x2', 480, 14),
(38, '4x3', 570, 14),
(39, '4x6', 830, 14),
(40, '2x2', 420, 15),
(41, '3x3', 460, 15),
(42, '4x4', 510, 15),
(43, '5x5', 530, 15),
(44, '6x6', 540, 15),
(45, '2x3', 450, 15),
(46, '2x4', 500, 15),
(47, '2x5', 600, 15),
(48, '3x4', 600, 15),
(49, '3x6', 800, 15),
(50, '4x2', 500, 15),
(51, '4x3', 600, 15),
(52, '4x6', 800, 15),
(53, '2x2', 400, 16),
(54, '3x3', 420, 16),
(55, '4x4', 500, 16),
(56, '5x5', 500, 16),
(57, '6x6', 520, 16),
(58, '2x3', 400, 16),
(59, '2x4', 560, 16),
(60, '2x5', 600, 16),
(61, '3x4', 680, 16),
(62, '3x6', 700, 16),
(63, '4x2', 450, 16),
(64, '4x3', 670, 16),
(65, '4x6', 790, 16),
(66, '2x2', 500, 17),
(67, '3x3', 520, 17),
(68, '4x4', 600, 17),
(69, '5x5', 600, 17),
(70, '6x6', 420, 17),
(71, '2x3', 560, 17),
(72, '2x4', 460, 17),
(73, '2x5', 560, 17),
(74, '3x4', 780, 17),
(75, '3x6', 800, 17),
(76, '4x2', 650, 17),
(77, '4x3', 760, 17),
(78, '4x6', 690, 17),
(79, '2x2', 500, 18),
(80, '3x3', 520, 18),
(81, '4x4', 650, 18),
(82, '5x5', 600, 18),
(83, '6x6', 400, 18),
(84, '2x3', 500, 18),
(85, '2x4', 440, 18),
(86, '2x5', 550, 18),
(87, '3x4', 730, 18),
(88, '3x6', 830, 18),
(89, '4x2', 630, 18),
(90, '4x3', 760, 18),
(91, '4x6', 690, 18),
(92, '2x2', 500, 19),
(93, '3x3', 520, 19),
(94, '4x4', 650, 19),
(95, '5x5', 600, 19),
(96, '6x6', 400, 19),
(97, '2x3', 500, 19),
(98, '2x4', 440, 19),
(99, '2x5', 550, 19),
(100, '3x4', 730, 19),
(101, '3x6', 830, 19),
(102, '4x2', 630, 19),
(103, '4x3', 760, 19),
(104, '4x6', 690, 19),
(105, '5*6', 750, 14);

-- --------------------------------------------------------

--
-- Table structure for table `myadmin_feedback`
--

CREATE TABLE `myadmin_feedback` (
  `id` bigint(20) NOT NULL,
  `message` longtext NOT NULL,
  `rating` int(11) NOT NULL,
  `feedback_date` datetime(6) NOT NULL,
  `user_id_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `myadmin_feedback`
--

INSERT INTO `myadmin_feedback` (`id`, `message`, `rating`, `feedback_date`, `user_id_id`) VALUES
(4, 'wow!', 5, '2024-04-05 16:51:06.945506', 9);

-- --------------------------------------------------------

--
-- Table structure for table `myadmin_inquiry`
--

CREATE TABLE `myadmin_inquiry` (
  `id` bigint(20) NOT NULL,
  `name` varchar(50) NOT NULL,
  `email` varchar(60) NOT NULL,
  `contact` varchar(10) NOT NULL,
  `message` longtext NOT NULL,
  `inquiry_date` datetime(6) NOT NULL,
  `User_object_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `myadmin_inquiry`
--

INSERT INTO `myadmin_inquiry` (`id`, `name`, `email`, `contact`, `message`, `inquiry_date`, `User_object_id`) VALUES
(10, 'Bhumi patel', 'bhumipatel2108@gmail.com', '8799181566', 'how to connect direct to the agency.', '2024-04-05 16:52:43.868532', 9),
(11, 'bhumi', 'bhumipatel2108@gmail.com', '1234567812', 'message for a legal notice', '2024-04-05 17:24:17.136382', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `myadmin_order`
--

CREATE TABLE `myadmin_order` (
  `id` bigint(20) NOT NULL,
  `size` varchar(100) NOT NULL,
  `page_no` int(11) NOT NULL,
  `mode` varchar(100) NOT NULL,
  `publish_date` date NOT NULL,
  `date` date NOT NULL,
  `subject` varchar(100) NOT NULL,
  `description` longtext NOT NULL,
  `image` varchar(255) NOT NULL,
  `price` decimal(9,2) NOT NULL,
  `ad_agency_id` bigint(20) NOT NULL,
  `customers_id` bigint(20) NOT NULL,
  `cancel_reason` longtext NOT NULL,
  `is_canceled` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `myadmin_order`
--

INSERT INTO `myadmin_order` (`id`, `size`, `page_no`, `mode`, `publish_date`, `date`, `subject`, `description`, `image`, `price`, `ad_agency_id`, `customers_id`, `cancel_reason`, `is_canceled`) VALUES
(13, '4x4', 1, 'Offline newspaper', '2024-03-31', '2024-03-29', 'Notice', 'Notice for all employees', 'notice.jpeg', 500.00, 13, 6, '', 0),
(14, '2x2', 11, 'Online newspaper', '2024-04-03', '2024-03-30', 'Notice for company', 'TATA INDUSTRIES PVT LTD. Here is important notice for employees. All employees are informed that from tomorrow there will be inspection process in office so all employee should be there at time and should work properly. Thank You.', 'public notice.jpeg', 300.00, 14, 5, '', 0),
(17, '4x4', 10, 'Online newspaper', '2024-04-08', '2024-04-05', 'notice', 'this notice for right issues', 'Rights-Issue.jpg', 500.00, 17, 9, 'not post this ad in news', 1),
(18, '2x4', 9, 'Both', '2024-04-06', '2024-04-05', 'home seeling', 'for sell a home', 'home.jpg', 460.00, 17, 9, '', 0);

-- --------------------------------------------------------

--
-- Table structure for table `myadmin_state`
--

CREATE TABLE `myadmin_state` (
  `id` bigint(20) NOT NULL,
  `state_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `myadmin_state`
--

INSERT INTO `myadmin_state` (`id`, `state_name`) VALUES
(1, 'Gujarat'),
(2, 'Maharastra'),
(3, 'rajasthan');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `ad_agency_adtype`
--
ALTER TABLE `ad_agency_adtype`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ad_agency_adtype_agency_id_id_56c7c5a6_fk_myadmin_ad_agency_id` (`agency_id_id`),
  ADD KEY `ad_agency_adtype_category_id_9a1957c0_fk_myadmin_ad_category_id` (`category_id`);

--
-- Indexes for table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indexes for table `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indexes for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indexes for table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indexes for table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indexes for table `myadmin_ad_agency`
--
ALTER TABLE `myadmin_ad_agency`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `myadmin_ad_category`
--
ALTER TABLE `myadmin_ad_category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `myadmin_city`
--
ALTER TABLE `myadmin_city`
  ADD PRIMARY KEY (`id`),
  ADD KEY `myadmin_city_state_id_2db474ce_fk_myadmin_state_id` (`state_id`);

--
-- Indexes for table `myadmin_customer`
--
ALTER TABLE `myadmin_customer`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `myadmin_customize_size`
--
ALTER TABLE `myadmin_customize_size`
  ADD PRIMARY KEY (`id`),
  ADD KEY `myadmin_customize_si_agency_id_04e70919_fk_myadmin_a` (`agency_id`);

--
-- Indexes for table `myadmin_feedback`
--
ALTER TABLE `myadmin_feedback`
  ADD PRIMARY KEY (`id`),
  ADD KEY `myadmin_feedback_user_id_id_883e01f8_fk_myadmin_customer_id` (`user_id_id`);

--
-- Indexes for table `myadmin_inquiry`
--
ALTER TABLE `myadmin_inquiry`
  ADD PRIMARY KEY (`id`),
  ADD KEY `myadmin_inquiry_User_object_id_f0e2b790_fk_myadmin_customer_id` (`User_object_id`);

--
-- Indexes for table `myadmin_order`
--
ALTER TABLE `myadmin_order`
  ADD PRIMARY KEY (`id`),
  ADD KEY `myadmin_order_ad_agency_id_bba94647_fk_myadmin_ad_agency_id` (`ad_agency_id`),
  ADD KEY `myadmin_order_customers_id_df81e380_fk_myadmin_customer_id` (`customers_id`);

--
-- Indexes for table `myadmin_state`
--
ALTER TABLE `myadmin_state`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `ad_agency_adtype`
--
ALTER TABLE `ad_agency_adtype`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=282;

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=69;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `myadmin_ad_agency`
--
ALTER TABLE `myadmin_ad_agency`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `myadmin_ad_category`
--
ALTER TABLE `myadmin_ad_category`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `myadmin_city`
--
ALTER TABLE `myadmin_city`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `myadmin_customer`
--
ALTER TABLE `myadmin_customer`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `myadmin_customize_size`
--
ALTER TABLE `myadmin_customize_size`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=107;

--
-- AUTO_INCREMENT for table `myadmin_feedback`
--
ALTER TABLE `myadmin_feedback`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `myadmin_inquiry`
--
ALTER TABLE `myadmin_inquiry`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `myadmin_order`
--
ALTER TABLE `myadmin_order`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `myadmin_state`
--
ALTER TABLE `myadmin_state`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `ad_agency_adtype`
--
ALTER TABLE `ad_agency_adtype`
  ADD CONSTRAINT `ad_agency_adtype_agency_id_id_56c7c5a6_fk_myadmin_ad_agency_id` FOREIGN KEY (`agency_id_id`) REFERENCES `myadmin_ad_agency` (`id`),
  ADD CONSTRAINT `ad_agency_adtype_category_id_9a1957c0_fk_myadmin_ad_category_id` FOREIGN KEY (`category_id`) REFERENCES `myadmin_ad_category` (`id`);

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `myadmin_city`
--
ALTER TABLE `myadmin_city`
  ADD CONSTRAINT `myadmin_city_state_id_2db474ce_fk_myadmin_state_id` FOREIGN KEY (`state_id`) REFERENCES `myadmin_state` (`id`);

--
-- Constraints for table `myadmin_customize_size`
--
ALTER TABLE `myadmin_customize_size`
  ADD CONSTRAINT `myadmin_customize_si_agency_id_04e70919_fk_myadmin_a` FOREIGN KEY (`agency_id`) REFERENCES `myadmin_ad_agency` (`id`);

--
-- Constraints for table `myadmin_feedback`
--
ALTER TABLE `myadmin_feedback`
  ADD CONSTRAINT `myadmin_feedback_user_id_id_883e01f8_fk_myadmin_customer_id` FOREIGN KEY (`user_id_id`) REFERENCES `myadmin_customer` (`id`);

--
-- Constraints for table `myadmin_inquiry`
--
ALTER TABLE `myadmin_inquiry`
  ADD CONSTRAINT `myadmin_inquiry_User_object_id_f0e2b790_fk_myadmin_customer_id` FOREIGN KEY (`User_object_id`) REFERENCES `myadmin_customer` (`id`);

--
-- Constraints for table `myadmin_order`
--
ALTER TABLE `myadmin_order`
  ADD CONSTRAINT `myadmin_order_ad_agency_id_bba94647_fk_myadmin_ad_agency_id` FOREIGN KEY (`ad_agency_id`) REFERENCES `myadmin_ad_agency` (`id`),
  ADD CONSTRAINT `myadmin_order_customers_id_df81e380_fk_myadmin_customer_id` FOREIGN KEY (`customers_id`) REFERENCES `myadmin_customer` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
