<?php
// Gọi Header
include 'header.php'; 

$id = isset($_GET['id']) ? (int)$_GET['id'] : 0;

// 1. Lấy chi tiết bài viết
$sql = "SELECT a.*, c.name as cat_name, c.id as cat_id 
        FROM articles a 
        JOIN categories c ON a.category_id = c.id 
        WHERE a.id = :id";
$stmt = $pdo->prepare($sql);
$stmt->execute(['id' => $id]);
$article = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$article) {
    echo "<div class='container' style='padding:50px;'><h3>Bài viết không tồn tại!</h3></div>";
    include 'footer.php';
    exit();
}

// 2. Lấy bài viết liên quan (Cùng danh mục, trừ bài đang xem)
$sql_rel = "SELECT * FROM articles WHERE category_id = :cat_id AND id != :id ORDER BY created_at DESC LIMIT 5";
$stmt_rel = $pdo->prepare($sql_rel);
$stmt_rel->execute(['cat_id' => $article['cat_id'], 'id' => $id]);
$related_news = $stmt_rel->fetchAll(PDO::FETCH_ASSOC);
?>

    <div class="main-layout container">
        <div class="content-stream">
            
            <div class="article-detail" style="margin-top: 20px;">
                <h1 style="font-size: 32px; font-weight: bold; line-height: 1.3; margin-bottom: 15px;">
                    <?= $article['title'] ?>
                </h1>
                
                <div class="meta" style="border-bottom: 1px solid #eee; padding-bottom: 15px; margin-bottom: 20px; color: #666; font-size: 14px;">
                    <a href="category.php?id=<?= $article['cat_id'] ?>" style="color: #005ba6; font-weight: bold; text-transform: uppercase; margin-right: 10px;">
                        <?= $article['cat_name'] ?>
                    </a>
                    <i class="far fa-clock"></i> <?= date('d/m/Y H:i', strtotime($article['created_at'])) ?>
                </div>

                <div class="sapo" style="font-weight: bold; font-size: 16px; margin-bottom: 20px; line-height: 1.6; color: #333;">
                    <?= $article['summary'] ?>
                </div>

                <div class="content-body" style="font-size: 16px; line-height: 1.8; color: #222;">
                    <p style="margin-bottom: 15px;">
                        <img src="<?= $article['image'] ?>" alt="<?= $article['title'] ?>" style="width: 100%; border-radius: 5px;">
                        <em style="display: block; text-align: center; margin-top: 5px; color: #666; font-size: 13px;">Hình ảnh minh họa cho bài viết</em>
                    </p>
                    
                    <p style="margin-bottom: 15px;">Theo thông tin mới nhận được, sự việc diễn ra vào sáng sớm nay đã thu hút sự chú ý lớn của dư luận. Các chuyên gia cho rằng đây là một bước ngoặt quan trọng trong lĩnh vực <?= strtolower($article['cat_name']) ?>.</p>
                    
                    <p style="margin-bottom: 15px;">Ông Nguyễn Văn A, một chuyên gia trong ngành chia sẻ: "Chúng tôi đã dự đoán xu hướng này từ lâu, nhưng tốc độ diễn ra nhanh hơn mong đợi. Điều này đòi hỏi các doanh nghiệp và người dân cần có sự chuẩn bị kỹ lưỡng".</p>
                    
                    <h3 style="font-size: 20px; font-weight: bold; margin: 20px 0 10px;">Tác động đến thị trường</h3>
                    <p style="margin-bottom: 15px;">Không chỉ ảnh hưởng đến tâm lý người tiêu dùng, sự kiện này còn tác động mạnh đến các chỉ số kinh tế. Các nhà phân tích dự báo trong thời gian tới, thị trường sẽ có những biến động khó lường nếu không có các biện pháp điều chỉnh kịp thời.</p>
                    
                    <p style="margin-bottom: 15px;">Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.</p>
                    
                    <p style="text-align: right; font-weight: bold;">(Theo Báo Mới Demo)</p>
                </div>
            </div>

            <div class="related-section" style="margin-top: 50px; border-top: 3px solid #eee; padding-top: 20px;">
                <h3 style="color: #005ba6; font-size: 20px; margin-bottom: 20px; text-transform: uppercase;">
                    Tin cùng chuyên mục
                </h3>
                
                <div class="related-list">
                    <?php foreach ($related_news as $item): ?>
                        <div class="stream-item" style="border-bottom: 1px dotted #ddd;">
                            <div class="thumb" style="width: 150px;">
                                <a href="detail.php?id=<?= $item['id'] ?>">
                                    <img src="<?= $item['image'] ?>" alt="">
                                </a>
                            </div>
                            <div class="info">
                                <h4 style="margin: 0; font-size: 16px;">
                                    <a href="detail.php?id=<?= $item['id'] ?>"><?= $item['title'] ?></a>
                                </h4>
                                <span class="time" style="font-size: 12px; color: #999; margin-top: 5px; display: block;">
                                    <?= date('d/m/Y', strtotime($item['created_at'])) ?>
                                </span>
                            </div>
                        </div>
                    <?php endforeach; ?>
                </div>
            </div>

        </div>

        <aside class="sidebar">
            <div class="grey-box">
                <p>Quảng cáo / Tin tiêu điểm</p>
            </div>
        </aside>
    </div>

<?php include 'footer.php'; ?>