# Sistem Reservasi Hotel Mini

Project Visual Studio (WinForms, C#, .NET 8) untuk **Sistem Reservasi Hotel Mini**,
dibuat mengikuti **Use Case Diagram** dan **ERD** yang sudah dirancang, serta
mengikuti format/gaya penulisan pada Modul Praktikum Pemrograman Visual
(form terpisah dari file `Designer.cs`, koneksi ke SQLite, dsb).

## Isi Project

```
HotelMiniReservasi.sln
HotelMiniReservasi/
 ├─ HotelMiniReservasi.csproj
 ├─ Program.cs                 (entry point aplikasi)
 ├─ Koneksi.cs                 (class koneksi ke database SQLite)
 ├─ FormLogin.cs / .Designer.cs / .resx      (form login admin)
 ├─ FormDashboard.cs / .Designer.cs / .resx  (form utama + sidebar navigasi)
 ├─ FormKamar.cs / .Designer.cs / .resx      (CRUD data kamar)
 ├─ FormCustomer.cs / .Designer.cs / .resx   (CRUD data customer)
 ├─ FormReservasi.cs / .Designer.cs / .resx  (transaksi reservasi kamar)
 ├─ FormPembayaran.cs / .Designer.cs / .resx (konfirmasi pembayaran)
 ├─ FormLaporan.cs / .Designer.cs / .resx    (laporan reservasi/pembayaran/kamar/customer)
 └─ Database/hotel.db           (database SQLite, sudah berisi tabel + data dummy)
```

Setiap form sengaja dipisah menjadi 2 file (`FormX.cs` untuk logika/kode, dan
`FormX.Designer.cs` untuk tampilan/layout) — persis seperti kebiasaan Visual
Studio Designer — supaya **tampilan formnya tetap bisa dibuka & diedit lewat
Designer (drag-drop) di Visual Studio**, tanpa merusak kode logikanya.

## Struktur Database (sesuai ERD)

Database SQLite `Database/hotel.db` sudah jadi dan berisi tabel berikut:

| Tabel | Keterangan |
|---|---|
| `admin` | id_admin, username, password, nama |
| `customer` | id_customer, nama, email, no_hp, alamat |
| `kamar` | id_kamar, no_kamar, tipe_kamar, kapasitas, harga_malam, status_kamar |
| `reservasi` | id_reservasi, customer_id, tgl_checkin, tgl_checkout, total_harga, status_res |
| `detail_reservasi` | id_detail, reservasi_id, kamar_id, harga_satuan, jumlah_malam, subtotal |
| `pembayaran` | id_pembayaran, reservasi_id, metode_bayar, tgl_bayar, status_bayar |

Relasi mengikuti ERD: Customer **1 → M** Reservasi, Reservasi **1 → 1** Pembayaran,
Reservasi **1 → M** Detail Reservasi, Detail Reservasi **M → 1** Kamar.

### Data Login (dummy)
- **Username:** `admin`
- **Password:** `admin123`

Data dummy juga sudah tersedia untuk 3 customer dan 5 kamar (bisa dibuka
langsung dengan **DB Browser for SQLite** di `Database/hotel.db`).

## Cara Menjalankan

1. Ekstrak file ZIP ini ke folder pilihan Anda.
2. Buka `HotelMiniReservasi.sln` dengan **Visual Studio 2022/2026** (workload
   **.NET Desktop Development** harus sudah terpasang).
3. Visual Studio akan otomatis melakukan *restore* package NuGet
   (`System.Data.SQLite`) saat pertama kali dibuka/di-build. Pastikan
   komputer terhubung internet saat proses restore ini.
4. Tekan **F5** (atau tombol Start) untuk menjalankan aplikasi.
5. Login menggunakan username `admin` dan password `admin123`.
6. Database `hotel.db` otomatis ikut ter-copy ke folder
   `bin\Debug\net8.0-windows\Database\hotel.db` setiap kali build (sudah
   diatur di `HotelMiniReservasi.csproj` dengan `CopyToOutputDirectory`),
   jadi tidak perlu setting ulang koneksi.

## Alur Penggunaan Aplikasi

1. **Login** → masuk sebagai admin.
2. **Kelola Kamar** → tambah / edit / hapus data kamar hotel.
3. **Kelola Customer** → tambah / edit / hapus data pelanggan.
4. **Reservasi** → pilih customer, tanggal check-in/out, pilih kamar yang
   tersedia (kamar otomatis hilang dari pilihan begitu sudah dipakai),
   lalu simpan → status reservasi otomatis "Menunggu Pembayaran" dan status
   kamar berubah menjadi "Terisi".
5. **Konfirmasi Bayar** → pilih reservasi yang menunggu pembayaran, isi
   metode & tanggal bayar, konfirmasi → status reservasi berubah menjadi
   "Terkonfirmasi" dan tercatat di tabel `pembayaran`.
6. **Laporan** → lihat laporan Reservasi, Pembayaran, Kamar, atau Customer,
   lengkap dengan filter rentang tanggal untuk laporan Reservasi & Pembayaran.

## Jika Ingin Mengedit Ulang Database

Buka `Database/hotel.db` dengan **DB Browser for SQLite**, lalu edit
langsung strukturnya sesuai kebutuhan. File `schema.sql` (di root folder
project ini, di luar folder source code) berisi skrip lengkap `CREATE TABLE`
dan data dummy jika suatu saat Anda ingin membuat ulang database dari nol.

---
Dibuat mengikuti Use Case Diagram & ERD "Sistem Reservasi Hotel Mini" serta
gaya penulisan pada Modul Praktikum Pemrograman Visual (form login →
dashboard multi-panel → CRUD → transaksi → laporan, dengan SQLite sebagai
database).
