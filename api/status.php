<?php
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
$koneksi = mysqli_connect("localhost", "root", "", "db_volcano");

$query = "SELECT * FROM status";
$result = mysqli_query($koneksi, $query);
$data = array();

while ($row = mysqli_fetch_assoc($result)) {
    $row['level'] = (int)$row['level'];
    $row['radiusBahayaKm'] = $row['radiusBahayaKm'] ? (int)$row['radiusBahayaKm'] : null;
    $row['perluVerifikasi'] = (bool)$row['perluVerifikasi'];
    $data[] = $row;
}
echo json_encode($data);
?>