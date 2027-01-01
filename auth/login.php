<?php
require_once __DIR__ . '/../includes/functions.php';

if (isset($_SESSION['id_user'])) {
    redirectDashboard();
}

if (empty($_SESSION['csrf_login'])) {
    $_SESSION['csrf_login'] = bin2hex(random_bytes(32));
}

$pesan = $_SESSION['flash_login'] ?? '';
unset($_SESSION['flash_login']);
$emailLama = $_SESSION['login_email'] ?? '';
unset($_SESSION['login_email']);
?>
<!doctype html>
<html lang="id">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Masuk | SIPENA</title>
    <link rel="stylesheet" href="<?= e(BASE_URL); ?>/assets/css/style.css">
</head>
<body class="login-page">
<main class="login-card">
    <h1 class="login-title">Masuk ke SIPENA</h1>
    <p class="login-intro">Masukkan email dan kata sandi akun Anda.</p>

    <?php if ($pesan !== ''): ?>
        <p class="login-alert" role="alert"><?= e($pesan); ?></p>
    <?php endif; ?>

    <form class="login-form" action="<?= e(BASE_URL); ?>/auth/proses_login.php" method="post">
        <input type="hidden" name="csrf_token" value="<?= e($_SESSION['csrf_login']); ?>">
        <label for="email">Email</label>
        <input type="email" id="email" name="email" value="<?= e($emailLama); ?>" placeholder="Masukkan Email" autocomplete="username" required maxlength="50">

        <label for="password">Kata sandi</label>
        <input type="password" id="password" name="password" placeholder="Masukkan Kata Sandi" autocomplete="current-password" required>

        <button type="submit">Masuk</button>
    </form>
</main>
</body>
</html>
