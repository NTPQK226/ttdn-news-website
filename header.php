<?php
require_once 'config.php';

// --- LOGIC LẤY MENU ĐA CẤP ---
$stmt_cat = $pdo->query("SELECT * FROM categories ORDER BY id ASC");
$all_cats = $stmt_cat->fetchAll(PDO::FETCH_ASSOC);

$menu_tree = [];
foreach ($all_cats as $cat) {
    if ($cat['parent_id'] == NULL) {
        $menu_tree[$cat['id']] = $cat;
        $menu_tree[$cat['id']]['children'] = [];
    } else {
        if (isset($menu_tree[$cat['parent_id']])) {
            $menu_tree[$cat['parent_id']]['children'][] = $cat;
        }
    }
}
?>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= isset($page_title) ? $page_title : 'Trang Tin Tức Tổng Hợp' ?></title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>

<body>

    <div class="top-header container">
        <div class="logo">
            <a href="index.php"><img src="logo.png" alt="LOGO HERE"></a>
        </div>
        <div class="hot-tags">
            <i class="fas fa-bolt" style="color:#0056b3;"></i>
            <a href="#"># hot1</a>
            <a href="#"># hot2</a>
            <a href="#"># hot3</a>
        </div>
    </div>

    <nav class="main-nav">
        <div class="container nav-container">

            <a href="index.php" class="mobile-home-btn" title="Trang chủ">
                <i class="fa fa-home"></i>
            </a>

            <div class="mobile-toggle" id="mobile-menu-btn">
                <i class="fas fa-bars"></i>
            </div>

            <ul class="menu" id="main-menu">
                <li class="home-icon"><a href="index.php"><i class="fa fa-home"></i> TRANG CHỦ</a></li>

                <?php foreach ($menu_tree as $parent): ?>
                    <li class="<?= !empty($parent['children']) ? 'has-mega' : '' ?>">

                        <a href="category.php?id=<?= $parent['id'] ?>">
                            <?= mb_strtoupper($parent['name'], 'UTF-8') ?>
                        </a>

                        <?php if (!empty($parent['children'])): ?>
                            <span class="submenu-toggle">
                                <i class="fa fa-angle-down"></i>
                            </span>
                        <?php endif; ?>

                        <?php if (!empty($parent['children'])): ?>
                            <div class="mega-menu">
                                <?php foreach ($parent['children'] as $child): ?>
                                    <a href="category.php?id=<?= $child['id'] ?>" class="sub-item"><?= $child['name'] ?></a>
                                <?php endforeach; ?>
                            </div>
                        <?php endif; ?>
                    </li>
                <?php endforeach; ?>
            </ul>

            <div class="nav-right">
                <form action="search.php" method="GET" class="search-form">
                    <input type="text" name="q" placeholder="Tìm kiếm tin tức..." required value="<?= isset($_GET['q']) ? htmlspecialchars($_GET['q']) : '' ?>">
                    <button type="submit"><i class="fa fa-search"></i></button>
                </form>
            </div>
        </div>
    </nav>