---
name: nara_motion_qc
description: QC dan workflow motion-control video karakter Nara dengan hijab produk Bergo Bandana Two Tone — hijab harus sama persis contoh, tanpa logo/cacat, mulut diam, sambungan klip mulus, joget mengikuti tempo musik. Pakai untuk semua video Nara/afiliate hijab sebelum dikirim ke user.
---

# Nara Motion QC

## Referensi tetap
- Nara: ~/workspace/user/media_library/image/9e/9e1f50496bf9d8220aabe971b71503109971cd752a0a190577786998a9b7dc33.jpg
- Produk abu: ~/workspace/user/media_library/image/72/72cf8e9ae5d1df54b1df0e90d41ca09758730b253903afac98f33d4441aa4f60.jpg
- Varian lain: hitam 44/442277..., krem-pink c5/c5bf57..., dusty maroon 34/348fbb..., espresso bc/bc4735... (di ~/workspace/user/media_library/image/)

## Ciri hijab yang benar (abu)
Bergo instan abu tua, bandana/ciput abu muda di dahi, tali samping abu muda, drape depan SIMETRIS menutup dada. TANPA lis abu muda di tepi, TANPA logo/tulisan/label, bukan pashmina asimetris.

## Workflow
1. Satu klip bersih dulu, jangan langsung banyak klip beda background.
2. Prompt eksplisit: plain hijab, no logo, no text, no label, no edge trim, symmetric front drape, mouth closed still, only facial expression, static camera, full body.
3. QC frame awal/tengah/akhir vs foto produk: desain, warna, logo, wajah, tangan, mulut. Gagal = generate ulang, jangan kirim.
4. Durasi panjang: loop mulus dari klip yang sama (ping-pong/xfade pose sama), bukan gabung klip beda background.
5. Musik: analisis BPM/beat (onset autocorrelation), sesuaikan kecepatan gerakan, mux musik utuh, verifikasi durasi tepat.
6. Motion persis contoh butuh mesin motion-transfer (Kling Motion Control / Seedance reference-to-video via inference.sh atau Krea); generator bawaan hanya pendekatan pose dari keyframe.
7. Laporkan kegagalan QC apa adanya; jangan klaim sempurna bila belum.
