---
name: realistic_portrait_video
description: Video potret super realistis dari gambar referensi tokoh + ide — konsistensi wajah/tokoh, kulit natural berpori anti-plastik, ekspresi mikro, gerakan alami anti-mekanis, rasa fotografi ponsel/UGC, transisi antaradegan mulus. Pakai saat user memberi foto tokoh (mis. Nara) dan ide/konsep, minta prompt video siap pakai atau generate video potret realistis, perbaiki wajah berubah/kulit terlalu halus/gerakan kaku/akting berlebihan, atau video ngomong langsung ke kamera gaya kreator HP.
---

# Realistic Portrait Video

Sintesis aman (tanpa menjalankan script repo, tanpa API key) dari 15 repo yang diaudit
2026-12-16: liangdabiao/realistic-portrait-video, xiaoan13joy/realistic-video-prompts,
AtlasCloudAI/awesome-seedance-2.5-prompts-skills, gutouy/seedance25-prompt-optimizer,
gbeyrouti/seedance-prompting-claude-skill, zhouwei713/facial-expression-prompting,
zhouwei713/seedance-prompt, uniqaiapp/awesome-ai-video-prompts,
refvid/awesome-reference-to-video-prompts, Evolink-AI/awesome-seedance-2.5-prompts
(clone timeout; retry 2026-12-16 halaman repo terbuka dan outline README terlihat —
kategori reference-driven, vlog selfie, potret natural, template terstruktur — tetapi
isi prompt-nya tidak berhasil diambil, jadi tidak ada teknik dari repo ini yang diklaim
masuk skill), cclank/lanshu-awesome-ai-video-kit,
LearnPrompt/awesome-seedance, vargHQ/skills, dylanpakd-cyber/lazyreel,
jnMetaCode/ai-shortfilm-prompts. Kompatibel generator bawaan Muse (image keyframe +
animate), bukan Seedance/Kling berbayar.

## Prinsip inti

1. **Wajah diserahkan ke gambar, teks hanya mengatur gerakan.** Model mengisi detail yang
   tidak ditulis dengan "rata-rata" pelatihannya — rata-rata itulah sumber rasa AI.
   Jangan mendeskripsikan ulang lima fitur wajah/tahi lalat/pori dari prompt orang lain;
   teks yang bertabrakan dengan foto justru memicu ganti wajah.
2. **Satu gambar satu tugas.** Foto tokoh = identitas. Foto produk = bentuk/warna produk.
   Foto latar = ruang/cahaya. Nyatakan peran tiap referensi secara eksplisit di prompt;
   jangan biarkan model menebak.
3. **Keyframe dulu, baru animasikan.** Buat gambar keyframe (tokoh + produk + framing),
   QC wajah & produk terhadap referensi, baru animate keyframe yang lolos. Generate video
   langsung cenderung close-up dan mendistorsi bentuk.
4. **Konsistensi dari referensi, bukan larangan.** Tulis keadaan konkret yang dipertahankan
   di segmen waktunya, bukan "dilarang ganti wajah" berulang.
5. **Negasi hanya untuk sumber/track/cacat produksi** (no music, no text overlay,
   no drift/deformation). Jangan negasi objek kasatmata ("no blur" → blur);
   tulis keadaan positifnya ("sharp, in focus, natural clarity").
6. **Satu klip satu perubahan utama.** Gerakan besar + tangan rumit + banyak orang =
   pecah segmen ≤10 detik atau turunkan kepadatan gerakan.

## Input → output

Input: gambar referensi tokoh + ide (boleh + foto produk/latar, durasi, dialog).
Output: prompt video siap pakai (satu blok copy-paste, bahasa Inggris untuk generator
bila lebih stabil, penjelasan di luar prompt Bahasa Indonesia), plus catatan asumsi,
plus QC checklist. Bila user minta generate, jalankan workflow keyframe di bawah.

Jangan menanyakan hal yang sudah jelas dari gambar. Info kurang: maksimal 2–3 pertanyaan
berdampak tinggi (aksi inti & titik akhir, durasi/rasio, ngomong atau tidak); user minta
cepat → pakai asumsi konservatif dan nyatakan di luar prompt.

