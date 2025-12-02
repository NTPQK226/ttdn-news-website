<?php
require 'config.php';

$offset = isset($_GET['offset']) ? (int)$_GET['offset'] : 0;
$limit = 10;

$sql = "SELECT a.id, a.title, a.summary, a.image, a.created_at, c.name as cat_name, c.id as cat_id
        FROM articles a 
        JOIN categories c ON a.category_id = c.id 
        ORDER BY a.created_at DESC 
        LIMIT :limit OFFSET :offset";

$stmt = $pdo->prepare($sql);
$stmt->bindValue(':limit', $limit, PDO::PARAM_INT);
$stmt->bindValue(':offset', $offset, PDO::PARAM_INT);
$stmt->execute();

$articles = $stmt->fetchAll(PDO::FETCH_ASSOC);

// --- XỬ LÝ THỜI GIAN (TIME AGO) ---
foreach ($articles as &$item) {
    // Gọi hàm từ config.php
    $item['time_ago'] = get_time_ago($item['created_at']);
}
unset($item);

// Giả lập độ trễ mạng 1 giây
usleep(1000000); 

echo json_encode($articles);
?>