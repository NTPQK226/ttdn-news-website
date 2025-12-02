<?php
// Gọi Header (Đã chứa config.php và hàm get_time_ago)
include 'header.php'; 

// 1. Lấy từ khóa tìm kiếm từ URL
$keyword = isset($_GET['q']) ? trim($_GET['q']) : '';

// 2. Xử lý tìm kiếm
$results = [];
if ($keyword != '') {
    // Tìm trong Tiêu đề hoặc Tóm tắt
    $sql = "SELECT a.*, c.name as cat_name, c.id as cat_id 
            FROM articles a 
            JOIN categories c ON a.category_id = c.id 
            WHERE a.title LIKE :keyword OR a.summary LIKE :keyword 
            ORDER BY a.created_at DESC LIMIT 20";

    $stmt = $pdo->prepare($sql);
    $stmt->execute(['keyword' => "%$keyword%"]); 
    $results = $stmt->fetchAll(PDO::FETCH_ASSOC);
}
?>

    <div class="main-layout container">
        <div class="content-stream">
            
            <div class="search-header" style="border-bottom: 2px solid #ddd; margin: 20px 0; padding-bottom: 10px;">
                <h1>Kết quả tìm kiếm cho: <span style="color: #005ba6;">"<?= htmlspecialchars($keyword) ?>"</span></h1>
                <p style="color: #666; font-size: 14px; margin-top: 5px;">
                    Tìm thấy <strong><?= count($results) ?></strong> bài viết.
                </p>
            </div>

            <div id="news-list">
                <?php if (!empty($results)): ?>
                    <?php foreach ($results as $news): ?>
                        <article class="stream-item">
                            <div class="thumb">
                                <a href="detail.php?id=<?= $news['id'] ?>">
                                    <img src="<?= $news['image'] ?>" alt="<?= $news['title'] ?>">
                                </a>
                            </div>
                            <div class="info">
                                <h3><a href="detail.php?id=<?= $news['id'] ?>"><?= $news['title'] ?></a></h3>
                                <div class="meta">
                                    <a href="category.php?id=<?= $news['cat_id'] ?>" class="cat" style="color: #005ba6; font-weight: bold; margin-right: 10px;">
                                        <?= $news['cat_name'] ?>
                                    </a>
                                    
                                    <span class="time"><?= get_time_ago($news['created_at']) ?></span>
                                </div>
                                <p class="desc"><?= $news['summary'] ?></p>
                            </div>
                        </article>
                    <?php endforeach; ?>
                <?php else: ?>
                    <div class="no-result" style="text-align: center; padding: 50px 0; color: #666;">
                        <i class="fa fa-search" style="font-size: 50px; margin-bottom: 20px; color: #ccc;"></i>
                        <p>Không tìm thấy bài viết nào phù hợp với từ khóa <strong>"<?= htmlspecialchars($keyword) ?>"</strong>.</p>
                        <p>Vui lòng thử lại với từ khóa khác.</p>
                    </div>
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