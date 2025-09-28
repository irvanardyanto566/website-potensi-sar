-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 17 Feb 2025 pada 03.16
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `bhaja`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `version` varchar(255) NOT NULL,
  `class` varchar(255) NOT NULL,
  `group` varchar(255) NOT NULL,
  `namespace` varchar(255) NOT NULL,
  `time` int(11) NOT NULL,
  `batch` int(11) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `version`, `class`, `group`, `namespace`, `time`, `batch`) VALUES
(8, '2024-05-14-064831', 'App\\Database\\Migrations\\Barang', 'default', 'App', 1715738744, 1),
(9, '2024-05-14-065939', 'App\\Database\\Migrations\\Akun', 'default', 'App', 1715738745, 1),
(10, '2024-05-14-075536', 'App\\Database\\Migrations\\Merk', 'default', 'App', 1715738746, 1),
(11, '2024-05-15-030247', 'App\\Database\\Migrations\\Suplier', 'default', 'App', 1715742297, 2),
(12, '2024-05-15-055353', 'App\\Database\\Migrations\\TrxDetail', 'default', 'App', 1715752555, 3),
(13, '2024-05-15-055607', 'App\\Database\\Migrations\\TrxHeader', 'default', 'App', 1715752610, 4),
(14, '2024-05-15-055727', 'App\\Database\\Migrations\\JurnalDetail', 'default', 'App', 1715752680, 5),
(15, '2024-05-15-055809', 'App\\Database\\Migrations\\JurnalHeader', 'default', 'App', 1715752724, 6),
(16, '2024-05-15-062620', 'App\\Database\\Migrations\\Pengguna', 'default', 'App', 1715754425, 7),
(17, '2024-10-15-003740', 'App\\Database\\Migrations\\BKaryawan', 'default', 'App', 1728952741, 8);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_bagian`
--

CREATE TABLE `tb_bagian` (
  `id_bagian` int(15) NOT NULL,
  `nama_bagian` varchar(100) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data untuk tabel `tb_bagian`
--

INSERT INTO `tb_bagian` (`id_bagian`, `nama_bagian`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Satpam', '2024-10-15 09:18:33', '2025-02-12 14:09:01', '2025-02-12 14:09:01'),
(2, 'OB', '2024-10-15 11:14:57', '2025-02-10 08:32:47', '2025-02-10 08:32:47'),
(3, 'Satpam1', '2024-10-16 18:22:19', '2024-10-16 18:28:18', '2024-10-16 18:28:18'),
(4, 'Driver', '2024-10-17 18:57:42', '2024-10-17 18:57:42', NULL),
(5, 'Pak Bon', '2024-10-17 19:00:03', '2025-02-10 08:32:34', '2025-02-10 08:32:34'),
(6, 'Ob', '2024-12-20 10:00:19', '2025-02-10 08:32:54', '2025-02-10 08:32:54'),
(7, 'OB', '2024-12-20 10:01:04', '2024-12-20 10:01:04', NULL),
(8, 'OB', '2024-12-23 21:10:07', '2024-12-23 21:45:12', '2024-12-23 21:45:12');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_karyawan`
--

