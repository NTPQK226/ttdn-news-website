<?php
// 1. Gọi Header (File header.php đã include config.php chứa hàm get_time_ago)
include 'header.php'; 

// --- LOGIC LẤY TIN TỨC ---
// Tin chính (To nhất)
$stmt_big = $pdo->query("SELECT a.*, c.name as cat_name, c.id as cat_id FROM articles a JOIN categories c ON a.category_id = c.id ORDER BY created_at DESC LIMIT 1");
$big_news = $stmt_big->fetch(PDO::FETCH_ASSOC);

// 5 tin phụ (Cột trái + phải)
$stmt_sub = $pdo->query("SELECT a.*, c.name as cat_name, c.id as cat_id FROM articles a JOIN categories c ON a.category_id = c.id ORDER BY created_at DESC LIMIT 5 OFFSET 1");
$sub_news = $stmt_sub->fetchAll(PDO::FETCH_ASSOC);

// Danh sách tin dòng thời gian (List dưới)
$stmt_list = $pdo->query("SELECT a.*, c.name as cat_name, c.id as cat_id FROM articles a JOIN categories c ON a.category_id = c.id ORDER BY created_at DESC LIMIT 5 OFFSET 6");
$list_news = $stmt_list->fetchAll(PDO::FETCH_ASSOC);
?>

    <section class="hero-section container">

        <div class="hero-col-left">
            <?php
            $left_news = array_slice($sub_news, 0, 2);
            foreach ($left_news as $news):
            ?>
                <div class="text-news-item">
                    <a href="category.php?id=<?= $news['cat_id'] ?>" class="cat-link"><?= $news['cat_name'] ?></a>
                    <h3><a href="detail.php?id=<?= $news['id'] ?>"><?= $news['title'] ?></a></h3>
                    <span style="font-size: 11px; color: #999;"><?= get_time_ago($news['created_at']) ?></span>
                </div>
            <?php endforeach; ?>
        </div>

        <div class="hero-col-center">
            <?php if ($big_news): ?>
                <article class="big-story">
                    <div class="thumb">
                        <a href="detail.php?id=<?= $big_news['id'] ?>">
                            <img src="<?= $big_news['image'] ?>" alt="<?= $big_news['title'] ?>">
                        </a>
                    </div>
                    <div class="content">
                        <a href="category.php?id=<?= $big_news['cat_id'] ?>" class="cat-link"><?= $big_news['cat_name'] ?></a>
                        <h1><a href="detail.php?id=<?= $big_news['id'] ?>"><?= $big_news['title'] ?></a></h1>
                        <p class="sapo"><?= $big_news['summary'] ?></p>
                    </div>
                </article>
            <?php endif; ?>
        </div>

        <div class="hero-col-right">
            <?php
            $right_news = array_slice($sub_news, 2);
            foreach ($right_news as $news):
            ?>
                <div class="small-news-item">
                    <div class="info">
                        <a href="category.php?id=<?= $news['cat_id'] ?>" class="cat-link"><?= $news['cat_name'] ?></a>
                        <h4><a href="detail.php?id=<?= $news['id'] ?>"><?= $news['title'] ?></a></h4>
                    </div>
                    <div class="thumb">
                        <a href="detail.php?id=<?= $news['id'] ?>">
                            <img src="<?= $news['image'] ?>" alt="">
                        </a>
                    </div>
                </div>
            <?php endforeach; ?>
        </div>

    </section>

    <div class="main-layout container">
        <div class="content-stream">
            <div id="news-list">
                <?php foreach ($list_news as $news): ?>
                    <article class="stream-item">
                        <div class="thumb">
                            <a href="detail.php?id=<?= $news['id'] ?>">
                                <img src="<?= $news['image'] ?>" alt="">
                            </a>
                        </div>
                        <div class="info">
                            <h3><a href="detail.php?id=<?= $news['id'] ?>"><?= $news['title'] ?></a></h3>
                            <div class="meta">
                                <span class="cat"><?= $news['cat_name'] ?></span>
                                <span class="time"><?= get_time_ago($news['created_at']) ?></span>
                            </div>
                            <p class="desc"><?= $news['summary'] ?></p>
                        </div>
                    </article>
                <?php endforeach; ?>
            </div>

            <div class="load-more-wrap">
                <div id="spinner" class="spinner hidden"></div>
                <button id="btn-load-more">Xem thêm <i class="fa fa-angle-down"></i></button>
            </div>
        </div>

        <aside class="sidebar">
            <div class="grey-box">
                <p>Quảng cáo / Tin tiêu điểm</p>
            </div>
        </aside>
    </div>

<?php include 'footer.php'; ?>