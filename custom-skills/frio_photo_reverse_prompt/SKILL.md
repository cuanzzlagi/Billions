---
name: frio_photo_reverse_prompt
description: Reverse prompt foto referensi jadi prompt gambar Inggris 350-450 kata yang merekreasi orang, styling, rasa kamera HP dan ruangan yang sama. Pakai saat user kirim foto dan minta prompt persis foto itu, atau menyiapkan master portrait UGC realistis.
---

# Photo Reverse Prompt (sanitasi)
Sumber: Frio99/muse-ugc-skills photo-reverse-prompt (MIT), ditulis ulang.
Tujuan rekreasi akurat, bukan kreatif. Temukan 5-10 detail penanda foto yang sama, beri porsi terbesar.
## Periksa berurutan
1 Wajah: bentuk, proporsi fitur, mata/alisk, hidung, bibir, ekspresi, tahi lalat/asimetri natural. 2 Rambut+makeup: warna/akar, belahan, tekstur, volume, jatuhan; makeup, tekstur kulit. 3 Badan+outfit: siluet terlihat, potongan, kerah, bahan, aksesoris+posisi. 4 Pose: sudut kepala, arah pandang, tangan, kontak prop/furnitur. 5 Kamera: tinggi, jarak, sudut, rasa front-camera/mirror/handheld. 6 Komposisi+scene: crop, ukuran subjek, overlap, layout background, permukaan. 7 Cahaya+warna: arah, kontras, tepi bayangan, highlight overexposed, temperatur. 8 Imperfeksi: anak rambut, blur halus, kerutan baju, barang berantakan — sumber realisme, pertahankan.
## Aturan
Deskripsi konkret positif dari yang terlihat; infer kamera/cahaya dari perspektif/bayangan. Jangan tebak model kamera, umur persis, identitas, teks tak terbaca, bagian tertutup/luar frame. Pertahankan asimetri, jangan beautify.
## Output
Paragraf natural seperti brief fotografer: orang+styling, pose, kamera+komposisi, scene, cahaya, tekstur, lalu eksklusi untuk titik paling rawan salah. Posisi/relasi depan-belakang eksplisit, prompt berdiri sendiri. Vertikal 9:16, ukuran subjek sama; foto lebih lebar → tambah plafon/lantai konsisten, jangan besarkan/ratakan orang, jangan tambah objek mencolok, foreground penting tetap. Hanya prompt, Inggris 350-450 kata, kalimat terakhir: Final image in vertical 9:16 format.
Catatan: untuk tokoh fiksi Nara pertahankan identitas referensi; untuk foto orang asli tak dikenal, jangan klaim identitas.
