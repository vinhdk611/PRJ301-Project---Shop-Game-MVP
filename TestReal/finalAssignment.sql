-- =========================================================
-- Xóa bảng cũ nếu tồn tại (theo thứ tự quan hệ)
-- =========================================================
IF OBJECT_ID('OrderDetails', 'U') IS NOT NULL DROP TABLE OrderDetails;
IF OBJECT_ID('Orders', 'U') IS NOT NULL DROP TABLE Orders;
IF OBJECT_ID('CartItems', 'U') IS NOT NULL DROP TABLE CartItems;
IF OBJECT_ID('Carts', 'U') IS NOT NULL DROP TABLE Carts;
IF OBJECT_ID('Feedbacks', 'U') IS NOT NULL DROP TABLE Feedbacks;
IF OBJECT_ID('GameAccounts', 'U') IS NOT NULL DROP TABLE GameAccounts;
IF OBJECT_ID('Users', 'U') IS NOT NULL DROP TABLE Users;
GO

-- =========================================================
-- BẢNG USERS
-- =========================================================
CREATE TABLE Users (
    user_id INT PRIMARY KEY IDENTITY(1,1),
    username NVARCHAR(100) NOT NULL,
    password NVARCHAR(510) NOT NULL,
    email NVARCHAR(200) NULL,
    full_name NVARCHAR(200) NULL,
    isAdmin BIT NULL DEFAULT ((0)),
    isSeller BIT NULL DEFAULT ((0)),
    balance DECIMAL(18,2) NULL DEFAULT ((0)),
    created_at DATETIME NULL DEFAULT (GETDATE()),
    avt VARCHAR(MAX) NULL DEFAULT ('https://cdn-icons-png.flaticon.com/512/9187/9187532.png'),
    isRecharge BIT NULL DEFAULT ((0)),
    has_used_first_discount BIT NOT NULL DEFAULT ((0))
);
GO

-- =========================================================
-- BẢNG GAMEACCOUNTS
-- =========================================================
CREATE TABLE GameAccounts (
    account_id INT PRIMARY KEY IDENTITY(1,1),
    sell_id INT NOT NULL,
    game_name NVARCHAR(200) NOT NULL,
    username_in_game NVARCHAR(200) NOT NULL,
    password_in_game NVARCHAR(200) NOT NULL,
    description NVARCHAR(MAX) NULL,
    price DECIMAL(18,2) NOT NULL,
    img_url NVARCHAR(510) NULL,
    created_at DATETIME NULL DEFAULT (GETDATE()),
    isSell BIT NULL DEFAULT ((0)),
    acc_name NVARCHAR(510) NULL,
    original_price DECIMAL(18,2) NULL,
    CONSTRAINT FK_GameAccounts_User 
        FOREIGN KEY (sell_id) 
        REFERENCES Users(user_id)
        ON DELETE CASCADE
);
GO

-- =========================================================
-- BẢNG FEEDBACKS
-- =========================================================
CREATE TABLE Feedbacks (
    feedback_id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT NOT NULL,
    rating TINYINT NOT NULL,
    comment NVARCHAR(1000) NULL,
    is_approved BIT NULL DEFAULT ((0)),
    created_at DATETIME NULL DEFAULT (GETDATE()),
    is_home BIT NOT NULL DEFAULT ((0)),
    CONSTRAINT FK_Feedbacks_User 
        FOREIGN KEY (user_id) 
        REFERENCES Users(user_id)
        ON DELETE CASCADE
);
GO

-- =========================================================
-- BẢNG CARTS
-- =========================================================
CREATE TABLE Carts (
    cart_id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT NOT NULL,
    created_at DATETIME NULL DEFAULT (GETDATE()),
    CONSTRAINT FK_Carts_User 
        FOREIGN KEY (user_id) 
        REFERENCES Users(user_id)
        ON DELETE CASCADE
);
GO

-- =========================================================
-- BẢNG CARTITEMS
-- =========================================================
CREATE TABLE CartItems (
    cart_item_id INT PRIMARY KEY IDENTITY(1,1),
    cart_id INT NOT NULL,
    account_id INT NOT NULL,
    added_at DATETIME NULL DEFAULT (GETDATE()),
    CONSTRAINT FK_CartItems_Cart 
        FOREIGN KEY (cart_id) 
        REFERENCES Carts(cart_id)
        ON DELETE CASCADE,
    CONSTRAINT FK_CartItems_Account 
        FOREIGN KEY (account_id) 
        REFERENCES GameAccounts(account_id)
        ON DELETE NO ACTION
);
GO

