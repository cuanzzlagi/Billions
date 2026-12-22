---
name: frio_muse_ugc_video
description: Video UGC AI realistis gaya orang asli rekam HP untuk affiliate/iklan produk: script, foto referensi, master portrait, shot list, first frame, generate klip, edit, review calibration. Pakai saat user minta video UGC, AI creator, talking head jualan, review produk ngomong langsung.
---

# Frio Muse UGC Video (sanitasi)
Sumber: Frio99/muse-ugc-skills (MIT), ditulis ulang Bahasa Indonesia, tanpa script/API key/muse2api/Hypit. Generator bawaan Muse + ffmpeg.
## Prinsip
- Isi/angle/script keputusan user; agent urus teknis terlihat seperti rekaman HP asli. Jangan karang fakta produk.
- Prompt generate bahasa Inggris (wajah lebih orang biasa, tidak model), komunikasi bahasa user.
- Satu master portrait jadi sumber semua shot. Jangan pakai frame klip sebelumnya jadi first frame berikutnya, jangan edit first frame berulang: wajah drift.
- Produk di frame harus persis asli: bentuk, warna, teks tidak mirror, ukuran wajar. Berubah = gagal QC.
## 7 langkah
0 Setup folder proyek + progress.md. 1 Script/brief (masalah→solusi→bukti→CTA, hitung kata per durasi). 2 Foto referensi realistis → reverse prompt (skill frio_photo_reverse_prompt). 3 Master portrait 2-3 kandidat, pilih paling natural: kulit bertekstur ada imperfeksi kecil, ekspresi netral rileks mata terbuka, outfit harian, scene sesuai produk, cahaya dipertahankan. 4 Shot list A-roll ngomong + B-roll bukti, satu aksi per klip. 5 First frame tiap klip dari master + foto produk, QC dijejerkan. 6 Generate klip, review. 7 Edit: hook text di editing, potong jeda, loudness, cover.
## Template inti
First frame: `Edit the first reference image. Keep the same person: identical face, eyes, eyebrows, skin texture, hair, outfit. Change only: <aksi+produk>, <shot>, <scene>. Product from second reference, exact shape/colors/un-mirrored text, natural size. Candid phone front-camera photo, natural light, realistic skin, eyes on lens. Only one hand visible. No text/captions/watermark. Vertical 9:16.`
A-roll: `Vertical 9:16 candid phone selfie video starting exactly from the reference image. <aksi sinkron kata tertentu>. PRODUCT LOCK: exact size/colors/text whole time, no morphing. Talks fast energetic natural, eyes on lens, lips perfectly synced, natural Indonesian accent. About <N> seconds. Say only the words in quotes. No music, no captions, no on-screen text. She says: "<script>"`
B-roll: satu aksi sederhana, kamera locked-off sway halus, product lock, ambient scene saja.
## Pitfall QC
Wajah sama di semua timestamp; produk zoom per frame saat dipegang/diputar; script lengkap tidak terpotong; tidak ada subtitle bawaan/teks; emosi natural jangan kata emosi negatif (crying/disgusted) pakai deskripsi positif rileks; aksi masuk akal, jumlah tangan benar; B-roll benar-benar bergerak. Produk morph → kurangi gerakan pegang, diamkan di meja/tangan. Tangan kacau → satu aksi, kamera statis.
## Review calibration
Tiap koreksi user jadi aturan tertulis my-rules.md (langkah+video). Langkah lolos 2 video berturut tanpa aturan baru = boleh self-review; ditolak user = kembali tunggu konfirmasi.
Konteks user: affiliate JEINA/Nara, format terkunci user (15 detik, hook text, tanpa subtitle, anti-duplikat) menang bila konflik.
