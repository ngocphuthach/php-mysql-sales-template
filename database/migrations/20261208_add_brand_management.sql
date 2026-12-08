CREATE TABLE IF NOT EXISTS brands (
    BrandID INT AUTO_INCREMENT PRIMARY KEY,
    BrandName VARCHAR(100) NOT NULL UNIQUE,
    Description TEXT,
    Country VARCHAR(100)
) CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

INSERT IGNORE INTO brands (BrandName)
SELECT DISTINCT TRIM(Brand)
FROM products
WHERE Brand IS NOT NULL
  AND LENGTH(TRIM(Brand)) > 0;

DELETE category
FROM categories AS category
WHERE category.CategoryName NOT IN ('Nam', 'Nữ', 'Unisex')
  AND NOT EXISTS (
      SELECT 1
      FROM products
      WHERE products.CategoryID = category.CategoryID
  );
