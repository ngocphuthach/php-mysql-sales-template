<?php

require_once '/var/www/src/config/auth.php';
requireEmployeeRole(['admin']);
require_once '/var/www/src/config/database.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header('Location: /admin/brands/');
    exit;
}

$brandID = (int) ($_POST['brand_id'] ?? 0);
if ($brandID <= 0) {
    header('Location: /admin/brands/?error=1');
    exit;
}

$stmt = $conn->prepare("
    SELECT BrandName
    FROM brands
    WHERE BrandID = ?
");
$stmt->bind_param('i', $brandID);
$stmt->execute();
$brand = $stmt->get_result()->fetch_assoc();
$stmt->close();

if (!$brand) {
    header('Location: /admin/brands/?error=1');
    exit;
}

$conn->begin_transaction();

$updateProducts = $conn->prepare("
    UPDATE products
    SET Brand = NULL
    WHERE Brand = ?
");
$updateProducts->bind_param('s', $brand['BrandName']);
$updateProducts->execute();
$updateProducts->close();

$deleteBrand = $conn->prepare("
    DELETE FROM brands
    WHERE BrandID = ?
");
$deleteBrand->bind_param('i', $brandID);
$deleteBrand->execute();
$deleteBrand->close();

$conn->commit();
$conn->close();

header('Location: /admin/brands/?deleted=1');
exit;
