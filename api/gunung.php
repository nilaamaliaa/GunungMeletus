<?php
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
$koneksi = mysqli_connect("localhost", "root", "", "db_volcano");

$query = "SELECT g.*, s.level, s.label, s.radiusBahayaKm 
          FROM gunung g LEFT JOIN status s ON g.id = s.id";
$result = mysqli_query($koneksi, $query);
$data = array();

while ($row = mysqli_fetch_assoc($result)) {
    $row['lat'] = (float)$row['lat'];
    $row['lng'] = (float)$row['lng'];
    $row['tinggi'] = $row['tinggi'] ? (int)$row['tinggi'] : null;
    $row['level'] = $row['level'] ? (int)$row['level'] : 0;
    $row['radiusBahayaKm'] = $row['radiusBahayaKm'] ? (int)$row['radiusBahayaKm'] : null;
    $data[] = $row;
}
echo json_encode($data);
?>