<?php
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
$koneksi = mysqli_connect("localhost", "root", "", "db_volcano");

$query = "SELECT * FROM letusan_tahunan";
$result = mysqli_query($koneksi, $query);
$data = array();

while ($row = mysqli_fetch_assoc($result)) {
    $data[] = [
        'gunung' => $row['gunung'],
        'tahun_mulai' => (int)$row['tahun_mulai'],
        'tahun_selesai' => (int)$row['tahun_selesai']
    ];
}
echo json_encode($data);
?>
