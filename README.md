# Bima+ Tri CLI (Termux)

Pure API CLI client for Bima+ (Tri) v5.18.0.

## Install di Termux (1 Baris)

```bash
pkg install -y curl && curl -fsSL https://raw.githubusercontent.com/SPONGEBARZ/bima-tri-dist/main/install_termux.sh | bash
```

Atau via `git clone`:

```bash
pkg install -y git && git clone https://github.com/SPONGEBARZ/bima-tri-dist.git && cd bima-tri-dist && bash install_termux.sh
```

## Aktivasi Lisensi

1. Ambil Device HWID kamu:
   ```bash
   bima hwid
   ```
2. Kirim HWID ke admin untuk mendapatkan `LICENSE_KEY`.
3. Aktivasi di Termux:
   ```bash
   bima activate <LICENSE_KEY>
   ```
4. Jalankan menu interaktif:
   ```bash
   bima
   ```

## Update Versi Terbaru

Jalankan ulang perintah install 1 baris di atas. Sesi login dan lisensi di `~/.bima_tri/` tidak akan terhapus.

## Troubleshooting Tampilan

Kalau tampilan terpotong atau kolom berantakan di HP kamu, set lebar manual:

```bash
BIMA_WIDTH=46 bima
```

Untuk memaksa karakter sederhana tanpa box drawing:

```bash
bima --ascii
```