-- =========================================================
-- BẢNG ORDERS
-- =========================================================
CREATE TABLE Orders (
    order_id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT NOT NULL,
    order_date DATETIME NULL DEFAULT (GETDATE()),
    total DECIMAL(18,2) NULL DEFAULT ((0)),
    CONSTRAINT FK_Orders_User 
        FOREIGN KEY (user_id) 
        REFERENCES Users(user_id)
        ON DELETE CASCADE
);
GO

-- =========================================================
-- BẢNG ORDERDETAILS
-- =========================================================
CREATE TABLE OrderDetails (
    order_detail_id INT PRIMARY KEY IDENTITY(1,1),
    order_id INT NOT NULL,
    account_id INT NOT NULL,
    price DECIMAL(18,2) NOT NULL,
    CONSTRAINT FK_OrderDetails_Order 
        FOREIGN KEY (order_id) 
        REFERENCES Orders(order_id)
        ON DELETE CASCADE,
    CONSTRAINT FK_OrderDetails_Account 
        FOREIGN KEY (account_id) 
        REFERENCES GameAccounts(account_id)
        ON DELETE NO ACTION
);
GO


INSERT INTO Users (username, password, email, full_name, isAdmin, isSeller)
VALUES
('admin1', '123456', 'admin1@mail.com', N'Nguyễn Văn A', 1, 0),
('admin2', '123456', 'admin2@mail.com', N'Trần Thị B', 1, 0),
('admin3', '123456', 'admin3@mail.com', N'Lê Minh C', 1, 0),
('seller1', 'abc123', 'seller1@mail.com', N'Phạm Quốc D', 0, 1),
('seller2', 'abc123', 'seller2@mail.com', N'Vũ Thanh E', 0, 1),
('seller3', 'abc123', 'seller3@mail.com', N'Hồ Thị F', 0, 1),
('user1', 'pass123', 'user1@mail.com', N'Nguyễn Hải G', 0, 0),
('user2', 'pass123', 'user2@mail.com', N'Trần Ngọc H', 0, 0),
('user3', 'pass123', 'user3@mail.com', N'Lê Văn I', 0, 0),
('user4', 'pass123', 'user4@mail.com', N'Đỗ Thị J', 0, 0),
('user5', 'pass123', 'user5@mail.com', N'Phan Minh K', 0, 0);


-- ========== BẢNG CARTS ==========
INSERT INTO Carts(user_id, created_at)
VALUES
(1, GETDATE()),
(2, GETDATE()),
(3, GETDATE()),
(4, GETDATE()),
(5, GETDATE()),
(6, GETDATE()),
(7, GETDATE()),
(8, GETDATE()),
(9, GETDATE()),
(10, GETDATE()),
(11, GETDATE());

-- ===================== LIÊN QUÂN MOBILE =====================
INSERT INTO GameAccounts (sell_id, game_name, username_in_game, password_in_game, description, price, img_url, acc_name, original_price)
VALUES
(5, N'Liên Quân Mobile', 'lienquan1', 'lq1', 
 N'Tài khoản sở hữu dàn tướng và skin cực hiếm: Valhein Vũ Khí Tối Thượng, Yorn Thế Tử Nguyệt Tộc, Zephys Siêu Việt, Violet Thần Long Tỷ Tỷ, Raz Chiến Thần Muay Thái, Ilumia Nộ Hải Thiên Ngư và nhiều trang phục cao cấp khác.', 
 2400000, 'https://shoptethan.com/files/96/acclienquanre.gif', 
 N'Tài khoản Liên Quân – Dàn tướng siêu việt và skin hiếm', 2400000),

(5, N'Liên Quân Mobile', 'lienquan2', 'lq2', 
 N'Acc sở hữu Hayate Tử Thần, Rouie Linh Sứ Thời Không, Alice Quân Đoàn Âm Nhạc cùng nhiều skin SS cực xịn, thích hợp cho người chơi yêu thích ngoại hình đẹp và hiệu ứng đặc biệt.', 
 2000000, 'https://shoptethan.com/files/96/acclienquanrvip.gif', 
 N'Tài khoản Liên Quân – Dàn skin SS cao cấp, hiệu ứng đẹp', 2000000),

