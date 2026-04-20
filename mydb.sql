-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Generation Time: Apr 20, 2026 at 09:51 PM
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
-- Database: `mydb`
--

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email_or_phone` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `full_name`, `email_or_phone`, `password`, `created_at`) VALUES
(1, 'salhi', 'abdeh@gmail.com', '$2y$10$x66atB.c2BnGsBUPMoOuquvP4kgPCVlZrJBcN7fY37gF1FolpbeGe', '2026-04-19 21:41:46'),
(2, 'salhi', '0666258890', '$2y$10$qOjxXgVwtNgtv833v49AseaG0wS6xPIUI7esgGAQCPrAN.KL6UPkO', '2026-04-19 21:42:35'),
(9, 'adbdd', 'salhi@gmail.com', '$2y$10$aoHgnu2HP/ELxGDix8tTeuqJ/7r6neHTs6h6nBT6Ir.4wYkSAW0X2', '2026-04-19 21:51:24'),
(10, 'asaad', '08', '$2y$10$FXPvWJoxxMLZbclP15os1uMTuNNyg9PcM6yUjJjhKLHuJ5rzTHKt6', '2026-04-19 21:56:20'),
(11, 'salhi', 'absdddeh@gmail.com', '$2y$10$45JEsK4LC8KG0nsiqqGCjOVmZF59Z1C5HVFCsMO5GWIBqbUKc7w1e', '2026-04-20 19:20:46'),
(13, 'salhi', 'sahhlhi@gmail.com', '$2y$10$VU.am2s7ti0OrbGq8sF9HOVdFZr/Jn2xFGvjKIYnB.KMd1oYO9gza', '2026-04-20 19:22:38');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email_or_phone` (`email_or_phone`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
