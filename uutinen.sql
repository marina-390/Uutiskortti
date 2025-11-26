-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Nov 26, 2025 at 12:41 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `uutinen`
--

-- --------------------------------------------------------

--
-- Table structure for table `kategoria`
--

CREATE TABLE `kategoria` (
  `id` int(11) NOT NULL,
  `nimi` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kategoria`
--

INSERT INTO `kategoria` (`id`, `nimi`) VALUES
(1, 'Urheilu'),
(2, 'Talous'),
(3, 'Kotimaa');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `admin` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `admin`) VALUES
(1, 'admin', '$2y$10$h2Jbg0zMV/IPTzrZH/j59eo3m/lvxa8175A/liNIr/NxejlA8uxui', '1');

-- --------------------------------------------------------

--
-- Table structure for table `uutiset`
--

CREATE TABLE `uutiset` (
  `id` int(11) NOT NULL,
  `otsikko` varchar(255) NOT NULL,
  `teksti` varchar(5000) NOT NULL,
  `kuva` varchar(255) NOT NULL,
  `kategoria` int(11) NOT NULL COMMENT 'liitety kategoria tauluun',
  `toimittaja` int(11) NOT NULL COMMENT 'toimittajan numero taulusta'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `uutiset`
--

INSERT INTO `uutiset` (`id`, `otsikko`, `teksti`, `kuva`, `kategoria`, `toimittaja`) VALUES
(2, 'Yle on yhä Suomen luotetuin uutismedia', 'Yli 80 prosenttia suomalaisista luottaa Yleen uutismediana. Nuorten keskuudessa Tiktok kasvattaa osuuttaan uutislähteenä.', '73f.jpeg', 3, 1),
(3, 'Nyt kylmenee: pakkasta koko maassa', 'Tänään mitataan pakkaslukemia koko maassa, ja sää on monin paikoin aurinkoinen. Länsirannikolla saadaan paikallisia lumikuuroja.', '19f9.jpeg', 3, 1),
(4, 'Vinted ajautui vaikeuksiin Ranskassa – aikuisviihde soluttautui alustalle', 'Jotkut ovat myyneet uima-asuja mutta houkutelleet todellisuudessa Onlyfansiin.', '16c8.jpeg', 3, 1),
(5, 'Stubb ja Niinistö keräävät parhaat arvosanat ulkopolitiikasta', 'Stubbia arvostetaan erityisesti hänen kansainvälisten verkostojensa ja ulkopoliittisen johtajuutensa vuoksi.', '39-1.jpeg', 3, 1),
(6, 'Mikko Rantasen ruma taklaus kuumensi tunteita ', 'Dallasin Mikko Rantanen sai rumasta taklauksestaan suihkukomennuksen NY Islandersia vastaan.', '123.jpeg', 1, 1),
(11, 'Kuluvan talven pakkasennätys uusiksi', 'Lämpötilassa on suurta vaihtelua eri puolilla Suomea. Eteläisessä Suomessa ollaan tiistaina ylimmillään nollan tienoilla.', 'kuva.png', 3, 1),
(16, 'Optimoi treenisi – älä venyttele liikaa', 'Venyttely lisää nivelten liikkuvuutta, mutta liikkuvuutta voi lisätä muutenkin. ', 'HUdKniyuzT.avif', 1, 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `kategoria`
--
ALTER TABLE `kategoria`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `uutiset`
--
ALTER TABLE `uutiset`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kategoria` (`kategoria`),
  ADD KEY `toimittaja` (`toimittaja`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `kategoria`
--
ALTER TABLE `kategoria`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `uutiset`
--
ALTER TABLE `uutiset`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `uutiset`
--
ALTER TABLE `uutiset`
  ADD CONSTRAINT `uutiset_ibfk_1` FOREIGN KEY (`kategoria`) REFERENCES `kategoria` (`id`),
  ADD CONSTRAINT `uutiset_ibfk_2` FOREIGN KEY (`toimittaja`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
