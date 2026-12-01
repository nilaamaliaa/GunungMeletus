<?php
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
$koneksi = mysqli_connect("localhost", "root", "", "db_volcano");

$query = "SELECT json_data FROM content WHERE id = 'main'";
$result = mysqli_query($koneksi, $query);
$row = mysqli_fetch_assoc($result);

// Langsung cetak isi JSON-nya agar dibaca sebagai objek oleh JavaScript
echo $row['json_data'];
?>
