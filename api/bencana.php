<?php
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
$koneksi = mysqli_connect("localhost", "root", "", "db_volcano");
$query = "SELECT * FROM bencana";
$result = mysqli_query($koneksi, $query);
$data = array();

while ($row = mysqli_fetch_assoc($result)) {
    $data[] = [
        'gunungId' => $row['gunungId'],
        'tahun' => (int)$row['tahun'],
        'gunung' => $row['gunung'],
        'tanggal' => $row['tanggal'],
        'lokasi' => $row['lokasi'],
        'kronologi' => $row['kronologi'],
        'korban' => [
            'meninggal' => (int)$row['korban_meninggal'],
            'hilang' => (int)$row['korban_hilang'],
            'lukaBerat' => (int)$row['korban_lukaBerat'],
            'luka' => (int)$row['korban_luka'],
            'mengungsi' => (int)$row['korban_mengungsi']
        ],
        'penyebabUtama' => $row['penyebabUtama'],
        'sumber' => $row['sumber']
    ];
}
echo json_encode($data);
?>