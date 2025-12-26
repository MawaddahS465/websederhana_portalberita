<?php
session_start();
// cek login (opsional, bisa ditambahkan jika mau)
 
// Koneksi database
$host = "localhost";
$user = "root";
$pass = "";
$db   = "portal_berita";
$conn = new mysqli($host, $user, $pass, $db);
if($conn->connect_error) die("Koneksi gagal: " . $conn->connect_error);

// Ambil semua berita
$sql = "SELECT * FROM berita ORDER BY id DESC";
$result = $conn->query($sql);
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Portal Berita Premium</title>

    <!-- BOOTSTRAP & GOOGLE FONT -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: url('https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&w=1600') no-repeat center/cover;
            backdrop-filter: blur(5px);
            min-height: 100vh;
        }

        .navbar .logo { font-size: 28px; font-weight: 700; color: #0d6efd; }
        .navbar .logo span { color: #fd7e14; }

        .hero {
            position: relative;
            height: 400px;
            overflow: hidden;
            border-radius: 15px;
            margin-bottom: 30px;
        }

        .hero img { width: 100%; height: 100%; object-fit: cover; filter: brightness(50%); }

        .hero-text {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            color: white;
            text-align: center;
        }

        .hero-text h1 { font-weight: 700; font-size: 3rem; }
        .hero-text p { font-size: 1.2rem; }

        .card { border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.2); background: rgba(255,255,255,0.85); }
        .card:hover { transform: translateY(-5px); box-shadow: 0 8px 20px rgba(0,0,0,0.3); transition: 0.3s; }

        .marquee-container { overflow: hidden; white-space: nowrap; background: #dc3545; }
        .marquee-text { display: inline-block; animation: marquee 15s linear infinite; padding-left: 40px; color: white; }
        @keyframes marquee { 0%{transform:translateX(100%);} 100%{transform:translateX(-100%);} }

        .category-btns { display: flex; gap: 10px; flex-wrap: wrap; margin-bottom: 20px; }

        section { scroll-margin-top: 80px; }

        footer { font-size: 14px; background: rgba(0,0,0,0.7); color: #fff; padding: 15px 0; text-align: center; }
    </style>
</head>
<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-light bg-white bg-opacity-75 shadow-sm sticky-top">
    <div class="container">
        <div class="logo">BERITA<span>NEWS</span></div>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navMenu">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navMenu">
            <ul class="navbar-nav mx-auto gap-3">
                <li class="nav-item"><a class="nav-link fw-semibold" href="#">Beranda</a></li>
                <li class="nav-item"><a class="nav-link fw-semibold" href="#tentang">Tentang</a></li>
                <li class="nav-item"><a class="nav-link fw-semibold" href="#kontak">Kontak</a></li>
                <li class="nav-item"><a class="nav-link fw-semibold" href="#redaksi">Redaksi</a></li>
                <li class="nav-item"><a class="nav-link fw-semibold" href="#privasi">Privasi</a></li>
            </ul>
        </div>
        <div class="d-flex gap-2">
            <input type="search" class="form-control form-control-sm" placeholder="Cari berita...">
            <button class="btn btn-outline-dark btn-sm">🌙</button>
        </div>
    </div>
</nav>

<!-- BREAKING NEWS -->
<div class="marquee-container py-2">
    <strong class="ms-3">Breaking News:</strong>
    <span class="marquee-text">Gempa besar melanda wilayah selatan — Pemerintah keluarkan peringatan dini tsunami</span>
</div>

<!-- HERO -->
<section class="hero">
    <img src="https://picsum.photos/1200/400?random=1" alt="Hero Image">
    <div class="hero-text">
        <h1>Informasi Terkini & Terpercaya</h1>
        <p>Portal berita premium dengan akurasi dan kecepatan terbaik.</p>
    </div>
</section>

<!-- FILTER KATEGORI -->
<section class="container my-5">
    <h2 class="fw-bold mb-3">Berita Terbaru</h2>
    <div class="category-btns">
        <button class="btn btn-outline-primary btn-sm filter-btn" data-cat="all">Semua</button>
        <button class="btn btn-outline-primary btn-sm filter-btn" data-cat="nasional">Nasional</button>
        <button class="btn btn-outline-primary btn-sm filter-btn" data-cat="teknologi">Teknologi</button>
        <button class="btn btn-outline-primary btn-sm filter-btn" data-cat="ekonomi">Ekonomi</button>
        <button class="btn btn-outline-primary btn-sm filter-btn" data-cat="olahraga">Olahraga</button>
        <button class="btn btn-outline-primary btn-sm filter-btn" data-cat="hiburan">Hiburan</button>
    </div>

    <!-- GRID BERITA -->
    <div class="row g-4">
        <?php while($b = $result->fetch_assoc()): ?>
        <div class="col-md-3" data-cat="<?= $b['kategori']; ?>">
            <div class="card h-100">
                <?php if(!empty($b['img'])): ?>
                <img src="<?= htmlspecialchars($b['img']); ?>" class="card-img-top" alt="<?= htmlspecialchars($b['judul']); ?>">
                <?php endif; ?>
                <div class="card-body">
                    <h5 class="fw-bold"><?= htmlspecialchars($b['judul']); ?></h5>
                    <p class="text-muted small"><?= ucfirst($b['kategori']); ?> • <?= $b['tanggal']; ?></p>
                    <a href="baca.php?id=<?= $b['id']; ?>" class="btn btn-primary btn-sm w-100">Baca</a>
                </div>
            </div>
        </div>
        <?php endwhile; ?>
    </div>
</section>

<!-- TENTANG -->
<section id="tentang" class="container my-5">
    <h2 class="fw-bold mb-3">Tentang Kami</h2>
    <p>BeritaNews adalah portal berita premium yang menghadirkan informasi terkini, terpercaya, dan akurat bagi masyarakat Indonesia. Kami berkomitmen menyajikan berita dari berbagai kategori: nasional, teknologi, ekonomi, olahraga, dan hiburan.</p>
</section>

<!-- KONTAK -->
<section id="kontak" class="container my-5">
    <h2 class="fw-bold mb-3">Kontak Kami</h2>
    <p>Untuk pertanyaan, kritik, atau saran, silakan hubungi kami melalui:</p>
    <ul>
        <li>Email: <a href="mailto:info@beritanews.id">info@beritanews.id</a></li>
        <li>Telepon: +62 812-3456-7890</li>
        <li>Alamat: Jl. Merdeka No.123, Jakarta, Indonesia</li>
    </ul>
</section>

<!-- REDAKSI -->
<section id="redaksi" class="container my-5">
    <h2 class="fw-bold mb-3">Redaksi</h2>
    <p>Tim redaksi BeritaNews terdiri dari jurnalis profesional yang berdedikasi tinggi untuk menghadirkan berita yang akurat dan terpercaya. Kami selalu memprioritaskan etika jurnalistik dan integritas dalam setiap liputan.</p>
</section>

<!-- PRIVASI -->
<section id="privasi" class="container my-5">
    <h2 class="fw-bold mb-3">Kebijakan Privasi</h2>
    <p>Kami menghargai privasi pengunjung. Semua data pribadi yang dikirim ke BeritaNews akan dijaga kerahasiaannya dan tidak akan disebarluaskan tanpa izin. Untuk informasi lebih lanjut, silakan baca kebijakan privasi lengkap kami di sini.</p>
</section>

<!-- FOOTER -->
<footer>
    © 2025 BeritaNews • Portal Berita Premium Indonesia
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // FILTER BERITA
    const filterBtns = document.querySelectorAll('.filter-btn');
    const beritaCards = document.querySelectorAll('.row [data-cat]');
    filterBtns.forEach(btn => {
        btn.addEventListener('click', () => {
            const cat = btn.dataset.cat;
            beritaCards.forEach(card => {
                card.style.display = (cat === 'all' || card.dataset.cat === cat) ? '' : 'none';
            });
        });
    });

    // Smooth scroll untuk anchor
    document.querySelectorAll('a.nav-link').forEach(link => {
        link.addEventListener('click', function(e){
            if(this.hash !== ''){
                e.preventDefault();
                document.querySelector(this.hash).scrollIntoView({ behavior: 'smooth' });
            }
        });
    });
</script>

</body>
</html>
 