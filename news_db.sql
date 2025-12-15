-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th10 15, 2025 lúc 06:55 PM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `news_db`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `articles`
--

CREATE TABLE `articles` (
  `id` int(11) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `summary` text DEFAULT NULL,
  `content` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `articles`
--

INSERT INTO `articles` (`id`, `category_id`, `title`, `summary`, `content`, `image`, `created_at`) VALUES
(1, 30, 'VN-Index bất ngờ đảo chiều tăng 20 điểm vào phút chót', 'Dòng tiền lớn đổ vào nhóm Bluechips khiến thị trường xanh rực rỡ, nhà đầu tư thở phào nhẹ nhõm.', NULL, 'https://picsum.photos/400/300?random=1', '2025-10-31 11:49:05'),
(2, 29, 'Đất nền vùng ven Hà Nội: Nơi tăng dựng đứng, nơi cắt lỗ không ai mua', 'Thị trường bất động sản đang phân hóa mạnh mẽ trong quý 4 năm nay.', NULL, 'https://picsum.photos/400/300?random=2', '2025-11-02 10:16:35'),
(3, 27, 'Giá vàng hôm nay 9/11: Vàng nhẫn tròn trơn lập đỉnh lịch sử mới', 'Người dân xếp hàng từ 4h sáng để mua vàng cầu may khiến các tiệm vàng quá tải.', NULL, 'https://picsum.photos/400/300?random=3', '2025-11-09 02:15:00'),
(4, 28, 'Lãi suất huy động rục rịch tăng trở lại vào cuối năm', 'Nhiều ngân hàng thương mại điều chỉnh biểu lãi suất để hút vốn dịp Tết.', NULL, 'https://picsum.photos/400/300?random=4', '2025-11-01 17:35:39'),
(5, NULL, 'Dự báo thời tiết 26/10: Không khí lạnh tràn về, miền Bắc chuyển rét', 'Nhiệt độ giảm sâu 10 độ C, vùng núi có nơi dưới 15 độ.', NULL, 'https://picsum.photos/400/300?random=5', '2025-10-26 00:00:00'),
(6, NULL, 'Ùn tắc kinh hoàng tại cửa ngõ thủ đô ngày cuối tuần', 'Dòng xe nối đuôi nhau kéo dài 5km trên vành đai 3 khiến giao thông tê liệt.', NULL, 'https://picsum.photos/400/300?random=6', '2025-11-06 08:08:31'),
(7, 33, 'Bộ Y tế cảnh báo bùng phát dịch cúm mùa A/H1N1', 'Người dân cần chủ động tiêm phòng và giữ ấm cơ thể khi thời tiết giao mùa.', NULL, 'https://picsum.photos/400/300?random=7', '2025-11-03 16:15:38'),
(8, 34, 'Khách Tây thích thú trải nghiệm gặt lúa tại Mù Cang Chải', 'Ruộng bậc thang vàng óng mùa lúa chín thu hút hàng nghìn nhiếp ảnh gia.', NULL, 'https://picsum.photos/400/300?random=8', '2025-11-04 07:52:37'),
(9, 2, 'Một tập đoàn công nghệ lớn sa thải 10.000 nhân sự', 'Làn sóng cắt giảm nhân sự toàn cầu vẫn chưa có dấu hiệu dừng lại.', NULL, 'https://picsum.photos/400/300?random=9', '2025-11-01 16:16:12'),
(10, 2, 'Ra mắt iPhone 17: Thiết kế không đổi, giá tăng nhẹ', 'Người dùng thất vọng vì thiếu các tính năng đột phá như kỳ vọng.', NULL, 'https://picsum.photos/400/300?random=10', '2025-10-31 08:43:08'),
(11, 45, 'Video: Khoảnh khắc thiên thạch rơi sáng rực bầu trời đêm', 'Camera hành trình ghi lại cảnh tượng hiếm gặp tại vùng núi phía Bắc.', NULL, 'https://picsum.photos/400/300?random=11', '2025-11-01 17:47:05'),
(12, 46, 'Chùm ảnh: Hà Nội đẹp nao lòng trong tiết trời thu', 'Những góc phố cổ, hàng cây cơm nguội vàng làm say đắm lòng người.', NULL, 'https://picsum.photos/400/300?random=12', '2025-10-29 16:26:03'),
(13, 47, 'Infographic: Toàn cảnh kinh tế Việt Nam 10 tháng đầu năm 2025', 'Các chỉ số GDP, CPI và xuất nhập khẩu đều có sự tăng trưởng tích cực.', NULL, 'https://picsum.photos/400/300?random=13', '2025-11-07 01:09:00'),
(14, 30, 'VN-Index bất ngờ đảo chiều tăng 20 điểm vào phút chót (Cập nhật chiều 9/11)', 'Dòng tiền lớn đổ vào nhóm Bluechips khiến thị trường xanh rực rỡ, nhà đầu tư thở phào nhẹ nhõm.', NULL, 'https://picsum.photos/400/300?random=73', '2025-10-26 20:47:25'),
(15, 29, 'Đất nền vùng ven Hà Nội: Nơi tăng dựng đứng, nơi cắt lỗ không ai mua (Cập nhật chiều 9/11)', 'Thị trường bất động sản đang phân hóa mạnh mẽ trong quý 4 năm nay.', NULL, 'https://picsum.photos/400/300?random=101', '2025-11-05 20:59:57'),
(16, 27, 'Giá vàng hôm nay 9/11: Vàng nhẫn tròn trơn lập đỉnh lịch sử mới (Cập nhật chiều 9/11)', 'Người dân xếp hàng từ 4h sáng để mua vàng cầu may khiến các tiệm vàng quá tải.', NULL, 'https://picsum.photos/400/300?random=78', '2025-11-02 00:12:17'),
(17, 28, 'Lãi suất huy động rục rịch tăng trở lại vào cuối năm (Cập nhật chiều 9/11)', 'Nhiều ngân hàng thương mại điều chỉnh biểu lãi suất để hút vốn dịp Tết.', NULL, 'https://picsum.photos/400/300?random=106', '2025-11-05 03:13:52'),
(18, NULL, 'Dự báo thời tiết 26/10: Không khí lạnh tràn về, miền Bắc chuyển rét (Cập nhật chiều 9/11)', 'Nhiệt độ giảm sâu 10 độ C, vùng núi có nơi dưới 15 độ.', NULL, 'https://picsum.photos/400/300?random=35', '2025-11-02 02:32:58'),
(19, NULL, 'Ùn tắc kinh hoàng tại cửa ngõ thủ đô ngày cuối tuần (Cập nhật chiều 9/11)', 'Dòng xe nối đuôi nhau kéo dài 5km trên vành đai 3 khiến giao thông tê liệt.', NULL, 'https://picsum.photos/400/300?random=39', '2025-10-30 18:21:37'),
(20, 33, 'Bộ Y tế cảnh báo bùng phát dịch cúm mùa A/H1N1 (Cập nhật chiều 9/11)', 'Người dân cần chủ động tiêm phòng và giữ ấm cơ thể khi thời tiết giao mùa.', NULL, 'https://picsum.photos/400/300?random=44', '2025-10-27 10:14:00'),
(21, 34, 'Khách Tây thích thú trải nghiệm gặt lúa tại Mù Cang Chải (Cập nhật chiều 9/11)', 'Ruộng bậc thang vàng óng mùa lúa chín thu hút hàng nghìn nhiếp ảnh gia.', NULL, 'https://picsum.photos/400/300?random=108', '2025-10-26 17:31:43'),
(22, 2, 'Một tập đoàn công nghệ lớn sa thải 10.000 nhân sự (Cập nhật chiều 9/11)', 'Làn sóng cắt giảm nhân sự toàn cầu vẫn chưa có dấu hiệu dừng lại.', NULL, 'https://picsum.photos/400/300?random=90', '2025-10-29 15:56:39'),
(23, 2, 'Ra mắt iPhone 17: Thiết kế không đổi, giá tăng nhẹ (Cập nhật chiều 9/11)', 'Người dùng thất vọng vì thiếu các tính năng đột phá như kỳ vọng.', NULL, 'https://picsum.photos/400/300?random=52', '2025-11-05 02:50:54'),
(24, 45, 'Video: Khoảnh khắc thiên thạch rơi sáng rực bầu trời đêm (Cập nhật chiều 9/11)', 'Camera hành trình ghi lại cảnh tượng hiếm gặp tại vùng núi phía Bắc.', NULL, 'https://picsum.photos/400/300?random=98', '2025-11-04 02:57:21'),
(25, 46, 'Chùm ảnh: Hà Nội đẹp nao lòng trong tiết trời thu (Cập nhật chiều 9/11)', 'Những góc phố cổ, hàng cây cơm nguội vàng làm say đắm lòng người.', NULL, 'https://picsum.photos/400/300?random=23', '2025-10-27 13:31:40'),
(26, 47, 'Infographic: Toàn cảnh kinh tế Việt Nam 10 tháng đầu năm 2025 (Cập nhật chiều 9/11)', 'Các chỉ số GDP, CPI và xuất nhập khẩu đều có sự tăng trưởng tích cực.', NULL, 'https://picsum.photos/400/300?random=76', '2025-10-31 18:45:27'),
(29, 30, 'VN-Index bất ngờ đảo chiều tăng 20 điểm vào phút chót (Góc nhìn chuyên gia)', 'Dòng tiền lớn đổ vào nhóm Bluechips khiến thị trường xanh rực rỡ, nhà đầu tư thở phào nhẹ nhõm.', NULL, 'https://picsum.photos/400/300?random=168', '2025-10-27 04:18:49'),
(30, 29, 'Đất nền vùng ven Hà Nội: Nơi tăng dựng đứng, nơi cắt lỗ không ai mua (Góc nhìn chuyên gia)', 'Thị trường bất động sản đang phân hóa mạnh mẽ trong quý 4 năm nay.', NULL, 'https://picsum.photos/400/300?random=127', '2025-10-26 18:48:37'),
(31, 27, 'Giá vàng hôm nay 9/11: Vàng nhẫn tròn trơn lập đỉnh lịch sử mới (Góc nhìn chuyên gia)', 'Người dân xếp hàng từ 4h sáng để mua vàng cầu may khiến các tiệm vàng quá tải.', NULL, 'https://picsum.photos/400/300?random=135', '2025-11-01 21:34:28'),
(32, 28, 'Lãi suất huy động rục rịch tăng trở lại vào cuối năm (Góc nhìn chuyên gia)', 'Nhiều ngân hàng thương mại điều chỉnh biểu lãi suất để hút vốn dịp Tết.', NULL, 'https://picsum.photos/400/300?random=133', '2025-10-27 15:37:28'),
(33, NULL, 'Dự báo thời tiết 26/10: Không khí lạnh tràn về, miền Bắc chuyển rét (Góc nhìn chuyên gia)', 'Nhiệt độ giảm sâu 10 độ C, vùng núi có nơi dưới 15 độ.', NULL, 'https://picsum.photos/400/300?random=148', '2025-11-08 13:41:48'),
(34, NULL, 'Ùn tắc kinh hoàng tại cửa ngõ thủ đô ngày cuối tuần (Góc nhìn chuyên gia)', 'Dòng xe nối đuôi nhau kéo dài 5km trên vành đai 3 khiến giao thông tê liệt.', NULL, 'https://picsum.photos/400/300?random=133', '2025-11-04 11:57:05'),
(35, 33, 'Bộ Y tế cảnh báo bùng phát dịch cúm mùa A/H1N1 (Góc nhìn chuyên gia)', 'Người dân cần chủ động tiêm phòng và giữ ấm cơ thể khi thời tiết giao mùa.', NULL, 'https://picsum.photos/400/300?random=130', '2025-10-31 09:28:19'),
(36, 34, 'Khách Tây thích thú trải nghiệm gặt lúa tại Mù Cang Chải (Góc nhìn chuyên gia)', 'Ruộng bậc thang vàng óng mùa lúa chín thu hút hàng nghìn nhiếp ảnh gia.', NULL, 'https://picsum.photos/400/300?random=193', '2025-10-31 18:04:31'),
(37, 2, 'Một tập đoàn công nghệ lớn sa thải 10.000 nhân sự (Góc nhìn chuyên gia)', 'Làn sóng cắt giảm nhân sự toàn cầu vẫn chưa có dấu hiệu dừng lại.', NULL, 'https://picsum.photos/400/300?random=217', '2025-11-02 19:51:05'),
(38, 2, 'Ra mắt iPhone 17: Thiết kế không đổi, giá tăng nhẹ (Góc nhìn chuyên gia)', 'Người dùng thất vọng vì thiếu các tính năng đột phá như kỳ vọng.', NULL, 'https://picsum.photos/400/300?random=218', '2025-10-28 08:09:52'),
(39, 45, 'Video: Khoảnh khắc thiên thạch rơi sáng rực bầu trời đêm (Góc nhìn chuyên gia)', 'Camera hành trình ghi lại cảnh tượng hiếm gặp tại vùng núi phía Bắc.', NULL, 'https://picsum.photos/400/300?random=218', '2025-10-30 10:07:52'),
(40, 46, 'Chùm ảnh: Hà Nội đẹp nao lòng trong tiết trời thu (Góc nhìn chuyên gia)', 'Những góc phố cổ, hàng cây cơm nguội vàng làm say đắm lòng người.', NULL, 'https://picsum.photos/400/300?random=195', '2025-11-05 00:40:52'),
(41, 47, 'Infographic: Toàn cảnh kinh tế Việt Nam 10 tháng đầu năm 2025 (Góc nhìn chuyên gia)', 'Các chỉ số GDP, CPI và xuất nhập khẩu đều có sự tăng trưởng tích cực.', NULL, 'https://picsum.photos/400/300?random=165', '2025-10-26 14:05:39'),
(42, 30, 'VN-Index bất ngờ đảo chiều tăng 20 điểm vào phút chót (Cập nhật chiều 9/11) (Góc nhìn chuyên gia)', 'Dòng tiền lớn đổ vào nhóm Bluechips khiến thị trường xanh rực rỡ, nhà đầu tư thở phào nhẹ nhõm.', NULL, 'https://picsum.photos/400/300?random=214', '2025-11-01 20:39:33'),
(43, 29, 'Đất nền vùng ven Hà Nội: Nơi tăng dựng đứng, nơi cắt lỗ không ai mua (Cập nhật chiều 9/11) (Góc nhìn chuyên gia)', 'Thị trường bất động sản đang phân hóa mạnh mẽ trong quý 4 năm nay.', NULL, 'https://picsum.photos/400/300?random=195', '2025-10-28 16:40:36'),
(44, 2, 'Thị trường bất động sản cuối năm 2025: Dấu hiệu hồi phục rõ rệt', 'Theo các chuyên gia, dòng tiền đang bắt đầu quay trở lại phân khúc đất nền và chung cư tại các thành phố lớn.', '<p>Sau một thời gian dài trầm lắng, thị trường bất động sản quý 4/2025 đã ghi nhận những tín hiệu tích cực...</p>', 'images/bds-2025.jpg', '2025-12-10 01:15:00'),
(45, 3, 'Đội tuyển Việt Nam chốt danh sách dự Asian Cup: Nhiều bất ngờ', 'Huấn luyện viên trưởng đã chính thức công bố 26 cái tên sẽ lên đường sang Qatar vào tuần tới, với sự vắng mặt đáng tiếc của một số trụ cột.', '<p>Sáng nay 10/12, Liên đoàn bóng đá Việt Nam đã tổ chức họp báo công bố danh sách...</p>', 'images/bongda-vn.jpg', '2025-12-10 03:30:00'),
(46, 1, 'Cảnh báo đợt không khí lạnh mạnh nhất từ đầu mùa đông', 'Trung tâm Dự báo Khí tượng Thủy văn Quốc gia cho biết, miền Bắc sắp đón đợt rét đậm, rét hại diện rộng, nhiệt độ vùng núi có thể xuống dưới 5 độ C.', '<p>Do ảnh hưởng của không khí lạnh tăng cường mạnh, từ đêm nay 10/12, nền nhiệt miền Bắc sẽ giảm sâu...</p>', 'images/thoi-tiet-lanh.jpg', '2025-12-10 07:45:00'),
(47, 4, 'Ra mắt dòng chip AI mới: Bước tiến đột phá của công nghệ Việt', 'Một tập đoàn công nghệ lớn trong nước vừa giới thiệu dòng chip xử lý AI thế hệ mới, hứa hẹn ứng dụng rộng rãi trong giao thông thông minh.', '<p>Sự kiện ra mắt diễn ra tại Khu công nghệ cao Hòa Lạc chiều nay đã thu hút sự chú ý lớn...</p>', 'images/chip-ai.jpg', '2025-12-10 09:20:00'),
(48, 2, 'Giá vàng ngày 10/12: Biến động mạnh, người dân xếp hàng chờ bán', 'Giá vàng trong nước hôm nay ghi nhận mức tăng giảm thất thường khiến nhiều nhà đầu tư lo lắng, các cửa hàng vàng tấp nập người ra vào.', '<p>Ghi nhận tại phố Trần Nhân Tông (Hà Nội), lượng khách đến giao dịch tăng đột biến so với hôm qua...</p>', 'images/gia-vang.jpg', '2025-12-10 12:00:00');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `parent_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `categories`
--

INSERT INTO `categories` (`id`, `name`, `parent_id`) VALUES
(1, 'Sự kiện', NULL),
(2, 'Doanh nghiệp', NULL),
(3, 'Tiếp thị', NULL),
(4, 'Kinh tế', NULL),
(5, 'Xã hội', NULL),
(6, 'Pháp luật', NULL),
(7, 'Quốc tế', NULL),
(12, 'Chính trị - Xã hội', 1),
(13, 'Cải cách hành chính', 1),
(14, 'Tiêu điểm', 1),
(15, 'Tin địa phương', 1),
(16, 'Hoạt động của Hội', 1),
(17, 'Diễn đàn', 2),
(18, 'Thương hiệu', 2),
(19, 'Thông tin thương hiệu', 2),
(20, 'Trách nhiệm xã hội', 2),
(21, 'Khởi nghiệp', 2),
(22, 'Nhịp đập thị trường', 3),
(23, 'Tiếp thị số', 3),
(24, 'Dịch vụ', 3),
(25, 'Bảo vệ người tiêu dùng', 3),
(26, 'Kinh doanh', 4),
(27, 'Tài chính – Đầu tư', 4),
(28, 'Ngân hàng', 4),
(29, 'Bất động sản', 4),
(30, 'Chứng khoán', 4),
(31, 'Văn hóa', 5),
(32, 'Giáo dục', 5),
(33, 'Sức khỏe', 5),
(34, 'Du lịch', 5),
(35, 'Ẩm thực', 5),
(36, 'Chính sách mới', 6),
(37, 'Tiếp thị và Pháp luật', 6),
(38, 'Tư vấn', 6),
(39, 'Luật sư của bạn', 6),
(40, 'Đơn thư bạn đọc', 6),
(41, 'Thế giới 24H', 7),
(42, 'Tư liệu', 7),
(43, 'Phân tích – Bình luận', 7),
(44, 'KHÁC', NULL),
(45, 'VIDEO', 44),
(46, 'ẢNH', 44),
(47, 'INFOGRAPHIC', 44),
(48, 'EMAGAZINE', 44);

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `articles`
--
ALTER TABLE `articles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Chỉ mục cho bảng `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `parent_id` (`parent_id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `articles`
--
ALTER TABLE `articles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT cho bảng `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `articles`
--
ALTER TABLE `articles`
  ADD CONSTRAINT `articles_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);

--
-- Các ràng buộc cho bảng `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `categories_ibfk_1` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
-- Backup data 15/12