-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 06, 2025 at 02:45 PM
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
-- Database: `portal_berita`
--

-- --------------------------------------------------------

--
-- Table structure for table `berita`
--

CREATE TABLE `berita` (
  `id` int(11) NOT NULL,
  `judul` varchar(255) DEFAULT NULL,
  `kategori` varchar(50) DEFAULT NULL,
  `tanggal` date DEFAULT NULL,
  `gambar` varchar(255) DEFAULT NULL,
  `isi` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `berita`
--

INSERT INTO `berita` (`id`, `judul`, `kategori`, `tanggal`, `gambar`, `isi`) VALUES
(1, 'Indonesia Luncurkan Teknologi AI Baru', 'teknologi', '2025-09-28', 'https://picsum.photos/400/250?random=10', 'Inovasi kecerdasan buatan (AI) karya anak bangsa resmi diluncurkan hari ini \r\noleh Kementerian Komunikasi dan Informatika. Teknologi tersebut diklaim mampu \r\nmeningkatkan proses digitalisasi di sektor pendidikan, kesehatan, dan \r\nadministrasi publik. Peluncuran ini juga menandai langkah besar Indonesia dalam \r\nmemperkuat posisi sebagai negara yang aktif mengembangkan teknologi mandiri \r\ntanpa ketergantungan pada perusahaan luar negeri.\r\n\r\nDalam sambutan resminya, Menteri Komunikasi menjelaskan bahwa teknologi AI ini \r\nakan membantu proses analisis data skala besar yang selama ini membutuhkan waktu \r\nlama jika dilakukan secara manual. Dengan adanya sistem otomatis berbasis AI, \r\ninstansi pemerintah hingga sektor swasta dapat melakukan pemetaan data, prediksi \r\ntren, dan pengambilan keputusan secara lebih cepat, akurat, dan efisien.\r\n\r\nTidak hanya itu, teknologi ini memungkinkan sekolah dan universitas untuk \r\nmenggunakan platform pembelajaran cerdas yang mampu menganalisis kemampuan \r\nsiswa secara real-time. Guru dapat memahami perkembangan belajar siswa dan \r\nmenyesuaikan metode pengajaran sesuai kebutuhan individu masing-masing.\r\n\r\nDi sektor kesehatan, teknologi AI tersebut dapat digunakan dalam membaca hasil \r\ndiagnosis medis seperti rontgen, CT-scan, dan MRI. Sistem mampu memberikan \r\ndeteksi awal penyakit dalam hitungan detik, membantu dokter mempercepat \r\npenanganan pasien.\r\n\r\nPemerintah juga merencanakan pelatihan bagi tenaga profesional di berbagai \r\nsektor agar mereka mampu memaksimalkan penggunaan teknologi ini. Untuk tahap \r\nawal, pelatihan akan difokuskan pada perguruan tinggi dan kantor pemerintahan \r\ndi kota-kota besar.\r\n\r\nDengan adanya inovasi ini, Indonesia diharapkan dapat bersaing dalam perkembangan \r\nAI global dan tidak hanya menjadi pengguna, tetapi juga produsen teknologi \r\nberbasis kecerdasan buatan.\r\n'),
(2, 'Gempa Melanda Jawa Timur', 'nasional', '2025-12-03', 'https://picsum.photos/400/250?random=11', 'Gempa bumi berkekuatan 6,2 skala Richter mengguncang wilayah Jawa Timur pada pukul 07.45 WIB pagi ini, menyebabkan kepanikan di sejumlah kota besar dan kecil. Menurut laporan Badan Meteorologi, Klimatologi, dan Geofisika (BMKG), episentrum gempa berada di laut, sekitar 50 km dari pesisir Kabupaten Lumajang, dengan kedalaman 10 km. Warga yang berada di pesisir merasakan getaran cukup kuat hingga menyebabkan beberapa rumah retak dan fasilitas umum terganggu.\r\n\r\nBanyak warga langsung meninggalkan rumah mereka dan mencari tempat aman, sementara pihak pemerintah daerah segera mengaktifkan posko tanggap darurat. Tim SAR, TNI, dan kepolisian dikerahkan untuk mengevakuasi warga di wilayah terdampak, terutama mereka yang tinggal di daerah rawan longsor dan tepi tebing. Evakuasi dilakukan dengan prioritas anak-anak, lansia, dan warga yang memiliki kondisi kesehatan rentan.\r\n\r\nGempa ini juga menimbulkan kepanikan di sekolah-sekolah dan kampus. Sekolah-sekolah di beberapa kabupaten di Jawa Timur segera menghentikan kegiatan belajar dan mengevakuasi siswa ke lapangan terbuka. Petugas mendatangi lokasi-lokasi rawan longsor dan mengimbau warga untuk tetap tenang dan mengikuti arahan resmi.\r\n\r\nSelain itu, gempa memicu gelombang tsunami kecil dengan tinggi kurang dari 1 meter di beberapa pesisir Kabupaten Probolinggo. BMKG telah mengeluarkan peringatan dini tsunami dan meminta warga pesisir untuk mengungsi ke tempat lebih tinggi hingga situasi aman. Masyarakat diminta tidak panik, tidak berkerumun di pantai, dan tetap memantau informasi melalui media resmi.\r\n\r\nKerusakan akibat gempa terlihat pada beberapa jalan yang retak dan beberapa jembatan kecil yang mengalami gangguan struktural. Banyak toko dan rumah mengalami retakan di dinding, sementara beberapa bangunan tua mengalami kerusakan parah. Pemerintah daerah segera mengirim tim teknis untuk memeriksa kondisi infrastruktur vital seperti jembatan, gedung pemerintahan, dan fasilitas umum.\r\n\r\nSelain dampak fisik, gempa juga menimbulkan gangguan psikologis. Warga yang mengalami getaran kuat melaporkan ketakutan, trauma, dan kesulitan tidur. Layanan konseling dan psikolog darurat segera disediakan oleh pemerintah, bekerja sama dengan relawan kemanusiaan.\r\n\r\nDalam tanggapannya, Gubernur Jawa Timur menyampaikan bahwa keselamatan warga menjadi prioritas utama. Pemerintah daerah telah menyiapkan bantuan logistik berupa makanan, air bersih, obat-obatan, dan selimut. Rumah sakit siap menerima pasien yang mengalami luka ringan maupun serius akibat gempa.\r\n\r\nGempa ini mengingatkan kembali pentingnya kesiapsiagaan bencana di Jawa Timur, terutama karena wilayah ini berada pada zona seismik aktif. Masyarakat diminta selalu memiliki rencana darurat, mengenal jalur evakuasi, dan memiliki peralatan darurat di rumah.\r\n\r\nSelain itu, gempa juga memicu diskusi terkait mitigasi risiko bencana. Ahli geologi menekankan pentingnya edukasi masyarakat, pembangunan bangunan tahan gempa, dan pemetaan wilayah rawan longsor. Pihak sekolah dan kampus diimbau untuk menyelenggarakan simulasi bencana secara rutin agar siswa dan mahasiswa lebih siap menghadapi situasi darurat.\r\n\r\nBMKG memastikan akan terus memantau aktivitas seismik di Jawa Timur dan sekitarnya. Mereka juga mengimbau warga untuk tetap waspada terhadap gempa susulan yang kemungkinan besar akan terjadi dalam beberapa hari ke depan. Pihak berwenang menekankan bahwa kesiapsiagaan adalah kunci untuk mengurangi risiko dan dampak bencana.\r\n\r\nHingga siang ini, laporan sementara menunjukkan puluhan rumah mengalami keretakan sedang hingga parah, beberapa fasilitas umum mengalami kerusakan, dan jalur transportasi utama masih dapat dilalui namun membutuhkan perbaikan minor. Bantuan darurat terus disalurkan ke seluruh wilayah terdampak.\r\n\r\nDalam jangka panjang, pemerintah berencana memperkuat sistem peringatan dini, memperbarui peta risiko bencana, dan meningkatkan kesadaran masyarakat terhadap bencana alam. Langkah-langkah ini diharapkan dapat meminimalkan dampak kerusakan dan korban jiwa pada gempa berikutnya.'),
(3, 'Banjir di Kalimantan Selatan', 'nasional', '2025-12-01', 'https://picsum.photos/400/250?random=12', 'Hujan deras yang mengguyur wilayah Kalimantan Selatan selama tiga hari berturut-turut menyebabkan banjir besar di beberapa kabupaten, termasuk Hulu Sungai Tengah, Banjar, dan Tanah Laut. Ketinggian air bervariasi antara 50 cm hingga lebih dari 1 meter di titik-titik terdampak, memaksa ribuan warga mengungsi ke dataran lebih tinggi atau ke posko pengungsian yang disediakan pemerintah.\r\n\r\nBadan Penanggulangan Bencana Daerah (BPBD) Kalimantan Selatan segera menurunkan tim tanggap darurat untuk mengevakuasi warga. Tim SAR dibantu relawan lokal menggunakan perahu karet untuk mengevakuasi warga lanjut usia, ibu hamil, dan anak-anak yang tidak dapat berjalan di tengah banjir. Selain itu, posko kesehatan darurat juga didirikan untuk menangani warga yang mengalami luka ringan, penyakit kulit, maupun masalah kesehatan lainnya akibat paparan air yang kotor.\r\n\r\nKerugian ekonomi mulai terlihat. Ribuan hektare sawah dan perkebunan terendam air, menyebabkan gagal panen dan potensi kerugian besar bagi petani lokal. Ternak juga banyak yang hanyut terbawa arus, sehingga para peternak harus menyiapkan strategi pengamanan baru. Pasar tradisional di beberapa kabupaten sempat tutup karena akses jalan terputus, namun perdagangan mulai normal ketika air mulai surut di jalan utama.\r\n\r\nPemerintah provinsi menetapkan status siaga darurat banjir dan memerintahkan pengiriman bantuan logistik berupa makanan siap saji, air bersih, selimut, obat-obatan, serta perlengkapan darurat ke lokasi terdampak. Posko evakuasi bekerja sama dengan relawan sosial dan TNI/Polri untuk memastikan distribusi bantuan merata.\r\n\r\nWarga juga dibekali informasi mengenai jalur evakuasi, peringatan dini, serta prosedur keselamatan selama banjir. Simulasi tanggap darurat dilakukan di beberapa desa untuk meningkatkan kesiapsiagaan masyarakat terhadap banjir susulan yang mungkin terjadi akibat curah hujan yang masih tinggi.\r\n\r\nSelain dampak fisik, banjir berdampak pada psikologis warga. Anak-anak dan lansia mengalami trauma, sementara banyak warga kehilangan barang berharga. Tim psikolog darurat telah dikerahkan untuk memberikan konseling.\r\n\r\nAhli lingkungan menekankan bahwa banjir ini menjadi peringatan penting terkait pengelolaan tata ruang, alih fungsi lahan, dan penebangan hutan. Pendangkalan sungai akibat sampah dan sedimentasi meningkatkan risiko banjir berulang. Pemerintah pusat berencana mengirim tim kajian khusus untuk merumuskan langkah mitigasi jangka panjang.\r\n\r\nPemerintah daerah juga memprioritaskan perbaikan infrastruktur, normalisasi sungai, dan pembangunan tanggul baru. Selain itu, koordinasi dengan sektor pendidikan dilakukan agar sekolah tetap dapat berfungsi dan siswa tetap belajar dengan aman setelah kondisi banjir membaik.\r\n\r\nWarga diharapkan tetap waspada, mengikuti arahan petugas, dan menjaga solidaritas untuk membantu sesama tetangga yang terdampak. Pemerintah menjanjikan bantuan akan tetap disalurkan sampai kondisi benar-benar pulih.'),
(4, 'Festival Film Internasional Dibuka', 'hiburan', '2025-09-24', 'https://picsum.photos/400/250?random=13', 'Festival Film Internasional resmi dibuka di Jakarta pada Rabu malam, menandai dimulainya rangkaian acara selama satu minggu penuh. Acara ini menghadirkan sineas lokal dan internasional, menampilkan puluhan film dari berbagai genre, termasuk drama, dokumenter, animasi, dan film pendek. Festival ini bertujuan memperkenalkan karya-karya berkualitas tinggi, membuka peluang kolaborasi internasional, serta memperluas jaringan profesional bagi industri perfilman Indonesia.\r\n\r\nUpacara pembukaan dihadiri oleh Menteri Pariwisata dan Ekonomi Kreatif, beberapa sutradara ternama, aktor lokal, serta delegasi dari festival film luar negeri. Dalam sambutannya, Menteri menyampaikan bahwa festival ini menjadi wadah strategis untuk menunjukkan kemampuan kreatif Indonesia dan mendorong industri film agar lebih kompetitif di tingkat global.\r\n\r\nSelama festival, para pengunjung dapat mengikuti sesi pemutaran film, diskusi panel, workshop, serta masterclass yang dipandu oleh sineas berpengalaman. Workshop mencakup teknik penyutradaraan, penulisan naskah, editing, serta pemasaran film digital. Hal ini diharapkan dapat meningkatkan kualitas produksi film Indonesia sekaligus memberikan inspirasi bagi generasi muda.\r\n\r\nFestival ini juga menyediakan kategori kompetisi, termasuk penghargaan untuk Film Terbaik, Sutradara Terbaik, dan Aktris/Aktor Terbaik. Penjurian dilakukan oleh panel ahli internasional dan lokal, sehingga menciptakan standar penilaian yang objektif.\r\n\r\nPemerintah lokal menyediakan fasilitas akomodasi dan transportasi untuk peserta luar kota, memastikan semua kegiatan berjalan lancar. Keamanan, protokol kesehatan, serta kenyamanan penonton menjadi prioritas utama selama festival berlangsung.\r\n\r\nAcara ini mendapat perhatian media nasional dan internasional, menyoroti upaya Indonesia dalam memajukan industri kreatif. Dengan festival ini, diharapkan semakin banyak produksi film lokal yang mampu menembus pasar global, sekaligus mendorong pertumbuhan ekonomi kreatif secara signifikan.'),
(5, 'Ekonomi Nasional Menguat di Q4', 'ekonomi', '2025-09-26', 'https://picsum.photos/400/250?random=14', 'Perekonomian Indonesia pada kuartal keempat 2025 menunjukkan peningkatan yang signifikan. Pertumbuhan ini ditopang oleh konsumsi domestik yang stabil, ekspor yang meningkat, serta keberhasilan pemerintah dalam menjaga inflasi tetap rendah.\r\n\r\nSektor industri manufaktur mengalami peningkatan produksi hingga 7%, sedangkan sektor jasa mencatat pertumbuhan yang konsisten terutama pada sektor pariwisata, transportasi, dan teknologi informasi. Bank Indonesia melaporkan bahwa nilai tukar rupiah terhadap dolar Amerika Serikat tetap stabil, memberikan rasa aman bagi investor domestik dan internasional.\r\n\r\nProgram pemerintah yang mendukung UMKM serta kebijakan fiskal pro-bisnis turut berkontribusi pada pertumbuhan ekonomi ini. Pemerintah juga memastikan distribusi bantuan sosial berjalan lancar untuk menjaga daya beli masyarakat.\r\n\r\nEkonom menilai bahwa kombinasi antara kebijakan moneter yang tepat, infrastruktur yang semakin modern, dan pengelolaan sektor energi yang efisien menjadi faktor kunci keberhasilan ekonomi nasional di kuartal terakhir ini.\r\n\r\nSelain itu, sektor pertanian dan pangan menunjukkan ketahanan yang baik. Produksi beras, jagung, dan kedelai meningkat, sementara harga komoditas utama tetap stabil. Hal ini mendorong konsumsi domestik tetap kuat, yang berkontribusi langsung terhadap pertumbuhan ekonomi nasional.\r\n\r\nPemerintah berencana melanjutkan berbagai program stimulus ekonomi di awal tahun depan, termasuk investasi infrastruktur, inovasi teknologi, dan program pendidikan untuk mendukung pertumbuhan jangka panjang. Dengan momentum ini, Indonesia diharapkan mampu mempertahankan tren positif hingga kuartal pertama tahun berikutnya, serta meningkatkan kesejahteraan masyarakat secara menyeluruh.\r\n\r\n\r\n\r\n'),
(6, 'Liga Sepakbola Indonesia Dimulai', 'olahraga', '2025-09-20', 'https://picsum.photos/400/250?random=15', 'Musim baru Liga Sepakbola Indonesia resmi dibuka dengan pertandingan pembuka yang menarik perhatian ribuan penonton di stadion. Klub-klub peserta menunjukkan performa terbaik mereka sejak menit pertama, menciptakan pertandingan yang penuh drama, strategi, dan ketegangan.\r\n\r\nGol pertama terjadi melalui serangan cepat tim tuan rumah yang memanfaatkan celah di pertahanan lawan. Gol kedua lahir dari kerja sama tim yang apik dan tendangan bebas yang memukau. Tim tamu berhasil menekan di babak kedua, namun pertahanan solid tuan rumah menjaga keunggulan hingga akhir pertandingan.\r\n\r\nPelatih tim nasional dan pelatih klub lokal memberikan pujian atas kedisiplinan dan kerja sama para pemain. Fokus latihan sejak musim panas terbukti efektif dalam membentuk strategi menyerang yang seimbang dengan pertahanan yang kuat.\r\n\r\nLiga ini juga menjadi ajang pembinaan pemain muda, di mana beberapa talenta baru diberikan kesempatan untuk tampil di lapangan utama. Keberadaan program akademi sepakbola di beberapa kota turut memperkuat kualitas tim peserta liga.\r\n\r\nPSSI mengadakan berbagai program pendukung, termasuk seminar pelatih, klinik sepakbola, dan kegiatan sosial yang melibatkan masyarakat lokal. Dengan begitu, liga tidak hanya menjadi ajang olahraga, tetapi juga mendorong pengembangan budaya sepakbola di Indonesia.\r\n\r\nKemenangan dalam pertandingan pembuka ini menjadi modal penting bagi tim-tim yang ingin bersaing memperebutkan gelar juara. Suporter di seluruh daerah merayakan hasil pertandingan dengan antusias, meningkatkan semangat olahraga dan kebanggaan nasional.'),
(7, 'Inovasi AI untuk Pendidikan', 'teknologi', '2025-09-18', 'https://picsum.photos/400/250?random=16', 'Sebuah platform pembelajaran berbasis AI baru saja diluncurkan untuk mendukung pendidikan di Indonesia. Platform ini mampu menganalisis kemampuan siswa secara real-time, memberikan materi yang sesuai dengan tingkat pemahaman masing-masing siswa, dan menyajikan rekomendasi belajar yang personal.\r\n\r\nSekolah-sekolah yang menerapkan teknologi ini melaporkan peningkatan signifikan dalam pemahaman materi pelajaran, interaksi guru-siswa, dan keterlibatan siswa dalam kegiatan belajar. Guru dapat memonitor perkembangan belajar secara digital, mengevaluasi hasil, serta menyesuaikan metode pengajaran agar lebih efektif.\r\n\r\nDi tingkat universitas, platform AI digunakan untuk menganalisis tren akademik, membimbing mahasiswa dalam penelitian, serta memberikan saran untuk pengembangan kompetensi. Teknologi ini diharapkan dapat menjembatani kesenjangan kualitas pendidikan antara kota besar dan daerah terpencil.\r\n\r\nSelain itu, platform ini juga menyediakan analisis data bagi pengambil kebijakan pendidikan untuk merumuskan program yang lebih efektif. Pemerintah mendukung inovasi ini melalui pelatihan guru, penyediaan infrastruktur IT, dan kerja sama dengan berbagai startup teknologi pendidikan.\r\n\r\nDengan hadirnya teknologi ini, diharapkan proses belajar mengajar menjadi lebih adaptif, inovatif, dan siap menghadapi tantangan era industri 4.0, sambil meningkatkan literasi digital di seluruh jenjang pendidikan Indonesia.\r\n\r\n'),
(8, 'Konser Musik Jazz Malam Ini', 'hiburan', '2025-09-15', 'https://picsum.photos/400/250?random=17', '\r\nJakarta menjadi pusat perhatian pecinta musik malam ini dengan digelarnya konser jazz berskala besar. Konser menampilkan musisi lokal dan internasional dengan repertoar lagu klasik dan kontemporer yang memukau ribuan pengunjung.\r\n\r\nPanggung dilengkapi tata cahaya modern, layar LED besar, dan sistem suara berkualitas tinggi. Penonton dapat menikmati pertunjukan musik sekaligus pertunjukan visual yang sinergis dengan alunan musik.\r\n\r\nAcara ini juga menyertakan sesi interaktif, di mana pengunjung dapat berdiskusi langsung dengan musisi, mengikuti workshop singkat, dan mendapatkan tips bermain musik dari para profesional. Konser ini menjadi wadah pembelajaran sekaligus hiburan berkualitas.\r\n\r\nPenyelenggara memastikan keamanan dan kenyamanan pengunjung melalui pemeriksaan tiket, pengawasan tim keamanan, serta kesiapan tim medis dan posko darurat. Acara ini juga mendorong pertumbuhan ekonomi kreatif lokal melalui promosi musik, kuliner, dan merchandise bagi pengunjung.\r\n\r\nKonser ini menutup rangkaian acara hiburan tahunan, memberikan pengalaman tak terlupakan bagi pengunjung, dan menjadi bukti bahwa Indonesia mampu menyelenggarakan pertunjukan live kelas dunia dengan standar internasional'),
(10, 'Banjir dan Longsorr Di sumatra', 'nasional', '2025-11-24', 'uploads/1444389_720.jpg', 'Hujan deras yang mengguyur wilayah Sumatra Utara, Riau, dan Sumatra Barat dalam beberapa hari terakhir telah menyebabkan banjir bandang dan tanah longsor di berbagai daerah. Ribuan warga terpaksa mengungsi ke tempat-tempat aman, sementara akses jalan dan fasilitas umum mengalami kerusakan cukup parah. Tim SAR dan relawan segera dikerahkan untuk membantu evakuasi warga serta mendirikan posko darurat.\r\nBadan Nasional Penanggulangan Bencana (BNPB) mencatat bahwa beberapa desa di Bukittinggi dan Padang mengalami longsor sehingga jalan utama tertutup, menghambat distribusi logistik. Pemerintah daerah mengimbau warga yang berada di daerah rawan banjir dan longsor untuk tetap waspada dan mengikuti arahan evakuasi dari pihak berwenang. PLN dan PDAM juga melaporkan gangguan pasokan listrik dan air bersih di wilayah terdampak.\r\nAhli klimatologi menyatakan bahwa fenomena ini merupakan akibat dari curah hujan ekstrem akibat perubahan iklim. Mereka menekankan pentingnya kesiapsiagaan bencana dan pembangunan infrastruktur yang tahan bencana untuk mencegah kerugian lebih besar di masa mendatang. Berbagai lembaga sosial juga menggalang bantuan berupa makanan, pakaian, selimut, dan obat-obatan untuk korban bencana, sementara masyarakat diimbau berdonasi melalui kanal resmi agar bantuan tersalurkan secara efektif.');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`) VALUES
(1, 'admin', '12345');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `berita`
--
ALTER TABLE `berita`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `berita`
--
ALTER TABLE `berita`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
