extends CharacterBody2D

signal selesai_keluar

# =====================================
# PENGATURAN NPC
# =====================================

@export var kecepatan: float = 80.0
@export var kecepatan_teks: float = 0.04

@onready var anim = $AnimatedSprite2D
@onready var dialog = $Dialog
@onready var teks_dialog = $Dialog/Teks
@onready var collision = $CollisionShape2D

var daftar_tujuan: Array[Node2D] = []
var tujuan_sekarang: int = 0
var arah_terakhir: String = "bawah"

var barang_diminta: String = ""
var sudah_sampai: bool = false
var sudah_diterima: bool = false

# Status NPC keluar
var sedang_keluar: bool = false
var tujuan_keluar_sekarang: int = -1
var bel_keluar_sudah_bunyi = false

# =====================================
# DAFTAR REQUEST BARANG DAN CLUE
# =====================================

var daftar_request = [
	# MINUMAN
	{"barang": "Air Mineral", "clue": "Aku ingin minuman bening yang biasa diminum untuk menghilangkan dahaga."},
	{"barang": "Jus Buah", "clue": "Aku ingin minuman segar yang dibuat dari buah-buahan."},
	{"barang": "Kopi", "clue": "Aku ingin minuman yang aromanya khas dan rasanya agak pahit."},
	{"barang": "Susu", "clue": "Aku ingin minuman berwarna putih yang baik untuk tubuh."},
	{"barang": "Teh", "clue": "Aku ingin minuman yang dibuat dengan menyeduh daun."},

	# AYAM
	{"barang": "Ayam Cincang", "clue": "Aku ingin daging ayam yang sudah dipotong menjadi bagian-bagian kecil."},
	{"barang": "Ayam Fillet", "clue": "Aku ingin daging ayam tanpa tulang."},
	{"barang": "Ayam Utuh", "clue": "Aku ingin satu ekor ayam yang belum dipotong."},
	{"barang": "Paha Ayam", "clue": "Aku ingin bagian kaki dari seekor ayam."},
	{"barang": "Usus Ayam", "clue": "Aku ingin bagian organ dalam ayam yang berbentuk panjang."},

	# DAGING
	{"barang": "Daging Cincang", "clue": "Aku ingin daging yang sudah dicincang kecil-kecil."},
	{"barang": "Daging Potong", "clue": "Aku ingin daging yang sudah dipotong menjadi beberapa bagian."},
	{"barang": "Daging Utuh", "clue": "Aku ingin daging dalam bentuk besar yang belum dipotong."},
	{"barang": "Daging Slice", "clue": "Aku ingin daging yang diiris tipis-tipis."},
	{"barang": "Daging Kotak", "clue": "Aku ingin daging yang dipotong berbentuk dadu."},

	# SEAFOOD
	{"barang": "Bulu Babi", "clue": "Aku ingin hewan laut berbentuk bulat yang memiliki duri di tubuhnya."},
	{"barang": "Kerang", "clue": "Aku ingin hewan laut yang memiliki cangkang keras."},
	{"barang": "Salmon", "clue": "Aku ingin ikan yang dagingnya berwarna oranye."},
	{"barang": "Tuna", "clue": "Aku ingin ikan laut yang sering dijadikan bahan sushi."},
	{"barang": "Udang", "clue": "Aku ingin hewan laut kecil yang memiliki antena dan banyak kaki."},

	# ESKRIM
	{"barang": "Cone Eskrim", "clue": "Aku ingin es krim yang disajikan di dalam kerucut renyah."},
	{"barang": "Cup Eskrim", "clue": "Aku ingin es krim yang disajikan dalam wadah kecil."},
	{"barang": "Fruit Eskrim", "clue": "Aku ingin es krim dengan rasa buah."},
	{"barang": "Eskrim Roti", "clue": "Aku ingin es krim yang dibungkus dengan roti."},
	{"barang": "Stik Eskrim", "clue": "Aku ingin es krim yang bisa dipegang menggunakan stik."},

	# KOPITEH
	{"barang": "Biji Kopi\nHitam", "clue": "Aku ingin biji kopi berwarna gelap yang belum digiling."},
	{"barang": "Biji Kopi\nPutih", "clue": "Aku ingin biji kopi berwarna terang yang belum digiling."},
	{"barang": "Bubuk Kopi\nHitam", "clue": "Aku ingin kopi berwarna gelap yang sudah dihaluskan."},
	{"barang": "Bubuk Kopi\nPutih", "clue": "Aku ingin kopi berwarna terang dalam bentuk bubuk."},
	{"barang": "Teh Bubuk", "clue": "Aku ingin teh yang sudah berbentuk bubuk."},

	# MAKANAN POKOK
	{"barang": "Beras", "clue": "Aku ingin bahan makanan pokok yang dimasak menjadi nasi."},
	{"barang": "Gula", "clue": "Aku ingin bahan pemanis untuk minuman dan makanan."},
	{"barang": "Mie Instan", "clue": "Aku ingin makanan praktis yang bisa dimasak dengan air panas."},
	{"barang": "Minyak\nGoreng", "clue": "Aku membutuhkan cairan untuk menggoreng makanan."},
	{"barang": "Telur", "clue": "Aku ingin bahan makanan yang bisa digoreng atau direbus."},
	{"barang": "Tepung\nTerigu", "clue": "Aku ingin bahan berbentuk bubuk yang biasa digunakan untuk membuat roti."},

	# ALAT TULIS
	{"barang": "Penggaris", "clue": "Aku ingin alat untuk mengukur panjang dan membuat garis lurus."},
	{"barang": "Penghapus", "clue": "Aku ingin alat untuk menghilangkan tulisan pensil."},
	{"barang": "Bulpoin", "clue": "Aku ingin alat tulis yang menggunakan tinta."},
	{"barang": "Krayon", "clue": "Aku ingin alat untuk mewarnai gambar dengan bentuk seperti batang."},
	{"barang": "Pensil", "clue": "Aku ingin alat tulis yang bisa dihapus menggunakan penghapus."},

	# SAOS
	{"barang": "Bumbu Nasgor", "clue": "Aku ingin bumbu praktis untuk membuat nasi goreng."},
	{"barang": "Saos Sambel", "clue": "Aku ingin saus berwarna merah yang rasanya pedas."},
	{"barang": "Kecap Manis", "clue": "Aku ingin saus berwarna gelap dengan rasa manis."},
	{"barang": "Lada Hitam", "clue": "Aku ingin bumbu dapur yang rasanya pedas dan aromanya kuat."},
	{"barang": "Saos Tomat", "clue": "Aku ingin saus merah yang dibuat dari tomat."},

	# BUAH
	{"barang": "Apel", "clue": "Aku ingin buah yang bentuknya bulat dan memiliki biji di tengah."},
	{"barang": "Pisang", "clue": "Aku ingin buah berwarna kuning yang bentuknya memanjang."},
	{"barang": "Anggur", "clue": "Aku ingin buah kecil yang tumbuh bergerombol."},
	{"barang": "Jeruk", "clue": "Aku ingin buah yang rasanya segar dan kaya vitamin C."},
	{"barang": "Semangka", "clue": "Aku ingin buah besar dengan kulit hijau dan daging merah."},

	# MAINAN
	{"barang": "Boneka", "clue": "Aku ingin mainan berbentuk manusia atau hewan yang bisa dipeluk."},
	{"barang": "Mobil-\nMobilan", "clue": "Aku ingin mainan kendaraan kecil yang bisa dimainkan."},
	{"barang": "Bebek", "clue": "Aku ingin mainan berbentuk hewan berwarna kuning yang suka berenang."},
	{"barang": "Bola Mainan", "clue": "Aku ingin mainan berbentuk bulat yang bisa dilempar."},
	{"barang": "Balok Susun", "clue": "Aku ingin mainan berupa potongan-potongan yang bisa disusun."},

	# MAKANAN RINGAN
	{"barang": "Keripik", "clue": "Aku ingin camilan tipis yang renyah."},
	{"barang": "Coklat", "clue": "Aku ingin camilan manis yang dibuat dari kakao."},
	{"barang": "Popcorn", "clue": "Aku ingin camilan dari jagung yang mengembang."},
	{"barang": "Biskuit", "clue": "Aku ingin camilan kering yang renyah dan biasanya berbentuk pipih."},
	{"barang": "Permen", "clue": "Aku ingin makanan kecil yang rasanya manis."},

	# PERALATAN MANDI
	{"barang": "Handuk", "clue": "Aku ingin kain untuk mengeringkan tubuh setelah mandi."},
	{"barang": "Shampoo", "clue": "Aku ingin cairan untuk membersihkan rambut."},
	{"barang": "Sabun", "clue": "Aku ingin benda untuk membersihkan tubuh saat mandi."},
	{"barang": "Sikat Gigi", "clue": "Aku ingin alat untuk membersihkan gigi."},
	{"barang": "Pasta Gigi", "clue": "Aku ingin krim yang digunakan bersama sikat gigi."},

	# PERAWATAN DIRI
	{"barang": "Sisir", "clue": "Aku ingin alat untuk merapikan rambut."},
	{"barang": "Sabun Cuci\nMuka", "clue": "Aku ingin produk untuk membersihkan wajah."},
	{"barang": "Hand Body", "clue": "Aku ingin lotion untuk melembapkan kulit tubuh."},
	{"barang": "Kapas Wajah", "clue": "Aku ingin kapas kecil untuk membersihkan wajah."},
	{"barang": "Parfum", "clue": "Aku ingin cairan yang membuat tubuh beraroma wangi."},
	{"barang": "Deodorant", "clue": "Aku ingin produk untuk membantu mengurangi bau badan."},

	# PERLENGKAPAN BAYI
	{"barang": "Botol Susu", "clue": "Aku ingin wadah khusus untuk memberikan susu kepada bayi."},
	{"barang": "Popok Bayi", "clue": "Aku ingin perlengkapan yang digunakan bayi untuk menampung kotoran."},
	{"barang": "Empeng/ Dot", "clue": "Aku ingin perlengkapan bayi yang bisa diisap untuk menenangkan bayi."},
	{"barang": "Susu Formula", "clue": "Aku ingin susu khusus yang dibuat untuk kebutuhan bayi."},
	{"barang": "Minyak Telon", "clue": "Aku ingin minyak yang biasa dioleskan pada tubuh bayi."},
	{"barang": "Tissue Basah", "clue": "Aku ingin tisu yang lembap untuk membersihkan kulit."},
	{"barang": "Bedak Bayi", "clue": "Aku ingin bedak yang biasa digunakan untuk bayi."},

	# PRODUK KEBERSIHAN
	{"barang": "Hand Sanitizer", "clue": "Aku ingin cairan untuk membersihkan tangan tanpa air."},
	{"barang": "Pembersih\nToilet", "clue": "Aku ingin cairan khusus untuk membersihkan toilet."},
	{"barang": "Pembersih Kaca", "clue": "Aku ingin cairan untuk membersihkan permukaan kaca."},
	{"barang": "Spons", "clue": "Aku ingin alat berpori untuk mencuci piring."},
	{"barang": "Tissue", "clue": "Aku ingin lembaran kertas lembut untuk membersihkan sesuatu."},
	{"barang": "Sapu", "clue": "Aku ingin alat untuk membersihkan lantai dari debu dan kotoran."},
	{"barang": "Pel", "clue": "Aku ingin alat untuk membersihkan lantai menggunakan air."},
	{"barang": "Kemoceng", "clue": "Aku ingin alat berbulu untuk membersihkan debu."},

	# ROTI
	{"barang": "Croissant", "clue": "Aku ingin roti berbentuk bulan sabit dengan tekstur berlapis."},
	{"barang": "Slice Cake", "clue": "Aku ingin potongan kue yang biasanya disajikan sebagai makanan penutup."},
	{"barang": "Cupcake", "clue": "Aku ingin kue kecil yang disajikan dalam kertas cup."},
	{"barang": "Donut", "clue": "Aku ingin roti berbentuk bulat yang biasanya memiliki lubang di tengah."},
	{"barang": "Roti", "clue": "Aku ingin makanan berbahan tepung yang lembut dan mengenyangkan."},

	# SAYUR
	{"barang": "Wortel", "clue": "Aku ingin sayuran berwarna oranye yang bentuknya memanjang."},
	{"barang": "Pakcoy", "clue": "Aku ingin sayuran hijau yang memiliki batang berwarna putih."},
	{"barang": "Tomat", "clue": "Aku ingin buah yang sering digunakan sebagai sayuran dan berwarna merah."},
	{"barang": "Brokoli", "clue": "Aku ingin sayuran hijau yang bentuknya seperti pohon kecil."},
	{"barang": "Terong", "clue": "Aku ingin sayuran yang biasanya berwarna ungu dan bentuknya memanjang."}
]


