SET NAMES utf8mb4;

INSERT INTO categories (CategoryName, Description)
SELECT 'Nam', 'Nước hoa dành cho nam'
WHERE NOT EXISTS (
    SELECT 1 FROM categories WHERE CategoryName = 'Nam'
);

INSERT INTO categories (CategoryName, Description)
SELECT 'Nữ', 'Nước hoa dành cho nữ'
WHERE NOT EXISTS (
    SELECT 1 FROM categories WHERE CategoryName = 'Nữ'
);

INSERT INTO categories (CategoryName, Description)
SELECT 'Unisex', 'Nước hoa phù hợp cho mọi giới tính'
WHERE NOT EXISTS (
    SELECT 1 FROM categories WHERE CategoryName = 'Unisex'
);

INSERT INTO suppliers (SupplierName, Country)
SELECT 'Công ty Cổ phần Mỹ phẩm PCOS', 'Việt Nam'
WHERE NOT EXISTS (
    SELECT 1
    FROM suppliers
    WHERE SupplierName = 'Công ty Cổ phần Mỹ phẩm PCOS'
);

INSERT INTO suppliers (SupplierName, Country)
SELECT 'Công ty Cổ phần Mỹ phẩm Sài Gòn', 'Việt Nam'
WHERE NOT EXISTS (
    SELECT 1
    FROM suppliers
    WHERE SupplierName = 'Công ty Cổ phần Mỹ phẩm Sài Gòn'
);

INSERT INTO products (
    ProductCode,
    ProductName,
    Description,
    Unit,
    Brand,
    Volume,
    Concentration,
    Gender,
    Origin,
    Price,
    Discount,
    StockQuantity,
    IsActive,
    SupplierID,
    CategoryID
)
SELECT
    catalog.ProductCode,
    catalog.ProductName,
    catalog.Description,
    'Chai',
    catalog.Brand,
    catalog.Volume,
    catalog.Concentration,
    catalog.Gender,
    catalog.Origin,
    catalog.Price,
    0,
    catalog.StockQuantity,
    1,
    supplier.SupplierID,
    category.CategoryID
