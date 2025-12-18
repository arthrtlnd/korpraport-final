<?php
session_start();
require_once '../app/koneksi.php';
check_user();

$nrp = $_SESSION['nrp'];
$success = '';
$error = '';
$first_login = isset($_GET['first_login']) && $_GET['first_login'] == '1';

if (isset($_SESSION['success_message'])) {
    $success = $_SESSION['success_message'];
    unset($_SESSION['success_message']); 
}

// --- LOGIKA DATABASE ---
$query = "SELECT p.*, g.gender, k.SEBUTAN as korp_sebutan, 
          pkt.sebutan as pangkat_sebutan, m.Nama as matra_nama, 
          s.nama_satker
          FROM personel p
          LEFT JOIN gender g ON p.kd_gender = g.kd_gender
          LEFT JOIN korp k ON p.korp = k.KORPSID
          LEFT JOIN pangkat pkt ON p.pangkat = pkt.kd_pkt
          LEFT JOIN matra m ON p.matra = m.MTR
          LEFT JOIN satker s ON p.kd_satker = s.kd_satker
          WHERE p.nrp = ?";

$stmt = mysqli_prepare($conn, $query);
mysqli_stmt_bind_param($stmt, "s", $nrp);
mysqli_stmt_execute($stmt);
$result = mysqli_stmt_get_result($stmt);
$personel = mysqli_fetch_assoc($result);

$is_new = ($personel == null);
$edit_mode = $is_new; 

// Gunakan SELECT * untuk menghindari error Unknown Column jika kolom MTR tidak ada di tabel korp
$korp_list = mysqli_query($conn, "SELECT * FROM korp ORDER BY SEBUTAN");
$pangkat_list = mysqli_query($conn, "SELECT * FROM pangkat ORDER BY kd_pkt DESC");
$matra_list = mysqli_query($conn, "SELECT * FROM matra ORDER BY MTR");
$satker_list = mysqli_query($conn, "SELECT * FROM satker ORDER BY nama_satker");
$gender_list = mysqli_query($conn, "SELECT * FROM gender");

// --- HANDLE UPLOAD FOTO ---
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_FILES['foto_profil'])) {
    verify_csrf_token($_POST['csrf_token'] ?? '');
    $file = $_FILES['foto_profil'];
    if ($file['error'] == 0) {
        $allowed_ext = ['jpg', 'jpeg', 'png', 'gif'];
        $ext = strtolower(pathinfo($file['name'], PATHINFO_EXTENSION));
        if (in_array($ext, $allowed_ext) && $file['size'] <= 2000000) {
            $upload_dir = '../uploads/profile/';
            if (!file_exists($upload_dir)) mkdir($upload_dir, 0777, true);
            $new_filename = $nrp . '_' . time() . '.' . $ext;
            $upload_path = $upload_dir . $new_filename;
            if (move_uploaded_file($file['tmp_name'], $upload_path)) {
                if (!$is_new && !empty($personel['foto_profil']) && file_exists($upload_dir . $personel['foto_profil'])) unlink($upload_dir . $personel['foto_profil']);
                $stmt2 = mysqli_prepare($conn, "UPDATE personel SET foto_profil = ? WHERE nrp = ?");
                mysqli_stmt_bind_param($stmt2, "ss", $new_filename, $nrp);
                mysqli_stmt_execute($stmt2);
                $_SESSION['success_message'] = "Foto profil berhasil diperbarui!";
                header("Location: " . $_SERVER['PHP_SELF']);
                exit;
            }
        }
    }
}