(5, N'Liên Quân Mobile', 'lienquan3', 'lq3', 
 N'Murad Tuyệt Sắc, Veera I Love You, Cap Kimono, Yorn Vệ Binh, Lavie Tinh Vệ cùng nhiều trang phục hiếm. Acc chơi mượt, full skin hot.', 
 1700000, 'https://shoptethan.com/files/96/acclienquanreng.gif', 
 N'Tài khoản Liên Quân – Murad Tuyệt Sắc & dàn skin hot', 1700000),

(5, N'Liên Quân Mobile', 'lienquan4', 'lq4', 
 N'Tài khoản cực chất với loạt skin tiệc bãi biển: Lữ Bố, Violet, Krixi, Điêu Thuyền... kèm dàn tướng siêu việt như Raz, Ngộ Không, Murad, Lauriel và Tulen. Đảm bảo giá trị cao.', 
 1600000, 'https://shoptethan.com/files/96/1_29%20(1).gif', 
 N'Tài khoản Liên Quân – Dàn tướng tiệc bãi biển và siêu việt', 1600000),

(5, N'Liên Quân Mobile', 'lienquan5', 'lq5', 
 N'Raz Thái, Violet Tiệc Bãi Biển, Murad Siêu Việt, Yorn Nguyệt Tộc, Omen Đao Phủ Tận Thế… dàn skin hot được nhiều người săn đón.', 
 1500000, 'https://shoptethan.com/files/96/1_28%20(1).gif', 
 N'Tài khoản Liên Quân – Raz Thái & dàn skin cực hot', 1500000);

-- ===================== GENSHIN IMPACT =====================
INSERT INTO GameAccounts (sell_id, game_name, username_in_game, password_in_game, description, price, img_url, acc_name, original_price)
VALUES
(6, 'Genshin Impact', 'genshin1', 'gi1', 
 N'Tài khoản sở hữu Shenhe kèm skin, Tighnari C3, Navia, Hu Tao, Ayaka, Alhaitham đều có vũ khí trấn. Build nhân vật mạnh, sẵn sàng cân mọi nội dung.', 
 3000000, 'https://starhoyoshop.com/files/73/GS VIP GIF.gif', 
 N'Tài khoản Genshin – Shenhe có skin, dàn nhân vật trấn mạnh', 3000000),

(6, 'Genshin Impact', 'genshin2', 'gi2', 
 N'Tài khoản gần full nhân vật, đầy đủ thần, vũ khí trấn cực nhiều. Tất cả team meta La Hoàn, Nhà Hát đều build sẵn, chỉ việc chơi.', 
 2500000, 'https://starhoyoshop.com/files/73/GS REROLL GIF.gif', 
 N'Tài khoản Genshin – Gần full nhân vật, full thần và vũ khí', 2500000),

(6, 'Genshin Impact', 'genshin3', 'gi3', 
 N'Acc VIP có 22 nhân vật, 18 vũ khí trấn, Mona C6 có bảo hiểm sẵn. Build mạnh, cân mọi nội dung, farm nhanh, chiến hiệu quả.', 
 2400000, 'https://cdn.erisvn.net/unsafe/676x/filters:quality(80):format(webp)/https://api.clone.erisvn.net/images/2025/07/97afa5447d66ecbef2f06d2d10da3981.webp', 
 N'Tài khoản Genshin – 22 nhân vật, 18 trấn, build khủng', 2400000),

(6, 'Genshin Impact', 'genshin4', 'gi4', 
 N'Hu Tao C4R5, Kokomi R2, Klee, Nahida, Zhongli, Kazuha, Xiao, Shenhe, Eula, Ganyu – full dàn DPS và hỗ trợ meta mạnh nhất.', 
 2300000, 'https://cdn.erisvn.net/unsafe/640x/filters:quality(80):format(webp)/https://s3.cloudfly.vn/shoperis/2025/01/cbb4e0c61ee31be1d4f03b29c84dde62.avif', 
 N'Tài khoản Genshin – Dàn DPS full meta, Hu Tao C4R5', 2300000),

(6, 'Genshin Impact', 'genshin5', 'gi5', 
 N'Ei C3R1, Kazuha, Yelan, Itto, Zhongli, Mona, Eula, Ganyu C1, Ayaka R2, Nahida R1 – team hoàn chỉnh, mạnh mọi chế độ.', 
 2000000, 'https://cdn.erisvn.net/unsafe/640x/filters:quality(80):format(webp)/https://s3.cloudfly.vn/shoperis/2025/01/401bbca8ebc23a7f2a64022ffb0fed21.avif', 
 N'Tài khoản Genshin – Dàn thần và DPS mạnh, build sẵn', 2000000),

