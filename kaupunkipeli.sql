-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: 14.11.2025 klo 11:15
-- Palvelimen versio: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `kaupunkipeli`
--

-- --------------------------------------------------------

--
-- Rakenne taululle `capitals`
--

CREATE TABLE `capitals` (
  `id` int(11) NOT NULL,
  `country` varchar(255) NOT NULL,
  `capital` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Vedos taulusta `capitals`
--

INSERT INTO `capitals` (`id`, `country`, `capital`) VALUES
(1, 'Japani', 'Tokio'),
(2, 'Ranska', 'Pariisi'),
(3, 'Kiina', 'Peking'),
(4, 'Thaimaa', 'Bangkok'),
(5, 'Belgia', 'Bryssel'),
(6, 'Saksa', 'Berliini'),
(7, 'Italia', 'Rooma'),
(8, 'Espanja', 'Madrid'),
(9, 'Turkki', 'Ankara'),
(10, 'Egypti', 'Kairo');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `capitals`
--
ALTER TABLE `capitals`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `capitals`
--
ALTER TABLE `capitals`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
