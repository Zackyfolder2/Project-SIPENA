<?php

if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

// Deteksi folder aplikasi agar bisa berjalan di /Project-SIPENA maupun htdocs.
if (!defined('BASE_URL')) {
    $scriptDirectory = str_replace('\\', '/', dirname($_SERVER['SCRIPT_NAME'] ?? '/'));
    if (preg_match('~/(auth|operator|tu|pemohon)$~', $scriptDirectory)) {
        $scriptDirectory = dirname($scriptDirectory);
    }
    $baseUrl = rtrim($scriptDirectory, '/.');
    define('BASE_URL', $baseUrl === '' ? '' : $baseUrl);
}

// Mengamankan output HTML
function e($value) {
    return htmlspecialchars(
        (string) $value,
        ENT_QUOTES,
        'UTF-8'
    );
}

// Memastikan pengguna sudah login
function wajibLogin() {
    if (!isset($_SESSION['id_user'])) {
        header('Location: ' . BASE_URL . '/auth/login.php');
        exit;
    }
}

// Memeriksa role pengguna
function wajibRole($role) {
    wajibLogin();

    if (strtolower((string) ($_SESSION['role'] ?? '')) !== strtolower((string) $role)) {
        redirectDashboard();
    }
}

// Mengarahkan pengguna berdasarkan role
function redirectDashboard() {
    if (!isset($_SESSION['role'])) {
        header('Location: ' . BASE_URL . '/auth/login.php');
        exit;
    }

    switch (strtolower((string) $_SESSION['role'])) {
        case 'operator':
            // Nama file mengikuti file yang sudah ada di repo.
            header('Location: ' . BASE_URL . '/operator/dashbord.php');
            break;

        case 'tu':
            header('Location: ' . BASE_URL . '/tu/dashbord.php');
            break;

        case 'pemohon':
            header('Location: ' . BASE_URL . '/pemohon/dashboard.php');
            break;

        default:
            header('Location: ' . BASE_URL . '/auth/login.php');
    }

    exit;
}

?>