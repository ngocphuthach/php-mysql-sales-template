<?php

$pageTitle = 'Quản lý danh mục';

require_once '/var/www/src/config/auth.php';
requireEmployeeRole(['admin']);
require_once '/var/www/src/config/database.php';

$sql = "
    SELECT
        CategoryID,
        CategoryName,
        Description
    FROM categories
    WHERE CategoryName IN ('Nam', 'Nữ', 'Unisex')
    ORDER BY FIELD(CategoryName, 'Nam', 'Nữ', 'Unisex')
";

$result = $conn->query($sql);

require_once '/var/www/src/includes/admin/header.php';
require_once '/var/www/src/includes/admin/navbar.php';

?>

<div class="container mt-4">

    <h2 class="mb-3">Danh mục sản phẩm</h2>

    <?php if (isset($_GET['fixed'])): ?>
        <div class="alert alert-info">
            Danh mục sản phẩm được cố định gồm Nam, Nữ và Unisex.
        </div>
    <?php endif; ?>

    <div class="table-responsive">

        <table class="table table-bordered table-striped">

            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Tên danh mục</th>
                    <th>Mô tả</th>
                </tr>
            </thead>

            <tbody>

            <?php while ($category = $result->fetch_assoc()): ?>

                <tr>

                    <td>
                        <?= $category['CategoryID'] ?>
                    </td>

                    <td>
                        <?= htmlspecialchars($category['CategoryName']) ?>
                    </td>

                    <td>
                        <?= htmlspecialchars($category['Description'] ?? '') ?>
                    </td>

                </tr>

            <?php endwhile; ?>

            </tbody>

        </table>

    </div>

</div>

<?php

require_once '/var/www/src/includes/admin/footer.php';

$conn->close();