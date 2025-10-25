# Kurnia Photo Studio (static site for lab)
Ini adalah repositori contoh berisi situs statis untuk tugas Ethical Hacking.
Nama perusahaan fiktif: **Kurnia Photo Studio**.

## Struktur
- index.html
- about.html
- css/style.css
- brochure.pdf
- robots.txt
- .admin_panel_2025/catatan.txt
- deploy_to_apache.sh

## Cara pakai (langsung di Ubuntu Server target)
1. Upload/clone repo ke server.
2. Jalankan (dalam folder repo):
```bash
sudo bash deploy_to_apache.sh
```
3. Buka `http://<IP-server>/`

## Cara membuat repo Git dan push (singkat)
```bash
git init
git add -A
git commit -m "Initial commit: Kurnia Photo Studio static site"
# buat repo baru di GitHub lewat web UI, lalu ikuti instruksi push:
git remote add origin git@github.com:<username>/<repo>.git
git branch -M main
git push -u origin main
```