# =====================================
# PERSIAPAN NPC
# =====================================

func _ready():
	get_parent().get_node("SFXBelMasuk").play()
	add_to_group("npc")

	var induk = get_parent()

	daftar_tujuan = [
		induk.get_node("TitikMasuk"),
		induk.get_node("TitikJalur1"),
		induk.get_node("TitikJalur2"),
		induk.get_node("TitikKasir")
	]

	# Reset kondisi setiap NPC baru
	tujuan_sekarang = 0
	sudah_sampai = false
	sudah_diterima = false
	sedang_keluar = false
	velocity = Vector2.ZERO

	dialog.visible = false
	anim.play("jalan_bawah")

	print("NPC siap berjalan!")
	print("Jumlah titik tujuan: ", daftar_tujuan.size())
	print("Target awal NPC: ", tujuan_sekarang)

func lanjut_ke_jalur_pertama():
	tujuan_sekarang = 1

# =====================================
# GERAKAN NPC
# =====================================

func _physics_process(_delta):

	# NPC sedang berjalan keluar
	if sedang_keluar:
		proses_keluar()
		return

	# NPC sudah sampai di depan kasir
	if tujuan_sekarang >= daftar_tujuan.size():
		velocity = Vector2.ZERO
		anim.play("diam_bawah")

		if not sudah_sampai:
			sudah_sampai = true
			pilih_barang_request()

		return

	# Mengambil posisi titik tujuan
	var tujuan = daftar_tujuan[tujuan_sekarang].global_position
	var selisih = tujuan - global_position
	print("NPC: ", name, " | Target: ", tujuan_sekarang)
	print("Posisi: ", global_position, " | Tujuan: ", tujuan, " | Jarak: ", selisih.length())

	# Jika sudah sampai di titik
	if selisih.length() <= 5.0:
		global_position = tujuan
		velocity = Vector2.ZERO
		tujuan_sekarang += 1
		return

	# Menggerakkan NPC
	var arah = selisih.normalized()
	velocity = arah * kecepatan
	move_and_slide()

	# Mengatur animasi berjalan
	if abs(arah.x) > abs(arah.y):
		arah_terakhir = "kanan" if arah.x > 0 else "kiri"
	else:
		arah_terakhir = "bawah" if arah.y > 0 else "atas"

	anim.play("jalan_" + arah_terakhir)


