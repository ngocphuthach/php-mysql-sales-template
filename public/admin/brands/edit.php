<?php

$pageTitle = 'Sửa thương hiệu';

require_once '/var/www/src/config/auth.php';
requireEmployeeRole(['admin']);
require_once '/var/www/src/config/database.php';

$brandID = (int) ($_GET['id'] ?? 0);
if ($brandID <= 0) {
    header('Location: /admin/brands/?error=1');
    exit;
}

$stmt = $conn->prepare("
    SELECT BrandName, Country, Description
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

$brandName = $brand['BrandName'];
$country = $brand['Country'] ?? '';
$description = $brand['Description'] ?? '';
$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $brandName = trim($_POST['brand_name'] ?? '');
    $country = trim($_POST['country'] ?? '');
    $description = trim($_POST['description'] ?? '');

    if ($brandName === '') {
        $error = 'Tên thương hiệu không được để trống.';
    } elseif (strlen($brandName) > 100) {
        $error = 'Tên thương hiệu không được vượt quá 100 ký tự.';
    } elseif (strlen($country) > 100) {
        $error = 'Tên quốc gia không được vượt quá 100 ký tự.';
    } else {
        $check = $conn->prepare("
            SELECT BrandID
            FROM brands
            WHERE BrandName = ? AND BrandID <> ?
        ");
        $check->bind_param('si', $brandName, $brandID);
        $check->execute();
        $duplicate = $check->get_result()->num_rows > 0;
        $check->close();

        if ($duplicate) {
            $error = 'Tên thương hiệu này đã được sử dụng.';
        } else {
            $conn->begin_transaction();
            $oldBrandName = $brand['BrandName'];

            $updateProducts = $conn->prepare("
                UPDATE products
                SET Brand = ?
                WHERE Brand = ?
            ");
            $updateProducts->bind_param('ss', $brandName, $oldBrandName);
            $updateProducts->execute();
            $updateProducts->close();

            $updateBrand = $conn->prepare("
                UPDATE brands
                SET BrandName = ?, Country = ?, Description = ?
                WHERE BrandID = ?
            ");
            $updateBrand->bind_param(
                'sssi',
                $brandName,
                $country,
                $description,
                $brandID
            );
            $updateBrand->execute();
            $updateBrand->close();

            $conn->commit();
            $conn->close();

            header('Location: /admin/brands/?updated=1');
            exit;
        }
    }
}

require_once '/var/www/src/includes/admin/header.php';
require_once '/var/www/src/includes/admin/navbar.php';
?>

<main class="container py-4">
    <h1 class="h2 mb-4">Sửa thương hiệu</h1>

    <?php if ($error !== ''): ?>
        <div class="alert alert-danger"><?= htmlspecialchars($error) ?></div>
    <?php endif; ?>

    <form method="post" class="card">
        <div class="card-body">
            <div class="mb-3">
                <label for="brand_name" class="form-label">Tên thương hiệu</label>
                <input
                    type="text"
                    class="form-control"
                    id="brand_name"
                    name="brand_name"
                    maxlength="100"
                    value="<?= htmlspecialchars($brandName) ?>"
                    required
                >
            </div>
            <div class="mb-3">
                <label for="country" class="form-label">Quốc gia</label>
                <input
                    type="text"
                    class="form-control"
                    id="country"
                    name="country"
                    maxlength="100"
                    value="<?= htmlspecialchars($country) ?>"
                >
            </div>
            <div class="mb-3">
                <label for="description" class="form-label">Mô tả</label>
                <textarea
                    class="form-control"
                    id="description"
                    name="description"
                    rows="3"
                ><?= htmlspecialchars($description) ?></textarea>
            </div>
            <button type="submit" class="btn btn-primary">Cập nhật</button>
            <a href="/admin/brands/" class="btn btn-secondary">Hủy</a>
        </div>
    </form>
</main>

<?php
require_once '/var/www/src/includes/admin/footer.php';
$conn->close();
?>
