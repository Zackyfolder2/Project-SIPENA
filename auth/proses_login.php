<?php
require_once __DIR__ . '/../includes/functions.php';
require_once __DIR__ . '/../config/koneksi.php';

function gagalLogin($pesan, $email = '')
{
    $_SESSION['flash_login'] = $pesan;
    $_SESSION['login_email'] = $email;
    header('Location: ' . BASE_URL . '/auth/login.php');
    exit;
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header('Location: ' . BASE_URL . '/auth/login.php');
    exit;
}

$token = $_POST['csrf_token'] ?? '';
if (!is_string($token) || empty($_SESSION['csrf_login']) || !hash_equals($_SESSION['csrf_login'], $token)) {
    gagalLogin('Sesi formulir sudah kedaluwarsa. Silakan coba masuk kembali.');
}

$email = trim((string) ($_POST['email'] ?? ''));
$password = $_POST['password'] ?? '';

if ($email === '' || !filter_var($email, FILTER_VALIDATE_EMAIL) || strlen($email) > 50 || !is_string($password) || $password === '') {
    gagalLogin('Masukkan email dan kata sandi yang valid.', $email);
}

$stmt = mysqli_prepare(
    $koneksi,
    'SELECT id_user, nama, email, password, role, status FROM users WHERE email = ? LIMIT 1'
);
if (!$stmt) {
    gagalLogin('Login belum dapat diproses. Silakan coba lagi.');
}

mysqli_stmt_bind_param($stmt, 's', $email);
mysqli_stmt_execute($stmt);
mysqli_stmt_bind_result($stmt, $idUser, $nama, $emailDb, $passwordDb, $roleDb, $statusDb);
$ditemukan = mysqli_stmt_fetch($stmt);
mysqli_stmt_close($stmt);

if (!$ditemukan || $statusDb !== 'aktif') {
    gagalLogin('Email atau kata sandi salah, atau akun tidak aktif.', $email);
}

// Akun lama mungkin menyimpan kata sandi biasa. Setelah login berhasil,
// ubah langsung ke password_hash dan sediakan migrasi kolom VARCHAR(255).
$infoHash = password_get_info((string) $passwordDb);
$sudahHash = isset($infoHash['algo']) && $infoHash['algo'] !== null && $infoHash['algo'] !== 0;
$passwordValid = $sudahHash
    ? password_verify($password, (string) $passwordDb)
    : hash_equals((string) $passwordDb, $password);

if (!$passwordValid) {
    gagalLogin('Email atau kata sandi salah, atau akun tidak aktif.', $email);
}

if (!$sudahHash || password_needs_rehash((string) $passwordDb, PASSWORD_DEFAULT)) {
    $hashBaru = password_hash($password, PASSWORD_DEFAULT);
    $update = mysqli_prepare($koneksi, 'UPDATE users SET password = ? WHERE id_user = ?');
    if ($update) {
        mysqli_stmt_bind_param($update, 'si', $hashBaru, $idUser);
        mysqli_stmt_execute($update);
        mysqli_stmt_close($update);
    }
}

$role = strtolower((string) $roleDb);
if (!in_array($role, ['operator', 'tu', 'pemohon'], true)) {
    gagalLogin('Role akun tidak dikenali. Hubungi administrator.', $email);
}

session_regenerate_id(true);
$_SESSION['id_user'] = (int) $idUser;
$_SESSION['nama'] = (string) $nama;
$_SESSION['email'] = (string) $emailDb;
$_SESSION['role'] = $role;
unset($_SESSION['csrf_login'], $_SESSION['flash_login'], $_SESSION['login_email']);

redirectDashboard();