<?php
// config.php
$host = 'localhost';
$db   = 'news_db';
$user = 'root';
$pass = '';

try {
    $pdo = new PDO("mysql:host=$host;dbname=$db;charset=utf8", $user, $pass);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    die("Lỗi: " . $e->getMessage());
}
// 1. THIẾT LẬP MÚI GIỜ VIỆT NAM
date_default_timezone_set('Asia/Ho_Chi_Minh');

// 2. HÀM TÍNH THỜI GIAN (TIME AGO)
function get_time_ago($time)
{
    $time_difference = time() - strtotime($time);

    if ($time_difference < 1) {
        return 'Vừa xong';
    }

    $condition = array(
        12 * 30 * 24 * 60 * 60 =>  'năm',
        30 * 24 * 60 * 60       =>  'tháng',
        24 * 60 * 60            =>  'ngày',
        60 * 60                 =>  'giờ',
        60                      =>  'phút',
        1                       =>  'giây'
    );

    foreach ($condition as $secs => $str) {
        $d = $time_difference / $secs;

        if ($d >= 1) {
            $t = round($d);
            // Nếu quá 7 ngày thì hiển thị ngày tháng năm
            if ($str == 'ngày' && $t > 7) {
                return date('d/m/Y', strtotime($time));
            }
            return $t . ' ' . $str . ' trước';
        }
    }
    return date('d/m/Y', strtotime($time));
}
