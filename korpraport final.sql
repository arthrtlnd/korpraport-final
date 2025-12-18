-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Waktu pembuatan: 17 Des 2025 pada 19.22
-- Versi server: 8.0.30
-- Versi PHP: 8.2.21

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `korpraport`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `gender`
--

CREATE TABLE `gender` (
  `kd_gender` char(1) NOT NULL,
  `gender` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `gender`
--

INSERT INTO `gender` (`kd_gender`, `gender`) VALUES
('L', 'Laki-laki'),
('P', 'Perempuan');

-- --------------------------------------------------------

--
-- Struktur dari tabel `history_log`
--

CREATE TABLE `history_log` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `aksi` varchar(50) NOT NULL,
  `keterangan` text,
  `waktu` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `history_log`
--

INSERT INTO `history_log` (`id`, `user_id`, `aksi`, `keterangan`, `waktu`) VALUES
(62, 1, 'LOGIN', 'User admin berhasil login', '2025-12-17 17:39:36'),
(63, 1, 'EXPORT DATA', 'Admin melakukan export data personel', '2025-12-17 18:10:59'),
(64, 1, 'IMPORT DATA', 'Import Excel: 51 sukses, 0 gagal.', '2025-12-17 18:36:36'),
(65, 1, 'LOGOUT', 'User admin logout', '2025-12-17 18:36:57'),
(66, 8, 'LOGIN', 'Aktivasi user baru dari Master Data', '2025-12-17 18:37:20'),
(67, 8, 'UPDATE PROFIL', 'User 9598/P update data (Synced to Master)', '2025-12-17 18:37:39'),
(68, 8, 'LOGOUT', 'User 9598/P logout', '2025-12-17 18:37:55'),
(69, 9, 'LOGIN', 'Aktivasi user baru dari Master Data', '2025-12-17 18:38:00'),
(70, 9, 'UPDATE PROFIL', 'User 9818/P update data (Synced to Master)', '2025-12-17 18:38:04'),
(71, 9, 'LOGOUT', 'User 9818/P logout', '2025-12-17 18:38:16'),
(72, 10, 'LOGIN', 'Aktivasi user baru dari Master Data', '2025-12-17 18:38:28'),
(73, 10, 'LOGOUT', 'User 11930074710470 logout', '2025-12-17 18:38:49'),
(74, 11, 'LOGIN', 'Aktivasi user baru dari Master Data', '2025-12-17 18:38:58'),
(75, 11, 'LOGOUT', 'User 3920697790871 logout', '2025-12-17 18:39:02'),
(76, 12, 'LOGIN', 'Aktivasi user baru dari Master Data', '2025-12-17 18:39:13'),
(77, 12, 'LOGOUT', 'User 31010467990582 logout', '2025-12-17 18:39:14'),
(78, 13, 'LOGIN', 'Aktivasi user baru dari Master Data', '2025-12-17 18:39:24'),
(79, 13, 'LOGOUT', 'User 101528 logout', '2025-12-17 18:40:01'),
(80, 14, 'LOGIN', 'Aktivasi user baru dari Master Data', '2025-12-17 18:40:06'),
(81, 14, 'LOGOUT', 'User 31040612820685 logout', '2025-12-17 18:40:09'),
(82, 15, 'LOGIN', 'Aktivasi user baru dari Master Data', '2025-12-17 18:40:37'),
(83, 15, 'LOGOUT', 'User 31060314570885 logout', '2025-12-17 18:40:39'),
(84, 16, 'LOGIN', 'Aktivasi user baru dari Master Data', '2025-12-17 18:40:47'),
(85, 16, 'LOGOUT', 'User 31090039820387 logout', '2025-12-17 18:40:49'),
(86, 17, 'LOGIN', 'Aktivasi user baru dari Master Data', '2025-12-17 18:40:59'),
(87, 17, 'LOGOUT', 'User 196902211994031009 logout', '2025-12-17 18:41:01'),
(88, 18, 'LOGIN', 'Aktivasi user baru dari Master Data', '2025-12-17 18:41:18'),
(89, 18, 'LOGOUT', 'User 11050017110170 logout', '2025-12-17 18:41:20'),
(90, 1, 'LOGIN', 'User admin berhasil login', '2025-12-17 18:41:26'),
(91, 1, 'LOGOUT', 'User admin logout', '2025-12-17 18:45:30'),
(92, 8, 'LOGIN', 'User 9598/P berhasil login', '2025-12-17 18:45:35'),
(93, 8, 'UPDATE PROFIL', 'User 9598/P update data (Synced to Master)', '2025-12-17 18:45:41'),
(94, 8, 'LOGOUT', 'User 9598/P logout', '2025-12-17 18:45:44'),
(95, 1, 'LOGIN', 'User admin berhasil login', '2025-12-17 18:45:51'),
(96, 1, 'EXPORT DATA', 'Admin melakukan export data personel', '2025-12-17 18:53:10'),
(97, 1, 'EXPORT DATA', 'Admin melakukan export data personel', '2025-12-17 18:53:36'),
(98, 1, 'EXPORT DATA', 'Admin melakukan export data personel', '2025-12-17 18:54:12');

-- --------------------------------------------------------

--
-- Struktur dari tabel `korp`
--

CREATE TABLE `korp` (
  `KORPSID` varchar(2) NOT NULL,
  `SEBUTAN` varchar(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `korp`
--

INSERT INTO `korp` (`KORPSID`, `SEBUTAN`) VALUES
('12', 'P'),
('13', 'Pnb'),
('22', 'T'),
('23', 'Nav'),
('32', 'E'),
('33', 'Tek'),
('42', 'S'),
('43', 'Lek'),
('52', 'MAR'),
('53', 'Kal'),
('62', 'K'),
('63', 'Adm'),
('72', 'KH'),
('73', 'Kes'),
('82', 'PM'),
('83', 'Pas'),
('93', 'Sus'),
('A1', 'Inf'),
('A3', 'Pom'),
('AR', 'Art'),
('B1', 'Kav'),
('C1', 'Arm'),
('CA', 'Aju'),
('CB', 'Per'),
('CH', 'Per'),
('CK', 'Kes'),
('CP', 'Per'),
('CT', 'Top'),
('CZ', 'Zen'),
('D1', 'Arh'),
('E', 'Ele'),
('E1', 'Czi'),
('F1', 'Cpm'),
('G1', 'Cba'),
('H1', 'CHK'),
('IN', 'Inf'),
('K1', 'Ckm'),
('KA', 'Kav'),
('M', 'Mar'),
('M1', 'Cpl'),
('N1', 'Chb'),
('P', 'Pel'),
('P1', 'Caj'),
('Q1', 'Cku'),
('R1', 'Ctp'),
('S', 'Sup'),
('T', 'Tek'),
('X1', 'TIT'),
('Y1', 'CPN'),
('Z1', 'TNI');

-- --------------------------------------------------------

--
-- Struktur dari tabel `master_personel`
--

CREATE TABLE `master_personel` (
  `id` int NOT NULL,
  `nrp` varchar(50) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `tempat_lahir` varchar(50) NOT NULL,
  `tanggal_lahir` date NOT NULL,
  `korp` varchar(2) DEFAULT NULL,
  `pangkat` varchar(5) DEFAULT NULL,
  `matra` int DEFAULT NULL,
  `kd_satker` varchar(5) DEFAULT NULL,
  `alamat` text,
  `nik` char(16) DEFAULT NULL,
  `no_hp` varchar(15) DEFAULT NULL,
  `no_kep` varchar(20) DEFAULT NULL,
  `no_sprint` varchar(20) DEFAULT NULL,
  `kd_gender` char(1) DEFAULT NULL,
  `satker_lama` varchar(100) DEFAULT NULL,
  `no_kep_lama` varchar(20) DEFAULT NULL,
  `no_sprint_lama` varchar(20) DEFAULT NULL,
  `foto_profil` varchar(255) DEFAULT NULL,
  `tmt_kep` date DEFAULT NULL,
  `tmt_sprint` date DEFAULT NULL,
  `tmt_kep_lama` date DEFAULT NULL,
  `tmt_sprint_lama` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `master_personel`
--

INSERT INTO `master_personel` (`id`, `nrp`, `nama`, `tempat_lahir`, `tanggal_lahir`, `korp`, `pangkat`, `matra`, `kd_satker`, `alamat`, `nik`, `no_hp`, `no_kep`, `no_sprint`, `kd_gender`, `satker_lama`, `no_kep_lama`, `no_sprint_lama`, `foto_profil`, `tmt_kep`, `tmt_sprint`, `tmt_kep_lama`, `tmt_sprint_lama`) VALUES
(9, '9598/P', 'YOOS SURYONO HADI', 'AA', '1969-10-11', NULL, '83', 2, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'SESKO TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(10, '9818/P', 'EKO WAHYONO, SE', 'AA', '1966-08-12', NULL, '83', 2, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'SESKO TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(11, '11930074710470', 'ZULKIFLI', 'PANGKAJENE', '1970-04-20', NULL, '83', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'SESKO TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(12, '3920697790871', 'WARIS', 'AA', '1971-12-08', NULL, '64', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'STER TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(13, '31010467990582', 'AFRIANTO', 'AA', '1982-11-05', NULL, '54', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'STER TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(14, '101528', 'AAN ENDRIYANTO', 'AA', '1983-09-27', NULL, '53', 2, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'STER TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(15, '31040612820685', 'YUSMAN SUDARSO', 'AA', '1985-06-24', NULL, '53', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'STER TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(16, '31060314570885', 'MOKHAMAD HAMIM', 'AA', '1985-08-08', NULL, '53', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'STER TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(17, '31090039820387', 'SYAHRUL HIDAYAT', 'AA', '1987-03-20', NULL, '52', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'STER TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(18, '196902211994031009', 'SLAMET DIRYANTO', 'AA', '1969-02-21', NULL, '33', 0, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'STER TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(19, '11050017110170', 'M AFFAN HARIYANTO', 'AA', '1970-01-26', NULL, '81', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'STER TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(20, '11950057540372', 'UNWI DANURYANTO, S.E.', 'AA', '1972-03-13', NULL, '81', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'STER TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(21, '535091', 'FAUZI RAHMAN', 'AA', '1985-01-05', NULL, '73', 3, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'STER TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(22, '21960234080276', 'DWIJO WANTORO, S.Kom', 'AA', '1976-11-02', NULL, '72', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'STER TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(23, '19250/P', 'REZA ARENTAMA', 'AA', '1987-07-04', NULL, '72', 2, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'STER TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(24, '31110039130691', 'RIKO JUNIKIA S', 'AA', '1991-06-25', NULL, '52', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'PASPAMPRES', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(25, '522743', 'AGUNG BUDI S.', 'AA', '1963-07-07', NULL, '73', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'BAIS TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(26, '15815/P', 'MOHAMMAD ZEIN', 'AA', '1969-05-17', NULL, '73', 2, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'BAIS TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(27, '15830/P', 'RIANTO AGUNG GUNAWAN', 'PALEMBANG', '1968-07-27', NULL, '81', 2, 'D13', 'JL. KESTURI NO 47 AEK HABIL SIBOLGA', NULL, NULL, NULL, NULL, 'L', 'BAIS TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(28, '603974', 'RUSMAN', 'PATI', '1966-03-20', NULL, '81', 1, 'D13', 'JLN.KENOKO F-14 RT.04 RW.10 KEL.GELANGAN KEC. MAGELANG TENGAH JAWA TENGAH', NULL, NULL, NULL, NULL, 'L', 'BAIS TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(29, '31110400970691', 'RIAN AKBAR PRATAMA', 'AA', '1991-06-14', NULL, '52', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'PASPAMPRES', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(30, '31110195051288', 'ISMAIL', 'AA', '1988-12-31', NULL, '52', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'PASPAMPRES', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(31, '31110316740892', 'AGUS HARI BEKTI', 'AA', '1990-04-29', NULL, '52', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'PASPAMPRES', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(32, '31110592790589', 'ARWANTO', 'AA', '1989-08-05', NULL, '52', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'PASPAMPRES', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(33, '31110595430989', 'DEDEK SUSANTO', 'AA', '1989-12-09', NULL, '52', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'PASPAMPRES', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(34, '31110597581289', 'SANGGRA RIZKY ARDIANSYAH', 'AA', '1989-12-21', NULL, '52', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'PASPAMPRES', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(35, '118257', 'RIZKI REZSA', 'AA', '1991-07-24', NULL, '51', 2, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'PASPAMPRES', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(36, '31120002720590', 'ISKANDAR ZULKARNAIN', 'AA', '1990-05-30', NULL, '51', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'PASPAMPRES', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(37, '31120064021092', 'OKTARIANSYAH', 'AA', '1992-10-28', NULL, '51', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'PASPAMPRES', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(38, '31120101960790', 'FENDI FUAD SUTADI', 'AA', '1990-11-07', NULL, '51', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'PASPAMPRES', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(39, '31120123680593', 'ARIF NAWAWI', 'AA', '1993-05-24', NULL, '51', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'PASPAMPRES', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(40, '31120133661290', 'IVAN AGUS TARMUJI', 'AA', '1990-12-13', NULL, '51', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'PASPAMPRES', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(41, '31120193301090', 'HERFANTO', 'AA', '1990-10-26', NULL, '51', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'PASPAMPRES', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(42, '31120246860792', 'AHMAD SABARUDDIN', 'AA', '1992-07-28', NULL, '51', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'PASPAMPRES', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(43, '31140245280695', 'TRIYUDHA BAGUS AGUNG S', 'AA', '1995-02-05', NULL, '51', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'PASPAMPRES', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(44, '31140280590995', 'NUR AKHSAN HAMZAH', 'AA', '1995-09-17', NULL, '51', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'PASPAMPRES', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(45, '31140287840592', 'RUSTAN', 'AA', '1992-05-01', NULL, '51', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'PASPAMPRES', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(46, '30621', 'SULENDRA, S.H', 'BLITAR', '1960-05-16', NULL, '83', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'PUSPOM TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(47, '31140287920793', 'MUH ASYARI HIDAYAT', 'AA', '1993-07-01', NULL, '51', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'PASPAMPRES', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(48, '31140288000494', 'ASHAR', 'AA', '1994-04-18', NULL, '51', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'PASPAMPRES', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(49, '31140288260595', 'KARMAN', 'AA', '1994-05-07', NULL, '51', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'PASPAMPRES', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(50, '8350/P', 'BAMBANG SUGIARTO, SE', 'AA', '1959-12-27', NULL, '91', 2, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'AKADEMI TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(51, '31000375910479', 'ALI ERSAN', 'AA', '1979-04-21', NULL, '61', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'KOGARTAP I/JKT', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(52, '31010853751180', 'UMARUDIN', 'AA', '1980-11-06', NULL, '61', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'KOGARTAP I/JKT', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(53, '12792/P', 'I KETUT SUNARBA', 'AA', '1965-04-18', NULL, '82', 2, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'STER TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(54, '21970014290375', 'DWI KUSUMA HADI LAKSONO', 'BANDUNG', '1975-06-03', NULL, '72', 1, 'D13', 'KOMPLEK INKOPAD BLOK M 15 NO 3 PARUNG KAB BOGOR', NULL, NULL, NULL, NULL, 'L', 'SETUM TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(55, '31960124661274', 'DIDIK SUMARSONO', 'GROBOGAN', '1974-12-16', NULL, '62', 1, 'D13', 'GG. PEMBINA 1 RT 01/01 NO 9', NULL, NULL, NULL, NULL, 'L', 'SETUM TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(56, '31090088820288', 'AHMAD YUSUF', 'JEMBER', '1988-06-02', NULL, '52', 1, 'D13', 'CIANGSANA GUNUNG PUTERI BOGOR JAWA BARAT', NULL, NULL, NULL, NULL, 'L', 'SETUM TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(57, '11970020641071', 'M CHOIRUN,S.E.,M.Hum', 'AA', '1971-10-14', NULL, '81', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'AKADEMI TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(58, '31930562570672', 'HIDAYAT', 'AA', '1972-06-13', NULL, '62', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'KOGARTAP II/BDG', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(59, '520226', 'WAWAN GUNAWAN', 'AA', '1975-01-15', NULL, '61', 3, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'KOGARTAP II/BDG', NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `matra`
--

CREATE TABLE `matra` (
  `MTR` int NOT NULL,
  `Nama` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `matra`
--

INSERT INTO `matra` (`MTR`, `Nama`) VALUES
(0, 'PNS'),
(1, 'TNI AD'),
(2, 'TNI AL'),
(3, 'TNI AU');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pangkat`
--

CREATE TABLE `pangkat` (
  `kd_pkt` varchar(5) NOT NULL,
  `sebutan` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `pangkat`
--

INSERT INTO `pangkat` (`kd_pkt`, `sebutan`) VALUES
('11', 'I/A'),
('12', 'I/B'),
('13', 'I/C'),
('14', 'I/D'),
('21', 'II/A'),
('22', 'II/B'),
('23', 'II/C'),
('24', 'II/D'),
('31', 'III/A'),
('32', 'III/B'),
('33', 'III/C'),
('34', 'III/D'),
('41', 'IV/A'),
('42', 'IV/B'),
('43', 'IV/C'),
('44', 'IV/D'),
('45', 'IV/E'),
('46', 'Serda'),
('51', 'Prada'),
('52', 'Pratu'),
('53', 'Praka'),
('54', 'Kopda'),
('55', 'Koptu'),
('56', 'Kopka'),
('61', 'Serda'),
('62', 'Sertu'),
('63', 'Serka'),
('64', 'Serma'),
('65', 'Pelda'),
('66', 'Peltu'),
('67', 'CAPA'),
('71', 'Letda'),
('72', 'Lettu'),
('73', 'Kapten'),
('81', 'Mayor'),
('82', 'Letkol'),
('83', 'Kolonel'),
('91', 'Brigjen TNI'),
('92', 'Mayjen TNI'),
('93', 'Letjen TNI'),
('94', 'Jenderal TNI');

-- --------------------------------------------------------

--
-- Struktur dari tabel `personel`
--

CREATE TABLE `personel` (
  `id` int NOT NULL,
  `nrp` varchar(50) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `tempat_lahir` varchar(50) NOT NULL,
  `tanggal_lahir` date NOT NULL,
  `korp` varchar(2) DEFAULT NULL,
  `pangkat` varchar(5) DEFAULT NULL,
  `matra` int DEFAULT NULL,
  `kd_satker` varchar(5) DEFAULT NULL,
  `alamat` text,
  `nik` char(16) DEFAULT NULL,
  `no_hp` varchar(15) DEFAULT NULL,
  `no_kep` varchar(20) DEFAULT NULL,
  `no_sprint` varchar(20) DEFAULT NULL,
  `kd_gender` char(1) DEFAULT NULL,
  `satker_lama` varchar(100) DEFAULT NULL,
  `no_kep_lama` varchar(20) DEFAULT NULL,
  `no_sprint_lama` varchar(20) DEFAULT NULL,
  `foto_profil` varchar(255) DEFAULT NULL,
  `tmt_kep` date DEFAULT NULL,
  `tmt_sprint` date DEFAULT NULL,
  `tmt_kep_lama` date DEFAULT NULL,
  `tmt_sprint_lama` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `personel`
--

INSERT INTO `personel` (`id`, `nrp`, `nama`, `tempat_lahir`, `tanggal_lahir`, `korp`, `pangkat`, `matra`, `kd_satker`, `alamat`, `nik`, `no_hp`, `no_kep`, `no_sprint`, `kd_gender`, `satker_lama`, `no_kep_lama`, `no_sprint_lama`, `foto_profil`, `tmt_kep`, `tmt_sprint`, `tmt_kep_lama`, `tmt_sprint_lama`) VALUES
(7, '9598/P', 'YOOS SURYONO HADI', 'AA', '1969-10-11', NULL, '83', 2, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'SESKO TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(8, '9818/P', 'EKO WAHYONO, SE', 'AA', '1966-08-12', NULL, '83', 2, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'SESKO TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(9, '11930074710470', 'ZULKIFLI', 'PANGKAJENE', '1970-04-20', NULL, '83', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'SESKO TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(10, '3920697790871', 'WARIS', 'AA', '1971-12-08', NULL, '64', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'STER TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(11, '31010467990582', 'AFRIANTO', 'AA', '1982-11-05', NULL, '54', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'STER TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(12, '101528', 'AAN ENDRIYANTO', 'AA', '1983-09-27', NULL, '53', 2, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'STER TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(13, '31040612820685', 'YUSMAN SUDARSO', 'AA', '1985-06-24', NULL, '53', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'STER TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(14, '31060314570885', 'MOKHAMAD HAMIM', 'AA', '1985-08-08', NULL, '53', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'STER TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(15, '31090039820387', 'SYAHRUL HIDAYAT', 'AA', '1987-03-20', NULL, '52', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'STER TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(16, '196902211994031009', 'SLAMET DIRYANTO', 'AA', '1969-02-21', NULL, '33', 0, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'STER TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(17, '11050017110170', 'M AFFAN HARIYANTO', 'AA', '1970-01-26', NULL, '81', 1, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'STER TNI', NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `satker`
--

CREATE TABLE `satker` (
  `kd_satker` varchar(5) NOT NULL,
  `nama_satker` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `satker`
--

INSERT INTO `satker` (`kd_satker`, `nama_satker`) VALUES
('A00', 'SMIN PANGLIMA TNI'),
('A01', 'SMIN WAPANG TNI'),
('B01', 'SMIN KASUNG TNI'),
('B02', 'ITJEN TNI'),
('B03', 'STAF AHLI TNI'),
('B04', 'SRENUM TNI'),
('B05', 'SINTEL TNI'),
('B06', 'SOPS TNI'),
('B07', 'SPERS TNI'),
('B08', 'SLOG TNI'),
('B09', 'STER TNI'),
('B10', 'SKOMLEK TNI'),
('B11', 'PUSPOM TNI'),
('B12', 'PUSMINPERS TNI'),
('C01', 'SATKOMLEK TNI'),
('C02', 'PUSDALOPS TNI'),
('C03', 'SETUM TNI'),
('C04', 'DENMA MABES TNI'),
('C05', 'PUSJASPERMILDAS'),
('C06', 'KOOPSSUS TNI'),
('C07', 'PUS RB TNI'),
('C08', 'PUSPI TNI'),
('D01', 'SESKO TNI'),
('D02', 'KODIKLAT TNI'),
('D03', 'AKADEMI TNI'),
('D04', 'BAIS TNI'),
('D05', 'PASPAMPRES'),
('D06', 'BABINKUM TNI'),
('D07', 'PUSPEN TNI'),
('D08', 'PUSKES TNI'),
('D10', 'PUSBINTAL TNI'),
('D11', 'PUSKU TNI'),
('D12', 'PUSJARAH TNI'),
('D13', 'PUSINFOLAHTA TNI'),
('D14', 'PMPP TNI'),
('D15', 'PUSJIANGSTRALITBANG TNI'),
('D16', 'PUSKERSIN TNI'),
('D17', 'SATSIBER TNI'),
('D18', 'PUSINFOMAR'),
('D19', 'KOGARTAP I/JKT'),
('D20', 'KOGARTAP II/BDG'),
('D21', 'KOGARTAP III/SBY'),
('D22', 'KOGABWILHAN I'),
('D23', 'KOGABWILHAN II'),
('D24', 'KOGABWILHAN III'),
('D25', 'PUSADA TNI'),
('D26', 'BALOG TNI'),
('P01', 'PUSPEN TNI'),
('S01', 'SETUM TNI');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `nrp` varchar(50) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','user') DEFAULT 'user'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `nrp`, `password`, `role`) VALUES
(1, 'admin', '$2y$10$anPDSC5ximN0LYplAu6FquHAQFUzVJG.89.pI.J1qUvicbweiCwda', 'admin'),
(8, '9598/P', '$2y$10$kTLCewSdjFA.NfX7WNJMaOXg.f6BWDxhvRn.8tpdTo2gmkiwhRIsi', 'user'),
(9, '9818/P', '$2y$10$tFEqoOYWG6Hv0VsHQ4eXTe5zekSgyHywNQDuAzsSCYqzI3X1M.4Cu', 'user'),
(10, '11930074710470', '$2y$10$rc3dPbet9lKGQn7nPQB/P.jpYz6TFxmL8ZMoJ1ZZCVY03h2R.1ItG', 'user'),
(11, '3920697790871', '$2y$10$2z3xy611yLD/SIM8tcfuue.TpbLbMkn3jBJCIdbQor0zBvWH/Zuti', 'user'),
(12, '31010467990582', '$2y$10$7jxdQVg.3Vua6DfHk8HWJuPDUZQ0RdtuSVk6KwXP04N7M.dEMaNh.', 'user'),
(13, '101528', '$2y$10$Gxrn2ErWd9zzzpeW2CKG0OvQDBxuCPZ80bxvkqsDdVBPMrtnJbBoO', 'user'),
(14, '31040612820685', '$2y$10$A6587K20bFEgVD1.sscA7uKfOiWeO5RtW8unz1G/kA26DrLC9KKR6', 'user'),
(15, '31060314570885', '$2y$10$pXx3gSF3M6VuwSW4R00f1.kXxsYU.zhvWyolMGJCAKthPlbjBAB9u', 'user'),
(16, '31090039820387', '$2y$10$oSOPNOOr77S17O.45hRXGObSpXSkDGPG2JK8PPWtnyT.7B4zYWMqm', 'user'),
(17, '196902211994031009', '$2y$10$.g4xoOla5LlDNHDviHGHkO9Wzr.KYCFyZS9NMKxYON4Se2Vk9MRf6', 'user'),
(18, '11050017110170', '$2y$10$px76lMLsM8V2BOG3DiHXIeIyOfs.TLoYRc0kNBPTGXDv1pR/mZIK6', 'user');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `gender`
--
ALTER TABLE `gender`
  ADD PRIMARY KEY (`kd_gender`);

--
-- Indeks untuk tabel `history_log`
--
ALTER TABLE `history_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indeks untuk tabel `korp`
--
ALTER TABLE `korp`
  ADD PRIMARY KEY (`KORPSID`);

--
-- Indeks untuk tabel `master_personel`
--
ALTER TABLE `master_personel`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nrp` (`nrp`),
  ADD KEY `korp` (`korp`),
  ADD KEY `pangkat` (`pangkat`),
  ADD KEY `matra` (`matra`),
  ADD KEY `satker` (`kd_satker`),
  ADD KEY `fk_personel_gender` (`kd_gender`);

--
-- Indeks untuk tabel `matra`
--
ALTER TABLE `matra`
  ADD PRIMARY KEY (`MTR`);

--
-- Indeks untuk tabel `pangkat`
--
ALTER TABLE `pangkat`
  ADD PRIMARY KEY (`kd_pkt`);

--
-- Indeks untuk tabel `personel`
--
ALTER TABLE `personel`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nrp` (`nrp`),
  ADD KEY `korp` (`korp`),
  ADD KEY `pangkat` (`pangkat`),
  ADD KEY `matra` (`matra`),
  ADD KEY `satker` (`kd_satker`),
  ADD KEY `fk_personel_gender` (`kd_gender`);

--
-- Indeks untuk tabel `satker`
--
ALTER TABLE `satker`
  ADD PRIMARY KEY (`kd_satker`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nrp` (`nrp`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `history_log`
--
ALTER TABLE `history_log`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=99;

--
-- AUTO_INCREMENT untuk tabel `master_personel`
--
ALTER TABLE `master_personel`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- AUTO_INCREMENT untuk tabel `personel`
--
ALTER TABLE `personel`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `history_log`
--
ALTER TABLE `history_log`
  ADD CONSTRAINT `history_log_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `personel`
--
ALTER TABLE `personel`
  ADD CONSTRAINT `fk_personel_gender` FOREIGN KEY (`kd_gender`) REFERENCES `gender` (`kd_gender`),
  ADD CONSTRAINT `fk_personel_users` FOREIGN KEY (`nrp`) REFERENCES `users` (`nrp`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `personel_ibfk_2` FOREIGN KEY (`korp`) REFERENCES `korp` (`KORPSID`),
  ADD CONSTRAINT `personel_ibfk_3` FOREIGN KEY (`pangkat`) REFERENCES `pangkat` (`kd_pkt`),
  ADD CONSTRAINT `personel_ibfk_4` FOREIGN KEY (`matra`) REFERENCES `matra` (`MTR`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