# =====================================
# MEMILIH BARANG REQUEST SECARA ACAK
# =====================================

func pilih_barang_request():

	var induk = get_parent()

	if not induk.has_meta("barang_sudah_diminta"):
		induk.set_meta("barang_sudah_diminta", [])

	var barang_terpakai = induk.get_meta("barang_sudah_diminta")
	var barang_tersedia = []

	for item in daftar_request:
		if not barang_terpakai.has(item["barang"]):
			barang_tersedia.append(item)

	var request: Dictionary

	if barang_tersedia.size() > 0:
		request = barang_tersedia.pick_random()

		barang_diminta = request["barang"]
		barang_terpakai.append(barang_diminta)

		induk.set_meta("barang_sudah_diminta", barang_terpakai)

	else:
		# Semua barang sudah pernah diminta, mulai acak ulang
		request = daftar_request.pick_random()

		barang_diminta = request["barang"]
		induk.set_meta("barang_sudah_diminta", [barang_diminta])

	print("NPC meminta: ", barang_diminta)

	dialog.visible = true
	teks_dialog.text = ""

	tampilkan_teks_bertahap(request["clue"])


# =====================================
# MENAMPILKAN CLUE SATU PER SATU
# =====================================

func tampilkan_teks_bertahap(teks: String):

	for i in range(teks.length()):

		if sudah_diterima:
			return

		teks_dialog.text += teks[i]
		
		if i % 3 == 0:
			$SFXNgomong.play()

		await get_tree().create_timer(kecepatan_teks).timeout
		
	$SFXNgomong.stop()


