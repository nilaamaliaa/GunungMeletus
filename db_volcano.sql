-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Waktu pembuatan: 01 Des 2026 pada 05.51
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
-- Database: `db_volcano`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `bencana`
--

CREATE TABLE `bencana` (
  `id` int(11) NOT NULL,
  `gunungId` varchar(50) DEFAULT NULL,
  `tahun` int(11) DEFAULT NULL,
  `gunung` varchar(100) DEFAULT NULL,
  `tanggal` varchar(50) DEFAULT NULL,
  `lokasi` varchar(255) DEFAULT NULL,
  `kronologi` text DEFAULT NULL,
  `korban_meninggal` int(11) DEFAULT NULL,
  `korban_hilang` int(11) DEFAULT NULL,
  `korban_lukaBerat` int(11) DEFAULT NULL,
  `korban_luka` int(11) DEFAULT NULL,
  `korban_mengungsi` int(11) DEFAULT NULL,
  `penyebabUtama` text DEFAULT NULL,
  `sumber` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `bencana`
--

INSERT INTO `bencana` (`id`, `gunungId`, `tahun`, `gunung`, `tanggal`, `lokasi`, `kronologi`, `korban_meninggal`, `korban_hilang`, `korban_lukaBerat`, `korban_luka`, `korban_mengungsi`, `penyebabUtama`, `sumber`) VALUES
(1, 'merapi', 2010, 'Gunung Merapi', '26 Oktober 2010', 'Perbatasan DIY dan Jawa Tengah', 'Erupsi dimulai 26 Oktober 2010. Ini adalah letusan terbesar sejak 1872, dengan material sekitar 140 juta m³.', 346, 5, 121, 0, 0, NULL, 'Data dari dokumen pengguna'),
(2, 'sinabung', 2014, 'Gunung Sinabung', '1 Februari 2014', 'Kabupaten Karo, Sumatera Utara', 'Sinabung erupsi berulang sejak 2010. Pada 1 Februari 2014, awan panas menerjang permukiman warga dan puluhan ribu orang mengungsi bertahun-tahun.', 16, 0, 0, 0, 0, 'awan panas', 'Data dari dokumen pengguna'),
(3, 'kelud', 2014, 'Gunung Kelud', '13 Februari 2014', 'Perbatasan Kediri, Blitar, dan Malang, Jawa Timur', 'Letusan eksplosif pada 13 Februari 2014. Abu vulkanik menyebar sampai Jawa Tengah, DIY, dan Jawa Barat, dan beberapa bandara sempat ditutup.', 4, 0, 0, 0, 0, NULL, 'Data dari dokumen pengguna'),
(4, 'sinabung', 2016, 'Gunung Sinabung', '21 Mei 2016', 'Kabupaten Karo, Sumatera Utara', 'Erupsi disertai awan panas pada 21 Mei 2016 yang menerjang warga di sekitar zona bahaya.', 7, 0, 0, 0, 0, 'awan panas', 'Data dari dokumen pengguna'),
(5, 'krakatau', 2018, 'Gunung Anak Krakatau', '22 Desember 2018', 'Selat Sunda (Banten dan Lampung)', 'Erupsi memicu longsoran bawah laut dan tsunami pada 22 Desember 2018 malam. Tsunami akibat erupsi Krakatau pernah terjadi pada 1883 dan 2018. Banyak korban jatuh di pantai tanpa peringatan dini.', 437, 10, 0, 14000, 33000, 'tsunami', 'Data dari dokumen pengguna'),
(6, 'semeru', 2021, 'Gunung Semeru', '4 Desember 2021', 'Kabupaten Lumajang, Jawa Timur', 'Erupsi dimulai 4 Desember 2021 setelah hujan deras meruntuhkan kubah lava di puncak. Awan panas dan lahar menerjang permukiman di sekitar Besuk Kobokan.', 69, 5, 0, 104, 10655, 'awan panas dan lahar', 'Data dari dokumen pengguna'),
(7, 'marapi', 2023, 'Gunung Marapi', '3 Desember 2023', 'Kabupaten Agam dan Tanah Datar, Sumatera Barat', 'Erupsi terjadi pada 3 Desember 2023 sekitar pukul 14.54 waktu setempat saat banyak pendaki berada di jalur. Pada Mei 2024, banjir lahar dingin dari gunung ini melanda lima kabupaten dan kota di Sumbar.', 24, 0, 0, 0, 0, NULL, 'Data dari dokumen pengguna'),
(8, 'lewotobi', 2024, 'Gunung Lewotobi Laki-laki', 'Awal November 2024 (dini hari)', 'Kabupaten Flores Timur, Nusa Tenggara Timur', 'Erupsi besar pada awal November 2024 dini hari. Letusan melanda tiga kecamatan di Flores Timur, dan lontaran material vulkanik menghancurkan permukiman.', 9, 0, 1, 0, 12673, 'lontaran material vulkanik', 'Data dari dokumen pengguna'),
(9, 'krakatau', 2026, 'Gunung Anak Krakatau', '4–6 September 2026', 'Selat Sunda', 'Erupsi menerus selama sekitar 25 jam, mulai 4 September 2026 pukul 23.07 WIB sampai 6 September pukul 00.04 WIB. Abu vulkanik menyebar ke sejumlah wilayah di Jawa dan Sumatra. Status diturunkan dari Siaga ke Waspada pada 21 September 2026.', 0, 0, 0, 0, 0, NULL, 'Data dari dokumen pengguna');

-- --------------------------------------------------------

--
-- Struktur dari tabel `content`
--

CREATE TABLE `content` (
  `id` varchar(50) NOT NULL,
  `json_data` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `content`
--

INSERT INTO `content` (`id`, `json_data`) VALUES
('main', '{\"umum\":{\"pengertian\":\"Gunung api adalah lubang atau celah di kerak bumi tempat magma (batuan cair panas dari dalam bumi), gas, dan abu keluar ke permukaan. Material yang menumpuk selama ribuan tahun membentuk kerucut atau kubah yang kita kenal sebagai gunung.\",\"fakta\":[\"Sekitar 127 gunung api aktif di Indonesia menurut PVMBG.\",\"Sekitar 13% gunung api aktif dunia ada di Indonesia.\",\"Indonesia berada di jalur Cincin Api Pasifik (Ring of Fire).\"],\"mengapa\":{\"j\":\"Mengapa Indonesia banyak gunung api?\",\"t\":\"Indonesia berada di pertemuan tiga lempeng besar: Indo-Australia, Eurasia, dan Pasifik. Lempeng Indo-Australia menunjam ke bawah lempeng Eurasia di sepanjang Sumatra, Jawa, Bali, hingga Nusa Tenggara. Di kedalaman tertentu batuan melebur menjadi magma dan naik membentuk deretan gunung api.\"},\"tipe\":[{\"j\":\"Stratovolcano\",\"t\":\"Kerucut tinggi berlapis lava dan material piroklastik. Contoh: Merapi, Semeru, Agung, Kerinci.\"},{\"j\":\"Kaldera\",\"t\":\"Cekungan besar akibat letusan sangat dahsyat yang meruntuhkan puncak. Contoh: Tambora, Toba, Krakatau, Bromo-Tengger.\"},{\"j\":\"Kubah lava\",\"t\":\"Lava kental menumpuk di kawah dan bisa runtuh menjadi awan panas. Contoh: Merapi, Sinabung.\"}],\"penyebab\":[{\"j\":\"Magma naik\",\"t\":\"Magma yang lebih ringan dari batuan sekitarnya bergerak naik dan mengumpul di dapur magma dekat permukaan.\"},{\"j\":\"Gas terperangkap\",\"t\":\"Gas terlarut (uap air, CO2, SO2) membentuk gelembung saat magma naik. Makin kental magma, makin sulit gas lepas, sehingga tekanan menumpuk dan memicu letusan eksplosif.\"},{\"j\":\"Kontak dengan air\",\"t\":\"Magma bertemu air tanah atau air danau kawah, mendadak menguap, dan menghasilkan letusan freatik atau freatomagmatik yang sering datang tanpa banyak tanda.\"},{\"j\":\"Gempa dan guncangan\",\"t\":\"Pergerakan magma menimbulkan gempa vulkanik. Gempa tektonik besar juga dapat memengaruhi tekanan dan celah di jalur magma.\"},{\"j\":\"Runtuhnya kubah atau lereng\",\"t\":\"Kubah lava yang tidak stabil atau lereng yang longsor melepaskan tekanan tiba-tiba, seperti pada awan panas guguran.\"}],\"tanda\":\"Peningkatan gempa vulkanik, tanah menggembung, suhu air dan kawah naik, gas belerang menyengat, hewan turun gunung, serta mata air mengering atau keruh. Tidak semua letusan memberi tanda yang jelas, jadi patuhi imbauan resmi.\",\"bahaya\":[{\"j\":\"Awan panas\",\"i\":\"<i class=\"bi bi-cloud-fog2\"></i>\",\"t\":\"Campuran gas dan abu bersuhu ratusan derajat yang meluncur sangat cepat menuruni lereng. Bahaya paling mematikan.\"},{\"j\":\"Lahar\",\"i\":\"<i class=\"bi bi-water\"></i>\",\"t\":\"Aliran lumpur dan batu dari endapan abu yang terbawa hujan. Bisa terjadi berbulan-bulan hingga bertahun-tahun setelah letusan.\"},{\"j\":\"Lontaran material\",\"i\":\"<i class=\"bi bi-fire\"></i>\",\"t\":\"Batu pijar dan bom vulkanik terlempar dari kawah dan jatuh di sekitar puncak.\"},{\"j\":\"Hujan abu\",\"i\":\"<i class=\"bi bi-cloud-haze2\"></i>\",\"t\":\"Mengganggu pernapasan dan mata, merusak atap, mencemari air, dan menutup bandara serta jalan.\"},{\"j\":\"Gas beracun\",\"i\":\"<i class=\"bi bi-wind\"></i>\",\"t\":\"CO2 dan SO2 dapat menumpuk di cekungan atau lembah dan berbahaya bagi pendaki dan warga.\"}]},\"levels\":[{\"n\":\"Level I – Normal\",\"w\":\"Hijau\",\"c\":\"#4caf50\",\"arti\":\"Aktivitas gunung berapi masih dalam kondisi normal dan belum menunjukkan peningkatan aktivitas yang signifikan.\",\"aksi\":\"Masyarakat dapat melakukan kegiatan sehari-hari dengan tetap memperhatikan informasi resmi.\"},{\"n\":\"Level II – Waspada\",\"w\":\"Kuning\",\"c\":\"#ffd600\",\"arti\":\"Mulai terlihat peningkatan aktivitas gunung berapi, misalnya peningkatan gempa vulkanik atau perubahan kondisi kawah.\",\"aksi\":\"Masyarakat meningkatkan kewaspadaan dan menghindari area yang dilarang, terutama sekitar kawah.\"},{\"n\":\"Level III – Siaga\",\"w\":\"Oranye\",\"c\":\"#FF6A00\",\"arti\":\"Aktivitas gunung meningkat semakin nyata dan potensi erupsi dapat mengancam kawasan di sekitar pusat erupsi.\",\"aksi\":\"Masyarakat meningkatkan kesiapsiagaan, menyiapkan kebutuhan evakuasi, dan mengikuti pembatasan aktivitas serta arahan petugas.\"},{\"n\":\"Level IV – Awas\",\"w\":\"Merah\",\"c\":\"#e53935\",\"arti\":\"Aktivitas gunung meningkat sangat nyata atau telah terjadi erupsi yang mengancam permukiman di sekitarnya.\",\"aksi\":\"Masyarakat yang berada di wilayah evakuasi harus segera mengungsi sesuai rekomendasi dan perintah pemerintah daerah.\"}],\"levelCatatan\":[\"Status aktivitas ditentukan oleh PVMBG berdasarkan karakteristik masing-masing gunung.\",\"Warna hijau, kuning, oranye, dan merah merupakan penanda tingkat peringatan yang juga digunakan dalam standar umum peringatan dini bencana BNPB.\",\"Status Awas tidak berarti seluruh wilayah di sekitar gunung harus dievakuasi. Wilayah yang harus dikosongkan ditentukan berdasarkan peta kawasan rawan bencana dan rekomendasi resmi.\",\"Tindakan masyarakat tidak hanya bergantung pada status gunung, tetapi juga lokasi tempat tinggal dan jenis ancaman yang mungkin terjadi.\"],\"lapisan\":{\"img\":\"images/ilustrasi/lapisan.jpg\",\"sumber\":\"https://roboguru.ruangguru.com/question/jelaskan-proses-pembentukan-dan-bagian-bagian-gunung-api-_QU-KUN0CYGE\",\"bagian\":[{\"j\":\"Kaldera\",\"t\":\"Kepundan yang sangat besar, luas, dan memiliki tebing yang curam. Kaldera terbentuk ketika gunung api meletus hebat sehingga puncak gunung api itu gugur ke dalam pipa kawah.\"},{\"j\":\"Kepundan\",\"t\":\"Tempat keluarnya magma, gas, atau cairan lainnya ke permukaan bumi.\"},{\"j\":\"Leleran lava\",\"t\":\"Lava yang mengalir dari lubang kawah sebagai akibat keluarnya magma ke permukaan bumi.\"},{\"j\":\"Pipa kepundan\",\"t\":\"Saluran keluarnya magma ke permukaan bumi.\"},{\"j\":\"Dapur magma\",\"t\":\"Ruang bawah tanah besar yang berisi batuan mencair yang berada di bawah permukaan kerak bumi.\"},{\"j\":\"Sill\",\"t\":\"Magma yang masuk di antara dua lapisan bahan sedimen dan membeku (intrusi datar).\"},{\"j\":\"Lakolit\",\"t\":\"Magma yang masuk di antara batuan sedimen dan menekan ke atas sehingga bagian di atasnya cembung dan bagian bawahnya datar.\"},{\"j\":\"Batolit\",\"t\":\"Magma yang menembus lapisan-lapisan batuan dan membeku di tengah jalan.\"}]},\"mitigasi\":[{\"k\":\"pra\",\"j\":\"Pra-Bencana (Sebelum Erupsi)\",\"i\":\"<i class=\"bi bi-backpack2\"></i>\",\"img\":\"images/ilustrasi/tas-siaga.jpg\",\"item\":[\"Kenali Jalur Evakuasi: pahami peta Kawasan Rawan Bencana (KRB) dan tentukan lokasi pengungsian terdekat.\",\"Mengenali tanda-tanda erupsi: perhatikan suhu meningkat, mata air mengering, sering terjadi gempa vulkanik lokal, dan hewan turun gunung.\",\"Menyiapkan Tas Siaga Bencana (TSB): tas tahan air berisi kebutuhan darurat keluarga untuk minimal 3 hari.\",\"Isi tas: dokumen penting (KTP, Kartu Keluarga, ijazah, surat berharga dalam kantong plastik).\",\"Obat-obatan pribadi, kotak P3K, dan pakaian pengganti lengkap untuk 3 hari.\",\"Makanan siap saji, air minum, senter, dan baterai cadangan.\",\"Masker (minimal N95) dan kacamata pelindung (goggles) untuk antisipasi abu vulkanik, serta uang tunai secukupnya.\"]},{\"k\":\"saat\",\"j\":\"Saat Terjadi Bencana (Erupsi)\",\"i\":\"<i class=\"bi bi-exclamation-octagon-fill\"></i>\",\"img\":\"images/ilustrasi/evakuasi.jpg\",\"item\":[\"Segera evakuasi: jika ada perintah mengungsi dari pihak berwenang (BPBD/PVMBG), segera tinggalkan area bahaya menuju titik kumpul.\",\"Gunakan APD lengkap: masker dan kacamata pelindung untuk mencegah bahaya abu vulkanik pada saluran pernapasan dan mata.\",\"Gunakan pakaian panjang: baju lengan panjang dan celana panjang untuk melindungi kulit dari hujan abu hangat atau iritasi.\",\"Hindari lembah dan sungai: tetap di tempat tinggi dan jauh dari aliran sungai untuk menghindari lahar dingin dan awan panas (wedhus gembel).\",\"Tetap di dalam ruangan: jika terjebak di rumah, tutup semua pintu, jendela, dan celah dengan kain basah agar abu tidak masuk.\"]},{\"k\":\"pasca\",\"j\":\"Pasca-Bencana (Setelah Erupsi)\",\"i\":\"<i class=\"bi bi-houses\"></i>\",\"img\":\"images/ilustrasi/pemulihan.jpg\",\"item\":[\"Pantau informasi resmi: dengarkan pengumuman BPBD atau pemerintah daerah sebelum memutuskan kembali ke rumah.\",\"Bersihkan atap rumah: bersihkan endapan abu tebal segera setelah situasi aman agar bangunan tidak roboh.\",\"Gunakan masker saat membersihkan abu: siram abu dengan air terlebih dahulu sebelum disapu agar tidak beterbangan dan terhirup.\",\"Waspadai lahar susulan: tetap jauhi alur sungai yang berhulu di puncak gunung, terutama saat hujan deras.\"]}],\"evakuasi\":{\"kartun\":[{\"i\":\"<i class=\"bi bi-phone-fill\"></i>\",\"j\":\"Pantau informasi resmi\",\"t\":\"Ikuti status gunung lewat MAGMA Indonesia, BNPB, BPBD, dan pengumuman aparat desa. Abaikan kabar yang belum jelas sumbernya. Begitu status naik ke Waspada atau Siaga, mulailah bersiap.\"},{\"i\":\"<i class=\"bi bi-backpack2\"></i>\",\"j\":\"Siapkan tas siaga\",\"t\":\"Isi tas dengan dokumen penting, obat pribadi, air minum, makanan tahan lama, senter, radio, masker, dan pakaian. Letakkan di dekat pintu agar bisa dibawa dalam hitungan detik.\"},{\"i\":\"<i class=\"bi bi-lungs\"></i>\",\"j\":\"Lindungi diri dari abu\",\"t\":\"Pakai masker N95 atau kain basah berlapis, kacamata pelindung, baju lengan panjang, dan topi. Jangan memakai lensa kontak. Saat hujan abu, tutup sumber air dan makanan.\"},{\"i\":\"<i class=\"bi bi-person-walking\"></i>\",\"j\":\"Tinggalkan zona bahaya\",\"t\":\"Berangkat saat diperintahkan, jangan menunggu letusan. Gunakan jalur evakuasi resmi, jauhi lembah dan bantaran sungai karena lahar dan awan panas mengalir di sana. Utamakan lansia, anak, dan ibu hamil.\"},{\"i\":\"<i class=\"bi bi-geo-alt-fill\"></i>\",\"j\":\"Menuju titik kumpul dan pengungsian\",\"t\":\"Lapor ke petugas di titik kumpul agar terdata. Gunakan hanya lokasi pengungsian yang ditetapkan BPBD. Jaga keluarga tetap bersama dan catat nomor kontak untuk anggota yang terpisah.\"},{\"i\":\"<i class=\"bi bi-check-circle-fill\"></i>\",\"j\":\"Tunggu pengumuman aman\",\"t\":\"Tetap di pengungsian sampai PVMBG dan BPBD menyatakan aman dan status turun. Jangan kembali hanya untuk mengambil barang. Saat pulang, waspadai abu licin di atap, air tercemar, dan lahar susulan saat hujan.\"}],\"foto\":[{\"j\":\"Peringatan dini dan pemantauan\",\"t\":\"Petugas pos pengamatan memantau gempa dan deformasi gunung sepanjang waktu. Peringatan sampai ke warga lewat sirene, pengeras suara masjid, relawan, dan pesan singkat.\"},{\"j\":\"Berangkat dengan kendaraan evakuasi\",\"t\":\"Warga biasanya dijemput truk TNI/Polri, bus, atau kendaraan desa di titik jemput. Bawa barang secukupnya agar perjalanan cepat.\"},{\"j\":\"Bergerak di tengah hujan abu\",\"t\":\"Dalam abu tebal, jarak pandang pendek dan jalan licin. Pakai masker dan kacamata, kendarai kendaraan perlahan, dan ikuti arahan petugas.\"},{\"j\":\"Kelompok rentan didahulukan\",\"t\":\"Lansia, anak, ibu hamil, dan penyandang disabilitas butuh bantuan ekstra dan menjadi prioritas dibantu relawan dan tim medis.\"},{\"j\":\"Pendataan di posko\",\"t\":\"Setibanya di lokasi, setiap pengungsi didata, diberi tempat, dan dicek kesehatannya. Pendataan memudahkan pencarian anggota keluarga yang terpisah.\"},{\"j\":\"Hidup di pengungsian\",\"t\":\"Pengungsian menyediakan dapur umum, air bersih, layanan kesehatan, dan ruang aman untuk anak. Jaga kebersihan dan patuhi aturan bersama.\"}],\"tas\":{\"Dokumen dan uang\":[\"KTP, KK, akta, ijazah (fotokopi)\",\"Uang tunai dan kartu ATM\",\"Catatan nomor darurat\"],\"Kesehatan\":[\"Masker N95 cadangan dan kacamata\",\"Obat pribadi dan P3K\",\"Perlengkapan bayi bila perlu\"],\"Logistik\":[\"Air minum dan makanan siap saji\",\"Senter, baterai, radio, power bank\",\"Pakaian dan selimut\"]},\"kontak\":[{\"n\":\"Darurat\",\"v\":\"112\"},{\"n\":\"BNPB\",\"v\":\"117\"},{\"n\":\"Basarnas\",\"v\":\"115\"},{\"n\":\"BPBD\",\"v\":\"Hubungi BPBD setempat\"}],\"kontakCatatan\":\"Pantau status gunung di aplikasi MAGMA Indonesia.\"},\"peringatan\":{\"alur\":[{\"j\":\"Pemantauan aktivitas gunung berapi\",\"s\":\"Sensor, kamera, satelit, dan pengamatan petugas\",\"t\":\"Petugas mengamati perubahan aktivitas gunung berapi menggunakan berbagai peralatan secara berkelanjutan untuk mengetahui apakah gunung dalam kondisi normal atau meningkat.\"},{\"j\":\"Pengumpulan dan pengolahan data\",\"s\":\"Data aktivitas gunung dikirim dan dianalisis\",\"t\":\"Data dari berbagai alat dikumpulkan di pos pengamatan atau pusat pemantauan lalu diolah untuk melihat perubahan aktivitas.\"},{\"j\":\"Analisis dan penentuan status\",\"s\":\"PVMBG menilai perkembangan aktivitas vulkanik\",\"t\":\"Petugas ahli menganalisis data untuk mengetahui tingkat aktivitas dan potensi bahaya. Hasilnya menjadi dasar penentuan status serta rekomendasi wilayah yang perlu dihindari.\"},{\"j\":\"Penyampaian peringatan dini\",\"s\":\"Informasi dikirim kepada pemerintah dan masyarakat\",\"t\":\"Informasi disampaikan melalui aplikasi, website resmi, media sosial, radio, televisi, sirene, dan pemberitahuan petugas setempat.\"},{\"j\":\"Tindakan masyarakat dan pemerintah\",\"s\":\"Persiapan, perlindungan diri, dan evakuasi sesuai arahan\",\"t\":\"Masyarakat mengikuti rekomendasi. Jika ada perintah evakuasi, segera menuju tempat pengungsian melalui jalur yang ditentukan.\"}],\"alat\":[{\"i\":\"<i class=\"bi bi-activity\"></i>\",\"j\":\"Seismograf (seismometer)\",\"t\":\"Mendeteksi dan merekam getaran atau gempa di dalam gunung berapi. Peningkatan gempa vulkanik dapat menjadi tanda pergerakan magma.\"},{\"i\":\"<i class=\"bi bi-crosshair\"></i>\",\"j\":\"GPS dan tiltmeter\",\"t\":\"Mengukur perubahan bentuk permukaan gunung, seperti penggelembungan atau kemiringan tubuh gunung akibat tekanan magma.\"},{\"i\":\"<i class=\"bi bi-moisture\"></i>\",\"j\":\"Sensor gas vulkanik\",\"t\":\"Mengukur kandungan dan perubahan jumlah gas seperti sulfur dioksida (SO₂) dan karbon dioksida (CO₂).\"},{\"i\":\"<i class=\"bi bi-camera-video\"></i>\",\"j\":\"Kamera CCTV dan kamera termal\",\"t\":\"Memantau kawah, asap, lava, dan perubahan suhu. Kamera termal membantu mengidentifikasi kenaikan suhu.\"},{\"i\":\"<i class=\"bi bi-globe-asia-australia\"></i>\",\"j\":\"Satelit pengamatan\",\"t\":\"Memantau suhu, sebaran abu vulkanik, dan perubahan kondisi permukaan gunung dari jarak jauh.\"},{\"i\":\"<i class=\"bi bi-cloud-sun\"></i>\",\"j\":\"Radar cuaca dan pemantauan atmosfer\",\"t\":\"Membantu mengamati penyebaran abu vulkanik. Informasi angin membantu memperkirakan arah sebaran abu.\"}],\"alatCatatan\":\"Tidak semua gunung berapi menggunakan seluruh peralatan tersebut. Jenis alat disesuaikan dengan karakteristik, tingkat aktivitas, dan kebutuhan pemantauan masing-masing gunung.\",\"media\":[{\"i\":\"<i class=\"bi bi-phone\"></i>\",\"j\":\"Aplikasi dan website\",\"t\":\"Menyampaikan status gunung, laporan aktivitas, peta kawasan rawan bencana, dan rekomendasi keselamatan.\"},{\"i\":\"<i class=\"bi bi-bell-fill\"></i>\",\"j\":\"Sirene peringatan\",\"t\":\"Tanda bahaya melalui suara keras agar warga di kawasan terdampak segera memperhatikan peringatan.\"},{\"i\":\"<i class=\"bi bi-broadcast\"></i>\",\"j\":\"Radio dan televisi\",\"t\":\"Menyebarkan informasi resmi, termasuk kepada mereka yang tidak memiliki akses internet.\"},{\"i\":\"<i class=\"bi bi-megaphone\"></i>\",\"j\":\"Pengeras suara dan petugas lapangan\",\"t\":\"Petugas BPBD, pemerintah desa, dan relawan memberi tahu langsung tentang ancaman dan prosedur evakuasi.\"},{\"i\":\"<i class=\"bi bi-chat-dots\"></i>\",\"j\":\"Media sosial dan pesan singkat\",\"t\":\"Menyebarkan peringatan dan pembaruan kondisi gunung lewat kanal komunikasi resmi.\"}],\"mediaCatatan\":\"Idealnya sistem tidak hanya mengandalkan satu media. Jika internet atau listrik terganggu, sirene, radio, dan petugas lapangan tetap dapat menyampaikan peringatan.\",\"aplikasi\":{\"n\":\"MAGMA Indonesia\",\"s\":\"Multiplatform Application for Geohazard Mitigation and Assessment in Indonesia\",\"t\":\"Platform digital yang dikembangkan PVMBG, Badan Geologi, Kementerian ESDM untuk menyampaikan informasi kebencanaan geologi kepada masyarakat.\",\"fitur\":[\"Informasi status aktivitas gunung berapi\",\"Laporan aktivitas gunung berapi (Volcanic Activity Report)\",\"Data pengamatan visual dan instrumental\",\"Peta lokasi gunung berapi dan kawasan rawan bencana\",\"Rekomendasi keselamatan bagi masyarakat dan pengunjung\",\"Pemantauan CCTV dan seismogram\",\"Informasi kebencanaan geologi lainnya\"],\"upd\":\"Pada 22 Oktober 2026, Badan Geologi mengumumkan pembaruan MAGMA Indonesia dengan dukungan berbagai perangkat, integrasi API, dan standar Common Alert Protocol (CAP) untuk penyebaran peringatan yang lebih terintegrasi.\",\"url\":\"https://magma.esdm.go.id\",\"lain\":[\"BPPTKG – informasi dan pemantauan aktivitas Gunung Merapi\",\"BNPB – informasi penanggulangan bencana nasional\",\"BPBD – informasi kebencanaan dan evakuasi di tingkat daerah\"]}},\"penanggulangan\":[{\"i\":\"<i class=\"bi bi-broadcast-pin\"></i>\",\"j\":\"Pemantauan aktivitas vulkanik terus-menerus\",\"t\":\"Memasang seismograf, GPS, dan sensor gas untuk mendeteksi peningkatan aktivitas magma. Data dipantau PVMBG sebagai dasar peringatan dini.\"},{\"i\":\"<i class=\"bi bi-bell-fill\"></i>\",\"j\":\"Pembangunan sistem peringatan dini\",\"t\":\"Menyebarkan status gunung (Normal, Waspada, Siaga, Awas) melalui sirene, radio, SMS, dan media sosial agar masyarakat segera bertindak.\"},{\"i\":\"<i class=\"bi bi-pin-map\"></i>\",\"j\":\"Penataan kawasan rawan bencana\",\"t\":\"Menetapkan Kawasan Rawan Bencana (KRB) I, II, dan III serta membatasi pembangunan permukiman di zona berbahaya.\"},{\"i\":\"<i class=\"bi bi-bricks\"></i>\",\"j\":\"Pembangunan sabo dam\",\"t\":\"Bendungan penahan lahar di sungai yang berhulu di gunung berapi, untuk mengurangi aliran lahar yang membawa batu dan pasir saat hujan setelah erupsi.\"},{\"i\":\"<i class=\"bi bi-tree-fill\"></i>\",\"j\":\"Reboisasi di lereng gunung\",\"t\":\"Menanam kembali vegetasi untuk mengurangi erosi dan membantu menahan material vulkanik agar tidak mudah terbawa air.\"}],\"referensi\":[{\"n\":\"Daftar gunung berapi di Indonesia (Wikipedia)\",\"u\":\"https://id.wikipedia.org/wiki/Daftar_gunung_berapi_di_Indonesia\"},{\"n\":\"MAGMA Indonesia (PVMBG)\",\"u\":\"https://magma.esdm.go.id\"},{\"n\":\"Smithsonian Global Volcanism Program\",\"u\":\"https://volcano.si.edu\"},{\"n\":\"BNPB\",\"u\":\"https://bnpb.go.id\"},{\"n\":\"Roboguru: bagian-bagian gunung api\",\"u\":\"https://roboguru.ruangguru.com/question/jelaskan-proses-pembentukan-dan-bagian-bagian-gunung-api-_QU-KUN0CYGE\"}]}');

-- --------------------------------------------------------

--
-- Struktur dari tabel `gunung`
--

CREATE TABLE `gunung` (
  `id` varchar(50) NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `provinsi` varchar(100) DEFAULT NULL,
  `lokasi` text DEFAULT NULL,
  `lat` decimal(10,6) DEFAULT NULL,
  `lng` decimal(10,6) DEFAULT NULL,
  `tinggi` int(11) DEFAULT NULL,
  `tipe` varchar(100) DEFAULT NULL,
  `terakhir` varchar(100) DEFAULT NULL,
  `fakta` text DEFAULT NULL,
  `catatan` text DEFAULT NULL,
  `gambar` varchar(255) DEFAULT NULL,
  `thumb` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `gunung`
--

INSERT INTO `gunung` (`id`, `nama`, `provinsi`, `lokasi`, `lat`, `lng`, `tinggi`, `tipe`, `terakhir`, `fakta`, `catatan`, `gambar`, `thumb`) VALUES
('agung', 'Agung', 'Bali', 'Karangasem', -8.342000, 115.508000, 3031, 'Stratovolkano', '18 Feb 1963 (VEI 5)', 'Tinggi 3.031 m menurut sumber terkini; versi lama menyebut 3.142 m.', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Agung.jpg', 'images/thumbs/Agung.jpg'),
('ambang', 'Ambang', 'Sulawesi Utara', 'Bolaang Mongondow', 0.750000, 124.420000, 1795, 'Stratovolkano', 'Data belum tersedia', 'Data belum tersedia', 'PERLU VERIFIKASI MANUAL: nilai tinggi/koordinat diisi dari Smithsonian GVP, tidak terbaca dari tabel Wikipedia.', 'images/Ambang.jpg', 'images/thumbs/Ambang.jpg'),
('apibanda', 'Api Banda', 'Maluku', 'Kepulauan Banda', -4.525000, 129.871000, 656, 'Stratovolkano', 'Data belum tersedia', 'Data belum tersedia', 'PERLU VERIFIKASI MANUAL: nilai tinggi/koordinat diisi dari Smithsonian GVP, tidak terbaca dari tabel Wikipedia.', 'images/ApiBanda.jpg', 'images/thumbs/ApiBanda.jpg'),
('awu', 'Awu', 'Sulawesi Utara', 'Pulau Sangihe', 3.689000, 125.447000, 1318, 'Stratovolkano', 'Data belum tersedia', 'Data belum tersedia', 'PERLU VERIFIKASI MANUAL: nilai tinggi/koordinat diisi dari Smithsonian GVP, tidak terbaca dari tabel Wikipedia.', 'images/Awu.jpg', 'images/thumbs/Awu.jpg'),
('batur', 'Batur', 'Bali', 'Bangli', -8.242000, 115.375000, 1717, 'Kaldera', '15 Mar 1999 (VEI 1)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Batur.JPG', 'images/thumbs/Batur.jpg'),
('bromo', 'Bromo (Tengger)', 'Jawa Timur', 'Probolinggo / Pasuruan / Malang / Lumajang', -7.942000, 112.950000, 2329, 'Kaldera (kompleks Tengger)', '8 Jun 2004 (VEI 2)', 'Bagian kompleks kaldera Tengger; destinasi wisata populer.', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Bromo.jpg', 'images/thumbs/Bromo.jpg'),
('ciremai', 'Ciremai', 'Jawa Barat', 'Kuningan / Majalengka', -6.892000, 108.400000, 3078, 'Stratovolkano', 'Data belum tersedia', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Ciremai.jpg', 'images/thumbs/Ciremai.jpg'),
('colo', 'Colo (Una-Una)', 'Sulawesi Tengah', 'Pulau Una-Una, Tojo Una-Una', -0.170000, 121.608000, 507, 'Stratovolkano', 'Data belum tersedia', 'Data belum tersedia', 'PERLU VERIFIKASI MANUAL: nilai tinggi/koordinat diisi dari Smithsonian GVP, tidak terbaca dari tabel Wikipedia.', 'images/Colo.jpg', 'images/thumbs/Colo.jpg'),
('dempo', 'Dempo', 'Sumatera Selatan', 'Pagar Alam', -4.030000, 103.130000, 3173, 'Stratovolkano', 'Okt 1994 (VEI 1)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Dempo.jpg', 'images/thumbs/Dempo.jpg'),
('dieng', 'Dieng', 'Jawa Tengah', 'Wonosobo / Banjarnegara', -7.200000, 109.920000, 2565, 'Kompleks', '31 Des 1996 (VEI 1)', 'Kompleks vulkanik dengan sekitar 20 kawah dan kerucut kecil.', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Dieng.jpg', 'images/thumbs/Dieng.jpg'),
('dukono', 'Dukono', 'Maluku Utara', 'Halmahera Utara', 1.693000, 127.894000, 1229, 'Kompleks', 'Data belum tersedia', 'Data belum tersedia', 'PERLU VERIFIKASI MANUAL: nilai tinggi/koordinat diisi dari Smithsonian GVP, tidak terbaca dari tabel Wikipedia.', 'images/Dukono.jpg', 'images/thumbs/Dukono.jpg'),
('ebulobo', 'Ebulobo', 'Nusa Tenggara Timur', 'Nagekeo', -8.820000, 121.180000, 2124, 'Stratovolkano', '27 Feb 1969 (VEI 2)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Ebulobo.webp', 'images/thumbs/Ebulobo.jpg'),
('egon', 'Egon', 'Nusa Tenggara Timur', 'Sikka', -8.670000, 122.450000, 1703, 'Stratovolkano', '6 Feb 2005 (VEI 1)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Egon.jpg', 'images/thumbs/Egon.jpg'),
('galunggung', 'Galunggung', 'Jawa Barat', 'Tasikmalaya', -7.250000, 108.058000, 2168, 'Stratovolkano', '9 Jan 1984 (VEI 1)', 'Erupsi besar 1982-1983.', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Galunggung.jpg', 'images/thumbs/Galunggung.jpg'),
('gamalama', 'Gamalama', 'Maluku Utara', 'Pulau Ternate', 0.800000, 127.330000, 1715, 'Stratovolkano', 'Data belum tersedia', 'Berada di Pulau Ternate, pusat perdagangan rempah sejak kedatangan Portugis 1512.', 'PERLU VERIFIKASI MANUAL: nilai tinggi/koordinat diisi dari Smithsonian GVP, tidak terbaca dari tabel Wikipedia.', 'images/Gamalama.jpg', 'images/thumbs/Gamalama.jpg'),
('gamkonora', 'Gamkonora', 'Maluku Utara', 'Halmahera Barat', 1.380000, 127.530000, 1635, 'Stratovolkano', 'Data belum tersedia', 'Data belum tersedia', 'PERLU VERIFIKASI MANUAL: nilai tinggi/koordinat diisi dari Smithsonian GVP, tidak terbaca dari tabel Wikipedia.', 'images/Gamkonora.jpg', 'images/thumbs/Gamkonora.jpg'),
('gede', 'Gede', 'Jawa Barat', 'Bogor / Cianjur / Sukabumi', -6.780000, 106.980000, 3026, 'Stratovolkano', 'Mar 1957', 'Tinggi 3.026 m menurut en.wikipedia; versi lama menyebut 2.958 m.', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Gede.jpg', 'images/thumbs/Gede.jpg'),
('geureudong', 'Geureudong', 'Aceh', 'Aceh Tengah / Bener Meriah', 4.813000, 96.820000, 2885, 'Stratovolkano', '1937', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Geureudong.jpg', 'images/thumbs/Geureudong.jpg'),
('guntur', 'Guntur', 'Jawa Barat', 'Garut', -7.143000, 107.840000, 2249, 'Kompleks', '16 Okt 1847 (VEI 2)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Guntur.jpg', 'images/thumbs/Guntur.jpg'),
('ibu', 'Ibu', 'Maluku Utara', 'Halmahera Barat', 1.488000, 127.630000, 1325, 'Stratovolkano', 'Data belum tersedia', 'Data belum tersedia', 'PERLU VERIFIKASI MANUAL: nilai tinggi/koordinat diisi dari Smithsonian GVP, tidak terbaca dari tabel Wikipedia.', 'images/Ibu.jpg', 'images/thumbs/Ibu.jpg'),
('iliboleng', 'Iliboleng', 'Nusa Tenggara Timur', 'Flores Timur', -8.342000, 123.258000, 1659, 'Stratovolkano', 'Jun 1993 (VEI 1)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Iliboleng.jpg', 'images/thumbs/Iliboleng.jpg'),
('iliwerung', 'Iliwerung', 'Nusa Tenggara Timur', 'Lembata', -8.530000, 123.570000, 1018, 'Kompleks', '22 Mei 1999 (VEI 0)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Iliwerung.jpg', 'images/thumbs/Iliwerung.jpg'),
('inelika', 'Ine Lika', 'Nusa Tenggara Timur', 'Ngada', -8.730000, 120.980000, 1559, 'Kompleks', '11 Jan 2001 (VEI 2)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/IneLika.jpg', 'images/thumbs/IneLika.jpg'),
('iya', 'Iya', 'Nusa Tenggara Timur', 'Ende', -8.897000, 121.645000, 637, 'Stratovolkano', '27 Jan 1969 (VEI 3)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Iya.jpg', 'images/thumbs/Iya.jpg'),
('kaba', 'Kaba', 'Bengkulu', 'Rejang Lebong', -3.520000, 102.620000, 1952, 'Stratovolkano', '22 Agu 2000 (VEI 1)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Kaba.jpg', 'images/thumbs/Kaba.jpg'),
('karangetang', 'Karangetang', 'Sulawesi Utara', 'Pulau Siau, Sitaro', 2.780000, 125.407000, 1797, 'Stratovolkano', 'Data belum tersedia', 'Data belum tersedia', 'PERLU VERIFIKASI MANUAL: nilai tinggi/koordinat diisi dari Smithsonian GVP, tidak terbaca dari tabel Wikipedia.', 'images/Karangetang.jpg', 'images/thumbs/Karangetang.jpg'),
('kelimutu', 'Kelimutu', 'Nusa Tenggara Timur', 'Ende', -8.770000, 121.820000, 1639, 'Kompleks', '3 Jun 1968 (VEI 1)', 'Terkenal dengan danau kawah tiga warna.', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Kelimutu.jpg', 'images/thumbs/Kelimutu.jpg'),
('kelud', 'Kelud', 'Jawa Timur', 'Kediri / Blitar / Malang', -7.930000, 112.308000, 1731, 'Stratovolkano', '10 Feb 1990 (VEI 4); letusan besar berikutnya 2014 (perlu verifikasi)', 'Meletus lebih dari 30 kali sejak 1000 M; letusan terbesar VEI 5.', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Kelud.jpg', 'images/thumbs/Kelud.jpg'),
('kerinci', 'Kerinci', 'Jambi', 'Kerinci (berbatasan Sumatera Barat)', -1.697000, 101.264000, 3805, 'Stratovolkano', '2004 (VEI 2)', 'Gunung api tertinggi di Sumatra dan puncak tertinggi Bukit Barisan.', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Kerinci.jpg', 'images/thumbs/Kerinci.jpg'),
('kiaraberesgagak', 'Kiaraberes-Gagak', 'Jawa Barat', 'Bogor / Sukabumi', -6.730000, 106.650000, 1511, 'Stratovolkano', '6 Apr 1939 (VEI 1)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/KiaraberesGagak.jpg', 'images/thumbs/KiaraberesGagak.jpg'),
('kiebesi', 'Kie Besi', 'Maluku Utara', 'Pulau Makian', 0.320000, 127.400000, 1357, 'Stratovolkano', 'Data belum tersedia', 'Data belum tersedia', 'PERLU VERIFIKASI MANUAL: nilai tinggi/koordinat diisi dari Smithsonian GVP, tidak terbaca dari tabel Wikipedia.', 'images/KieBesi.jpg', 'images/thumbs/KieBesi.jpg'),
('krakatau', 'Krakatau', 'Lampung', 'Selat Sunda', -6.102000, 105.423000, 813, 'Kaldera', '2001 (catatan Wikipedia lama); Anak Krakatau aktif sesudahnya', 'Letusan 1883 (VEI 6) terdengar hingga Pulau Rodrigues (±4.800 km); Anak Krakatau muncul 1930. Puncak Krakatau adalah Rakata, bukan Anak Krakatau.', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Krakatau.jpg', 'images/thumbs/Krakatau.jpg'),
('lawu', 'Lawu', 'Jawa Tengah / Jawa Timur', 'Karanganyar / Magetan', -7.625000, 111.192000, 3265, 'Stratovolkano', '28 Nov 1885 (VEI 1)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Lawu.jpg', 'images/thumbs/Lawu.jpg'),
('lemongan', 'Lemongan', 'Jawa Timur', 'Lumajang', -7.979000, 113.342000, 1651, 'Stratovolkano', '5 Feb 1898 (VEI 2)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Lemongan.jpg', 'images/thumbs/Lemongan.jpg'),
('lewotobi', 'Lewotobi', 'Nusa Tenggara Timur', 'Flores Timur', -8.542000, 122.775000, 1703, 'Stratovolkano', '30 Mei 2003 (VEI 2)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Lewotobi.jpeg', 'images/thumbs/Lewotobi.jpg'),
('lewotolo', 'Lewotolo', 'Nusa Tenggara Timur', 'Lembata', -8.272000, 123.505000, 1423, 'Stratovolkano', '15 Des 1951 (VEI 2)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Lewotolo.jpg', 'images/thumbs/Lewotolo.jpg'),
('lokon', 'Lokon', 'Sulawesi Utara', 'Tomohon', 1.358000, 124.792000, 1580, 'Stratovolkano', 'Data belum tersedia', 'Data belum tersedia', 'PERLU VERIFIKASI MANUAL: nilai tinggi/koordinat diisi dari Smithsonian GVP, tidak terbaca dari tabel Wikipedia.', 'images/Lokon.JPG', 'images/thumbs/Lokon.jpg'),
('mahawu', 'Mahawu', 'Sulawesi Utara', 'Tomohon', 1.358000, 124.858000, 1324, 'Stratovolkano', 'Data belum tersedia', 'Data belum tersedia', 'PERLU VERIFIKASI MANUAL: nilai tinggi/koordinat diisi dari Smithsonian GVP, tidak terbaca dari tabel Wikipedia.', 'images/Mahawu.jpg', 'images/thumbs/Mahawu.jpg'),
('marapi', 'Marapi', 'Sumatera Barat', 'Agam / Tanah Datar', -0.381000, 100.473000, 2891, 'Kompleks', 'Erupsi Des 2023 (dan 2004)', 'Erupsi Desember 2023 tercatat di Wikipedia dengan rujukan BBC Indonesia.', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Marapi.jpg', 'images/thumbs/Marapi.jpg'),
('merapi', 'Merapi', 'Jawa Tengah / DI Yogyakarta', 'Sleman / Magelang / Klaten / Boyolali', -7.542000, 110.442000, 2968, 'Stratovolkano', 'Aktif; letusan besar 2010', 'Gunung Api Dekade Ini sejak 1995; telah meletus lebih dari 100 kali.', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Merapi.webp', 'images/thumbs/Merapi.jpg'),
('merbabu', 'Merbabu', 'Jawa Tengah', 'Boyolali / Magelang / Semarang', -7.450000, 110.430000, 3145, 'Stratovolkano', '1797 (VEI 2)', 'Gunung terdekat dari Merapi.', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Merbabu.jpg', 'images/thumbs/Merbabu.jpg'),
('muria', 'Muria', 'Jawa Tengah', 'Kudus / Jepara / Pati', -6.620000, 110.880000, 1625, 'Stratovolkano', '160 SM ± 30 tahun', 'Dahulu pulau tersendiri yang terpisah dari Pulau Jawa.', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Muria.webp', 'images/thumbs/Muria.jpg'),
('nila', 'Nila', 'Maluku', 'Laut Banda', -6.730000, 129.500000, 781, 'Stratovolkano', 'Data belum tersedia', 'Data belum tersedia', 'PERLU VERIFIKASI MANUAL: nilai tinggi/koordinat diisi dari Smithsonian GVP, tidak terbaca dari tabel Wikipedia.', 'images/Nila.jpg', 'images/thumbs/Nila.jpg'),
('papandayan', 'Papandayan', 'Jawa Barat', 'Garut', -7.320000, 107.730000, 2665, 'Stratovolkano', '11 Nov 2002 (VEI 2)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Papandayan.png', 'images/thumbs/Papandayan.jpg'),
('peuetsague', 'Peut Sague', 'Aceh', 'Pidie / Aceh Tengah', 4.914000, 96.329000, 2801, 'Kompleks', '25 Des 2000 (VEI 2)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/PeuetSague.jpg', 'images/thumbs/PeuetSague.jpg'),
('pulauweh', 'Weh (Pulau Weh)', 'Aceh', 'Pulau Weh, Sabang', 5.820000, 95.280000, 617, 'Stratovolkano', 'Pleistosen', 'Satu-satunya dari 35 gunung api aktif Sumatra yang terpisah dari daratan utama.', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/PulauWeh.jpg', 'images/thumbs/PulauWeh.jpg'),
('rajabasa', 'Rajabasa', 'Lampung', 'Lampung Selatan', -5.780000, 105.625000, 1281, 'Stratovolkano', 'Data belum tersedia', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Rajabasa.jpg', 'images/thumbs/Rajabasa.jpg'),
('ranakah', 'Ranakah', 'Nusa Tenggara Timur', 'Manggarai', -8.620000, 120.520000, 2100, 'Kubah lava', 'Mar 1991 (VEI 1)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Ranakah.webp', 'images/thumbs/Ranakah.jpg'),
('raung', 'Raung', 'Jawa Timur', 'Banyuwangi / Bondowoso / Jember', -8.125000, 114.042000, 3332, 'Stratovolkano', '2 Jun 2002 (VEI 2)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Raung.jpg', 'images/thumbs/Raung.jpg'),
('rinjani', 'Rinjani', 'Nusa Tenggara Barat', 'Lombok', -8.420000, 116.470000, 3726, 'Stratovolkano', '1 Okt 2004 (VEI 2)', 'Gunung api tertinggi kedua di Indonesia.', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Rinjani.jpg', 'images/thumbs/Rinjani.jpg'),
('rokatenda', 'Rokatenda (Paluweh)', 'Nusa Tenggara Timur', 'Pulau Palue, Sikka', -8.320000, 121.708000, 875, 'Stratovolkano', '3 Feb 1985 (VEI 1)', 'Nama Wikipedia: Paluweh.', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Rokatenda.jpg', 'images/thumbs/Rokatenda.jpg'),
('ruang', 'Ruang', 'Sulawesi Utara', 'Pulau Ruang, Sitaro', 2.300000, 125.370000, 725, 'Stratovolkano', 'Data belum tersedia', 'Data belum tersedia', 'PERLU VERIFIKASI MANUAL: nilai tinggi/koordinat diisi dari Smithsonian GVP, tidak terbaca dari tabel Wikipedia.', 'images/Ruang.JPG', 'images/thumbs/Ruang.jpg'),
('salak', 'Salak', 'Jawa Barat', 'Bogor / Sukabumi', -6.720000, 106.730000, 2211, 'Stratovolkano', '31 Jan 1938 (VEI 2)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Salak.jpg', 'images/thumbs/Salak.jpg'),
('sangeangapi', 'Sangeang Api', 'Nusa Tenggara Barat', 'Pulau Sangeang, Bima', -8.200000, 119.070000, 1949, 'Kompleks', '30 Jul 1985 (VEI 3)', 'Seluruh pulaunya adalah gunung api.', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/SangeangApi.jpg', 'images/thumbs/SangeangApi.jpg'),
('semeru', 'Semeru', 'Jawa Timur', 'Lumajang / Malang', -8.108000, 112.920000, 3676, 'Stratovolkano', 'Erupsi terus-menerus sejak 1967; awan panas Des 2021', 'Gunung tertinggi di Pulau Jawa.', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Semeru.jpg', 'images/thumbs/Semeru.jpg'),
('seulawahagam', 'Seulawah Agam', 'Aceh', 'Aceh Besar', 5.448000, 95.658000, 1810, 'Stratovolkano', '1839 (VEI 2)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/SeulawahAgam.jpg', 'images/thumbs/SeulawahAgam.jpg'),
('sibayak', 'Sibayak', 'Sumatera Utara', 'Karo', 3.230000, 98.520000, 2212, 'Stratovolkano', '1881', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Sibayak.jpeg', 'images/thumbs/Sibayak.jpg'),
('sinabung', 'Sinabung', 'Sumatera Utara', 'Karo', 3.170000, 98.392000, 2460, 'Stratovolkano', 'Aktif kembali sejak 2010, meletus 2013', 'Terakhir meletus pada 1600-an sebelum aktif kembali pada 2010.', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Sinabung.JPG', 'images/thumbs/Sinabung.jpg'),
('sindoro', 'Sindoro', 'Jawa Tengah', 'Temanggung / Wonosobo', -7.300000, 109.992000, 3136, 'Stratovolkano', '29 Okt 1971 (VEI 2)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Sindoro.jpg', 'images/thumbs/Sindoro.jpg'),
('sirung', 'Sirung', 'Nusa Tenggara Timur', 'Alor', -8.508000, 124.130000, 862, 'Kompleks', '1970 (VEI 2)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Sirung.jpg', 'images/thumbs/Sirung.jpg'),
('slamet', 'Slamet', 'Jawa Tengah', 'Banyumas / Purbalingga / Tegal', -7.242000, 109.208000, 3428, 'Stratovolkano', '1 Mei 1999 (VEI 1)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Slamet.webp', 'images/thumbs/Slamet.jpg'),
('soputan', 'Soputan', 'Sulawesi Utara', 'Minahasa Selatan', 1.108000, 124.725000, 1784, 'Stratovolkano', 'Data belum tersedia', 'Data belum tersedia', 'PERLU VERIFIKASI MANUAL: nilai tinggi/koordinat diisi dari Smithsonian GVP, tidak terbaca dari tabel Wikipedia.', 'images/Soputan.jpg', 'images/thumbs/Soputan.jpg'),
('sorikmarapi', 'Sorik Marapi', 'Sumatera Utara', 'Mandailing Natal', 0.686000, 99.539000, 2145, 'Stratovolkano', '1986 (VEI 1)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/SorikMarapi.jpg', 'images/thumbs/SorikMarapi.jpg'),
('sumbing', 'Sumbing (Sumatra)', 'Jambi', 'Jambi / Sumatera Barat', -2.414000, 101.728000, 2507, 'Stratovolkano', '23 Mei 1921 (VEI 2)', '[Nama file ambigu: dianggap Sumbing Sumatra]', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Sumbing.jpg', 'images/thumbs/Sumbing.jpg'),
('sumbingjawatengah', 'Sumbing (Jawa Tengah)', 'Jawa Tengah', 'Magelang / Temanggung / Wonosobo', -7.384000, 110.070000, 3371, 'Stratovolkano', '1730 (VEI 1)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/SumbingJawaTengah.jpg', 'images/thumbs/SumbingJawaTengah.jpg'),
('suoh', 'Suoh', 'Lampung', 'Lampung Barat', -5.250000, 104.270000, 1000, 'Kaldera', '10 Jul 1933 (VEI 4)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Suoh.jpg', 'images/thumbs/Suoh.jpg'),
('talang', 'Talang', 'Sumatera Barat', 'Solok', -0.978000, 100.679000, 2597, 'Stratovolkano', '12 Apr 2005 (VEI 2)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Talang.jpeg', 'images/thumbs/Talang.jpg'),
('tambora', 'Tambora', 'Nusa Tenggara Barat', 'Sumbawa', -8.250000, 118.000000, 2850, 'Stratovolkano', '1967 ± 20 tahun (VEI 0)', 'Letusan 5 April 1815 (VEI 7) adalah yang terhebat dalam catatan sejarah modern.', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Tambora.jpg', 'images/thumbs/Tambora.jpg'),
('tandikat', 'Tandikat', 'Sumatera Barat', 'Padang Pariaman / Tanah Datar', -0.433000, 100.317000, 2438, 'Stratovolkano', '1924 (VEI 1)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Tandikat.jpg', 'images/thumbs/Tandikat.jpg'),
('tangkoko', 'Tangkoko', 'Sulawesi Utara', 'Bitung', 1.520000, 125.200000, 1109, 'Stratovolkano', 'Data belum tersedia', 'Data belum tersedia', 'PERLU VERIFIKASI MANUAL: nilai tinggi/koordinat diisi dari Smithsonian GVP, tidak terbaca dari tabel Wikipedia.', 'images/Tangkoko.jpg', 'images/thumbs/Tangkoko.jpg'),
('tangkubanparahu', 'Tangkuban Parahu', 'Jawa Barat', 'Bandung Barat / Subang', -6.770000, 107.600000, 2084, 'Stratovolkano', '14 Sep 1983 (VEI 1)', 'Data belum tersedia', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/TangkubanParahu.jpg', 'images/thumbs/TangkubanParahu.jpg'),
('toba', 'Toba', 'Sumatera Utara', 'Danau Toba', 2.580000, 98.830000, 2157, 'Supervolkano (kaldera)', 'Data belum tersedia', 'Letusan sekitar 74.000 tahun lalu (VEI 8), memicu musim dingin vulkanik.', 'Data dari tabel daftar gunung api (Wikipedia/GVP); verifikasi ke id.wikipedia & magma.esdm.go.id.', 'images/Toba.webp', 'images/thumbs/Toba.jpg'),
('wetar', 'Wetar', 'Maluku', 'Pulau Wetar, Maluku Barat Daya', -7.800000, 126.200000, NULL, 'Data belum tersedia', 'Data belum tersedia', 'Koordinat PERKIRAAN (pusat Pulau Wetar); tidak ditemukan di sumber yang bisa dibaca.', 'PERLU VERIFIKASI MANUAL: nilai tinggi/koordinat diisi dari Smithsonian GVP, tidak terbaca dari tabel Wikipedia.', 'images/Wetar.webp', 'images/thumbs/Wetar.jpg'),
('wurlali', 'Wurlali', 'Maluku', 'Pulau Damar, Maluku Barat Daya', -7.120000, 128.675000, 868, 'Stratovolkano', 'Data belum tersedia', 'Data belum tersedia', 'PERLU VERIFIKASI MANUAL: nilai tinggi/koordinat diisi dari Smithsonian GVP, tidak terbaca dari tabel Wikipedia.', 'images/Wurlali.jpg', 'images/thumbs/Wurlali.jpg');

-- --------------------------------------------------------

--
-- Struktur dari tabel `letusan_tahunan`
--

CREATE TABLE `letusan_tahunan` (
  `id` int(11) NOT NULL,
  `gunung` varchar(100) DEFAULT NULL,
  `tahun_mulai` int(11) DEFAULT NULL,
  `tahun_selesai` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `letusan_tahunan`
--

INSERT INTO `letusan_tahunan` (`id`, `gunung`, `tahun_mulai`, `tahun_selesai`) VALUES
(1, 'Semeru', 1967, 2009),
(2, 'Dukono', 1933, 2023),
(3, 'Merapi', 1992, 2002),
(4, 'Karangetang', 1999, 2003),
(5, 'Batur', 1999, 2000),
(6, 'Peuet Sague', 2000, 2000),
(7, 'Tengger Caldera', 2000, 2001),
(8, 'Kaba', 2000, 2000),
(9, 'Raung', 2000, 2000),
(10, 'Krakatau', 2000, 2000),
(11, 'Soputan', 2000, 2003),
(12, 'Lokon-Empung', 2000, 2001),
(13, 'Marapi', 2000, 2000),
(14, 'Talang', 2001, 2001),
(15, 'Krakatau', 2001, 2001),
(16, 'Ibu', 2001, 2001),
(17, 'Kerinci', 2001, 2002),
(18, 'Marapi', 2001, 2001),
(19, 'Inielika', 2001, 2001),
(20, 'Lokon-Empung', 2002, 2002),
(21, 'Raung', 2002, 2002),
(22, 'Lewotobi', 2002, 2002),
(23, 'Ruang', 2002, 2002),
(24, 'Papandayan', 2002, 2002),
(25, 'Lokon-Empung', 2002, 2003),
(26, 'Lewotobi', 2003, 2003),
(27, 'Leroboleng', 2003, 2003),
(28, 'Dieng', 2003, 2003),
(29, 'Gamalama', 2003, 2003),
(30, 'Lokon-Empung', 2003, 2003),
(31, 'Egon', 2004, 2004),
(32, 'Karangetang', 2004, 2005),
(33, 'Ibu', 2004, 2005),
(34, 'Awu', 2004, 2004),
(35, 'Tengger Caldera', 2004, 2004),
(36, 'Kerinci', 2004, 2004),
(37, 'Marapi', 2004, 2004),
(38, 'Rinjani', 2004, 2004),
(39, 'Soputan', 2004, 2004),
(40, 'Egon', 2005, 2005),
(41, 'Talang', 2005, 2005),
(42, 'Soputan', 2005, 2005),
(43, 'Soputan', 2005, 2006),
(44, 'Ambang', 2005, 2005),
(45, 'Merapi', 2006, 2007),
(46, 'Karangetang', 2006, 2007),
(47, 'Talang', 2006, 2006),
(48, 'Dempo', 2006, 2006),
(49, 'Soputan', 2006, 2006),
(50, 'Batu Tara', 2007, 2015),
(51, 'Talang', 2007, 2007),
(52, 'Soputan', 2007, 2007),
(53, 'Gamkonora', 2007, 2007),
(54, 'Raung', 2007, 2007),
(55, 'Kerinci', 2007, 2007),
(56, 'Kelud', 2007, 2008),
(57, 'Krakatau', 2007, 2008),
(58, 'Karangetang', 2008, 2010),
(59, 'Kerinci', 2008, 2008),
(60, 'Ibu', 2008, 2023),
(61, 'Egon', 2008, 2008),
(62, 'Soputan', 2008, 2008),
(63, 'Raung', 2008, 2008),
(64, 'Dempo', 2009, 2009),
(65, 'Dieng', 2009, 2009),
(66, 'Krakatau', 2009, 2009),
(67, 'Kerinci', 2009, 2009),
(68, 'Slamet', 2009, 2009),
(69, 'Rinjani', 2009, 2010),
(70, 'Semeru', 2010, 2010),
(71, 'Sinabung', 2010, 2010),
(72, 'Krakatau', 2010, 2012),
(73, 'Merapi', 2010, 2010),
(74, 'Tengger Caldera', 2010, 2011),
(75, 'Lokon-Empung', 2011, 2011),
(76, 'Karangetang', 2011, 2011),
(77, 'Merapi', 2011, 2011),
(78, 'Semeru', 2011, 2012),
(79, 'Lokon-Empung', 2011, 2012),
(80, 'Soputan', 2011, 2011),
(81, 'Marapi', 2011, 2011),
(82, 'Gamalama', 2011, 2011),
(83, 'Kerinci', 2011, 2011),
(84, 'Lewotolok', 2012, 2012),
(85, 'Marapi', 2012, 2012),
(86, 'Sirung', 2012, 2012),
(87, 'Karangetang', 2012, 2013),
(88, 'Soputan', 2012, 2012),
(89, 'Gamalama', 2012, 2012),
(90, 'Lokon-Empung', 2012, 2013),
(91, 'Paluweh', 2012, 2013),
(92, 'Raung', 2012, 2013),
(93, 'Tangkuban Parahu', 2013, 2013),
(94, 'Krakatau', 2013, 2013),
(95, 'Kerinci', 2013, 2013),
(96, 'Raung', 2013, 2013),
(97, 'Merapi', 2013, 2013),
(98, 'Iliwerung', 2013, 2013),
(99, 'Sinabung', 2013, 2018),
(100, 'Semeru', 2013, 2013),
(101, 'Raung', 2014, 2015),
(102, 'Marapi', 2014, 2014),
(103, 'Karangetang', 2014, 2014),
(104, 'Karangetang', 2014, 2016),
(105, 'Kelud', 2014, 2014),
(106, 'Slamet', 2014, 2014),
(107, 'Merapi', 2014, 2014),
(108, 'Krakatau', 2014, 2014),
(109, 'Semeru', 2014, 2017),
(110, 'Sangeang Api', 2014, 2015),
(111, 'Gamalama', 2014, 2014),
(112, 'Soputan', 2015, 2015),
(113, 'Lokon-Empung', 2015, 2015),
(114, 'Sirung', 2015, 2015),
(115, 'Gamalama', 2015, 2015),
(116, 'Rinjani', 2015, 2015),
(117, 'Tengger Caldera', 2015, 2016),
(118, 'Marapi', 2015, 2015),
(119, 'Soputan', 2016, 2016),
(120, 'Kerinci', 2016, 2016),
(121, 'Rinjani', 2016, 2016),
(122, 'Gamalama', 2016, 2016),
(123, 'Krakatau', 2017, 2017),
(124, 'Dieng', 2017, 2017),
(125, 'Marapi', 2017, 2017),
(126, 'Semeru', 2017, 2023),
(127, 'Sangeang Api', 2017, 2020),
(128, 'Kerinci', 2017, 2017),
(129, 'Dempo', 2017, 2017),
(130, 'Agung', 2017, 2019),
(131, 'Karangetang', 2018, 2018),
(132, 'Dieng', 2018, 2018),
(133, 'Kerinci', 2018, 2021),
(134, 'Marapi', 2018, 2018),
(135, 'Merapi', 2018, 2020),
(136, 'Krakatau', 2018, 2020),
(137, 'Soputan', 2018, 2018),
(138, 'Gamalama', 2018, 2018),
(139, 'Karangetang', 2018, 2023),
(140, 'Sinabung', 2019, 2019),
(141, 'Tengger Caldera', 2019, 2019),
(142, 'Tangkuban Parahu', 2019, 2019),
(143, 'Soputan', 2020, 2020),
(144, 'Raung', 2020, 2020),
(145, 'Sinabung', 2020, 2021),
(146, 'Lewotolok', 2020, 2023),
(147, 'Tengger Caldera', 2020, 2020),
(148, 'Merapi', 2020, 2023),
(149, 'Raung', 2021, 2021),
(150, 'Dieng', 2021, 2021),
(151, 'Krakatau', 2021, 2023),
(152, 'Sirung', 2021, 2021),
(153, 'Iliwerung', 2021, 2021),
(154, 'Sangeang Api', 2022, 2022),
(155, 'Raung', 2022, 2022),
(156, 'Dempo', 2022, 2022),
(157, 'Kerinci', 2022, 2023),
(158, 'Marapi', 2023, 2023),
(159, 'Dempo', 2023, 2023),
(160, 'Tengger Caldera', 2023, 2023),
(161, 'Lewotobi', 2023, 2023);

-- --------------------------------------------------------

--
-- Struktur dari tabel `status`
--

CREATE TABLE `status` (
  `id` varchar(50) NOT NULL,
  `level` int(11) DEFAULT NULL,
  `label` varchar(50) DEFAULT NULL,
  `radiusBahayaKm` int(11) DEFAULT NULL,
  `sejakTanggal` date DEFAULT NULL,
  `rekomendasi` text DEFAULT NULL,
  `sumber` varchar(255) DEFAULT NULL,
  `tanggalUpdate` date DEFAULT NULL,
  `perluVerifikasi` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `status`
--

INSERT INTO `status` (`id`, `level`, `label`, `radiusBahayaKm`, `sejakTanggal`, `rekomendasi`, `sumber`, `tanggalUpdate`, `perluVerifikasi`) VALUES
('dempo', 2, 'Waspada', NULL, NULL, 'Patuhi batas radius aman dan hindari area sekitar kawah. Ikuti rekomendasi PVMBG.', 'https://magma.esdm.go.id/v1', '2026-11-14', 1),
('dukono', 2, 'Waspada', NULL, NULL, 'Patuhi batas radius aman dan hindari area sekitar kawah. Ikuti rekomendasi PVMBG.', 'https://magma.esdm.go.id/v1', '2026-11-14', 1),
('ibu', 2, 'Waspada', NULL, NULL, 'Patuhi batas radius aman dan hindari area sekitar kawah. Ikuti rekomendasi PVMBG.', 'https://magma.esdm.go.id/v1', '2026-11-14', 1),
('karangetang', 2, 'Waspada', NULL, NULL, 'Patuhi batas radius aman dan hindari area sekitar kawah. Ikuti rekomendasi PVMBG.', 'https://magma.esdm.go.id/v1', '2026-11-14', 1),
('krakatau', 3, 'Siaga', 5, '2026-10-10', 'Jalur pendakian ditutup. Jauhi radius 5 km dari kawah. Potensi bahaya (BNPB): aliran lava, lontaran batu pijar, hujan abu lebat, dan erupsi sekunder.', 'https://magma.esdm.go.id/v1', '2026-11-14', 0),
('lewotolo', 2, 'Waspada', NULL, NULL, 'Patuhi batas radius aman dan hindari area sekitar kawah. Ikuti rekomendasi PVMBG.', 'https://magma.esdm.go.id/v1', '2026-11-14', 1),
('marapi', 2, 'Waspada', NULL, NULL, 'Patuhi batas radius aman dan hindari area sekitar kawah. Ikuti rekomendasi PVMBG.', 'https://magma.esdm.go.id/v1', '2026-11-14', 1),
('merapi', 3, 'Siaga', 3, '2020-11-05', 'Jalur pendakian ditutup. Jauhi radius 3 km dari puncak dan ikuti arahan BPPTKG/BPBD.', 'https://magma.esdm.go.id/v1', '2026-11-14', 0),
('semeru', 3, 'Siaga', 5, '2025-11-29', 'Sebelumnya Awas, diturunkan ke Siaga pada 29 November 2025. Jalur pendakian ditutup. Jauhi radius 5 km dari kawah.', 'https://magma.esdm.go.id/v1', '2026-11-14', 0);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `bencana`
--
ALTER TABLE `bencana`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `content`
--
ALTER TABLE `content`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `gunung`
--
ALTER TABLE `gunung`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `letusan_tahunan`
--
ALTER TABLE `letusan_tahunan`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `status`
--
ALTER TABLE `status`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `bencana`
--
ALTER TABLE `bencana`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT untuk tabel `letusan_tahunan`
--
ALTER TABLE `letusan_tahunan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=162;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
