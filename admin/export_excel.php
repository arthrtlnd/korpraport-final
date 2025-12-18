<?php
session_start();
require_once '../app/koneksi.php';

// Load PhpSpreadsheet jika tersedia, jika tidak akan fallback ke HTML Excel dasar
$use_spreadsheet = false;
if (file_exists('../vendor/autoload.php')) {
    require '../vendor/autoload.php';
    $use_spreadsheet = true;
}

use PhpOffice\PhpSpreadsheet\Spreadsheet;
use PhpOffice\PhpSpreadsheet\Writer\Xlsx;
use PhpOffice\PhpSpreadsheet\Style\Alignment;
use PhpOffice\PhpSpreadsheet\Style\Border;
use PhpOffice\PhpSpreadsheet\Style\Fill;

// Cek login dan role admin
if (!isset($_SESSION['login']) || $_SESSION['role'] !== 'admin') {
    header("Location: ../auth/login.php");
    exit;
}

// Helper Clean Input
if (!function_exists('clean_input')) {
    function clean_input($data) {
        global $conn;
        return mysqli_real_escape_string($conn, htmlspecialchars(trim($data ?? '')));
    }
}

// Tangkap Parameter Filter (Sama dengan masterpersonel.php)
$search = isset($_GET['search']) ? clean_input($_GET['search']) : '';
$date_from = isset($_GET['date_from']) ? clean_input($_GET['date_from']) : '';
$date_to = isset($_GET['date_to']) ? clean_input($_GET['date_to']) : '';

// Bangun Query yang sinkron dengan Master Personel
$where_clause = "WHERE 1=1";
$join_clause = "";

if (!empty($search)) {
    $where_clause .= " AND (p.nrp LIKE '%$search%' OR p.nama LIKE '%$search%' OR pkt.sebutan LIKE '%$search%')";
}

if (!empty($date_from) && !empty($date_to)) {
    $join_clause = " INNER JOIN ( SELECT u.nrp, MAX(h.waktu) as login_time FROM history_log h JOIN users u ON h.user_id = u.id WHERE h.aksi LIKE '%LOGIN%' GROUP BY u.nrp ) AS h_log ON p.nrp = h_log.nrp ";
    $where_clause .= " AND h_log.login_time BETWEEN '$date_from 00:00:00' AND '$date_to 23:59:59'";
}

$query = "SELECT p.*, u.role, g.gender as gender_nama, k.SEBUTAN as korp_sebutan, pkt.sebutan as pangkat_sebutan, m.Nama as matra_nama, s.nama_satker, s_lama.nama_satker as nama_satker_lama
          FROM personel p 
          LEFT JOIN users u ON p.nrp = u.nrp 
          LEFT JOIN gender g ON p.kd_gender = g.kd_gender 
          LEFT JOIN korp k ON p.korp = k.KORPSID 
          LEFT JOIN pangkat pkt ON p.pangkat = pkt.kd_pkt 
          LEFT JOIN matra m ON p.matra = m.MTR 
          LEFT JOIN satker s ON p.kd_satker = s.kd_satker 
          LEFT JOIN satker s_lama ON p.satker_lama = s_lama.kd_satker 
          $join_clause $where_clause 
          GROUP BY p.id ORDER BY p.id DESC";

$result = mysqli_query($conn, $query);