// --- HANDLE SAVE DATA ---
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['save_data'])) {
    verify_csrf_token($_POST['csrf_token'] ?? '');
    
    $nama = clean_input($_POST['nama']);
    $tempat_lahir = clean_input($_POST['tempat_lahir']);
    $tanggal_lahir = clean_input($_POST['tanggal_lahir']);
    $matra = isset($_POST['matra']) ? clean_input($_POST['matra']) : null;
    
    // Logika PNS (Matra 0): Pangkat dan Korp dikosongkan
    if ($matra === '0') {
        $korp = null; $pangkat = null;
    } else {
        $korp = !empty($_POST['korp']) ? clean_input($_POST['korp']) : null;
        $pangkat = !empty($_POST['pangkat']) ? clean_input($_POST['pangkat']) : null;
    }

    $kd_satker = !empty($_POST['kd_satker']) ? clean_input($_POST['kd_satker']) : null;
    $alamat = !empty($_POST['alamat']) ? clean_input($_POST['alamat']) : null;
    $nik = !empty($_POST['nik']) ? clean_input($_POST['nik']) : null;
    $no_hp = !empty($_POST['no_hp']) ? clean_input($_POST['no_hp']) : null;
    $no_kep = !empty($_POST['no_kep']) ? clean_input($_POST['no_kep']) : null;
    $no_sprint = !empty($_POST['no_sprint']) ? clean_input($_POST['no_sprint']) : null;
    $kd_gender = !empty($_POST['kd_gender']) ? clean_input($_POST['kd_gender']) : null;
    $satker_lama = !empty($_POST['satker_lama']) ? clean_input($_POST['satker_lama']) : null;
    $no_kep_lama = !empty($_POST['no_kep_lama']) ? clean_input($_POST['no_kep_lama']) : null;
    $no_sprint_lama = !empty($_POST['no_sprint_lama']) ? clean_input($_POST['no_sprint_lama']) : null;
    $tmt_kep_lama = !empty($_POST['tmt_kep_lama']) ? clean_input($_POST['tmt_kep_lama']) : null;
    $tmt_sprint_lama = !empty($_POST['tmt_sprint_lama']) ? clean_input($_POST['tmt_sprint_lama']) : null;
    $tmt_kep = !empty($_POST['tmt_kep']) ? clean_input($_POST['tmt_kep']) : null;
    $tmt_sprint = !empty($_POST['tmt_sprint']) ? clean_input($_POST['tmt_sprint']) : null;

    if (empty($nama) || empty($tempat_lahir) || empty($tanggal_lahir)) {
        $error = "Nama, Tempat Lahir, dan Tanggal Lahir wajib diisi!";
        $edit_mode = true;
    } else {
        // 1. UPDATE TABEL PERSONEL (Aktif)
        if ($is_new) {
            $stmt_save = mysqli_prepare($conn, "INSERT INTO personel (nrp, nama, tempat_lahir, tanggal_lahir, korp, pangkat, matra, kd_satker, alamat, nik, no_hp, no_kep, no_sprint, kd_gender, satker_lama, no_kep_lama, no_sprint_lama, tmt_kep_lama, tmt_sprint_lama, tmt_kep, tmt_sprint) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)");
            mysqli_stmt_bind_param($stmt_save, "sssssssssssssssssssss", $nrp, $nama, $tempat_lahir, $tanggal_lahir, $korp, $pangkat, $matra, $kd_satker, $alamat, $nik, $no_hp, $no_kep, $no_sprint, $kd_gender, $satker_lama, $no_kep_lama, $no_sprint_lama, $tmt_kep_lama, $tmt_sprint_lama, $tmt_kep, $tmt_sprint);
        } else {
            $stmt_save = mysqli_prepare($conn, "UPDATE personel SET nama=?, tempat_lahir=?, tanggal_lahir=?, korp=?, pangkat=?, matra=?, kd_satker=?, alamat=?, nik=?, no_hp=?, no_kep=?, no_sprint=?, kd_gender=?, satker_lama=?, no_kep_lama=?, no_sprint_lama=?, tmt_kep_lama=?, tmt_sprint_lama=?, tmt_kep=?, tmt_sprint=? WHERE nrp=?");
            mysqli_stmt_bind_param($stmt_save, "sssssssssssssssssssss", $nama, $tempat_lahir, $tanggal_lahir, $korp, $pangkat, $matra, $kd_satker, $alamat, $nik, $no_hp, $no_kep, $no_sprint, $kd_gender, $satker_lama, $no_kep_lama, $no_sprint_lama, $tmt_kep_lama, $tmt_sprint_lama, $tmt_kep, $tmt_sprint, $nrp);
        }
        
        if (mysqli_stmt_execute($stmt_save)) {
            // 2. SINKRONISASI KE MASTER_PERSONEL (Buku Induk)
            $query_sync = "UPDATE master_personel SET 
                nama=?, tempat_lahir=?, tanggal_lahir=?, korp=?, pangkat=?, matra=?, kd_satker=?, alamat=?, nik=?, no_hp=?, kd_gender=?, 
                satker_lama=?, no_kep_lama=?, tmt_kep_lama=?, no_sprint_lama=?, tmt_sprint_lama=?,
                no_kep=?, tmt_kep=?, no_sprint=?, tmt_sprint=?
                WHERE TRIM(nrp)=?";
            
            $stmt_sync = mysqli_prepare($conn, $query_sync);
            mysqli_stmt_bind_param($stmt_sync, "sssssssssssssssssssss", 
                $nama, $tempat_lahir, $tanggal_lahir, $korp, $pangkat, $matra, $kd_satker, $alamat, $nik, $no_hp, $kd_gender, 
                $satker_lama, $no_kep_lama, $tmt_kep_lama, $no_sprint_lama, $tmt_sprint_lama,
                $no_kep, $tmt_kep, $no_sprint, $tmt_sprint, $nrp
            );
            mysqli_stmt_execute($stmt_sync);

            catat_log($_SESSION['user_id'], 'UPDATE PROFIL', 'User ' . $nrp . ' update data (Synced to Master)');
            $_SESSION['success_message'] = "Data profil berhasil disimpan!";
            header("Location: " . $_SERVER['PHP_SELF']);
            exit;
        } else { $error = "Gagal menyimpan data ke database!"; $edit_mode = true; }
    }
}

