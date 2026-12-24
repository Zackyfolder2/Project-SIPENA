<?php
require_once __DIR__ . '/../includes/auth_check.php';
wajibRole('tu');

$namaPengguna = $_SESSION['nama'] ?? 'Tata Usaha';
?>
<!doctype html>
<html lang="id">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Dashboard Tata Usaha | SIPENA</title>
    <link rel="stylesheet" href="<?= e(BASE_URL); ?>/assets/css/style.css">
</head>
<body class="dashboard-page">
    <header class="dashboard-header">
        <h1 class="dashboard-title">Dashboard Tata Usaha</h1>
        <div class="dashboard-account">
            <div class="dashboard-identity">
                Login sebagai <strong><?= e($namaPengguna); ?> · TU</strong>
            </div>
            <a class="dashboard-logout" href="<?= e(BASE_URL); ?>/auth/logout.php">Logout</a>
        </div>
    </header>

    <main class="dashboard-content">
        <h2>Selamat datang, <?= e($namaPengguna); ?></h2>
        <p>Anda masuk ke SIPENA sebagai Tata Usaha.</p>
    </main>
</body>
</html>
