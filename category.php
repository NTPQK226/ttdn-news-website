<?php
// Gọi Header (Đã chứa config.php và hàm get_time_ago)
include 'header.php'; 

// Lấy ID danh mục từ URL
$cat_id = isset($_GET['id']) ? (int)$_GET['id'] : 0;

// 1. Lấy thông tin danh mục hiện tại để hiện tên lên tiêu đề
$stmt_cat_info = $pdo->prepare("SELECT * FROM categories WHERE id = :id");
$stmt_cat_info->execute(['id' => $cat_id]);
$current_cat = $stmt_cat_info->fetch(PDO::FETCH_ASSOC);

// Nếu không tìm thấy danh mục, báo lỗi
if (!$current_cat) {
    echo "<div class='container' style='padding:50px;'><h3>Danh mục không tồn tại!</h3></div>";
    include 'footer.php';
    exit();
}

// 2. Lấy bài viết thuộc danh mục này
// Logic: Lấy bài có category_id bằng ID hiện tại HOẶC là con của ID hiện tại
$sql = "SELECT a.*, c.name as cat_name, c.id as cat_id 
        FROM articles a 
        JOIN categories c ON a.category_id = c.id 
        WHERE a.category_id = :id OR c.parent_id = :id 
        ORDER BY a.created_at DESC LIMIT 20";

$stmt_list = $pdo->prepare($sql);
$stmt_list->execute(['id' => $cat_id]);
$list_news = $stmt_list->fetchAll(PDO::FETCH_ASSOC);
?>

    <div class="main-layout container">
        <div class="content-stream">
            
            <div class="cat-header" style="border-bottom: 2px solid #005ba6; margin-bottom: 20px; margin-top: 20px;">
                <h1 style="color: #005ba6; text-transform: uppercase; font-size: 24px; margin-bottom: 10px;">
                    <?= mb_strtoupper($current_cat['name'], 'UTF-8') ?>
                </h1>
            </div>

            <div id="news-list">
                <?php if(count($list_news) > 0): ?>
                    <?php foreach ($list_news as $news): ?>
                        <article class="stream-item">
                            <div class="thumb">
                                <a href="detail.php?id=<?= $news['id'] ?>">
                                    <img src="<?= $news['image'] ?>" alt="<?= $news['title'] ?>">
                                </a>
                            </div>
                            <div class="info">
                                <h3><a href="detail.php?id=<?= $news['id'] ?>"><?= $news['title'] ?></a></h3>
                                <div class="meta">
                                    <span class="time"><?= get_time_ago($news['created_at']) ?></span>
                                </div>
                                <p class="desc"><?= $news['summary'] ?></p>
                            </div>
                        </article>
                    <?php endforeach; ?>
                <?php else: ?>
                    <p style="padding: 20px; color: #666;">Chưa có bài viết nào trong chuyên mục này.</p>
                <?php endif; ?>
            </div>

        </div>

        <aside class="sidebar">
            <div class="grey-box">
                <p>Quảng cáo</p>
            </div>
        </aside>
    </div>

<?php include 'footer.php'; ?>