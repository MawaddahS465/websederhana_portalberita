<?php
session_start();

// Hanya menampilkan form login, tidak otomatis redirect ke dashboard
// User bisa tetap mengakses login form meski sudah login
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Login Portal Berita</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body {
            background: url('https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&w=1600') no-repeat center/cover;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            backdrop-filter: blur(5px);
            font-family: "Poppins", sans-serif;
        }
        .login-box {
            width: 380px;
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(15px);
            border-radius: 20px;
            padding: 35px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.3);
            border: 1px solid rgba(255,255,255,0.25);
            color: white;
            animation: fadeIn 0.8s ease;
        }
        .login-title { font-weight: 600; text-shadow: 0 0 10px rgba(255,255,255,0.4); }
        .form-control {
            height: 48px;
            border-radius: 12px;
            background: rgba(255,255,255,0.2);
            color: white;
            border: 1px solid rgba(255,255,255,0.4);
        }
        .form-control::placeholder { color: #eee; }
        .form-control:focus {
            background: rgba(255,255,255,0.25);
            color: white;
            box-shadow: 0 0 8px rgba(255,255,255,0.4);
        }
        .btn-login {
            background: #1e90ff;
            font-weight: 600;
            border-radius: 12px;
            transition: 0.3s;
            border: none;
        }
        .btn-login:hover {
            background: #0d6efd;
            transform: translateY(-3px);
            box-shadow: 0 8px 18px rgba(14, 110, 253, 0.4);
        }
        .input-icon { position: absolute; left: 12px; top: 12px; font-size: 20px; color: #fff; opacity: 0.8; }
        .input-group input { padding-left: 45px; }
        @keyframes fadeIn { from {opacity: 0; transform: translateY(20px);} to {opacity: 1; transform: translateY(0);} }
    </style>
</head>
<body>

<div class="login-box">
    <h3 class="text-center login-title mb-4">LOGIN ADMIN</h3>

    <?php if (isset($_GET['error'])): ?>
        <div class="alert alert-danger text-center"><?= htmlspecialchars($_GET['error']); ?></div>
    <?php endif; ?>

    <form action="proses_login.php" method="POST">
        <div class="mb-3 position-relative input-group">
            <i class="bi bi-person input-icon"></i>
            <input type="text" name="username" class="form-control" placeholder="Masukkan username" required>
        </div>

        <div class="mb-3 position-relative input-group">
            <i class="bi bi-lock input-icon"></i>
            <input type="password" name="password" class="form-control" placeholder="Masukkan password" required>
        </div>

        <button class="btn btn-login w-100 py-2 mt-2">Masuk</button>
    </form>

</div>

</body>
</html>