CREATE TABLE `tb_karyawan` (
  `id_k` int(11) NOT NULL,
  `nama_karyawan` varchar(100) NOT NULL,
  `nik` varchar(100) NOT NULL,
  `bagian` varchar(50) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data untuk tabel `tb_karyawan`
--

INSERT INTO `tb_karyawan` (`id_k`, `nama_karyawan`, `nik`, `bagian`, `created_at`, `updated_at`, `deleted_at`) VALUES
(9, 'bagus', '1236', '1', '2024-12-06 07:10:43', '2025-02-11 08:36:51', '2025-02-11 08:36:51'),
(10, 'didik prasetyo', '199828', '1', '2025-01-02 22:54:35', '2025-02-11 08:36:56', '2025-02-11 08:36:56'),
(11, 'Dikin prasetyo', '012003', '7', '2025-02-11 08:44:58', '2025-02-11 08:44:58', NULL),
(12, 'Andi saputra', '022009', '7', '2025-02-11 08:46:39', '2025-02-11 08:46:39', NULL),
(13, 'Agus setiawan', '032021', '1', '2025-02-11 08:47:39', '2025-02-11 08:47:39', NULL),
(14, 'Dika kurniawan', '042020', '1', '2025-02-11 08:51:42', '2025-02-11 08:51:42', NULL),
(15, 'Ahmad Fauzi', '052019', '4', '2025-02-11 08:53:28', '2025-02-11 08:53:28', NULL),
(16, 'Toyib saputra', '062020', '4', '2025-02-11 08:54:34', '2025-02-11 08:54:34', NULL),
(17, 'Dikin', 'aaaa', '1', '2025-02-12 13:33:21', '2025-02-12 13:35:09', NULL),
(18, 'bagus', 'aaaa', '1', '2025-02-12 13:35:53', '2025-02-12 13:35:53', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_pengguna`
--

CREATE TABLE `tb_pengguna` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(100) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(100) NOT NULL,
  `aktif` int(11) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tb_pengguna`
--

INSERT INTO `tb_pengguna` (`id`, `nama`, `username`, `password`, `role`, `aktif`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'admin', '$2y$10$MTxSO2nSmrz.6u3mRKtnWuTpLzur7q7YHqDPKv1qvhnuAZl/mjIWO', 'admin', 1, '2024-10-16 19:47:17', '2024-06-20 11:43:12'),
(32, 'Dedi Dermawan', 'Dedi Dermawan', '$2y$10$oscjb7GKMRy6h0upj/cmjuMEG0DCTjTteisDwtbt/SYWTtz/ndlre', 'kepala', 0, '2025-02-11 08:56:48', '2025-02-12 13:51:11'),
(33, 'Ari budhi dharmawan', 'Ari budhi dharmawan', '$2y$10$dcHe/hrdlpTdrR79ONuZqui5Yxi3zNLGvBs1PdjMFsndQGxVuP6sa', 'karyawan', 1, '2025-02-11 08:58:01', '2025-02-11 08:58:01'),
(34, 'Dedi Dermawan', 'dedi', '$2y$10$wPHVgJ8TPNYYmO8OX2PikO6v8xT80B1eujeTOaA4rXMvqd.GMUZtC', 'kepala', 1, '2025-02-12 13:52:10', '2025-02-12 13:52:10');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_penilaian`
--

CREATE TABLE `tb_penilaian` (
  `id` int(11) NOT NULL,
  `karyawan_id` int(11) NOT NULL DEFAULT 0,
  `penilai` varchar(100) DEFAULT NULL,
  `tanggal_penilaian` date DEFAULT NULL,
  `transaksi` varchar(50) DEFAULT NULL,
  `id_pertanyaan` int(11) DEFAULT NULL,
  `pertanyaan` text DEFAULT NULL,
  `jawaban` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data untuk tabel `tb_penilaian`
--

INSERT INTO `tb_penilaian` (`id`, `karyawan_id`, `penilai`, `tanggal_penilaian`, `transaksi`, `id_pertanyaan`, `pertanyaan`, `jawaban`, `created_at`, `updated_at`, `deleted_at`) VALUES
(8, 9, ' admin', '2024-12-05', ' P06122024071051', 1, 'Kepatuhan terhadap jadwal?', 5, '2024-12-06 07:11:22', '2024-12-06 07:11:22', NULL),
(9, 9, ' admin', '2024-12-05', ' P06122024071051', 3, 'Kebersihan lingkungan', 4, '2024-12-06 07:11:24', '2024-12-06 07:11:24', NULL),
(10, 9, ' IRVAN ARDYANTO', '2024-12-20', ' P18122024220757', 1, 'Kepatuhan terhadap jadwal?', 2, '2024-12-18 22:08:36', '2024-12-18 22:08:36', NULL),
(11, 9, ' IRVAN ARDYANTO', '2024-12-20', ' P18122024220757', 3, 'Kebersihan lingkungan', 2, '2024-12-18 22:08:37', '2024-12-18 22:08:37', NULL),
(12, 9, ' IRVAN ARDYANTO', '2024-12-19', ' P18122024223839', 1, 'Kepatuhan terhadap jadwal?', 3, '2024-12-18 22:39:01', '2024-12-18 22:39:01', NULL),
(13, 9, ' IRVAN ARDYANTO', '2024-12-19', ' P18122024223839', 3, 'Kebersihan lingkungan', 1, '2024-12-18 22:39:01', '2024-12-18 22:39:01', NULL),
(14, 9, ' IRVAN ARDYANTO', '2024-12-23', ' P18122024223908', 1, 'Kepatuhan terhadap jadwal?', 4, '2024-12-18 22:39:28', '2024-12-18 22:39:28', NULL),
(15, 9, ' IRVAN ARDYANTO', '2024-12-23', ' P18122024223908', 3, 'Kebersihan lingkungan', 1, '2024-12-18 22:39:28', '2024-12-18 22:39:28', NULL),
(16, 9, ' IRVAN ARDYANTO', '2024-12-20', ' P20122024100154', 1, 'Kepatuhan terhadap jadwal?', 5, '2024-12-20 10:02:52', '2024-12-20 10:02:52', NULL),
(17, 9, ' IRVAN ARDYANTO', '2024-12-20', ' P20122024100154', 3, 'Kebersihan lingkungan', 4, '2024-12-20 10:02:52', '2024-12-20 10:02:52', NULL),
(18, 9, ' siti', '2024-12-23', ' P23122024225206', 1, 'Kepatuhan terhadap jadwal?', 1, '2024-12-23 22:52:29', '2024-12-23 22:52:29', NULL),
(19, 9, ' siti', '2024-12-23', ' P23122024225206', 3, 'Kebersihan lingkungan', 2, '2024-12-23 22:52:29', '2024-12-23 22:52:29', NULL),
(20, 9, ' admin', '2025-01-02', ' P02012025223314', 1, 'Kepatuhan terhadap jadwal?', 5, '2025-01-02 22:40:50', '2025-01-02 22:40:50', NULL),
(21, 9, ' admin', '2025-01-02', ' P02012025223314', 3, 'Kebersihan lingkungan', 1, '2025-01-02 22:40:52', '2025-01-02 22:40:52', NULL),
(22, 9, ' admin', '2025-01-02', ' P02012025224054', 1, 'Kepatuhan terhadap jadwal?', 3, '2025-01-02 22:43:36', '2025-01-02 22:43:36', NULL),
(23, 9, ' admin', '2025-01-02', ' P02012025224054', 3, 'Kebersihan lingkungan', 1, '2025-01-02 22:43:36', '2025-01-02 22:43:36', NULL),
(24, 9, ' admin', '2025-02-11', ' P10022025084703', 7, 'Apakah berangkat kerja tepat waktu?', 4, '2025-02-10 08:47:41', '2025-02-10 08:47:41', NULL),
(25, 9, ' admin', '2025-02-11', ' P10022025084703', 8, 'Apakah mengenakan seragam dengan rapi dan lengkap?', 3, '2025-02-10 08:47:43', '2025-02-10 08:47:43', NULL),
(26, 9, ' admin', '2025-02-11', ' P10022025084703', 9, 'Apakah melakukan patroli keamanan secara rutin?', 1, '2025-02-10 08:47:43', '2025-02-10 08:47:43', NULL),
(27, 9, ' admin', '2025-02-11', ' P10022025084703', 10, 'Apakah sigap dalam menangani keadaan darurat', 1, '2025-02-10 08:47:43', '2025-02-10 08:47:43', NULL),
(28, 9, ' admin', '2025-02-11', ' P10022025084703', 11, 'Apakah mengikuti prosedur keamanan yang telah ditetapkan?', 1, '2025-02-10 08:47:43', '2025-02-10 08:47:43', NULL),
(29, 9, ' admin', '2025-02-11', ' P10022025084703', 12, 'Apakah melayani tamu dengan sopan dan ramah?', 1, '2025-02-10 08:47:43', '2025-02-10 08:47:43', NULL),
(30, 11, ' Ari budhi dharmawan', '2025-02-12', ' P12022025134547', 19, 'Apakah berangkat kerja tepat waktu?', 3, '2025-02-12 13:48:06', '2025-02-12 13:48:06', NULL),
(31, 11, ' Ari budhi dharmawan', '2025-02-12', ' P12022025134547', 20, 'Apakah menjaga kebersihan area kerja dengan baik?', 3, '2025-02-12 13:48:06', '2025-02-12 13:48:06', NULL),
(32, 11, ' Ari budhi dharmawan', '2025-02-12', ' P12022025134547', 21, 'Apakah merapikan perlengkapan kebersihan setelah digunakan?', 2, '2025-02-12 13:48:06', '2025-02-12 13:48:06', NULL),
(33, 11, ' Ari budhi dharmawan', '2025-02-12', ' P12022025134547', 22, 'Apakah melayani permintaan karyawan dengan cepat dan ramah', 3, '2025-02-12 13:48:07', '2025-02-12 13:48:07', NULL),
(34, 11, ' Ari budhi dharmawan', '2025-02-12', ' P12022025134547', 23, 'Apakah mengikuti intruksi dari atasan dengan baik?', 2, '2025-02-12 13:48:07', '2025-02-12 13:48:07', NULL),
(35, 11, ' Ari budhi dharmawan', '2025-02-12', ' P12022025134547', 24, 'Apakah bisa bekerja sama dengan rekan kerja dalam menyelesaikan tugas?', 1, '2025-02-12 13:48:07', '2025-02-12 13:48:07', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_penilaian_header`
--

CREATE TABLE `tb_penilaian_header` (
  `id` int(11) NOT NULL,
  `id_karyawan` int(11) NOT NULL,
  `tgl_penilaian` date NOT NULL,
  `penilai` varchar(50) DEFAULT NULL,
  `transaksi` varchar(50) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data untuk tabel `tb_penilaian_header`
--

INSERT INTO `tb_penilaian_header` (`id`, `id_karyawan`, `tgl_penilaian`, `penilai`, `transaksi`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 5, '2024-12-04', ' admin', ' P06122024065936', '2024-12-06 06:59:48', '2024-12-06 06:59:48', NULL),
(2, 7, '2024-12-04', ' admin', ' P06122024070133', '2024-12-06 07:01:43', '2024-12-06 07:01:43', NULL),
(3, 8, '2024-12-03', ' admin', ' P06122024070313', '2024-12-06 07:03:24', '2024-12-06 07:03:24', NULL),
(4, 9, '2024-12-05', ' admin', ' P06122024071051', '2024-12-06 07:11:02', '2024-12-06 07:11:02', NULL),
(5, 9, '2024-12-20', ' IRVAN ARDYANTO', ' P18122024220757', '2024-12-18 22:08:21', '2024-12-18 22:08:21', NULL),
(6, 9, '2024-12-19', ' IRVAN ARDYANTO', ' P18122024223839', '2024-12-18 22:38:51', '2024-12-18 22:38:51', NULL),
(7, 9, '2024-12-23', ' IRVAN ARDYANTO', ' P18122024223908', '2024-12-18 22:39:20', '2024-12-18 22:39:20', NULL),
(8, 9, '2024-12-20', ' IRVAN ARDYANTO', ' P20122024100154', '2024-12-20 10:02:22', '2024-12-20 10:02:22', NULL),
(9, 9, '2024-12-23', ' siti', ' P23122024225206', '2024-12-23 22:52:21', '2024-12-23 22:52:21', NULL),
(10, 9, '2025-01-02', ' admin', ' P02012025223314', '2025-01-02 22:39:26', '2025-01-02 22:39:26', NULL),
(11, 9, '2025-01-02', ' admin', ' P02012025224054', '2025-01-02 22:41:14', '2025-01-02 22:41:14', NULL),
(12, 10, '2025-02-18', ' admin', ' P08022025101430', '2025-02-08 10:18:38', '2025-02-08 10:18:38', NULL),
(13, 9, '2025-02-11', ' admin', ' P10022025084703', '2025-02-10 08:47:18', '2025-02-10 08:47:18', NULL),
(14, 11, '0000-00-00', ' Ari budhi dharmawan', ' P11022025085849', '2025-02-11 09:08:50', '2025-02-11 09:08:50', NULL),
(15, 11, '2025-02-12', ' Ari budhi dharmawan', ' P12022025134547', '2025-02-12 13:47:17', '2025-02-12 13:47:17', NULL),
(16, 11, '2025-02-13', ' Ari budhi dharmawan', ' P12022025134807', '2025-02-12 13:48:27', '2025-02-12 13:48:27', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_pertanyaan`
--

CREATE TABLE `tb_pertanyaan` (
  `id_p` int(11) NOT NULL,
  `pertanyaan` varchar(100) NOT NULL,
  `bagian` varchar(50) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data untuk tabel `tb_pertanyaan`
--

INSERT INTO `tb_pertanyaan` (`id_p`, `pertanyaan`, `bagian`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Kepatuhan terhadap jadwal?', '1', '2024-10-15 10:07:09', '2025-02-10 08:33:26', '2025-02-10 08:33:26'),
(2, 'kebersihan', '2', '2024-10-15 11:16:29', '2024-10-16 18:55:38', '2024-10-16 18:55:38'),
(3, 'Kebersihan lingkungan', '1', '2024-10-15 20:35:34', '2025-02-10 08:33:32', '2025-02-10 08:33:32'),
(4, 'Apakah berangkat kerja nya tepat waktu?', '2', '2024-12-06 06:46:09', '2025-02-10 08:33:38', '2025-02-10 08:33:38'),
(5, 'Apakah dapat mengemudikan kendaraan dengan aman dan nyaman?', '4', '2024-12-06 06:48:48', '2025-02-10 08:33:42', '2025-02-10 08:33:42'),
(6, 'Apakah berangkat nya tepat waktu?', '1', '2025-01-02 22:48:47', '2025-02-10 08:33:48', '2025-02-10 08:33:48'),
(7, 'Apakah berangkat kerja tepat waktu?', '1', '2025-02-10 08:34:33', '2025-02-10 08:34:33', NULL),
(8, 'Apakah mengenakan seragam dengan rapi dan lengkap?', '1', '2025-02-10 08:35:19', '2025-02-10 08:35:19', NULL),
(9, 'Apakah melakukan patroli keamanan secara rutin?', '1', '2025-02-10 08:36:09', '2025-02-10 08:36:09', NULL),
(10, 'Apakah sigap dalam menangani keadaan darurat', '1', '2025-02-10 08:36:48', '2025-02-10 08:36:48', NULL),
(11, 'Apakah mengikuti prosedur keamanan yang telah ditetapkan?', '1', '2025-02-10 08:37:23', '2025-02-10 08:37:23', NULL),
(12, 'Apakah melayani tamu dengan sopan dan ramah?', '1', '2025-02-10 08:38:16', '2025-02-10 08:38:16', NULL),
(13, 'Apakah berangkat kerja tepat waktu?', '4', '2025-02-10 08:38:47', '2025-02-10 08:38:47', NULL),
(14, 'Apakah mengemudi dengan aman ?', '4', '2025-02-10 08:39:21', '2025-02-10 08:39:21', NULL),
(15, 'Apakah selalu rutin memeriksa kondisi kendaraan sebelum digunakan?', '4', '2025-02-10 08:40:04', '2025-02-10 08:40:04', NULL),
(16, 'Apakah menjaga kebersihan dan kerapihan kendaraan?', '4', '2025-02-10 08:40:41', '2025-02-10 08:40:41', NULL),
(17, 'Apakah berkomunikasi dengan baik?', '4', '2025-02-10 08:42:03', '2025-02-10 08:42:03', NULL),
(18, 'Apakah berpakaian dengan rapi?', '4', '2025-02-10 08:42:25', '2025-02-10 08:42:25', NULL),
(19, 'Apakah berangkat kerja tepat waktu?', '7', '2025-02-10 08:43:17', '2025-02-10 08:43:17', NULL),
(20, 'Apakah menjaga kebersihan area kerja dengan baik?', '7', '2025-02-10 08:44:01', '2025-02-10 08:44:01', NULL),
(21, 'Apakah merapikan perlengkapan kebersihan setelah digunakan?', '7', '2025-02-10 08:44:47', '2025-02-10 08:44:47', NULL),
(22, 'Apakah melayani permintaan karyawan dengan cepat dan ramah', '7', '2025-02-10 08:45:31', '2025-02-10 08:45:31', NULL),
(23, 'Apakah mengikuti intruksi dari atasan dengan baik?', '7', '2025-02-10 08:46:00', '2025-02-10 08:46:00', NULL),
(24, 'Apakah bisa bekerja sama dengan rekan kerja dalam menyelesaikan tugas?', '7', '2025-02-10 08:46:58', '2025-02-10 08:46:58', NULL);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tb_bagian`
--
ALTER TABLE `tb_bagian`
  ADD PRIMARY KEY (`id_bagian`);

--
-- Indeks untuk tabel `tb_karyawan`
--
ALTER TABLE `tb_karyawan`
  ADD PRIMARY KEY (`id_k`);

--
-- Indeks untuk tabel `tb_pengguna`
--
ALTER TABLE `tb_pengguna`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tb_penilaian`
--
ALTER TABLE `tb_penilaian`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indeks untuk tabel `tb_penilaian_header`
--
ALTER TABLE `tb_penilaian_header`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tb_pertanyaan`
--
ALTER TABLE `tb_pertanyaan`
  ADD PRIMARY KEY (`id_p`) USING BTREE;

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT untuk tabel `tb_bagian`
--
ALTER TABLE `tb_bagian`
  MODIFY `id_bagian` int(15) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `tb_karyawan`
--
ALTER TABLE `tb_karyawan`
  MODIFY `id_k` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT untuk tabel `tb_pengguna`
--
ALTER TABLE `tb_pengguna`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT untuk tabel `tb_penilaian`
--
ALTER TABLE `tb_penilaian`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT untuk tabel `tb_penilaian_header`
--
ALTER TABLE `tb_penilaian_header`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT untuk tabel `tb_pertanyaan`
--
ALTER TABLE `tb_pertanyaan`
  MODIFY `id_p` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
