<?php
session_start();
if (!isset($_SESSION['username'])) {
    header("Location: login.php");
    exit();
}

$username = $_SESSION['username'];

// Koneksi database
$host = "localhost";
$user = "root";
$pass = "";
$db   = "portal_berita";
$conn = new mysqli($host, $user, $pass, $db);
if ($conn->connect_error) die("Koneksi gagal: " . $conn->connect_error);

// Ambil berita
$search = isset($_GET['search']) ? $_GET['search'] : "";
if($search != "") {
    $berita_sql = "SELECT * FROM berita WHERE judul LIKE '%$search%' OR kategori LIKE '%$search%' ORDER BY id DESC";
} else {
    $berita_sql = "SELECT * FROM berita ORDER BY id DESC";
}
$berita_result = $conn->query($berita_sql);
?>
<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Dashboard Admin - Berita</title>

<!-- Bootstrap & Icons -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

<style>
    body {
        font-family: "Poppins", sans-serif;
        background: url('https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&w=1600') no-repeat center/cover;
        min-height: 100vh;
        backdrop-filter: blur(5px);
        margin: 0;
    }
    .sidebar {
        min-height: 100vh;
        background-color: rgba(30,30,47,0.85);
        color: white;
        padding-top: 20px;
        backdrop-filter: blur(10px);
    }
    .sidebar a {
        color: #cfd3e0;
        text-decoration: none;
        display: block;
        padding: 12px 20px;
        border-radius: 8px;
        margin: 5px 10px;
        transition: 0.3s;
    }
    .sidebar a:hover { background-color: rgba(58,58,80,0.8); color: #fff; }

    .content {
        padding: 20px;
        width: 100%;
    }
    .navbar-custom {
        background-color: rgba(30,144,255,0.85);
        border-radius: 12px;
        margin-bottom: 20px;
        backdrop-filter: blur(10px);
    }
    .navbar-custom .navbar-brand { color: #fff; font-weight: 600; }

    .card {
        border-radius: 15px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.1);
        margin-bottom: 20px;
        background-color: rgba(255,255,255,0.15);
        backdrop-filter: blur(15px);
        color: white;
    }
    .card-title { font-weight: 600; }
    .card-text { font-size: 14px; }
    .btn-primary, .btn-warning, .btn-danger { border-radius: 12px; }

    .search-box { max-width: 400px; margin-bottom: 20px; }
    .card-img-top { height: 150px; object-fit: cover; border-radius: 12px; }

    .table thead th { background-color: rgba(30,144,255,0.85); color: white; }
    .table tbody tr:hover { background-color: rgba(30,144,255,0.2); }
</style>
</head>
<body>

<div class="d-flex">

    <!-- Sidebar -->
    <div class="sidebar flex-shrink-0 p-3">
        <h4 class="text-center mb-4">Admin Portal</h4>
        <a href="dashboard.php"><i class="bi bi-speedometer2 me-2"></i> Dashboard</a>
        <a href="logout.php"><i class="bi bi-box-arrow-right me-2"></i> Logout</a>
    </div>

    <!-- Main Content -->
    <div class="content flex-grow-1">

        <!-- Navbar -->
        <nav class="navbar navbar-expand-lg navbar-custom px-4 py-3">
            <span class="navbar-brand">Selamat Datang, <?= htmlspecialchars($username) ?>!</span>
        </nav>

        <!-- Tombol Tambah Berita -->
        <div class="mb-3 d-flex justify-content-end">
            <a href="tambah_berita.php" class="btn btn-primary"><i class="bi bi-plus-circle"></i> Tambah Berita</a>
        </div>

        <!-- Search -->
        <form class="search-box d-flex mb-3" method="GET">
            <input type="text" name="search" class="form-control me-2" placeholder="Cari judul atau kategori" value="<?= htmlspecialchars($search) ?>">
            <button class="btn btn-primary"><i class="bi bi-search"></i> Cari</button>
        </form>

        <!-- Daftar Berita -->
        <div class="row">
            <?php if($berita_result->num_rows > 0): $no=1; ?>
                <?php while($row = $berita_result->fetch_assoc()): ?>
                    <div class="col-md-4">
                        <div class="card">
                            <?php if(!empty($row['img'])): ?>
                                <img src="<?= htmlspecialchars($row['img']) ?>" class="card-img-top" alt="Thumbnail">
                            <?php endif; ?>
                            <div class="card-body">
                                <h5 class="card-title"><?= $no++ ?>. <?= htmlspecialchars($row['judul']) ?></h5>
                                <p class="card-text"><strong>Kategori:</strong> <?= htmlspecialchars($row['kategori']) ?><br>
                                <strong>Tanggal:</strong> <?= $row['tanggal'] ?></p>
                                <a href="edit_berita.php?id=<?= $row['id'] ?>" class="btn btn-warning btn-sm"><i class="bi bi-pencil-square"></i> Edit</a>
                                <a href="hapus_berita.php?id=<?= $row['id'] ?>" class="btn btn-danger btn-sm" onclick="return confirm('Yakin ingin hapus berita ini?')"><i class="bi bi-trash"></i> Hapus</a>
                            </div>
                        </div>
                    </div>
                <?php endwhile; ?>
            <?php else: ?>
                <div class="col-12 text-center text-white">Belum ada berita.</div>
            <?php endif; ?>
        </div>

    </div>
</div>

</body>
</html>
