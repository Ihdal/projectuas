-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 02, 2026 at 05:33 AM
-- Server version: 10.4.27-MariaDB
-- PHP Version: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `projectuas`
--

-- --------------------------------------------------------

--
-- Table structure for table `dosen`
--

CREATE TABLE `dosen` (
  `nidn` int(11) NOT NULL,
  `nama_dosen` varchar(20) DEFAULT NULL,
  `alamat` varchar(20) DEFAULT NULL,
  `nama_matkul` varchar(5) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dosen`
--

INSERT INTO `dosen` (`nidn`, `nama_dosen`, `alamat`, `nama_matkul`) VALUES
(122516, 'Achmad Sidik M.Kom', 'Tangerang', 'BD1'),
(122517, 'Mohamad Enang M.Kom', 'Jakartra', 'PM1'),
(122519, 'Detin Sofia M.Kom', 'Tangerang', 'LAPD1'),
(122520, 'Bucci Ryando M.Kom', 'Tangerang', 'OP1');

-- --------------------------------------------------------

--
-- Table structure for table `fakultas`
--

CREATE TABLE `fakultas` (
  `id_fakultas` varchar(5) NOT NULL,
  `nama_fakultas` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fakultas`
--

INSERT INTO `fakultas` (`id_fakultas`, `nama_fakultas`) VALUES
('FBM', 'Falultas Bisnis Mana'),
('FTIK', 'Fakultas Teknologi I');

-- --------------------------------------------------------

--
-- Table structure for table `kelas`
--

CREATE TABLE `kelas` (
  `id_kelas` varchar(5) NOT NULL,
  `nama_kelas` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kelas`
--

INSERT INTO `kelas` (`id_kelas`, `nama_kelas`) VALUES
('201', 'Ruang 201'),
('202', 'Ruang 202'),
('203', 'Ruang 203'),
('L1', 'Lab A'),
('L2', 'Lab B');

-- --------------------------------------------------------

--
-- Table structure for table `konsentrasi`
--

CREATE TABLE `konsentrasi` (
  `id_konsentrasi` varchar(5) NOT NULL,
  `nama_konsentrasi` varchar(100) DEFAULT NULL,
  `id_prodi` varchar(5) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `konsentrasi`
--

INSERT INTO `konsentrasi` (`id_konsentrasi`, `nama_konsentrasi`, `id_prodi`) VALUES
('BDM', 'Bisnis Digital Management', 'BD'),
('HRM', 'Human Resource Management', 'MR'),
('IOTN', 'Internet of Thinks Network', 'TI'),
('PRDC', 'Public Relation dan Communication', 'KF'),
('SE', 'Software Enginering', 'TI'),
('SIA', 'System Information Accounting', 'SI'),
('SIM', 'System Information Management', 'SI');

-- --------------------------------------------------------

--
-- Table structure for table `krs`
--

CREATE TABLE `krs` (
  `id_krs` varchar(5) NOT NULL,
  `nim` int(11) DEFAULT NULL,
  `nama_matkul` varchar(5) DEFAULT NULL,
  `nama_dosen` int(11) DEFAULT NULL,
  `nama_kelas` varchar(5) DEFAULT NULL,
  `sks` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `krs`
--

INSERT INTO `krs` (`id_krs`, `nim`, `nama_matkul`, `nama_dosen`, `nama_kelas`, `sks`) VALUES
('01', 1225170075, 'PM1', 122517, '201', 3),
('02', 1225170088, 'OP1', 122520, '202', 3),
('03', 1225170052, 'BD1', 122516, '203', 3),
('04', 1225170093, 'LAPD1', 122519, 'L1', 3),
('05', 1225170042, 'PM1', 122517, '201', 3),
('06', 1225170049, 'OP1', 122520, '202', 3),
('07', 1225170079, 'BD1', 122516, '203', 3),
('08', 1225170024, 'LAPD1', 122519, 'L1', 3),
('09', 1225170092, 'BD1', 122516, '203', 3),
('10', 1225170066, 'LAPD1', 122519, 'L1', 3);

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `nim` int(11) NOT NULL,
  `nama_mahasiswa` varchar(50) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `konsentrasi` varchar(100) DEFAULT NULL,
  `prodi` varchar(5) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mahasiswa`
--

INSERT INTO `mahasiswa` (`nim`, `nama_mahasiswa`, `tanggal_lahir`, `konsentrasi`, `prodi`) VALUES
(1225170024, 'Rizka Hasyim', '2008-05-25', 'SIM', 'SI'),
(1225170042, 'Geraldus Rayen', '2005-02-22', 'SIM', 'SI'),
(1225170049, 'Febri Irawan', '2007-10-12', 'SIM', 'SI'),
(1225170052, 'Muhamad Raihan Alinsky', '2007-02-22', 'SIM', 'SI'),
(1225170066, 'Aulia Fiersya', '2008-07-13', 'SIM', 'SI'),
(1225170075, 'Khoirul Al Zuhri', '2007-09-22', 'SIM', 'SI'),
(1225170079, 'Wilda', '2008-11-12', 'SIM', 'SI'),
(1225170088, 'Muhamad Rizki Riyadul 1', '2007-10-22', 'SIM', 'SI'),
(1225170092, 'Muhamad Ihdal Umam', '2007-11-20', 'SIM', 'SI'),
(1225170093, 'Fabio Satya Ar-Rasy', '2006-06-22', 'SIM', 'SI');

-- --------------------------------------------------------

--
-- Table structure for table `matakuliah`
--

CREATE TABLE `matakuliah` (
  `id_matkul` varchar(5) NOT NULL,
  `nama_matkul` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `matakuliah`
--

INSERT INTO `matakuliah` (`id_matkul`, `nama_matkul`) VALUES
('BD1', 'Pengantar Basis Data'),
('LAPD1', 'Logika Algoritma Pemrograman Dasar'),
('OP1', 'Otomasi Perkantoran'),
('PM1', 'Pengantar Manajemen');

-- --------------------------------------------------------

--
-- Table structure for table `nilai`
--

CREATE TABLE `nilai` (
  `id_nilai` varchar(5) NOT NULL,
  `id_krs` varchar(5) DEFAULT NULL,
  `nilai_angka` int(11) DEFAULT NULL,
  `nilai_huruf` varchar(2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `nilai`
--

INSERT INTO `nilai` (`id_nilai`, `id_krs`, `nilai_angka`, `nilai_huruf`) VALUES
('N01', '01', 90, 'A'),
('N02', '02', 90, 'A'),
('N03', '03', 90, 'A'),
('N04', '04', 90, 'A'),
('N05', '05', 80, 'A'),
('N06', '06', 90, 'A'),
('N07', '07', 90, 'A'),
('N08', '08', 90, 'A'),
('N09', '09', 90, 'A'),
('N10', '10', 90, 'A');

-- --------------------------------------------------------

--
-- Table structure for table `no_telp`
--

CREATE TABLE `no_telp` (
  `id_telp` int(11) NOT NULL,
  `nim` int(11) DEFAULT NULL,
  `noTelp` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `no_telp`
--

INSERT INTO `no_telp` (`id_telp`, `nim`, `noTelp`) VALUES
(24, 1225170024, 895410701816),
(42, 1225170042, 82297045912),
(49, 1225170049, 881011494157),
(52, 1225170052, 895327049958),
(66, 1225170066, 83870808899),
(75, 1225170075, 88299777642),
(79, 1225170079, 87775061889),
(88, 1225170088, 85591603568),
(92, 1225170092, 88289546359),
(93, 1225170093, 81319636466);

-- --------------------------------------------------------

--
-- Table structure for table `prodi`
--

CREATE TABLE `prodi` (
  `id_prodi` varchar(5) NOT NULL,
  `nama_prodi` varchar(20) DEFAULT NULL,
  `id_fakultas` varchar(5) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `prodi`
--

INSERT INTO `prodi` (`id_prodi`, `nama_prodi`, `id_fakultas`) VALUES
('BD', 'Bisnis Digital', 'FBM'),
('KF', 'Kajian Film', 'FTIK'),
('MR', 'Manajemen Ritel', 'FBM'),
('SI', 'Sistem Informasi', 'FTIK'),
('TI', 'Teknik Informatika', 'FTIK');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `dosen`
--
ALTER TABLE `dosen`
  ADD PRIMARY KEY (`nidn`),
  ADD KEY `fk_dosen_matkul` (`nama_matkul`);

--
-- Indexes for table `fakultas`
--
ALTER TABLE `fakultas`
  ADD PRIMARY KEY (`id_fakultas`);

--
-- Indexes for table `kelas`
--
ALTER TABLE `kelas`
  ADD PRIMARY KEY (`id_kelas`);

--
-- Indexes for table `konsentrasi`
--
ALTER TABLE `konsentrasi`
  ADD PRIMARY KEY (`id_konsentrasi`),
  ADD KEY `fk_konsentrasi_prodi` (`id_prodi`);

--
-- Indexes for table `krs`
--
ALTER TABLE `krs`
  ADD PRIMARY KEY (`id_krs`),
  ADD KEY `fk_krs_mahasiswa` (`nim`),
  ADD KEY `fk_krs_matkul` (`nama_matkul`),
  ADD KEY `fk_krs_dosen` (`nama_dosen`),
  ADD KEY `fk_krs_kelas` (`nama_kelas`);

--
-- Indexes for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`nim`),
  ADD KEY `fk_mahasiswa_konsentrasi` (`konsentrasi`),
  ADD KEY `fk_mahasiswa_prodi` (`prodi`);

--
-- Indexes for table `matakuliah`
--
ALTER TABLE `matakuliah`
  ADD PRIMARY KEY (`id_matkul`);

--
-- Indexes for table `nilai`
--
ALTER TABLE `nilai`
  ADD PRIMARY KEY (`id_nilai`),
  ADD KEY `fk_nilai_krs` (`id_krs`);

--
-- Indexes for table `no_telp`
--
ALTER TABLE `no_telp`
  ADD PRIMARY KEY (`id_telp`),
  ADD KEY `fk_notelp_mahasiswa` (`nim`);

--
-- Indexes for table `prodi`
--
ALTER TABLE `prodi`
  ADD PRIMARY KEY (`id_prodi`),
  ADD KEY `fk_prodi_fakultas` (`id_fakultas`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `dosen`
--
ALTER TABLE `dosen`
  ADD CONSTRAINT `fk_dosen_matkul` FOREIGN KEY (`nama_matkul`) REFERENCES `matakuliah` (`id_matkul`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `konsentrasi`
--
ALTER TABLE `konsentrasi`
  ADD CONSTRAINT `fk_konsentrasi_prodi` FOREIGN KEY (`id_prodi`) REFERENCES `prodi` (`id_prodi`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `krs`
--
ALTER TABLE `krs`
  ADD CONSTRAINT `fk_krs_dosen` FOREIGN KEY (`nama_dosen`) REFERENCES `dosen` (`nidn`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_krs_kelas` FOREIGN KEY (`nama_kelas`) REFERENCES `kelas` (`id_kelas`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_krs_mahasiswa` FOREIGN KEY (`nim`) REFERENCES `mahasiswa` (`nim`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_krs_matkul` FOREIGN KEY (`nama_matkul`) REFERENCES `matakuliah` (`id_matkul`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD CONSTRAINT `fk_mahasiswa_konsentrasi` FOREIGN KEY (`konsentrasi`) REFERENCES `konsentrasi` (`id_konsentrasi`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_mahasiswa_prodi` FOREIGN KEY (`prodi`) REFERENCES `prodi` (`id_prodi`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `nilai`
--
ALTER TABLE `nilai`
  ADD CONSTRAINT `fk_nilai_krs` FOREIGN KEY (`id_krs`) REFERENCES `krs` (`id_krs`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `no_telp`
--
ALTER TABLE `no_telp`
  ADD CONSTRAINT `fk_notelp_mahasiswa` FOREIGN KEY (`nim`) REFERENCES `mahasiswa` (`nim`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `prodi`
--
ALTER TABLE `prodi`
  ADD CONSTRAINT `fk_prodi_fakultas` FOREIGN KEY (`id_fakultas`) REFERENCES `fakultas` (`id_fakultas`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
