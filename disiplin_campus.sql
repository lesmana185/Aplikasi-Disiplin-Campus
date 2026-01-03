-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jan 03, 2026 at 06:43 AM
-- Server version: 8.0.44-0ubuntu0.24.04.2
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `disiplin_campus`
--

-- --------------------------------------------------------

--
-- Table structure for table `catatan_pelanggaran`
--

CREATE TABLE `catatan_pelanggaran` (
  `id` int NOT NULL,
  `nim` varchar(15) DEFAULT NULL,
  `id_pelanggaran` int DEFAULT NULL,
  `tanggal` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `nim` varchar(15) NOT NULL,
  `nama` varchar(50) DEFAULT NULL,
  `jurusan` varchar(50) DEFAULT NULL,
  `kelas` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `mahasiswa`
--

INSERT INTO `mahasiswa` (`nim`, `nama`, `jurusan`, `kelas`) VALUES
('10120113', 'LIVIA NAOMI SAIMAN', 'KEPERAWATAN S1', 'A'),
('222101001', 'WANDA PUTRI', 'DKV', 'DKV 22A'),
('232101009', 'ARIEL AHMADI LESMANA', 'TEKNIK INFORMATIKA', 'TIF RP 23F'),
('232101020', 'ROSADI', 'TEKNIK INFORMATIKA', 'TIF RP 23F'),
('232101025', 'ROSADI', 'TEKNIK INFOR,ATIKA', 'TIF RP 23F'),
('232101039', 'WENDI WARDAN MULYADI', 'TEKNIK INFORMATIKA', 'TIF RP 23F'),
('232101040', 'M RAIHAN FADILAH', 'TEKNIK INFORMATIKA', 'TIF RP 23F'),
('232102005', 'NUGRAHA', 'TEKNIK INFORMATIKA', 'TIF RP 22G');

-- --------------------------------------------------------

--
-- Table structure for table `pelanggaran`
--

CREATE TABLE `pelanggaran` (
  `id` int NOT NULL,
  `nama` varchar(30) NOT NULL,
  `pelanggaran` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Point` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pelanggaran`
--

INSERT INTO `pelanggaran` (`id`, `nama`, `pelanggaran`, `Point`) VALUES
(12, 'ARIEL AHMADI LESMANA', 'Bolos Kuliah', 30),
(13, 'ARIEL AHMADI LESMANA', 'Merokok', 20),
(14, 'LIVIA NAOMI SAIMAN', 'Tidak Pakai Almamater', 10),
(16, 'M RAIHAN FADILAH', 'Bolos Kuliah', 30),
(17, 'NUGRAHA', 'Membuat Keributan', 25),
(18, 'M RAIHAN FADILAH', 'Merokok', 20),
(19, 'ARIEL AHMADI LESMANA', 'Merokok', 20),
(20, 'ARIEL AHMADI LESMANA', 'Bolos Kuliah', 30),
(21, 'ROSADI', 'Bolos Kuliah', 30),
(22, 'ROSADI', 'Bolos Kuliah', 30),
(24, 'ROSADI', 'Merokok', 20);

-- --------------------------------------------------------

--
-- Table structure for table `sanksi`
--

CREATE TABLE `sanksi` (
  `min_poin` int NOT NULL,
  `sanksi` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `sanksi`
--

INSERT INTO `sanksi` (`min_poin`, `sanksi`) VALUES
(10, 'Teguran'),
(20, 'Peringatan'),
(30, 'Skorsing');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int NOT NULL,
  `username` varchar(30) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  `role` enum('ADMIN','PETUGAS','MAHASISWA') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `username`, `password`, `role`) VALUES
(6, 'admin', '123', 'ADMIN'),
(7, 'petugas', '123', 'PETUGAS'),
(8, 'mahasiswa', '123', 'MAHASISWA');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `catatan_pelanggaran`
--
ALTER TABLE `catatan_pelanggaran`
  ADD PRIMARY KEY (`id`),
  ADD KEY `nim` (`nim`),
  ADD KEY `id_pelanggaran` (`id_pelanggaran`);

--
-- Indexes for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`nim`);

--
-- Indexes for table `pelanggaran`
--
ALTER TABLE `pelanggaran`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sanksi`
--
ALTER TABLE `sanksi`
  ADD PRIMARY KEY (`min_poin`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `catatan_pelanggaran`
--
ALTER TABLE `catatan_pelanggaran`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pelanggaran`
--
ALTER TABLE `pelanggaran`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `catatan_pelanggaran`
--
ALTER TABLE `catatan_pelanggaran`
  ADD CONSTRAINT `catatan_pelanggaran_ibfk_1` FOREIGN KEY (`nim`) REFERENCES `mahasiswa` (`nim`),
  ADD CONSTRAINT `catatan_pelanggaran_ibfk_2` FOREIGN KEY (`id_pelanggaran`) REFERENCES `pelanggaran` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