## Paspor tokoh (character passport)

Sebelum prompt pertama untuk tokoh baru, tulis satu paragraf tetap, urutan tetap:
siapa (nama, usia angka, asal, peran) → tinggi/bentuk tubuh/postur → wajah atas ke bawah
→ kulit → rambut/hijab → pakaian luar ke dalam (warna, bahan, satu tanda pakai) → tangan.
Tempel kata-per-kata sama di setiap prompt segmen; jangan parafrase antar segmen.
Detail besar bertahan (kerah, hijab, rambut, bayangan mata); detail kecil/satu sisi
(tahi lalat kiri, rambut di belakang telinga kanan) sering hilang/tercermin — jangan
jadikan penopang identitas, dan verifikasi sisinya di QC.
Untuk tokoh berulang (Nara): paspor + foto referensi + keyframe yang sudah disetujui user
adalah jangkar; QC wajah terhadap ketiganya, bukan terhadap ingatan.

## Kulit realistis anti-plastik

Model cenderung ke "iklan poles": kulit tanpa pori, cahaya rata, set rapi, kamera terkunci.
Lawan dengan lapisan realisme konkret, pilih 3–5 untuk close-up, 1 baris untuk medium shot:

- natural human skin micro-texture, visible but subtle pores
- fine peach fuzz catching the side light
- slight natural unevenness in skin tone, faint expression lines, small asymmetries
- soft subsurface warmth at ears and nose edges
- restrained T-zone sheen, natural sebum, not oily, not matte-plastic
- unretouched, no beauty filter, no over-smoothing

Jangan menambah cacat yang tidak ada di foto referensi. Satu sumber cahaya utama;
tulis akibat optiknya di tiap bagian (dahi, batang hidung, pipi sisi cahaya, bawah dagu,
leher, tulang selangka), bukan cuma "soft window light". Bercak cahaya jendela tetap di
posisi ruangnya, berubah bentuk halus mengikuti napas/gerak tubuh, tidak ikut bergerak
bersama orang. Catchlight mata bergerak kecil mengikuti bola mata dan tertutup kelopak
saat berkedip. Putar kepala = sisi cahaya menerima lebih banyak cahaya, garis terang
hidung ikut bergeser; eksposur/suhu warna stabil sepanjang klip.

## Ekspresi mikro & akting tidak berlebihan

