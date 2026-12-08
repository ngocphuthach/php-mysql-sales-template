<?php

$pageTitle = 'Quản lý thương hiệu';

require_once '/var/www/src/config/auth.php';
requireEmployeeRole(['admin']);
require_once '/var/www/src/config/database.php';

$result = $conn->query("
    SELECT
        b.BrandID,
        b.BrandName,
        b.Description,
        b.Country,
        COUNT(p.ProductID) AS ProductCount
    FROM brands AS b
    LEFT JOIN products AS p
        ON p.Brand = b.BrandName
    GROUP BY b.BrandID, b.BrandName, b.Description, b.Country
    ORDER BY b.BrandName
");

require_once '/var/www/src/includes/admin/header.php';
require_once '/var/www/src/includes/admin/navbar.php';
?>

<main class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h1 class="h2 mb-0">Quản lý thương hiệu</h1>
        <a href="/admin/brands/create.php" class="btn btn-primary">
            Thêm thương hiệu
        </a>
    </div>

    <?php if (isset($_GET['created'])): ?>
        <div class="alert alert-success">Đã thêm thương hiệu.</div>
    <?php elseif (isset($_GET['updated'])): ?>
        <div class="alert alert-success">Đã cập nhật thương hiệu.</div>
    <?php elseif (isset($_GET['deleted'])): ?>
        <div class="alert alert-success">
            Đã xóa thương hiệu. Thương hiệu này đã được gỡ khỏi các sản phẩm liên quan.
        </div>
    <?php elseif (isset($_GET['error'])): ?>
        <div class="alert alert-danger">
            Không tìm thấy thương hiệu cần thao tác.
        </div>
    <?php endif; ?>

    <div class="table-responsive">
        <table class="table table-striped align-middle">
            <thead>
                <tr>
                    <th>Thương hiệu</th>
                    <th>Quốc gia</th>
                    <th>Mô tả</th>
                    <th class="text-end">Sản phẩm</th>
                    <th>Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <?php if ($result->num_rows > 0): ?>
                    <?php while ($brand = $result->fetch_assoc()): ?>
                        <tr>
                            <td><?= htmlspecialchars($brand['BrandName']) ?></td>
                            <td><?= htmlspecialchars($brand['Country'] ?? '') ?></td>
                            <td><?= htmlspecialchars($brand['Description'] ?? '') ?></td>
                            <td class="text-end"><?= (int) $brand['ProductCount'] ?></td>
                            <td class="text-nowrap">
                                <a
                                    href="/admin/brands/edit.php?id=<?= (int) $brand['BrandID'] ?>"
                                    class="btn btn-sm btn-warning"
                                >Sửa</a>
                                <form
                                    action="/admin/brands/delete.php"
                                    method="post"
                                    class="d-inline"
                                    onsubmit="return confirm('Xóa thương hiệu này khỏi danh mục và các sản phẩm đang dùng?');"
                                >
                                    <input
                                        type="hidden"
                                        name="brand_id"
                                        value="<?= (int) $brand['BrandID'] ?>"
                                    >
                                    <button type="submit" class="btn btn-sm btn-danger">
                                        Xóa
                                    </button>
                                </form>
                            </td>
                        </tr>
                    <?php endwhile; ?>
                <?php else: ?>
                    <tr>
                        <td colspan="5" class="text-center text-muted">
                            Chưa có thương hiệu. Hãy thêm thương hiệu để chọn khi tạo sản phẩm.
                        </td>
                    </tr>
                <?php endif; ?>
            </tbody>
        </table>
    </div>
</main>

<?php
require_once '/var/www/src/includes/admin/footer.php';
$result->free();
$conn->close();
?>
