-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 21, 2023 at 03:14 PM
-- Server version: 10.4.22-MariaDB
-- PHP Version: 7.4.27

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `taphoa`
--

-- --------------------------------------------------------

--
-- Table structure for table `cases`
--

CREATE TABLE `cases` (
  `casebook` varchar(255) CHARACTER SET utf8 COLLATE utf8_vietnamese_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_vietnamese_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `cases`
--

INSERT INTO `cases` (`casebook`, `name`) VALUES
('Banhkeo', 'Bánh kẹo'),
('Donghop', 'Đồ khô'),
('Giadinh', 'Đồ dùng gia đình'),
('Hoamypham', 'Hóa Mỹ Phẩm'),
('Khac', 'Khác'),
('Thoitrang', 'Thời Trang'),
('Thupham', 'Thực Phẩm');

-- --------------------------------------------------------

--
-- Table structure for table `discounting`
--

CREATE TABLE `discounting` (
  `id` int(255) UNSIGNED NOT NULL,
  `title` varchar(255) CHARACTER SET utf8 COLLATE utf8_vietnamese_ci NOT NULL,
  `time_start` date NOT NULL,
  `time_end` date NOT NULL,
  `percent` int(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `discounting`
--

INSERT INTO `discounting` (`id`, `title`, `time_start`, `time_end`, `percent`) VALUES
(1, 'Khai trương', '2023-05-08', '2023-05-15', 30),
(2, 'Khai trương shop', '2023-05-16', '2023-05-28', 30);

-- --------------------------------------------------------

--
-- Table structure for table `informationorder`
--

CREATE TABLE `informationorder` (
  `idPackage` int(255) UNSIGNED NOT NULL,
  `idProduct` int(255) UNSIGNED NOT NULL,
  `qty` int(255) NOT NULL,
  `price` int(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `informationorder`
--

INSERT INTO `informationorder` (`idPackage`, `idProduct`, `qty`, `price`) VALUES
(3, 2, 1, 25000),
(3, 55, 1, 5000),
(4, 1, 1, 20000),
(4, 2, 1, 25000),
(4, 3, 1, 15000),
(4, 11, 1, 12000),
(4, 9, 1, 50000),
(5, 55, 1, 5000),
(6, 3, 1, 15000),
(6, 1, 1, 20000),
(7, 55, 1, 5000),
(8, 55, 2, 5000),
(9, 58, 2, 66000);

--
-- Triggers `informationorder`
--
DELIMITER $$
CREATE TRIGGER `Them_Don_Hang` AFTER INSERT ON `informationorder` FOR EACH ROW UPDATE products
SET amount = amount - New.qty
WHERE products.id = NEW.idProduct
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `informationorder_discounting`
--

CREATE TABLE `informationorder_discounting` (
  `id` int(255) UNSIGNED NOT NULL,
  `idOrder` int(255) UNSIGNED NOT NULL,
  `idDiscounting` int(255) UNSIGNED NOT NULL,
  `idProduct` int(255) UNSIGNED NOT NULL,
  `price` int(255) NOT NULL,
  `qty` int(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `informationorder_discounting`
--

INSERT INTO `informationorder_discounting` (`id`, `idOrder`, `idDiscounting`, `idProduct`, `price`, `qty`) VALUES
(1, 5, 2, 55, 30, 1);

--
-- Triggers `informationorder_discounting`
--
DELIMITER $$
CREATE TRIGGER `Them_Don_Hang_Giam_Gia` AFTER INSERT ON `informationorder_discounting` FOR EACH ROW UPDATE products
SET amount = amount - New.qty
WHERE products.id = NEW.idProduct
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(255) UNSIGNED NOT NULL,
  `idUser` int(255) UNSIGNED NOT NULL,
  `datetime` datetime NOT NULL DEFAULT current_timestamp(),
  `total` int(255) NOT NULL,
  `delivery` int(10) NOT NULL,
  `total_discounting` int(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `idUser`, `datetime`, `total`, `delivery`, `total_discounting`) VALUES
(1, 1, '2023-05-07 22:15:41', 25000, 1, 0),
(2, 1, '2023-05-08 00:53:02', 85000, 1, 0),
(3, 2, '2023-05-08 00:59:39', 107000, 0, 0),
(4, 1, '2023-05-08 02:00:53', 162000, 0, 0),
(5, 1, '2023-05-08 02:04:39', 82000, 0, 0),
(6, 1, '2023-05-08 02:11:01', 75000, 0, 0),
(7, 1, '2023-05-08 02:16:42', 5000, 0, 0),
(8, 1, '2023-05-08 02:25:27', 48000, 0, 0),
(9, 1, '2023-09-21 14:39:33', 132000, 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(255) UNSIGNED NOT NULL,
  `img` varchar(255) CHARACTER SET utf8 COLLATE utf8_vietnamese_ci NOT NULL,
  `title` varchar(255) CHARACTER SET utf8 COLLATE utf8_vietnamese_ci NOT NULL,
  `summary` varchar(255) CHARACTER SET utf8 COLLATE utf8_vietnamese_ci NOT NULL,
  `casebook` varchar(255) CHARACTER SET utf8 COLLATE utf8_vietnamese_ci NOT NULL,
  `price` int(255) NOT NULL,
  `amount` int(255) NOT NULL,
  `love` int(255) NOT NULL,
  `count_buying` int(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `img`, `title`, `summary`, `casebook`, `price`, `amount`, `love`, `count_buying`) VALUES
(1, 'img/product/obvf0qqrcfxp8.jpg', 'Bánh xốp vedan more dâu 30g', 'Thông tin sản phẩm đang được cập nhật', 'Thupham', 20000, 98, 20, 30),
(2, 'img/product/6a429980f040f3f14a416b244746b633.jpg', 'Thực phẩm bổ sung ngũ cốc ăn sáng Nestlé Koko Krunch 25g', 'Thực phẩm bổ sung ngũ cốc ăn sáng Nestlé Koko Krunch 25g được làm từ nguồn chất xơ tự nhiên, với nhiều Ngũ cốc nguyên cám hơn, cung cấp năng lượng cho trẻ hoạt động cả ngày. Ngũ cốc ăn sáng Nestlé phù hợp với lối sống hiện đại và giúp bạn có một khởi đầu ', 'Thupham', 25000, 173, 40, 45),
(3, 'img/product/download.jpg', 'bánh vedan more sữa 30g', 'Thông tin sản phẩm đang được cập nhật', 'Thupham', 15000, 97, 55, 60),
(8, 'img/product/bot-cao-rau-gillette-huong-chanh-50g-02-1660895688653.jpg', 'Bọt cạo râu Gillette hương chanh 50g', 'Bọt Cạo Râu Gillette Hương Chanh 50g có tác dụng làm mềm chân râu và làm mềm da, dùng để hỗ trợ cho việc cạo râu trở nên dễ dàng, tránh gây tổn thương da, giúp cho việc cạo râu trở nên dễ dàng và nhanh chóng hơn. Sản phẩm được sản xuất theo công nghệ hiện', 'Hoamypham', 30000, 250, 100, 150),
(9, 'img/product/1ed16747c7789116bd3091da851facb6_tn.jpg', 'Dao cạo râu Blue 2 plus gói 2 cây', 'Dải bôi trơn giúp cạo lướt êm Đầu lưỡi điều chỉnh tự động Tay cầm caosu chắn chắn, không trơn Cạo siêu sạch với 2 lưỡi dao Sản xuất tại Ba Lan Gillette là thương hiệu của Mỹ Số lượng 2 cây', 'Hoamypham', 50000, 99, 30, 20),
(10, 'img/product/Bo-2-Ban-Chai-PS-Than-Bac-Khang-Khuan-Long-To-Sieu-Mem132709777747108638.jpg', 'Bàn chải đánh răng P/S than bạc kháng khuẩn', 'P/S là bàn chải đánh răng chăm sóc sức khỏe răng miệng đến từ thương hiệu chăm sóc răng P/S nổi tiếng tại Việt Nam (thuộc tập đoàn Unilever), thiết kế sợi lông tơ mềm mại dễ dàng lấy đi các mảng bám, thức...', 'Hoamypham', 32000, 40, 30, 10),
(11, 'img/product/roza-6-500x500.jpg', 'Cá thu', 'Tên sản phẩm: Cá thu chiên sốt chua cay Roza Thái Lan Tên tiếng Anh: Fried Makerel With Chilli Roza Tên tiếng Thái: ปลาแมคเคอเรลทอดราดพริก (ตราโรซ่า) Thương hiệu: Roza Xuất xứ: Thái Lan Trọng lượng: 140g Khối lượng tịnh: 84g Số đăng ký FDA: 11-1-09930-1-', 'Thupham', 12000, 399, 350, 300),
(12, 'img/product/download (1).jpg', 'Phô mai bò cười', 'Phô mai bò cười', 'Thupham', 15000, 500, 400, 450),
(13, 'img/product/tuong-ca-21-kg-FILEminimizer.jpg', 'Tương cà Cholimex', '– Tương cà Cholimex với 100% cà chua tươi nguyên chất tạo nên vị chua chua ngọt ngọt giúp kích thích vị giác, làm tăng sự ngon miệng khi thưởng thức món ăn.  – Tương cà Cholimex dùng để nấu hoặc chấm với mì spaghetti, mì xào, nui xào, hamburger, pizza, bò', 'Thupham', 30000, 222, 111, 123),
(37, 'img/product/soda cherry1.jpeg', 'Soda Cherry', 'Nước giải khác tuyệt vời', 'Khac', 28000, 333, 222, 111),
(38, 'img/product/cha-gio-xop-con-tom.jpg', 'Chả giò xốp con tôm 500g', 'Chả giò xốp con tôm Cholimex là sản phẩm rất được ưa chuộng, đáp ứng nhu cầu ngày càng cao trong bữa ăn của mỗi gia đình. Trong chả giò tôm thịt chứa hàm lượng các vitamin, canxi, protein cao, đảm bảo nhu cầu dinh dưỡng của mọi người. Chả giò xốp con tôm ', 'Donghop', 25000, 321, 123, 231),
(39, 'img/product/XOT-LAU-NAM-500x500.jpg', 'Xốt Lẩu Nấm', 'Lẩu từ lâu đã là món ăn quen thuộc trong những dịp họp mặt bạn bè, những bữa ăn sum họp gia đình. Với quỹ thời gian hạn hẹp, để có thể tự tay làm một nồi lẩu chất lượng luôn là vấn đề nan giải với chúng ta. Giờ đây, chúng ta có thể gạt nỗi lo toan đó đi b', 'Donghop', 22000, 123, 99, 120),
(40, 'img/product/nuoc-mam-cao-dam-750-FILEminimizer.jpg', 'Nước mắm cao đạm 750ml', '– Với phương pháp ủ chượp cổ truyền cùng công nghệ sản xuất hiện đại, nước mắm cao đạm Cholimex gói trọn tinh hoa của biển cả trong từng giọt nước mắm cốt cá cơm tươi nguyên chất, đảm bảo vệ sinh an toàn thực phẩm.  – Dùng để chấm trực tiếp với thức ăn ho', 'Donghop', 40000, 150, 68, 100),
(55, 'img/product/thạch cafe1.jpg', 'Thạch cafe', 'đồ ăn để lắp đầy bụng', 'Hoamypham', 5000, 394, 345, 456),
(57, 'img/product/rong_bien_an_lien_pororo__vi_truyen_thong_3_goi__x_4gloc_c358e2683df144139e42e32dfb9063b9.jpg', 'Snack rong biển cuộn Kabuki vị tôm - 36G/Cái', 'Quy cách: 36G NCC: CÔNG TY CỔ PHẦN SẢN XUẤT VÀ XUẤT NHẬP KHẨU VĨNH PHÚ Địa chỉ NCC: Số 154 đường Lý Chiêu Hoàng, Phường 10, Quận 6, Thành phố Hồ Chí Minh Xuất xứ: Thái Lan', 'Banhkeo', 80000, 99, 0, 0),
(58, 'img/product/c0342b3626490d780a1206fcb6e38f71.jpg', 'Bánh Yến mạch phô mai Richy 220G', 'Bánh Yến mạch phô mai Richy 220G', 'Banhkeo', 66000, 53, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `products_discounting`
--

CREATE TABLE `products_discounting` (
  `id` int(100) UNSIGNED NOT NULL,
  `idProduct` int(255) UNSIGNED NOT NULL,
  `idDiscounting` int(255) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `products_discounting`
--

INSERT INTO `products_discounting` (`id`, `idProduct`, `idDiscounting`) VALUES
(1, 3, 1),
(2, 1, 2),
(7, 55, 2),
(8, 1, 1),
(9, 2, 1);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(255) UNSIGNED NOT NULL,
  `img` varchar(255) CHARACTER SET utf8 COLLATE utf8_vietnamese_ci NOT NULL DEFAULT ' img/user/defaultavata.jpg',
  `username` varchar(255) CHARACTER SET utf8 COLLATE utf8_vietnamese_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8 COLLATE utf8_vietnamese_ci NOT NULL,
  `firstname` varchar(255) CHARACTER SET utf8 COLLATE utf8_vietnamese_ci NOT NULL,
  `lastname` varchar(255) CHARACTER SET utf8 COLLATE utf8_vietnamese_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8 COLLATE utf8_vietnamese_ci NOT NULL,
  `dob` varchar(255) CHARACTER SET utf8 COLLATE utf8_vietnamese_ci NOT NULL,
  `sex` tinyint(1) NOT NULL,
  `address` varchar(255) CHARACTER SET utf8 COLLATE utf8_vietnamese_ci NOT NULL,
  `phone_number` varchar(255) CHARACTER SET utf8 COLLATE utf8_vietnamese_ci NOT NULL,
  `admin` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `img`, `username`, `password`, `firstname`, `lastname`, `email`, `dob`, `sex`, `address`, `phone_number`, `admin`) VALUES
(1, ' img/user/defaultavata.jpg', 'admin', 'admin', 'Phương', 'Thảo', 'thaole1672002@gmail.com', '09/09/2001', 1, 'Tây Ninh', '0972456377', 1),
(2, ' img/user/defaultavata.jpg', 'vy', 'an', 'An', 'Nguyễn', 'renminakito@gmail.com', '2001-09-09', 0, 'tp HCM', '0123456789', 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cases`
--
ALTER TABLE `cases`
  ADD PRIMARY KEY (`casebook`);

--
-- Indexes for table `discounting`
--
ALTER TABLE `discounting`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `informationorder`
--
ALTER TABLE `informationorder`
  ADD KEY `informationorder_ibfk_2` (`idProduct`),
  ADD KEY `informationorder_ibfk_3` (`idPackage`);

--
-- Indexes for table `informationorder_discounting`
--
ALTER TABLE `informationorder_discounting`
  ADD PRIMARY KEY (`id`),
  ADD KEY `informationorder_discounting_ibfk_1` (`idDiscounting`),
  ADD KEY `informationorder_discounting_ibfk_3` (`idOrder`),
  ADD KEY `informationorder_discounting_ibfk_4` (`idProduct`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_ibfk_1` (`idUser`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_ibfk_1` (`casebook`);

--
-- Indexes for table `products_discounting`
--
ALTER TABLE `products_discounting`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_discounting_ibfk_1` (`idProduct`),
  ADD KEY `products_discounting_ibfk_2` (`idDiscounting`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `discounting`
--
ALTER TABLE `discounting`
  MODIFY `id` int(255) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `informationorder_discounting`
--
ALTER TABLE `informationorder_discounting`
  MODIFY `id` int(255) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(255) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(255) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=59;

--
-- AUTO_INCREMENT for table `products_discounting`
--
ALTER TABLE `products_discounting`
  MODIFY `id` int(100) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(255) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `informationorder`
--
ALTER TABLE `informationorder`
  ADD CONSTRAINT `informationorder_ibfk_2` FOREIGN KEY (`idProduct`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `informationorder_ibfk_3` FOREIGN KEY (`idPackage`) REFERENCES `orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `informationorder_discounting`
--
ALTER TABLE `informationorder_discounting`
  ADD CONSTRAINT `informationorder_discounting_ibfk_1` FOREIGN KEY (`idDiscounting`) REFERENCES `discounting` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `informationorder_discounting_ibfk_3` FOREIGN KEY (`idOrder`) REFERENCES `orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `informationorder_discounting_ibfk_4` FOREIGN KEY (`idProduct`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`idUser`) REFERENCES `users` (`id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`casebook`) REFERENCES `cases` (`casebook`) ON UPDATE CASCADE;

--
-- Constraints for table `products_discounting`
--
ALTER TABLE `products_discounting`
  ADD CONSTRAINT `products_discounting_ibfk_1` FOREIGN KEY (`idProduct`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `products_discounting_ibfk_2` FOREIGN KEY (`idDiscounting`) REFERENCES `discounting` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