FROM (
    SELECT 'MPF001' AS ProductCode, 'Dior Homme Intense' AS ProductName, 'Hương iris phấn mịn kết hợp cacao và gỗ, tạo cảm giác lịch lãm, ấm áp cho buổi tối.' AS Description, 'Dior' AS Brand, 100 AS Volume, 'EDP' AS Concentration, 'Nam' AS Gender, 'Pháp' AS Origin, 4200000 AS Price, 12 AS StockQuantity, 'Công ty Cổ phần Mỹ phẩm PCOS' AS SupplierName
    UNION ALL SELECT 'MPF002', 'Dior Fahrenheit', 'Mở đầu tươi mát, sau đó chuyển sang da thuộc và gỗ với phong cách nam tính cổ điển.', 'Dior', 100, 'EDT', 'Nam', 'Pháp', 3600000, 10, 'Công ty Cổ phần Mỹ phẩm Sài Gòn'
    UNION ALL SELECT 'MPF003', 'Dior Sauvage Elixir', 'Hương gia vị đậm, oải hương và gỗ tạo dấu ấn mạnh mẽ; chỉ cần dùng lượng nhỏ.', 'Dior', 50, 'Parfum', 'Nam', 'Pháp', 5900000, 8, 'Công ty Cổ phần Mỹ phẩm PCOS'
    UNION ALL SELECT 'MPF004', 'Chanel Platinum Égoïste', 'Hương thảo mộc, oải hương và gỗ sạch sẽ, chỉn chu, phù hợp phong cách công sở.', 'Chanel', 100, 'EDT', 'Nam', 'Pháp', 3900000, 9, 'Công ty Cổ phần Mỹ phẩm Sài Gòn'
    UNION ALL SELECT 'MPF005', 'Chanel Allure Homme Sport', 'Cam quýt tươi sáng hòa cùng tiêu và xạ hương, thích hợp dùng hằng ngày.', 'Chanel', 100, 'EDT', 'Nam', 'Pháp', 4100000, 11, 'Công ty Cổ phần Mỹ phẩm PCOS'
    UNION ALL SELECT 'MPF006', 'Y Eau de Parfum', 'Táo xanh và xô thơm đem lại nét tươi mát, trên nền gỗ ấm hiện đại.', 'Yves Saint Laurent', 100, 'EDP', 'Nam', 'Pháp', 3500000, 14, 'Công ty Cổ phần Mỹ phẩm Sài Gòn'
    UNION ALL SELECT 'MPF007', 'La Nuit de L’Homme', 'Bạch đậu khấu, oải hương và gỗ tuyết tùng tạo nên mùi hương trầm ấm cho buổi tối.', 'Yves Saint Laurent', 100, 'EDT', 'Nam', 'Pháp', 3100000, 10, 'Công ty Cổ phần Mỹ phẩm PCOS'
    UNION ALL SELECT 'MPF008', 'Versace Eros', 'Bạc hà, táo và vani hòa quyện theo phong cách ngọt ấm, nổi bật.', 'Versace', 100, 'EDP', 'Nam', 'Ý', 2700000, 15, 'Công ty Cổ phần Mỹ phẩm Sài Gòn'
    UNION ALL SELECT 'MPF009', 'Versace Dylan Blue', 'Cam bergamot, tiêu đen và hương gỗ tạo cảm giác sạch, khỏe khoắn.', 'Versace', 100, 'EDT', 'Nam', 'Ý', 2400000, 13, 'Công ty Cổ phần Mỹ phẩm PCOS'
    UNION ALL SELECT 'MPF010', 'Acqua di Giò Profondo', 'Hương biển khoáng mặn kết hợp cam quýt và hoắc hương, gợi cảm giác thoáng mát.', 'Giorgio Armani', 100, 'EDP', 'Nam', 'Ý', 3600000, 12, 'Công ty Cổ phần Mỹ phẩm Sài Gòn'
    UNION ALL SELECT 'MPF011', 'Stronger With You Intensely', 'Hạt dẻ, quế và vani tạo mùi hương ngọt ấm, phù hợp những ngày se lạnh.', 'Giorgio Armani', 100, 'EDP', 'Nam', 'Ý', 3400000, 10, 'Công ty Cổ phần Mỹ phẩm PCOS'
    UNION ALL SELECT 'MPF012', 'Invictus Victory Elixir', 'Gia vị cay và vani đậm tạo phong cách năng động, lưu hương ấm áp.', 'Rabanne', 100, 'Parfum', 'Nam', 'Tây Ban Nha', 3300000, 9, 'Công ty Cổ phần Mỹ phẩm Sài Gòn'
    UNION ALL SELECT 'MPF013', '1 Million Elixir', 'Táo, hoa hồng và vani tạo hợp hương ngọt đậm, nổi bật trong những buổi tối.', 'Rabanne', 100, 'Parfum', 'Nam', 'Tây Ban Nha', 3500000, 8, 'Công ty Cổ phần Mỹ phẩm PCOS'
    UNION ALL SELECT 'MPF014', 'Bad Boy Cobalt', 'Tiêu hồng, mận và gỗ trầm đem lại nét tươi cay, cá tính.', 'Carolina Herrera', 100, 'EDP', 'Nam', 'Tây Ban Nha', 3200000, 10, 'Công ty Cổ phần Mỹ phẩm Sài Gòn'
    UNION ALL SELECT 'MPF015', 'Ombre Leather', 'Da thuộc mềm mại kết hợp bạch đậu khấu và hổ phách, mang sắc thái sâu lắng.', 'Tom Ford', 100, 'EDP', 'Unisex', 'Hoa Kỳ', 6500000, 6, 'Công ty Cổ phần Mỹ phẩm PCOS'
    UNION ALL SELECT 'MPF016', 'Gentleman Réserve Privée', 'Rượu whisky, hạt dẻ và iris tạo cảm giác sang trọng, ấm áp.', 'Givenchy', 100, 'EDP', 'Nam', 'Pháp', 3400000, 8, 'Công ty Cổ phần Mỹ phẩm Sài Gòn'
    UNION ALL SELECT 'MPF017', 'Luna Rossa Carbon', 'Cam bergamot, tiêu và hương khoáng tạo mùi sạch sẽ, hiện đại.', 'Prada', 100, 'EDT', 'Nam', 'Ý', 3100000, 11, 'Công ty Cổ phần Mỹ phẩm PCOS'
    UNION ALL SELECT 'MPF018', 'Gucci Guilty Pour Homme', 'Hoa cam, tiêu và hoắc hương đem lại nét gỗ thơm tinh tế.', 'Gucci', 100, 'EDP', 'Nam', 'Ý', 3300000, 9, 'Công ty Cổ phần Mỹ phẩm Sài Gòn'
    UNION ALL SELECT 'MPF019', 'Burberry Hero', 'Cam bergamot và các tầng gỗ tuyết tùng tạo cảm giác tươi mát, vững chãi.', 'Burberry', 100, 'EDP', 'Nam', 'Anh', 3000000, 10, 'Công ty Cổ phần Mỹ phẩm PCOS'
    UNION ALL SELECT 'MPF020', 'Le Male Le Parfum', 'Bạch đậu khấu, hoa oải hương và vani tạo mùi hương ngọt cay đặc trưng.', 'Jean Paul Gaultier', 100, 'Parfum', 'Nam', 'Pháp', 3600000, 7, 'Công ty Cổ phần Mỹ phẩm Sài Gòn'
    UNION ALL SELECT 'MPF021', 'J’adore Eau de Parfum', 'Hoa nhài, hoa hồng và ylang-ylang hòa thành bó hoa thanh lịch, nữ tính.', 'Dior', 100, 'EDP', 'Nữ', 'Pháp', 4300000, 12, 'Công ty Cổ phần Mỹ phẩm PCOS'
    UNION ALL SELECT 'MPF022', 'Coco Mademoiselle', 'Cam quýt tươi sáng trên nền hoắc hương và hoa hồng, thanh lịch và hiện đại.', 'Chanel', 100, 'EDP', 'Nữ', 'Pháp', 4900000, 8, 'Công ty Cổ phần Mỹ phẩm Sài Gòn'
    UNION ALL SELECT 'MPF023', 'Libre Eau de Parfum', 'Oải hương, hoa cam và vani cân bằng giữa nét mạnh mẽ và mềm mại.', 'Yves Saint Laurent', 100, 'EDP', 'Nữ', 'Pháp', 3900000, 10, 'Công ty Cổ phần Mỹ phẩm PCOS'
    UNION ALL SELECT 'MPF024', 'La Vie Est Belle', 'Lê, iris và praline tạo hợp hương ngọt dịu, ấm áp và dễ nhận biết.', 'Lancôme', 100, 'EDP', 'Nữ', 'Pháp', 3800000, 13, 'Công ty Cổ phần Mỹ phẩm Sài Gòn'
    UNION ALL SELECT 'MPF025', 'Bright Crystal', 'Lựu, hoa mẫu đơn và xạ hương tạo cảm giác trong trẻo, tươi mát.', 'Versace', 50, 'EDT', 'Nữ', 'Ý', 2200000, 14, 'Công ty Cổ phần Mỹ phẩm PCOS'
    UNION ALL SELECT 'MPF026', 'Flora Gorgeous Gardenia', 'Hoa dành dành, lê và đường nâu tạo hương hoa ngọt vui tươi.', 'Gucci', 100, 'EDP', 'Nữ', 'Ý', 3700000, 7, 'Công ty Cổ phần Mỹ phẩm Sài Gòn'
    UNION ALL SELECT 'MPF027', 'My Way', 'Hoa cam, hoa huệ và vani tạo nét nữ tính tươi sáng, dễ dùng.', 'Giorgio Armani', 50, 'EDP', 'Nữ', 'Ý', 3900000, 9, 'Công ty Cổ phần Mỹ phẩm PCOS'
    UNION ALL SELECT 'MPF028', 'Good Girl', 'Hoa nhài, cacao và đậu tonka tạo sự tương phản giữa nét hoa mềm mại và vị ngọt ấm.', 'Carolina Herrera', 50, 'EDP', 'Nữ', 'Tây Ban Nha', 3600000, 10, 'Công ty Cổ phần Mỹ phẩm Sài Gòn'
    UNION ALL SELECT 'MPF029', 'Prada Paradoxe', 'Hoa cam, hổ phách và xạ hương tạo mùi hương sáng, mềm mại và hiện đại.', 'Prada', 50, 'EDP', 'Nữ', 'Ý', 3900000, 8, 'Công ty Cổ phần Mỹ phẩm PCOS'
    UNION ALL SELECT 'MPF030', 'Donna Born in Roma', 'Hoa nhài, lý chua đen và vani bourbon đem lại nét hoa ngọt cá tính.', 'Valentino', 100, 'EDP', 'Nữ', 'Ý', 4100000, 8, 'Công ty Cổ phần Mỹ phẩm Sài Gòn'
    UNION ALL SELECT 'MPF031', 'Dolce Garden', 'Dừa, hoa đại và hạnh nhân tạo cảm giác kem ngọt, gợi không khí mùa hè.', 'Dolce & Gabbana', 75, 'EDP', 'Nữ', 'Ý', 2900000, 9, 'Công ty Cổ phần Mỹ phẩm PCOS'
    UNION ALL SELECT 'MPF032', 'For Her Eau de Parfum', 'Hoa hồng, đào và xạ hương tạo lớp hương mềm mại, gần gũi với làn da.', 'Narciso Rodriguez', 100, 'EDP', 'Nữ', 'Hoa Kỳ', 3500000, 7, 'Công ty Cổ phần Mỹ phẩm Sài Gòn'
    UNION ALL SELECT 'MPF033', 'Burberry Her', 'Quả mọng đỏ và xạ hương đem lại hương trái cây ngọt trẻ trung.', 'Burberry', 100, 'EDP', 'Nữ', 'Anh', 3300000, 10, 'Công ty Cổ phần Mỹ phẩm PCOS'
    UNION ALL SELECT 'MPF034', 'Alien', 'Hoa nhài đậm, hương gỗ và hổ phách tạo dấu ấn ấm áp, khác biệt.', 'Mugler', 50, 'EDP', 'Nữ', 'Pháp', 3400000, 7, 'Công ty Cổ phần Mỹ phẩm Sài Gòn'
    UNION ALL SELECT 'MPF035', 'L’Interdit', 'Hoa cam và hoa huệ đối lập với hoắc hương, tạo nét hoa trắng quyến rũ.', 'Givenchy', 50, 'EDP', 'Nữ', 'Pháp', 3500000, 8, 'Công ty Cổ phần Mỹ phẩm PCOS'
    UNION ALL SELECT 'MPF036', 'Chloé Eau de Parfum', 'Hoa hồng, mẫu đơn và vải tạo cảm giác thanh thoát, nhẹ nhàng.', 'Chloé', 75, 'EDP', 'Nữ', 'Pháp', 3200000, 9, 'Công ty Cổ phần Mỹ phẩm Sài Gòn'
    UNION ALL SELECT 'MPF037', 'Daisy Eau de Toilette', 'Dâu dại, violet và gỗ trắng tạo hương hoa trái cây tươi vui.', 'Marc Jacobs', 100, 'EDT', 'Nữ', 'Hoa Kỳ', 2900000, 8, 'Công ty Cổ phần Mỹ phẩm PCOS'
    UNION ALL SELECT 'MPF038', 'Flowerbomb', 'Trà, hoa nhài và hoắc hương tạo bó hoa ngọt ấm, nổi bật.', 'Viktor & Rolf', 100, 'EDP', 'Nữ', 'Hà Lan', 3900000, 7, 'Công ty Cổ phần Mỹ phẩm Sài Gòn'
    UNION ALL SELECT 'MPF039', 'Peony & Blush Suede', 'Táo đỏ, hoa mẫu đơn và da lộn tạo hương hoa mềm mại, thanh lịch.', 'Jo Malone London', 100, 'Cologne', 'Nữ', 'Anh', 3600000, 6, 'Công ty Cổ phần Mỹ phẩm PCOS'
    UNION ALL SELECT 'MPF040', 'Miss Dior Blooming Bouquet', 'Cam bergamot, hoa mẫu đơn và xạ hương tạo nét tươi tắn, nhẹ nhàng.', 'Dior', 100, 'EDT', 'Nữ', 'Pháp', 3900000, 11, 'Công ty Cổ phần Mỹ phẩm Sài Gòn'
    UNION ALL SELECT 'MPF041', 'Replica By the Fireplace', 'Hạt dẻ rang, gỗ và vani gợi cảm giác ấm áp bên lò sưởi.', 'Maison Margiela', 100, 'EDT', 'Unisex', 'Pháp', 4500000, 6, 'Công ty Cổ phần Mỹ phẩm PCOS'
    UNION ALL SELECT 'MPF042', 'Oud Wood', 'Trầm hương, gỗ đàn hương và gia vị tạo mùi gỗ khô sang trọng.', 'Tom Ford', 100, 'EDP', 'Unisex', 'Hoa Kỳ', 6900000, 5, 'Công ty Cổ phần Mỹ phẩm Sài Gòn'
    UNION ALL SELECT 'MPF043', 'Santal 33', 'Gỗ đàn hương, bạch đậu khấu và da thuộc tạo hợp hương gỗ đặc trưng.', 'Le Labo', 100, 'EDP', 'Unisex', 'Hoa Kỳ', 7900000, 4, 'Công ty Cổ phần Mỹ phẩm PCOS'
    UNION ALL SELECT 'MPF044', 'Aventus', 'Dứa, lý chua đen và gỗ bạch dương tạo hương trái cây gỗ mạnh mẽ.', 'Creed', 100, 'EDP', 'Nam', 'Pháp', 9800000, 3, 'Công ty Cổ phần Mỹ phẩm Sài Gòn'
    UNION ALL SELECT 'MPF045', 'Silver Mountain Water', 'Cam quýt, trà xanh và xạ hương gợi cảm giác trong trẻo, mát lành.', 'Creed', 100, 'EDP', 'Unisex', 'Pháp', 8900000, 3, 'Công ty Cổ phần Mỹ phẩm PCOS'
    UNION ALL SELECT 'MPF046', 'Terre d’Hermès Eau Givrée', 'Cam citron, quả bách xù và gỗ khoáng tạo hương tươi mát, khô ráo.', 'Hermès', 100, 'EDP', 'Nam', 'Pháp', 4200000, 7, 'Công ty Cổ phần Mỹ phẩm Sài Gòn'
    UNION ALL SELECT 'MPF047', 'Bvlgari Man in Black', 'Gia vị, da thuộc và nhựa hổ phách tạo mùi ấm, trầm và nam tính.', 'Bvlgari', 100, 'EDP', 'Nam', 'Ý', 3300000, 9, 'Công ty Cổ phần Mỹ phẩm PCOS'
    UNION ALL SELECT 'MPF048', 'Black Phantom', 'Rượu rum, cà phê và sô-cô-la đen tạo hợp hương ngọt sâu, giàu cá tính.', 'Kilian Paris', 50, 'EDP', 'Unisex', 'Pháp', 6500000, 4, 'Công ty Cổ phần Mỹ phẩm Sài Gòn'
    UNION ALL SELECT 'MPF049', 'Khamrah', 'Quế, chà là và vani tạo mùi hương phương Đông ngọt ấm, lan tỏa.', 'Lattafa', 100, 'EDP', 'Unisex', 'UAE', 1200000, 18, 'Công ty Cổ phần Mỹ phẩm PCOS'
    UNION ALL SELECT 'MPF050', '9 PM', 'Táo, quế và vani tạo hương ngọt cay trẻ trung, hợp dùng buổi tối.', 'Afnan', 100, 'EDP', 'Nam', 'UAE', 1500000, 16, 'Công ty Cổ phần Mỹ phẩm Sài Gòn'
) AS catalog
INNER JOIN categories AS category
    ON category.CategoryName = catalog.Gender
INNER JOIN suppliers AS supplier
    ON supplier.SupplierName = catalog.SupplierName
LEFT JOIN products AS existing
    ON existing.ProductCode = catalog.ProductCode
WHERE existing.ProductID IS NULL;

INSERT IGNORE INTO brands (BrandName)
SELECT DISTINCT TRIM(Brand)
FROM products
WHERE Brand IS NOT NULL
  AND LENGTH(TRIM(Brand)) > 0;