# =====================================
# MENERIMA BARANG DARI PLAYER
# =====================================


func terima_barang(nama_barang: String) -> bool:

	if not sudah_sampai or sudah_diterima:
		return false

	var coin_ui = get_parent().get_node_or_null("CanvasLayer")

	# Samakan format nama barang sebelum dibandingkan
	var nama_diberikan = nama_barang.replace("\n", " ").strip_edges().to_lower()
	var nama_diminta = barang_diminta.replace("\n", " ").strip_edges().to_lower()

	# Hilangkan spasi berulang jika ada
	nama_diberikan = " ".join(nama_diberikan.split(" ", false))
	nama_diminta = " ".join(nama_diminta.split(" ", false))

	print("Barang yang diminta NPC: [", nama_diminta, "]")
	print("Barang yang diberikan player: [", nama_diberikan, "]")

	if nama_diberikan == nama_diminta:

		sudah_diterima = true

		print("NPC PUAS! Barang benar: ", nama_barang)
		teks_dialog.text = "Terima kasih! Ini barang yang aku cari."

		if coin_ui != null:
			coin_ui.ubah_koin(20)

		mulai_keluar()
		return true

	else:
		print("NPC KECEWA! Barang salah: ", nama_barang)
		teks_dialog.text = "Yah, ini bukan barang yang aku minta."

		if coin_ui != null:
			coin_ui.ubah_koin(-10)

		mulai_keluar()
		return true




