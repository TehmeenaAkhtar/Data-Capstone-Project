-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 19, 2024 at 11:42 AM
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
-- Database: `library_management_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `authors`
--

CREATE TABLE `authors` (
  `author_id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `country` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `authors`
--

INSERT INTO `authors` (`author_id`, `name`, `country`) VALUES
(1, 'Abdul Hameed', 'Pakistan'),
(2, 'Bano Qudsia', 'Pakistan'),
(3, 'Faiz Ahmed Faiz', 'Pakistan'),
(4, 'Agah Efendi', 'Turkey'),
(5, 'Sudha Murthy', 'India'),
(6, 'J.R.R. Tolkien', 'UK'),
(7, 'George Orwell', 'UK'),
(8, 'J.K. Rowling', 'UK'),
(9, 'Gabriel García Márquez', 'Colombia'),
(10, 'Haruki Murakami', 'Japan'),
(11, 'Jane Austen', 'UK'),
(12, 'F. Scott Fitzgerald', 'United States'),
(13, 'Leo Tolstoy', 'Russia'),
(14, 'Mark Twain', 'United States'),
(15, 'Chinua Achebe', 'Nigeria');

-- --------------------------------------------------------

--
-- Table structure for table `books`
--

CREATE TABLE `books` (
  `book_id` int(11) NOT NULL,
  `title` varchar(200) DEFAULT NULL,
  `genre` varchar(50) DEFAULT NULL,
  `pages` int(11) DEFAULT NULL,
  `author_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `books`
--

INSERT INTO `books` (`book_id`, `title`, `genre`, `pages`, `author_id`) VALUES
(101, 'Urdu ka Sheher Lahore', 'Travelogues', 225, 1),
(102, 'Raja Gidh', 'Spirituality', 284, 2),
(103, 'Nuskha-Hai-Wafa', 'Poetry', 487, 3),
(104, 'Araba Sevdası', 'Social Commentary', 200, 4),
(105, 'Wise and Otherwise', 'Childrens Literature', 232, 5),
(106, 'The Lord of the Rings', 'High Fantasy', 1200, 6),
(108, 'Harry Potter', 'Fantasy', 223, 8),
(109, 'One Hundred Years of Solitude', 'Magic Realism', 417, 9),
(110, 'Norwegian Wood', 'Romance', 296, 10),
(111, 'Pride and Prejudice', 'Classic', 279, 11),
(112, 'The Great Gatsby', 'Tragedy', 180, 12),
(113, 'War and Peace', 'Historical Fiction', 1225, 13),
(114, 'The Adventures of Huckleberry Finn', 'Adventure', 366, 14),
(115, 'Things Fall Apart', 'Historical Fiction', 209, 15);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `authors`
--
ALTER TABLE `authors`
  ADD PRIMARY KEY (`author_id`);

--
-- Indexes for table `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`book_id`),
  ADD KEY `author_id` (`author_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `books`
--
ALTER TABLE `books`
  MODIFY `book_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=117;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `books`
--
ALTER TABLE `books`
  ADD CONSTRAINT `books_ibfk_1` FOREIGN KEY (`author_id`) REFERENCES `authors` (`author_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