if ($use_spreadsheet) {
    // MODUL PHP SPREADSHEET (Hasil .xlsx asli)
    $spreadsheet = new Spreadsheet();
    $sheet = $spreadsheet->getActiveSheet();
    $sheet->setTitle('Data Personel');

    // Header Styling
    $headerStyle = [
        'font' => ['bold' => true, 'color' => ['rgb' => 'FFFFFF']],
        'alignment' => ['horizontal' => Alignment::HORIZONTAL_CENTER, 'vertical' => Alignment::VERTICAL_CENTER],
        'fill' => ['fillType' => Fill::FILL_SOLID, 'startColor' => ['rgb' => '7D1C1C']],
        'borders' => ['allBorders' => ['borderStyle' => Border::BORDER_THIN]]
    ];

    // Judul Besar
    $sheet->setCellValue('A1', 'DATA PERSONEL KORPRAPORT');
    $sheet->mergeCells('A1:W1');
    $sheet->getStyle('A1')->getFont()->setSize(16)->setBold(true);
    $sheet->getStyle('A1')->getAlignment()->setHorizontal(Alignment::HORIZONTAL_CENTER);

    // Filter Info
    $sheet->setCellValue('A2', 'Filter Pencarian: ' . ($search ?: '-'));
    $sheet->setCellValue('A3', 'Periode Login: ' . ($date_from && $date_to ? "$date_from s/d $date_to" : 'Semua Waktu'));

    // Header Kolom
    $cols = [
        'No', 'Nama Lengkap', 'NRP', 'Pangkat', 'Korp', 'Matra', 'Gender', 'Tempat Lahir', 'Tanggal Lahir',
        'Satker Lama', 'No KEP Lama', 'TMT KEP Lama', 'No Sprint Lama', 'TMT Sprint Lama',
        'Satker Baru', 'No KEP Baru', 'TMT KEP Baru', 'No Sprint Baru', 'TMT Sprint Baru',
        'NIK', 'Alamat', 'No HP', 'Role'
    ];

    $colIdx = 'A';
    foreach ($cols as $h) {
        $sheet->setCellValue($colIdx . '5', $h);
        $sheet->getStyle($colIdx . '5')->applyFromArray($headerStyle);
        $colIdx++;
    }

    // Isi Data
    $rowIdx = 6;
    $no = 1;
    while ($row = mysqli_fetch_assoc($result)) {
        $sheet->setCellValue('A' . $rowIdx, $no++);
        $sheet->setCellValue('B' . $rowIdx, $row['nama']);
        $sheet->setCellValueExplicit('C' . $rowIdx, $row['nrp'], \PhpOffice\PhpSpreadsheet\Cell\DataType::TYPE_STRING);
        $sheet->setCellValue('D' . $rowIdx, $row['pangkat_sebutan']);
        $sheet->setCellValue('E' . $rowIdx, $row['korp_sebutan']);
        $sheet->setCellValue('F' . $rowIdx, $row['matra_nama']);
        $sheet->setCellValue('G' . $rowIdx, $row['gender_nama']);
        $sheet->setCellValue('H' . $rowIdx, $row['tempat_lahir']);
        $sheet->setCellValue('I' . $rowIdx, $row['tanggal_lahir']);
        
        $sheet->setCellValue('J' . $rowIdx, $row['nama_satker_lama'] ?? $row['satker_lama']);
        $sheet->setCellValue('K' . $rowIdx, $row['no_kep_lama']);
        $sheet->setCellValue('L' . $rowIdx, $row['tmt_kep_lama']);
        $sheet->setCellValue('M' . $rowIdx, $row['no_sprint_lama']);
        $sheet->setCellValue('N' . $rowIdx, $row['tmt_sprint_lama']);
        
        $sheet->setCellValue('O' . $rowIdx, $row['nama_satker']);
        $sheet->setCellValue('P' . $rowIdx, $row['no_kep']);
        $sheet->setCellValue('Q' . $rowIdx, $row['tmt_kep']);
        $sheet->setCellValue('R' . $rowIdx, $row['no_sprint']);
        $sheet->setCellValue('S' . $rowIdx, $row['tmt_sprint']);
        
        $sheet->setCellValueExplicit('T' . $rowIdx, $row['nik'], \PhpOffice\PhpSpreadsheet\Cell\DataType::TYPE_STRING);
        $sheet->setCellValue('U' . $rowIdx, $row['alamat']);
        $sheet->setCellValueExplicit('V' . $rowIdx, $row['no_hp'], \PhpOffice\PhpSpreadsheet\Cell\DataType::TYPE_STRING);
        $sheet->setCellValue('W' . $rowIdx, strtoupper($row['role'] ?? 'USER'));

        // Border untuk baris data
        $sheet->getStyle('A' . $rowIdx . ':W' . $rowIdx)->getBorders()->getAllBorders()->setBorderStyle(Border::BORDER_THIN);
        $rowIdx++;
    }

    // Auto size kolom
    foreach (range('A', 'W') as $columnID) {
        $sheet->getColumnDimension($columnID)->setAutoSize(true);
    }

    // Redirect output ke browser
    header('Content-Type: application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
    header('Content-Disposition: attachment;filename="Data_Personel_Korpraport_' . date('Ymd_His') . '.xlsx"');
    header('Cache-Control: max-age=0');

    $writer = new Xlsx($spreadsheet);
    $writer->save('php://output');
    exit;

} else {
    // FALLBACK: HTML EXCEL (Jika vendor/PhpSpreadsheet belum diinstall)
    header("Content-type: application/vnd-ms-excel");
    header("Content-Disposition: attachment; filename=Data_Personel_Korpraport_" . date('Ymd_His') . ".xls");
    ?>
    <table border="1">
        <thead>
            <tr><th colspan="23" style="font-size: 1.4rem; font-weight: bold;">DATA PERSONEL KORPRAPORT</th></tr>
            <tr><th colspan="23">Hasil Filter: <?php echo $search ?: '-'; ?> | Periode: <?php echo $date_from ?: '-'; ?> s/d <?php echo $date_to ?: '-'; ?></th></tr>
            <tr style="background-color: #7d1c1c; color: white;">
                <th>No</th><th>Nama</th><th>NRP</th><th>Pangkat</th><th>Korp</th><th>Matra</th><th>Gender</th>
                <th>Tempat Lahir</th><th>Tgl Lahir</th><th>Satker Lama</th><th>No KEP Lama</th><th>TMT KEP Lama</th>
                <th>No Sprint Lama</th><th>TMT Sprint Lama</th><th>Satker Baru</th><th>No KEP Baru</th>
                <th>TMT KEP Baru</th><th>No Sprint Baru</th><th>TMT Sprint Baru</th><th>NIK</th><th>Alamat</th>
                <th>No HP</th><th>Role</th>
            </tr>
        </thead>
        <tbody>
            <?php
            $no = 1;
            while ($row = mysqli_fetch_assoc($result)) {
                echo "<tr>";
                echo "<td>" . $no++ . "</td>";
                echo "<td>" . strtoupper($row['nama']) . "</td>";
                echo "<td>'" . $row['nrp'] . "</td>"; // Prefix ' agar dianggap string
                echo "<td>" . ($row['pangkat_sebutan'] ?? '-') . "</td>";
                echo "<td>" . ($row['korp_sebutan'] ?? '-') . "</td>";
                echo "<td>" . ($row['matra_nama'] ?? '-') . "</td>";
                echo "<td>" . ($row['gender_nama'] ?? '-') . "</td>";
                echo "<td>" . ($row['tempat_lahir'] ?? '-') . "</td>";
                echo "<td>" . $row['tanggal_lahir'] . "</td>";
                echo "<td>" . ($row['nama_satker_lama'] ?? $row['satker_lama'] ?? '-') . "</td>";
                echo "<td>" . $row['no_kep_lama'] . "</td>";
                echo "<td>" . $row['tmt_kep_lama'] . "</td>";
                echo "<td>" . $row['no_sprint_lama'] . "</td>";
                echo "<td>" . $row['tmt_sprint_lama'] . "</td>";
                echo "<td>" . ($row['nama_satker'] ?? '-') . "</td>";
                echo "<td>" . $row['no_kep'] . "</td>";
                echo "<td>" . $row['tmt_kep'] . "</td>";
                echo "<td>" . $row['no_sprint'] . "</td>";
                echo "<td>" . $row['tmt_sprint'] . "</td>";
                echo "<td>'" . $row['nik'] . "</td>";
                echo "<td>" . $row['alamat'] . "</td>";
                echo "<td>'" . $row['no_hp'] . "</td>";
                echo "<td>" . strtoupper($row['role'] ?? 'USER') . "</td>";
                echo "</tr>";
            }
            ?>
        </tbody>
    </table>
    <?php
}
?>