<?php
session_start();
if (!isset($_SESSION['username'])) {
    header("Location: login.php");
    exit();
}

$host = "localhost";
$user = "root";
$pass = "";
$db   = "portal_berita";
$conn = new mysqli($host, $user, $pass, $db);

if ($conn->connect_error) {
    die("Koneksi gagal: " . $conn->connect_error);
}

if (!isset($_GET['id'])) {
    header("Location: dashboard.php");
    exit();
}

$id = (int)$_GET['id'];

// Ambil data berita
$stmt = $conn->prepare("SELECT * FROM berita WHERE id = ?");
$stmt->bind_param("i", $id);
$stmt->execute();
$result = $stmt->get_result();
$berita = $result->fetch_assoc();
$stmt->close();

if (!$berita) {
    echo "Berita tidak ditemukan!";
    exit();
}

if (isset($_POST['submit'])) {
    $judul = $_POST['judul'];
    $kategori = $_POST['kategori'];
    $tanggal = $_POST['tanggal'];
    $isi = $_POST['isi'];

    $stmt = $conn->prepare("UPDATE berita SET judul=?, kategori=?, tanggal=?, isi=? WHERE id=?");
    $stmt->bind_param("ssssi", $judul, $kategori, $tanggal, $isi, $id);
    $stmt->execute();
    $stmt->close();

    header("Location: dashboard.php");
    exit();
}
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Berita</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="p-4">
    <h3>Edit Berita</h3>
    <form method="POST">
        <div class="mb-3">
            <label>Judul</label>
            <input type="text" name="judul" class="form-control" value="<?= htmlspecialchars($berita['judul']) ?>" required>
        </div>
        <div class="mb-3">
            <label>Kategori</label>
            <input type="text" name="kategori" class="form-control" value="<?= htmlspecialchars($berita['kategori']) ?>" required>
        </div>
        <div class="mb-3">
            <label>Tanggal</label>
            <input type="date" name="tanggal" class="form-control" value="<?= $berita['tanggal'] ?>" required>
        </div>
        <div class="mb-3">
            <label>Isi Berita</label>
            <textarea name="isi" class="form-control" rows="6" required><?= htmlspecialchars($berita['isi']) ?></textarea>
        </div>
        <button type="submit" name="submit" class="btn btn-success">Update</button>
        <a href="dashboard.php" class="btn btn-secondary">Batal</a>
    </form>
</body>
</html>