Rantai sebab, bukan label emosi: pemicu → tujuan → hambatan → strategi menahan →
pengenalan → perlawanan → kebocoran fisiologis → puncak → sisa emosi.
Mata menunjukkan perubahan dulu, lalu mulut/rahang, lalu napas, kepala, bahu, tangan, suara.
Geser antar saluran beberapa frame; jangan aktifkan seluruh wajah maksimal bersamaan.
Kontrol tiga nilai terpisah (tekanan batin 1–5, amplitudo ekspresi 1–5, kendali diri 1–5)
lalu terjemahkan jadi tindakan kasatmata; angka hanya catatan kontrol, bukan prompt.
Sebab + tanda fisik mengalahkan kata sifat ("menahan senyum karena malu: sudut mulut
naik-turun kecil, mata turun sebentar, napas pendek" > "tersenyum malu").

Mikro-performa per klip pilih 1–3 saja: napas menggerakkan bahu/dada sangat ringan,
kedip natural lalu mata fokus ulang ke objek jelas, perubahan halus rahang/sudut
mulut/alis, menelan, jeda pendek, tangan setengah terangkat lalu turun, ujung jari
mengencang/mengendur. Emosi kuat ditulis rantai tubuh: wajah → tegang leher-bahu →
napas → titik berat → pendaratan tangan.

## Gerakan alami anti-mekanis

- Urutan biomekanik berjenjang: mata memberi arah dulu → kepala menyusul terlambat
  0,17–0,29 detik → ujung rambut/hijab/aksesori menyusul 0,20–0,28 detik → setelah kepala
  berhenti, rambut/aksesori masih bergerak sisa 0,35–0,54 detik. Kembali pun berjenjang.
- Kedip tidak beraturan: interval bervariasi (mis. 1,96 / 1,33 / 1,92 / 2,00 detik),
  campur kedip pendek, kedip dangkal bercelah, pejam lambat. Hindari interval sama
  seperti metronom. Kedip ditulis anatomis: kelopak atas turun menutup bola mata,
  bukan tekstur bergeser di atas mata.
- Fisika lanjutan: rambut/kain longgar terlambat saat mulai/berhenti; kaki menapak nyata,
  berat berpindah tumit ke ujung kaki; mengangkat benda = pergelangan + jari + lengan
  bawah menanggung berat; kontak meja/pintu/cangkir/kain menimbulkan reaksi kecil.
- Aksi punya titik awal (postur, berat, tatapan, tangan, posisi ruang), perubahan kausal
  berurutan (hindari "bersamaan" berlebihan), dan titik akhir kasatmata yang bisa berhenti.
- Peristiwa tidak-sempurna secukupnya (anti-AI): fokus mencari sebentar, eksposur bergeser
  halus, helai rambut liar, gerakan kecil tak direncanakan — satu per segmen, tidak diulang
  jenisnya. Terlalu banyak cacat = terlihat dibuat-buat.

## Fotografi ponsel / UGC

Tentukan identitas sumber rekaman dulu: siapa merekam, pakai apa, era apa, untuk apa.
Untuk kreator HP masa kini: vertikal 9:16, rasa selfie/creator rumahan, ruangan
berpenghuni nyata bukan studio/katalog, cahaya jendela hangat natural, sedikit handheld
wajar, kemiringan satu tangan ringan, goyangan jalan yang tersisa setelah stabilisasi
elektronik, distorsi sudut lebar ringan kamera depan, oversharpening/HDR HP secukupnya.
Negasi penutup paket HP: no tripod-locked stability, no professional studio lighting,
no cinematic color grade. Satu gerakan kamera utama per klip, sebut kecepatan +
kestabilannya ("slow, stable push-in, no sudden motion") dan posisi akhirnya.
Dialog hanya di framing yang mulutnya terlihat (close/medium), bukan wide/punggung.

## Dialog & suara

- Dialog ditulis kata-per-kata di momen tokoh mengucapkannya, satu kali saja; jangan
  disalin ulang di bagian suara. Bagian suara menyatakan: suara sinkron, lip-sync pas,
  suara jelas.
- Panjang dialog adalah satu-satunya yang dihitung presisi: tempo affiliate padat
  ±42–45 kata / 15 detik untuk format user; umum ±2,5–3 kata/detik Bahasa Indonesia
  natural. Tidak muat → tambah durasi, pecah segmen, atau potong dialog.
  Lebih baik kurang kata daripada tidak selesai diucapkan.
- Suara hanya dari sumber kasatmata, ditulis sebagai hubungan sinkron ("saat cangkir
  menyentuh meja, bunyi keramik lembut tepat bersama gerakan tangan"), bukan daftar SFX.
  Tanpa musik kecuali diminta. Suara sintetis aneh (burung cit-cit loop, desis buatan)
  ditolak user — untuk kategori masak/pedesaan ikuti aturan skill realistic_cooking_video.

## Transisi antaradegan

- Multi-adegan dalam satu generate lebih menyatu daripada banyak klip lepas tanpa
  kendala lintas adegan; bila harus stitching, samakan paspor tokoh, pakaian, cahaya,
  lensa, dan latar antar segmen, dan buat sambungan terlihat seperti satu video utuh.
- Transisi termotivasi: foreground wipe (orang/benda lewat menutup lensa), perubahan
  cahaya, gerakan kamera fisik kontinu, atau match action (gerakan sama berlanjut).
  Long take/one-take: dilarang cut tersembunyi/lompat waktu tak dijelaskan.
- Tiap beat punya keadaan akhir fisik + emosional; segmen berikut mulai dari keadaan itu.
  Drift wajah/logo/kamera muncul setelah ±10 detik tanpa jangkar — perbaiki dengan
  struktur bertahap dan keyframe ulang, bukan deskripsi lebih panjang.
- First/last frame: nyatakan peran tiap jangkar, aksi kontinu di antaranya, tiba di
  frame akhir. Multi-keyframe: urutan dinyatakan, keadaan per frame, transisi kontinu.

## Struktur prompt siap pakai

Urutan yang dibaca model: subjek + aksi → setting → gaya/realisme → kamera → suara.
Label segmen waktu bila multi-beat (00:00–00:03 dst), tiap segmen: aksi subjek +
respons lingkungan + satu peristiwa tidak-sempurna. Akhiri dengan jangkar jiwa satu
kalimat (tangkap momen apa, seolah rekaman apa) yang konsisten dengan semua bagian.
Jangan minta model merender teks/logo terbaca; sisakan ruang dan tambahkan di editing
(hook teks affiliate ditambah di editing, bukan generator).

Contoh kerangka (ganti isi, pertahankan urutan):

```
[Paspor tokoh kata-per-kata]. Reference image 1 defines identity, face, hair/hijab and
outfit only; reference image 2 defines the product shape and colors only.
Waist-up medium shot, face about one third of frame, lived-in room, warm natural window
light from camera-left falling on forehead, nose bridge and near cheek, soft shadow
under chin. Natural skin micro-texture, subtle pores, slight tonal unevenness,
restrained T-zone sheen, unretouched, no beauty filter.
00:00–00:03 she looks into the lens and starts speaking immediately, right hand lightly
holding the hijab drape; one natural blink, gaze refocuses.
00:03–00:10 she talks energetically, eyes lead a glance right then left, head follows a
beat later, fabric settles after the movement; small head tilts, shoulders rise slightly
with breath. Dialogue: "<dialog kata-per-kata>"
00:10–00:15 she adjusts the bandana with her right hand, smiles at camera, ends still
and smiling. Handheld phone feel, slight natural sway, slow stable framing, no sudden
camera move. Synchronized native speech, exact lip-sync, clear voice, quiet room tone,
no background music, no text overlay, no captions, no drift, no deformation.
```

## QC sebelum kirim

Frame tiap 1 detik + awal/tengah/akhir untuk lip-sync:
- Wajah tetap tokoh referensi (bandingkan foto + keyframe disetujui), tidak jadi orang
  lain/lebih muda/polos; sisi detail kecil benar, tidak tercermin.
- Kulit berpori natural, tidak plastik/porselen/filter kecantikan; catchlight hidup.
- Kedip tidak beraturan dan anatomis; mata memimpin, kepala/kain menyusul berjenjang.
- Ekspresi bertahap per saluran, tidak semua maksimal bersamaan, tidak akting berlebihan.
- Tangan/jari normal, kontak fisik masuk akal, tidak ada artefak/warp.
- Produk (bila ada) bentuk/warna persis foto contoh sisi-ke-sisi.
- Framing sesuai janji (waist-up/full-body), rasa HP rumahan, bukan studio/katalog.
- Dialog selesai diucapkan, lip-sync pas awal-tengah-akhir, tidak ada ekor senyap panjang.
- Durasi tepat (ffprobe), tanpa teks/logo/watermark generator, sambungan tak terlihat.
Gagal QC = generate ulang segmen itu saja; jangan kirim cacat dan jangan klaim sempurna.
Kuota rolling 24 jam: produksi affiliate prioritas; kena limit = berhenti, laporkan jujur,
jangan retry beruntun.

## Batas jujur

Skill ini workflow prompt/QC, bukan mesin generate baru dan bukan kunci identitas
sempurna. Konsistensi wajah adalah aproksimasi generator; keyframe + paspor + QC
menaikkan peluang, bukan menjamin. Teknik Seedance/Kling spesifik platform (sintaks @,
mode m2v/first_last_frame, API key) tidak dipakai karena tidak terhubung; yang diambil
prinsipnya yang kompatibel generator bawaan.
