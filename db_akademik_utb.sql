-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 24, 2026 at 12:56 AM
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
-- Database: `db_akademik_utb`
--

-- --------------------------------------------------------

--
-- Table structure for table `dosen`
--

CREATE TABLE `dosen` (
  `nidn` varchar(10) NOT NULL,
  `nama_dosen` varchar(100) DEFAULT NULL,
  `jabatan` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dosen`
--

INSERT INTO `dosen` (`nidn`, `nama_dosen`, `jabatan`) VALUES
('5001', 'Kevin', 'Dosen Mata Kuliah'),
('5002', 'Billie Eilish', 'Dosen Mata Kuliah'),
('5003', 'Asma', 'Dosen Mata Kuliah'),
('5004', 'Wafa', 'Dosen Mata Kuliah'),
('5005', 'Liam Gallagher', 'Dosen Mata Kuliah'),
('5006', 'Ilham', 'Kaprodi'),
('5007', 'Olivia Rodrigo', 'Dosen Wali');

-- --------------------------------------------------------

--
-- Table structure for table `krs`
--

CREATE TABLE `krs` (
  `id_krs` int(11) NOT NULL,
  `npm` varchar(20) DEFAULT NULL,
  `kode_matkul` varchar(10) DEFAULT NULL,
  `mata_kuliah` varchar(50) DEFAULT NULL,
  `sks` int(11) DEFAULT NULL,
  `semester` int(11) DEFAULT NULL,
  `dosen` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `krs`
--

INSERT INTO `krs` (`id_krs`, `npm`, `kode_matkul`, `mata_kuliah`, `sks`, `semester`, `dosen`) VALUES
(6, '245', '678', 'Ilmu Hitam', 3, 2, 'kevin'),
(7, '245', '67', 'huhuh', 3, 2, 'widianto santuy'),
(8, '245', '33', 'TBO', 3, 2, 'kangkung lezat'),
(9, '24003', 'IF-004', 'Ilmu Hitam', 3, 5, 'Ilham'),
(10, '24003', 'IF-004', 'Ilmu Hitam', 3, 4, 'Ilham'),
(11, '24003', 'IF-002', 'Pemrograman Mobile I', 3, 4, 'Kevin'),
(12, '24003', 'IF-003', 'Pemrograman Berorientasi Objek', 3, 4, 'Billie Eilish'),
(13, '24003', 'IF-001', 'Teknik Kompilasi', 3, 4, 'Asma'),
(14, '24003', 'IF-005', 'Jaringan Komputer 2', 3, 4, 'Wafa');

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `NPM` varchar(15) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `alamat` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mahasiswa`
--

INSERT INTO `mahasiswa` (`NPM`, `nama`, `alamat`) VALUES
('24001', 'Wafa', 'Cihapit'),
('24002', 'Damon Albarn', 'Sukajadi'),
('24003', 'Alex Turner', 'Ciwastra'),
('24004', 'Roger Taylor', 'Pasir Kaliki'),
('24005', 'Eren Yeager', 'Kopo');

-- --------------------------------------------------------

--
-- Table structure for table `matkul`
--

CREATE TABLE `matkul` (
  `kode_matkul` varchar(10) NOT NULL,
  `nama_matkul` varchar(100) DEFAULT NULL,
  `sks` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `matkul`
--

INSERT INTO `matkul` (`kode_matkul`, `nama_matkul`, `sks`) VALUES
('IF-001', 'Teknik Kompilasi', 3),
('IF-002', 'Pemrograman Mobile I', 3),
('IF-003', 'Pemrograman Berorientasi Objek', 3),
('IF-004', 'Ilmu Hitam', 3),
('IF-005', 'Jaringan Komputer 2', 3);

-- --------------------------------------------------------

--
-- Table structure for table `nilai`
--

CREATE TABLE `nilai` (
  `id_nilai` int(11) NOT NULL,
  `nim` varchar(15) DEFAULT NULL,
  `uts` double DEFAULT NULL,
  `tugas` double DEFAULT NULL,
  `uas` double DEFAULT NULL,
  `absensi` double DEFAULT NULL,
  `nilai_akhir` double DEFAULT NULL,
  `nilai_huruf` enum('A','B','C','D','E') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `nilaimahasiswa`
--

CREATE TABLE `nilaimahasiswa` (
  `id_nilai` int(11) NOT NULL,
  `npm` varchar(20) DEFAULT NULL,
  `nama_matkul` varchar(100) DEFAULT NULL,
  `uts` double DEFAULT NULL,
  `tugas` double DEFAULT NULL,
  `uas` double DEFAULT NULL,
  `absensi` double DEFAULT NULL,
  `nilai_akhir` double DEFAULT NULL,
  `grade` varchar(2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `nilaimahasiswa`
--

INSERT INTO `nilaimahasiswa` (`id_nilai`, `npm`, `nama_matkul`, `uts`, `tugas`, `uas`, `absensi`, `nilai_akhir`, `grade`) VALUES
(26, '24001', 'Teknik Kompilasi', 66, 89, 90, 14, NULL, 'B'),
(28, '24003', 'Teknik Kompilasi', 78, 89, 99, 14, NULL, 'A'),
(29, '24004', 'Teknik Kompilasi', 40, 56, 33, 10, NULL, 'E'),
(30, '24005', 'Teknik Kompilasi', 67, 76, 84, 15, NULL, 'B');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id_user` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nama_lengkap` varchar(100) DEFAULT NULL,
  `level` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id_user`, `username`, `password`, `nama_lengkap`, `level`) VALUES
(12, 'naruto', '12345', 'naruto', 'Admin'),
(13, 'sasuke', '0987', 'sasuke', 'Operator'),
(14, 'kurt cobain', 'nirvana', 'kurt cobain', 'Admin'),
(15, 'jorj harrison', 'ahgituwe', 'jorj harrison', 'Operator'),
(16, 'denji', 'chainsaw', 'denji', 'Admin');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `dosen`
--
ALTER TABLE `dosen`
  ADD PRIMARY KEY (`nidn`);

--
-- Indexes for table `krs`
--
ALTER TABLE `krs`
  ADD PRIMARY KEY (`id_krs`);

--
-- Indexes for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`NPM`);

--
-- Indexes for table `matkul`
--
ALTER TABLE `matkul`
  ADD PRIMARY KEY (`kode_matkul`);

--
-- Indexes for table `nilai`
--
ALTER TABLE `nilai`
  ADD PRIMARY KEY (`id_nilai`),
  ADD KEY `nim` (`nim`);

--
-- Indexes for table `nilaimahasiswa`
--
ALTER TABLE `nilaimahasiswa`
  ADD PRIMARY KEY (`id_nilai`),
  ADD KEY `npm` (`npm`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `krs`
--
ALTER TABLE `krs`
  MODIFY `id_krs` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `nilai`
--
ALTER TABLE `nilai`
  MODIFY `id_nilai` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `nilaimahasiswa`
--
ALTER TABLE `nilaimahasiswa`
  MODIFY `id_nilai` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `nilai`
--
ALTER TABLE `nilai`
  ADD CONSTRAINT `nilai_ibfk_1` FOREIGN KEY (`nim`) REFERENCES `mahasiswa` (`NPM`);

--
-- Constraints for table `nilaimahasiswa`
--
ALTER TABLE `nilaimahasiswa`
  ADD CONSTRAINT `nilaimahasiswa_ibfk_1` FOREIGN KEY (`npm`) REFERENCES `mahasiswa` (`NPM`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
