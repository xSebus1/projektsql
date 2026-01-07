-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sty 07, 2026 at 02:41 PM
-- Wersja serwera: 10.4.32-MariaDB
-- Wersja PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `swiat`
--

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `góry`
--

CREATE TABLE `góry` (
  `id` int(11) NOT NULL,
  `nazwa` varchar(80) DEFAULT NULL,
  `najwiekszy_punkt_w_m` int(5) DEFAULT NULL,
  `ile_os_osiagnelo_szczyt` int(5) DEFAULT NULL,
  `pierwsza_osoba_która_osiagneła_szczyt` text DEFAULT NULL,
  `pochodzenie_pierwszej_os_która_osiągneła_szczyt` tinytext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `góry`
--

INSERT INTO `góry` (`id`, `nazwa`, `najwiekszy_punkt_w_m`, `ile_os_osiagnelo_szczyt`, `pierwsza_osoba_która_osiagneła_szczyt`, `pochodzenie_pierwszej_os_która_osiągneła_szczyt`) VALUES
(1, 'Mount Arken', 4120, 584, 'Elias Thorn', 'Norwegia'),
(2, 'Szczyt Solarny', 2987, 1120, 'Marta Lewen', 'Polska'),
(3, 'Góra Venturis', 5210, 342, 'Hiro Tanaka', 'Japonia'),
(4, 'Peak Dravon', 3890, 760, 'Victor Dravos', 'Rumunia'),
(5, 'Monte Celestia', 4475, 980, 'Lucia Ferraro', 'Włochy'),
(6, 'Góra Północna', 3102, 1540, 'Erik Holm', 'Szwecja'),
(7, 'Mount Serpent', 5621, 215, 'Aisha Rahim', 'Pakistan'),
(8, 'Szczyt Księżycowy', 2714, 1890, 'Daniel Moore', 'Kanada'),
(9, 'Góra Eldoria', 4933, 430, 'Sofia Mendes', 'Portugalia'),
(10, 'Peak Horizon', 3550, 1320, 'Liam Carter', 'USA');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `kontynenty`
--

CREATE TABLE `kontynenty` (
  `id` int(11) NOT NULL,
  `nazwa` varchar(25) DEFAULT NULL,
  `ludnosc` bigint(12) DEFAULT NULL,
  `najwiekszy_kraj` varchar(50) DEFAULT NULL,
  `wielkosc_w_km²` float DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kontynenty`
--

INSERT INTO `kontynenty` (`id`, `nazwa`, `ludnosc`, `najwiekszy_kraj`, `wielkosc_w_km²`) VALUES
(1, 'Europa', 746000000, 'Rosja', 10180000),
(2, 'Azja', 4600000000, 'Rosja', 44579000),
(3, 'Afryka', 1380000000, 'Algieria', 30370000),
(4, 'Ameryka Północna', 600000000, 'Kanada', 24709000),
(5, 'Ameryka Południowa', 430000000, 'Brazylia', 17840000),
(6, 'Australia i Oceania', 44000000, 'Australia', 8520000),
(7, 'Antarktyda', 1100, '—', 14000000),
(8, 'Bliski Wschód', 265000000, 'Arabia Saudyjska', 7200000),
(9, 'Europa Wschodnia', 295000000, 'Rosja', 19000000),
(10, 'Azja Południowa', 1900000000, 'Indie', 5100000);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `kraje`
--

CREATE TABLE `kraje` (
  `id` int(11) NOT NULL,
  `nazwa` varchar(50) DEFAULT NULL,
  `stolica` varchar(12) DEFAULT NULL,
  `waluta` varchar(20) DEFAULT NULL,
  `proc_bezrobocia` float DEFAULT NULL,
  `wielkosc_w_km²` float DEFAULT NULL,
  `dlg_granicy_w_km` int(5) DEFAULT NULL,
  `prezydent` varchar(80) DEFAULT NULL,
  `PKB` bigint(40) DEFAULT NULL,
  `pierwotna_nazwa_kraju` tinytext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kraje`
--

INSERT INTO `kraje` (`id`, `nazwa`, `stolica`, `waluta`, `proc_bezrobocia`, `wielkosc_w_km²`, `dlg_granicy_w_km`, `prezydent`, `PKB`, `pierwotna_nazwa_kraju`) VALUES
(1, 'Arkania', 'Velor', 'arkan', 5.2, 312000, 820, 'Lorian Vesk', 185000000000, 'Arkanum'),
(2, 'Belvaria', 'Sorn', 'belvar', 7.8, 145000, 430, 'Mira Telsin', 92000000000, 'Belvoria'),
(3, 'Nordlandia', 'Frost', 'nord', 4.1, 512300, 1200, 'Erik Halvors', 310000000000, 'Nordheim'),
(4, 'Solaria', 'Helion', 'sol', 6.5, 228900, 670, 'Celia Maren', 205000000000, 'Solis'),
(5, 'Venturia', 'Aeri', 'vent', 9.3, 189400, 540, 'Darius Venn', 76000000000, 'Venturum'),
(6, 'Lumaria', 'Lume', 'lum', 3.7, 98000, 210, 'Selene Arvos', 56000000000, 'Lumar'),
(7, 'Dravonia', 'Drav', 'drav', 11.4, 403500, 1500, 'Viktor Dravos', 134000000000, 'Dravosia'),
(8, 'Estoria', 'Esten', 'est', 8.1, 254600, 900, 'Helena Estor', 178000000000, 'Estorium'),
(9, 'Maridia', 'Maren', 'mar', 6, 167800, 480, 'Julian Marek', 99000000000, 'Maridor'),
(10, 'Teralis', 'Teral', 'ter', 5.9, 301200, 1020, 'Adrian Teral', 210000000000, 'Teralium');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `miasta`
--

CREATE TABLE `miasta` (
  `id` int(11) NOT NULL,
  `nazwa` varchar(50) DEFAULT NULL,
  `ilość_miesz` int(15) DEFAULT NULL,
  `powierzchnia_miasta_w_km²` float DEFAULT NULL,
  `kraj` varchar(20) DEFAULT NULL,
  `rok_uzyskania_praw_miasta` int(4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `miasta`
--

INSERT INTO `miasta` (`id`, `nazwa`, `ilość_miesz`, `powierzchnia_miasta_w_km²`, `kraj`, `rok_uzyskania_praw_miasta`) VALUES
(1, 'Luminaria', 152000, 84.5, 'Hiszpania', 1784),
(2, 'Nordhaven', 320000, 112.3, 'Norwegia', 1641),
(3, 'Brzeg Dolny', 28000, 17.9, 'Polska', 1311),
(4, 'Silverport', 540000, 201.4, 'USA', 1898),
(5, 'Castelverde', 87000, 45.2, 'Włochy', 1420),
(6, 'Maravilla', 410000, 98.7, 'Meksyk', 1756),
(7, 'Duneshire', 63000, 33.1, 'Wielka Brytania', 1215),
(8, 'Ostwald', 92000, 56.8, 'Niemcy', 1374),
(9, 'Port Solaris', 270000, 76.4, 'Portugalia', 1833),
(10, 'Riverton', 195000, 64.2, 'Kanada', 1912);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `morze`
--

CREATE TABLE `morze` (
  `id` int(11) NOT NULL,
  `nazwa` varchar(80) DEFAULT NULL,
  `rok_odkrycia` int(4) DEFAULT NULL,
  `zwierzęta_zyjące` varchar(40) DEFAULT NULL,
  `popularność` enum('Mała','Średnia','Duża') DEFAULT NULL,
  `zanieczyszczenie_wody` enum('Brak','Mała','Duża') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `morze`
--

INSERT INTO `morze` (`id`, `nazwa`, `rok_odkrycia`, `zwierzęta_zyjące`, `popularność`, `zanieczyszczenie_wody`) VALUES
(1, 'Zatoka Szmaragdowa', 1823, 'foki, dorsze', 'Średnia', 'Mała'),
(2, 'Laguna Cieni', 1901, 'żółwie, kraby', 'Mała', 'Brak'),
(3, 'Jezioro Królewskie', 1750, 'łososie, bobry', 'Duża', 'Mała'),
(4, 'Rzeka Mgieł', 1634, 'wydry, szczupaki', 'Średnia', 'Duża'),
(5, 'Zbiornik Północny', 1956, 'karpie, żaby', 'Mała', 'Brak'),
(6, 'Jezioro Srebrne', 1788, 'okonie, raki', 'Duża', 'Mała'),
(7, 'Laguna Południowa', 2003, 'flamingi, ryby tropikalne', 'Duża', 'Brak'),
(8, 'Strumień Cichy', 1877, 'pstrągi, żmije', 'Mała', 'Mała'),
(9, 'Jezioro Głębokie', 1699, 'sumy, szczupaki', 'Średnia', 'Duża'),
(10, 'Zatoka Wiatru', 1922, 'mewy, dorsze', 'Średnia', 'Brak');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `rzeki`
--

CREATE TABLE `rzeki` (
  `id` int(11) NOT NULL,
  `nazwa` varchar(80) DEFAULT NULL,
  `kraj_polozenia` varchar(30) DEFAULT NULL,
  `długość_w_km` int(10) DEFAULT NULL,
  `głębokość_w_m` int(5) DEFAULT NULL,
  `możliwość_kąpieli` enum('Tak','Nie') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rzeki`
--

INSERT INTO `rzeki` (`id`, `nazwa`, `kraj_polozenia`, `długość_w_km`, `głębokość_w_m`, `możliwość_kąpieli`) VALUES
(1, 'Jezioro Błękitne', 'Polska', 12, 35, 'Tak'),
(2, 'Lake Silverpine', 'Kanada', 48, 120, 'Tak'),
(3, 'Lago Verde', 'Włochy', 7, 18, 'Tak'),
(4, 'Schwarzwasser See', 'Niemcy', 22, 55, 'Nie'),
(5, 'Lac du Soleil', 'Francja', 15, 42, 'Tak'),
(6, 'Laguna del Viento', 'Hiszpania', 9, 27, 'Tak'),
(7, 'Lake Frostfall', 'Norwegia', 63, 210, 'Nie'),
(8, 'Jezioro Ciche', 'Polska', 4, 12, 'Tak'),
(9, 'Lake Redstone', 'USA', 31, 95, 'Nie'),
(10, 'Lago del Norte', 'Argentyna', 52, 160, 'Tak');

--
-- Indeksy dla zrzutów tabel
--

--
-- Indeksy dla tabeli `góry`
--
ALTER TABLE `góry`
  ADD PRIMARY KEY (`id`);

--
-- Indeksy dla tabeli `kontynenty`
--
ALTER TABLE `kontynenty`
  ADD PRIMARY KEY (`id`);

--
-- Indeksy dla tabeli `kraje`
--
ALTER TABLE `kraje`
  ADD PRIMARY KEY (`id`);

--
-- Indeksy dla tabeli `miasta`
--
ALTER TABLE `miasta`
  ADD PRIMARY KEY (`id`);

--
-- Indeksy dla tabeli `morze`
--
ALTER TABLE `morze`
  ADD PRIMARY KEY (`id`);

--
-- Indeksy dla tabeli `rzeki`
--
ALTER TABLE `rzeki`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `góry`
--
ALTER TABLE `góry`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `kontynenty`
--
ALTER TABLE `kontynenty`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `kraje`
--
ALTER TABLE `kraje`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `miasta`
--
ALTER TABLE `miasta`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `morze`
--
ALTER TABLE `morze`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `rzeki`
--
ALTER TABLE `rzeki`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