# =====================================
# NPC MULAI BERJALAN KELUAR
# =====================================

func mulai_keluar():
	await get_tree().create_timer(2.0).timeout

	dialog.hide()

	collision.set_deferred("disabled", true)

	sedang_keluar = true
	tujuan_keluar_sekarang = daftar_tujuan.size() - 2

	print("NPC mulai berjalan keluar!")


# =====================================
# PROSES RUTE KELUAR NPC
# =====================================



func proses_keluar():
	if tujuan_keluar_sekarang < 0:
		velocity = Vector2.ZERO
		print("NPC sudah melewati pintu!")
		selesai_keluar.emit()
		queue_free()
		return

	var tujuan = daftar_tujuan[tujuan_keluar_sekarang].global_position
	var selisih = tujuan - global_position

	if selisih.length() <= 5.0:
		global_position = tujuan
		velocity = Vector2.ZERO

		# Bel berbunyi saat sampai di TitikMasuk
		if tujuan_keluar_sekarang == 0 and not bel_keluar_sudah_bunyi:
			get_parent().get_node("SFXBelKeluar").play()
			bel_keluar_sudah_bunyi = true

		tujuan_keluar_sekarang -= 1
		return

	var arah = selisih.normalized()
	velocity = arah * kecepatan
	move_and_slide()

	if abs(arah.x) > abs(arah.y):
		arah_terakhir = "kanan" if arah.x > 0 else "kiri"
	else:
		arah_terakhir = "bawah" if arah.y > 0 else "atas"

	anim.play("jalan_" + arah_terakhir)