(6, 'Genshin Impact', 'genshin6', 'gi6', 
 N'Ei C6R3, Kazuha, Yelan C1, Hu Tao R1, Albedo, Zhongli, Xiao C1R1, Shenhe, Eula, Ganyu C1R1, Ayaka – dàn nhân vật cao cấp, full DPS.', 
 2700000, 'https://cdn.erisvn.net/unsafe/640x/filters:quality(80):format(webp)/https://s3.cloudfly.vn/shoperis/2025/01/7c1b5b1b22e29434722979af562d8b98.avif', 
 N'Tài khoản Genshin – Dàn DPS cấp cao, Ei C6R3 siêu hiếm', 2700000);

-- ===================== ROBLOX (GROW A GARDEN) =====================
INSERT INTO GameAccounts (sell_id, game_name, username_in_game, password_in_game, description, price, img_url, acc_name, original_price)
VALUES
(4, 'Roblox (Grow a Garden)', 'growgarden01', 'ggpass01',
 N'Tài khoản có pet cực mạnh, dư 147 tỷ candy – farm nhanh, dễ chơi, phù hợp mọi người.', 
 150000, 'https://static2.mingame89.store/19426957-cdnimaget1/upload/fastcdn/product-acc/1423377/6854e3b2a9519.jpg', 
 N'Tài khoản Grow A Garden – Pet mạnh, dư 147B candy', 150000),

(4, 'Roblox (Grow a Garden)', 'growgarden02', 'ggpass02',
 N'Sở hữu pet Chicken Zombie, RedFox, kèm nhiều hạt giống hiếm, dễ farm.', 
 250000, 'https://static2.mingame89.store/19426957-cdnimaget1/upload/fastcdn/product-acc/1430550/685ec985270f6.jpg', 
 N'Tài khoản Grow A Garden – Chicken Zombie + RedFox', 250000),

(4, 'Roblox (Grow a Garden)', 'growgarden03', 'ggpass03',
 N'Sở hữu pet Bone Blossom cùng nhiều thú nuôi mạnh khác, dễ farm và thu hoạch nhanh.', 
 200000, 'https://static2.mingame89.store/19426957-cdnimaget1/upload/fastcdn/product-acc/1462077/689b1d00a8738.jpg', 
 N'Tài khoản Grow A Garden – Bone Blossom, nhiều pet mạnh', 200000),

(4, 'Roblox (Grow a Garden)', 'growgarden04', 'ggpass04',
 N'Tài khoản có Moon Mango, Moon Melon hiếm, farm dễ, hiệu quả cao.', 
 150000, 'https://static2.mingame89.store/19426957-cdnimaget1/upload/fastcdn/product-acc/1414153/6847e7e2c19cf.jpg', 
 N'Tài khoản Grow A Garden – Moon Mango & Moon Melon', 150000);

-- ===================== FREE FIRE =====================
INSERT INTO GameAccounts (sell_id, game_name, username_in_game, password_in_game, description, price, img_url, acc_name, original_price)
VALUES
(5, 'Free Fire', 'freefire01', 'ffpass01',
 N'Sở hữu bộ Siêu Đạo Chích, Chiến Thần Dung Nham, Nagi, Thần Cáo Lửa, Lãng Khách Tím, Ly Ly – full skin hiếm.', 
 10000000, 'https://tuyenxusociu.com/thumbs/250x150x1/upload/product/nick-sap-san-8175.gif', 
 N'Tài khoản Free Fire – Dàn skin hiếm, hiệu ứng cực đẹp', 10000000),

(5, 'Free Fire', 'freefire02', 'ffpass02',
 N'Tài khoản cực VIP, có Quỷ Dạ Xoa, Chiến Thần Dung Nham, Thích Khách Kim Long, Thần Ma, Thánh Nữ, Ma Búp Bê Nham Thạch, Người Nuôi Thỏ Neon… full skin cực hiếm.', 
 45000000, 'https://365png.io.vn/upload/product/1761305568-bandicam-2025-10-23-16-05-41-105-vliivtaufb.jpg', 
 N'Tài khoản Free Fire – Full skin hiếm + Quỷ Dạ Xoa', 45000000),

