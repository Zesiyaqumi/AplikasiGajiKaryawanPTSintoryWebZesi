-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 28, 2025 at 02:26 PM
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
-- Database: `dbaplikasigajikaryawan`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbgaji`
--

CREATE TABLE `tbgaji` (
  `ktp` varchar(20) NOT NULL,
  `kodepekerjaan` varchar(10) NOT NULL,
  `gajibersih` double DEFAULT 0,
  `gajikotor` double DEFAULT 0,
  `tunjangan` double DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbgaji`
--

INSERT INTO `tbgaji` (`ktp`, `kodepekerjaan`, `gajibersih`, `gajikotor`, `tunjangan`) VALUES
('3005', 'F10', 500000, 1000000, 200000),
('1928', 'F01', 140000, 160000, 30000),
('0211', 'F02', 150000, 190000, 25000),
('0139', 'F04', 120000, 150000, 24000),
('0411', 'F020', 120000, 300000, 40000),
('0502', 'F03', 600000, 900000, 35000),
('1312', 'F05', 1000000, 2000000, 50000),
('1606', 'F06', 156000, 400000, 53000);

-- --------------------------------------------------------

--
-- Table structure for table `tbkaryawan`
--

CREATE TABLE `tbkaryawan` (
  `ktp` varchar(15) NOT NULL,
  `nama` varchar(30) DEFAULT NULL,
  `ruang` int(11) DEFAULT NULL,
  `password` varchar(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbkaryawan`
--

INSERT INTO `tbkaryawan` (`ktp`, `nama`, `ruang`, `password`) VALUES
('0139', 'Verrel', 1, 'e1d4c6383604eda03e567746d0663d1b'),
('0211', 'Alana Zatayumni', 1, 'e1d4c6383604eda03e567746d0663d1b'),
('0411', 'Rivan Saputra', 1, 'e1d4c6383604eda03e567746d0663d1b'),
('0502', 'Neymar Jr', 1, 'e1d4c6383604eda03e567746d0663d1b'),
('1312', 'Mima Widya', 1, 'e1d4c6383604eda03e567746d0663d1b'),
('1606', 'Tasya', 1, 'e1d4c6383604eda03e567746d0663d1b'),
('1928', 'Naruto', 1, 'd41d8cd98f00b204e9800998ecf8427e'),
('3005', 'Zesi Yaqumi', 1, 'd41d8cd98f00b204e9800998ecf8427e');

-- --------------------------------------------------------

--
-- Table structure for table `tbpekerjaan`
--

CREATE TABLE `tbpekerjaan` (
  `kodepekerjaan` varchar(15) NOT NULL,
  `namapekerjaan` varchar(50) NOT NULL,
  `jumlahtugas` int(10) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbpekerjaan`
--

INSERT INTO `tbpekerjaan` (`kodepekerjaan`, `namapekerjaan`, `jumlahtugas`) VALUES
('F01', 'Dosen', 1),
('F02', 'Polisi', 1),
('F020', 'CEO', 2),
('F03', 'Atlet', 1),
('F04', 'Gamer', 1),
('F05', 'Penulis', 1),
('F06', 'Banker', 1),
('F08', 'Personal Trainer', 1),
('F09', 'Horse Trainer', 1),
('F10', 'Influencer', 2),
('F11', 'Technician', 1),
('F12', 'Youtuber', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbkaryawan`
--
ALTER TABLE `tbkaryawan`
  ADD PRIMARY KEY (`ktp`);

--
-- Indexes for table `tbpekerjaan`
--
ALTER TABLE `tbpekerjaan`
  ADD PRIMARY KEY (`kodepekerjaan`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