$foto_path = '../uploads/profile/' . ($personel['foto_profil'] ?? '');
if (empty($personel['foto_profil'] ?? true) || !file_exists($foto_path)) {
    $foto_path = 'https://via.placeholder.com/200?text=' . urlencode($is_new ? 'User' : substr($personel['nama'], 0, 1));
}
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profil - KORPRAPORT</title>
    <link rel="stylesheet" href="../assets/css/profil.css">
    <style>
        .container { max-width: 950px; padding-bottom: 50px; }
        .profile-header { display: flex; justify-content: center; align-items: center; gap: 30px; margin-bottom: 30px; padding: 25px; background: white; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
        .profile-photo img { width: 140px; height: 140px; border-radius: 50%; object-fit: cover; border: 5px solid #7d1c1c; box-shadow: 0 4px 10px rgba(0,0,0,0.1); }
        .card { background: white; border-radius: 12px; padding: 25px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); margin-bottom: 25px; border: 1px solid #f0f0f0; }
        .card-header-flex { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; border-bottom: 2px solid #f0f0f0; padding-bottom: 10px; }
        .section-title { font-size: 18px; color: #7d1c1c; font-weight: 800; margin: 0; }
        .form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 15px; }
        .data-box { background-color: #fdfdfd; border: 1px solid #eee; border-radius: 10px; padding: 15px; }
        .data-box-title { font-size: 14px; color: #7d1c1c; font-weight: 700; margin-bottom: 15px; text-transform: uppercase; border-bottom: 1px dashed #ddd; padding-bottom: 5px; }
        .form-group label { display: block; margin-bottom: 8px; font-weight: 600; font-size: 13px; color: #444; }
        .form-group input, .form-group select, .form-group textarea { width: 100%; padding: 11px; border: 1px solid #ddd; border-radius: 6px; font-size: 14px; background: white; color: #333; }
        .form-readonly input, .form-readonly select, .form-readonly textarea { background-color: #f8f9fa; pointer-events: none; color: #666; border-color: #eee; }
        .btn-edit-custom { background: #FFA502; color: white; border: none; padding: 10px 25px; border-radius: 6px; font-weight: 700; cursor: pointer; transition: 0.3s; }
        .btn-edit-custom:hover { background: #e69500; }
        .btn-primary { background: linear-gradient(135deg, #e33333 0%, #7d1c1c 100%); color: white; padding: 12px 40px; border: none; border-radius: 6px; cursor: pointer; font-weight: 800; font-size: 16px; width: 100%; margin-top: 15px; box-shadow: 0 4px 10px rgba(125, 28, 28, 0.3); }
        .btn-secondary { background: #ccc; color: #333; padding: 10px 25px; border: none; border-radius: 6px; cursor: pointer; font-weight: bold; margin-left: 10px; }
    </style>
</head>
<body>
    <header>
        <div class="header">
            <img src="../assets/img/logo-2.png" alt="logo">
            <div class="header-title">
                <h2>SISTEM INFORMASI PERSONEL</h2>
                <h2>MARKAS BESAR TENTARA NASIONAL INDONESIA</h2>
            </div>
            <div class="navbar-menu">
                <span>Halo, <strong><?php echo $personel['nama'] ?? 'User'; ?></strong></span>
                <a href="../auth/logout.php">Keluar</a>
            </div>
        </div>
    </header>
    
    <div class="container">
        <?php if ($success): ?><div class="alert alert-success"><?php echo $success; ?></div><?php endif; ?>
        <?php if ($error): ?><div class="alert alert-error"><?php echo $error; ?></div><?php endif; ?>
        
        <div class="profile-header">
            <div class="profile-photo" style="position: relative;">
                <img src="<?php echo $foto_path; ?>" alt="Foto Profil" id="previewFoto">
                <form method="POST" enctype="multipart/form-data" id="uploadForm">
                    <input type="hidden" name="csrf_token" value="<?php echo generate_csrf_token(); ?>">
                    <label style="position: absolute; bottom: 5px; right: 5px; background: #7d1c1c; color: white; width: 35px; height: 35px; border-radius: 50%; display: flex; align-items: center; justify-content: center; cursor: pointer; border: 2px solid white; font-size: 18px;" for="foto_profil" title="Ganti Foto">
                        📷
                        <input type="file" name="foto_profil" id="foto_profil" style="display:none;" onchange="document.getElementById('uploadForm').submit();">
                    </label>
                </form>
            </div>
            <div class="profile-info">
                <h2 style="margin:0; font-size: 24px; color: #333;"><?php echo $personel['nama'] ?? 'LENGKAPI DATA DIRI'; ?></h2>
                <div class="subtitle" style="color: #666; font-weight: 600; margin-top: 5px;">NRP/NIP: <?php echo $nrp; ?></div>
            </div>
        </div>

        <form method="POST" id="profileForm" class="<?php echo $edit_mode ? '' : 'form-readonly'; ?>">
            <input type="hidden" name="csrf_token" value="<?php echo generate_csrf_token(); ?>">
            
            <!-- KEPANGKATAN CARD -->
            <div class="card">
                <div class="card-header-flex">
                    <div class="section-title">Kepangkatan & Satuan</div>
                    <?php if (!$edit_mode): ?>
                        <button type="button" class="btn-edit-custom" onclick="enableEdit()">Edit Data</button>
                    <?php endif; ?>
                </div>

                <div class="form-group">
                    <label>Matra</label>
                    <select name="matra" id="matra" onchange="filterKorp()" <?php echo !$edit_mode ? 'disabled' : ''; ?>>
                        <option value="">-- Pilih Matra --</option>
                        <?php mysqli_data_seek($matra_list, 0); while($row = mysqli_fetch_assoc($matra_list)): ?>
                            <option value="<?php echo $row['MTR']; ?>" <?php echo (isset($personel['matra']) && $personel['matra'] == $row['MTR']) ? 'selected' : ''; ?>><?php echo $row['Nama']; ?></option>
                        <?php endwhile; ?>
                    </select>
                </div>

                <div id="militer-only">
                    <div class="form-row">
                        <div class="form-group">
                            <label>Pangkat Militer</label>
                            <select name="pangkat" id="pangkat" <?php echo !$edit_mode ? 'disabled' : ''; ?>>
                                <option value="">-- Pilih Pangkat --</option>
                                <?php mysqli_data_seek($pangkat_list, 0); while($row = mysqli_fetch_assoc($pangkat_list)): ?>
                                    <option value="<?php echo $row['kd_pkt']; ?>" <?php echo (isset($personel['pangkat']) && $personel['pangkat'] == $row['kd_pkt']) ? 'selected' : ''; ?>><?php echo $row['sebutan']; ?></option>
                                <?php endwhile; ?>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Korp</label>
                            <select name="korp" id="korp" <?php echo !$edit_mode ? 'disabled' : ''; ?>>
                                <option value="">-- Pilih Korp --</option>
                                <?php 
                                mysqli_data_seek($korp_list, 0); 
                                while($row = mysqli_fetch_assoc($korp_list)): 
                                    $sebutan = trim($row['SEBUTAN']);
                                    $mtr_id = '';
                                    
                                    // Pemetaan Manual berdasarkan daftar matra
                                    $ad_korps = ['Arh', 'Arm', 'Caj', 'Cba', 'Chb', 'TNI', 'Ckm', 'Cku', 'Cpl', 'Cpm', 'TIT', 'Ctp', 'Czi', 'Inf', 'Kav', 'CHK', 'CPN'];
                                    $al_korps = ['P', 'T', 'E', 'S', 'MAR', 'K', 'KH', 'PM'];
                                    $au_korps = ['Pnb', 'Nav', 'Tek', 'Lek', 'Kal', 'Adm', 'Kes', 'Pas', 'Sus', 'Pom'];

                                    if (in_array($sebutan, $ad_korps)) $mtr_id = '1';
                                    else if (in_array($sebutan, $al_korps)) $mtr_id = '2';
                                    else if (in_array($sebutan, $au_korps)) $mtr_id = '3';
                                ?>
                                    <option value="<?php echo $row['KORPSID']; ?>" 
                                            data-mtr="<?php echo $mtr_id; ?>" 
                                            <?php echo (isset($personel['korp']) && $personel['korp'] == $row['KORPSID']) ? 'selected' : ''; ?>>
                                        <?php echo $row['SEBUTAN']; ?>
                                    </option>
                                <?php endwhile; ?>
                            </select>
                        </div>
                    </div>
                </div>

                <div class="form-row">
                    <!-- Data Lama -->
                    <div class="data-box">
                        <div class="data-box-title">Data Lama (Asal)</div>
                        <div class="form-group"><label>Satker Lama</label><input type="text" name="satker_lama" value="<?php echo $personel['satker_lama'] ?? ''; ?>"></div>
                        <div class="form-group"><label>No. Kep Lama</label><input type="text" name="no_kep_lama" value="<?php echo $personel['no_kep_lama'] ?? ''; ?>"></div>
                        <div class="form-group"><label>TMT Kep Lama</label><input type="date" name="tmt_kep_lama" value="<?php echo $personel['tmt_kep_lama'] ?? ''; ?>"></div>
                        <div class="form-group"><label>No. Sprint Lama</label><input type="text" name="no_sprint_lama" value="<?php echo $personel['no_sprint_lama'] ?? ''; ?>"></div>
                        <div class="form-group"><label>TMT Sprint Lama</label><input type="date" name="tmt_sprint_lama" value="<?php echo $personel['tmt_sprint_lama'] ?? ''; ?>"></div>
                    </div>
                    <!-- Data Baru -->
                    <div class="data-box">
                        <div class="data-box-title">Data Baru (Tujuan)</div>
                        <div class="form-group">
                            <label>Satker Baru</label>
                            <select name="kd_satker" <?php echo !$edit_mode ? 'disabled' : ''; ?>>
                                <option value="">-- Pilih Satker --</option>
                                <?php mysqli_data_seek($satker_list, 0); while($row = mysqli_fetch_assoc($satker_list)): ?>
                                    <option value="<?php echo $row['kd_satker']; ?>" <?php echo (isset($personel['kd_satker']) && $personel['kd_satker'] == $row['kd_satker']) ? 'selected' : ''; ?>><?php echo $row['nama_satker']; ?></option>
                                <?php endwhile; ?>
                            </select>
                        </div>
                        <div class="form-group"><label>No. Kep Baru</label><input type="text" name="no_kep" value="<?php echo $personel['no_kep'] ?? ''; ?>"></div>
                        <div class="form-group"><label>TMT Kep Baru</label><input type="date" name="tmt_kep" value="<?php echo $personel['tmt_kep'] ?? ''; ?>"></div>
                        <div class="form-group"><label>No. Sprint Baru</label><input type="text" name="no_sprint" value="<?php echo $personel['no_sprint'] ?? ''; ?>"></div>
                        <div class="form-group"><label>TMT Sprint Baru</label><input type="date" name="tmt_sprint" value="<?php echo $personel['tmt_sprint'] ?? ''; ?>"></div>
                    </div>
                </div>
            </div>

            <!-- DATA PRIBADI CARD -->
            <div class="card">
                <div class="section-title" style="margin-bottom: 20px;">Data Pribadi</div>
                <div class="form-group">
                    <label>Nama Lengkap (Sesuai KTP/Ijazah)</label>
                    <input type="text" name="nama" value="<?php echo $personel['nama'] ?? ''; ?>" required>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label>NIK (No. KTP)</label>
                        <input type="text" name="nik" value="<?php echo $personel['nik'] ?? ''; ?>" maxlength="16">
                    </div>
                    <div class="form-group">
                        <label>Jenis Kelamin</label>
                        <select name="kd_gender" <?php echo !$edit_mode ? 'disabled' : ''; ?>>
                            <option value="">-- Pilih --</option>
                            <?php mysqli_data_seek($gender_list, 0); while($row = mysqli_fetch_assoc($gender_list)): ?>
                                <option value="<?php echo $row['kd_gender']; ?>" <?php echo (isset($personel['kd_gender']) && $personel['kd_gender'] == $row['kd_gender']) ? 'selected' : ''; ?>><?php echo $row['gender']; ?></option>
                            <?php endwhile; ?>
                        </select>
                    </div>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label>Tempat Lahir</label>
                        <input type="text" name="tempat_lahir" value="<?php echo $personel['tempat_lahir'] ?? ''; ?>" required>
                    </div>
                    <div class="form-group">
                        <label>Tanggal Lahir</label>
                        <input type="date" name="tanggal_lahir" value="<?php echo $personel['tanggal_lahir'] ?? ''; ?>" required>
                    </div>
                </div>
                <div class="form-group">
                    <label>No. WhatsApp / HP Aktif</label>
                    <input type="text" name="no_hp" value="<?php echo $personel['no_hp'] ?? ''; ?>">
                </div>
                <div class="form-group">
                    <label>Alamat Domisili Lengkap</label>
                    <textarea name="alamat" rows="3"><?php echo $personel['alamat'] ?? ''; ?></textarea>
                </div>
            </div>

            <div id="actionButtons" style="display: <?php echo $edit_mode ? 'block' : 'none'; ?>; text-align: center; padding-bottom: 50px;">
                <button type="submit" name="save_data" class="btn-primary">Simpan Perubahan</button>
                <?php if(!$is_new): ?>
                    <button type="button" class="btn-secondary" onclick="location.reload()">Batal</button>
                <?php endif; ?>
            </div>
        </form>
    </div>

    <script>
        function enableEdit() {
            document.getElementById('profileForm').classList.remove('form-readonly');
            document.querySelectorAll('#profileForm input, #profileForm select, #profileForm textarea').forEach(el => {
                el.removeAttribute('readonly'); 
                el.removeAttribute('disabled');
            });
            document.getElementById('actionButtons').style.display = 'block';
            document.querySelector('.btn-edit-custom').style.display = 'none';
            filterKorp(); 
        }

        function filterKorp() {
            const mtr = document.getElementById('matra').value;
            const milOnly = document.getElementById('militer-only');
            const korpSel = document.getElementById('korp');
            const pktSel = document.getElementById('pangkat');

            // 0 = PNS
            if (mtr === '0' || mtr === '') {
                milOnly.style.display = 'none';
                if(korpSel) korpSel.value = ''; 
                if(pktSel) pktSel.value = '';
            } else {
                milOnly.style.display = 'block';
                const options = korpSel.querySelectorAll('option');
                
                options.forEach(opt => {
                    if (opt.value === "") {
                        opt.style.display = 'block';
                    } else {
                        const optMtr = opt.getAttribute('data-mtr');
                        if (optMtr === mtr) {
                            opt.style.display = 'block';
                        } else {
                            opt.style.display = 'none';
                        }
                    }
                });

                const selected = korpSel.options[korpSel.selectedIndex];
                if (selected && selected.value !== "" && selected.getAttribute('data-mtr') !== mtr) {
                    korpSel.value = "";
                }
            }
        }

        window.onload = function() {
            filterKorp();
        };
    </script>
</body>
</html>