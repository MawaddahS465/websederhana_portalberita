<?php
session_start();
require "config.php"; // koneksi database

// cek apakah id dikirim
if(!isset($_GET['id'])) {
    echo "Berita tidak ditemukan!";
    exit;
}

$id = (int)$_GET['id'];

// ambil data berita dari database
$sql = "SELECT * FROM berita WHERE id = $id";
$result = mysqli_query($conn, $sql);

if(mysqli_num_rows($result) !== 1) {
    echo "Berita tidak ditemukan!";
    exit;
}

$b = mysqli_fetch_assoc($result);
?>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= htmlspecialchars($b['judul']); ?></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Poppins', sans-serif; background: #f8f9fa; }
        .hero { position: relative; height: 400px; overflow: hidden; }
        .hero img { width:100%; height:100%; object-fit:cover; filter: brightness(60%); }
        .hero-text { position:absolute; top:50%; left:50%; transform:translate(-50%, -50%); color:white; text-align:center; }
        .hero-text h1 { font-weight:700; font-size:2.5rem; }
        .hero-text p { font-size:1rem; }
        article { max-width:900px; margin:40px auto; }
        article p { line-height:1.8; font-size:1.05rem; }
        .breadcrumb { background: none; padding-left:0; }
        .breadcrumb a { text-decoration: none; color:#0d6efd; }
    </style>
</head>
<body>

<!-- HERO IMAGE -->
<section class="hero">
    <img src="<?= htmlspecialchars($b['gambar']); ?>" alt="<?= htmlspecialchars($b['judul']); ?>">
    <div class="hero-text">
        <h1><?= htmlspecialchars($b['judul']); ?></h1>
        <p><?= ucfirst($b['kategori']); ?> • <?= date("d M Y", strtotime($b['tanggal'])); ?></p>
    </div>
</section>

<!-- ARTIKEL -->
<article class="bg-white p-4 shadow-sm rounded">

    <!-- breadcrumb -->
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="index.php">Beranda</a></li>
            <li class="breadcrumb-item active" aria-current="page"><?= htmlspecialchars($b['judul']); ?></li>
        </ol>
    </nav>

    <!-- isi berita -->
    <p><?= nl2br(htmlspecialchars($b['isi'])); ?></p>

    <a href="index.php" class="btn btn-secondary mt-3">← Kembali ke Beranda</a>
</article>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