(5, 'Free Fire', 'freefire03', 'ffpass03',
 N'Tvc 1+2, Nagi, Lãng Khách Tím, Thích Khách Kim Long, Đồ Khủng Long, Áo Đá Bóng, Áo Cổ Rùa, Bộ Siêu Đạo Chích, Bộ Trai Ngổ Ngáo, Itachi – acc cực đẹp.', 
 40000000, 'https://365png.io.vn/upload/product/1762016038-bandicam-2025-10-30-14-03-29-763-sunnivxijq.jpg', 
 N'Tài khoản Free Fire – Dàn skin đẹp, nhân vật hot', 40000000);

-- ===================== ROBLOX (BLOX FRUIT) =====================
INSERT INTO GameAccounts 
(sell_id, game_name, username_in_game, password_in_game, description, price, original_price, img_url, isSell, acc_name)
VALUES
(4, 'Roblox (Blox Fruit)', 'userA123', 'passA321', 
 N'Tài khoản có đủ 6 tộc, trang bị đầy đủ và mạnh mẽ. Giao dịch uy tín, hỗ trợ đổi thông tin và bàn giao an toàn. Có ảnh, video xác thực. Liên hệ ngay để nhận tài khoản nhanh chóng.', 
 1500000, 1500000, 'https://banaccroblox.com//assets/storage/images/category_KAX4CV2GNLEQ.png', 0, 
 N'Tài khoản Blox Fruit cao cấp – Đầy đủ 6 tộc, trang bị tối đa'),

(4, 'Roblox (Blox Fruit)', 'userB234', 'passB432', 
 N'Acc mở sẵn 4 tộc, trang bị mạnh, farm boss mượt, phù hợp cho người mới và dân chơi lâu năm. Có thể xem ảnh, video chi tiết.', 
 900000, 900000, 'https://banaccroblox.com//assets/storage/images/category_KWZX1DOQ708C.png', 0, 
 N'Tài khoản Blox Fruit – 4 tộc mở sẵn, đồ mạnh'),

(4, 'Roblox (Blox Fruit)', 'userC345', 'passC543', 
 N'Tài khoản sở hữu tộc Rồng hiếm, tăng chỉ số và hiệu ứng đặc biệt khi kích hoạt cấp cao. Full trang bị, mạnh cả PvP và PvE.', 
 1800000, 1800000, 'https://banaccroblox.com//assets/storage/images/category_JFD9EBZPIXQ5.png', 0, 
 N'Tài khoản Blox Fruit – Tộc Rồng hiếm, cực mạnh'),

(4, 'Roblox (Blox Fruit)', 'userD456', 'passD654', 
 N'Tài khoản có phong cách chiến đấu hút máu “Sanguine Art”, tốc độ combo nhanh, hiệu ứng đẹp. Rất mạnh khi kết hợp tộc Rồng hoặc Quỷ.', 
 1200000, 1200000, 'https://banaccroblox.com//assets/storage/images/category_WK6R0MZE8DAH.png', 0, 
 N'Tài khoản Blox Fruit – Phong cách chiến đấu hút máu'),

(4, 'Roblox (Blox Fruit)', 'userE567', 'passE765', 
 N'Sở hữu trái Mochi cực mạnh – combo mượt, farm boss nhanh, PvP cực chất. Acc có sẵn, uy tín 100%.', 
 2000000, 2000000, 'https://banaccroblox.com//assets/storage/images/category_TAM1ZLECBDUN.png', 0, 
 N'Tài khoản Blox Fruit – Trái Mochi hiếm, cực mạnh'),

(4, 'Roblox (Blox Fruit)', 'userF678', 'passF876', 
 N'Tộc Sky cấp cao giúp bay nhanh, né skill, buff tốc độ và hồi máu – cực hot cho PvP và PvE.', 
 700000, 700000, 'https://banaccroblox.com//assets/storage/images/category_TOGJ3WA6CUNM.png', 0, 
 N'Tài khoản Blox Fruit – Tộc Thiên Thần cấp cao'),

(4, 'Roblox (Blox Fruit)', 'userG789', 'passG987', 
 N'Acc hiếm kết hợp tộc Rồng cấp cao và kỹ năng hút máu Sanguine Art. Full trang bị, chỉ số mạnh, hỗ trợ đổi thông tin an toàn, có video test acc.', 
 1700000, 1700000, 'https://banaccroblox.com//assets/storage/images/category_D1WC5MYUIT2Q.png', 0, 
 N'Tài khoản Blox Fruit – Rồng cấp cao + kỹ năng hút máu mạnh');
