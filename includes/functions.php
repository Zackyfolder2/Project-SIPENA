
<?php

if (session_status() === PHP_SESSION_NONE) {
    session_start();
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
        header("Location: ../auth/login.php");
        exit;
    }
}

// Memeriksa role pengguna
function wajibRole($role) {
    wajibLogin();

    if ($_SESSION['role'] !== $role) {
        header("Location: ../index.php");
        exit;
    }
}

// Mengarahkan pengguna berdasarkan role
function redirectDashboard() {
    if (!isset($_SESSION['role'])) {
        header("Location: ../auth/login.php");
        exit;
    }

    switch ($_SESSION['role']) {
        case 'operator':
            header("Location: ../operator/dashboard.php");
            break;

        case 'tu':
            header("Location: ../tu/dashboard.php");
            break;

        case 'pemohon':
            header("Location: ../pemohon/dashboard.php");
            break;

        default:
            header("Location: ../index.php");
    }

    exit;
}

?>
