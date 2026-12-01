/* Seluruh teks edukasi dari Data_SIMB.pdf. Section website dirender dari objek ini. */
const content = {
    umum: {
        pengertian: 'Gunung api adalah lubang atau celah di kerak bumi tempat magma (batuan cair panas dari dalam bumi), gas, dan abu keluar ke permukaan. Material yang menumpuk selama ribuan tahun membentuk kerucut atau kubah yang kita kenal sebagai gunung.',
        fakta: [
            'Sekitar 127 gunung api aktif di Indonesia menurut PVMBG.',
            'Sekitar 13% gunung api aktif dunia ada di Indonesia.',
            'Indonesia berada di jalur Cincin Api Pasifik (Ring of Fire).'
        ],
        mengapa: {
            j: 'Mengapa Indonesia banyak gunung api?',
            t: 'Indonesia berada di pertemuan tiga lempeng besar: Indo-Australia, Eurasia, dan Pasifik. Lempeng Indo-Australia menunjam ke bawah lempeng Eurasia di sepanjang Sumatra, Jawa, Bali, hingga Nusa Tenggara. Di kedalaman tertentu batuan melebur menjadi magma dan naik membentuk deretan gunung api.'
        },
        tipe: [
            {
                j: 'Stratovolcano',
                t: 'Kerucut tinggi berlapis lava dan material piroklastik. Contoh: Merapi, Semeru, Agung, Kerinci.'
            },
            {
                j: 'Kaldera',
                t: 'Cekungan besar akibat letusan sangat dahsyat yang meruntuhkan puncak. Contoh: Tambora, Toba, Krakatau, Bromo-Tengger.'
            },
            {
                j: 'Kubah lava',
                t: 'Lava kental menumpuk di kawah dan bisa runtuh menjadi awan panas. Contoh: Merapi, Sinabung.'
            }
        ],
        penyebab: [
            {
                j: 'Magma naik',
                t: 'Magma yang lebih ringan dari batuan sekitarnya bergerak naik dan mengumpul di dapur magma dekat permukaan.'
            },
            {
                j: 'Gas terperangkap',
                t: 'Gas terlarut (uap air, CO2, SO2) membentuk gelembung saat magma naik. Makin kental magma, makin sulit gas lepas, sehingga tekanan menumpuk dan memicu letusan eksplosif.'
            },
            {
                j: 'Kontak dengan air',
                t: 'Magma bertemu air tanah atau air danau kawah, mendadak menguap, dan menghasilkan letusan freatik atau freatomagmatik yang sering datang tanpa banyak tanda.'
            },
            {
                j: 'Gempa dan guncangan',
                t: 'Pergerakan magma menimbulkan gempa vulkanik. Gempa tektonik besar juga dapat memengaruhi tekanan dan celah di jalur magma.'
            },
            {
                j: 'Runtuhnya kubah atau lereng',
                t: 'Kubah lava yang tidak stabil atau lereng yang longsor melepaskan tekanan tiba-tiba, seperti pada awan panas guguran.'
            }
        ],
        tanda: 'Peningkatan gempa vulkanik, tanah menggembung, suhu air dan kawah naik, gas belerang menyengat, hewan turun gunung, serta mata air mengering atau keruh. Tidak semua letusan memberi tanda yang jelas, jadi patuhi imbauan resmi.',
        bahaya: [
            {
                j: 'Awan panas',
                i: '<i class="bi bi-cloud-fog2"></i>',
                t: 'Campuran gas dan abu bersuhu ratusan derajat yang meluncur sangat cepat menuruni lereng. Bahaya paling mematikan.'
            },
            {
                j: 'Lahar',
                i: '<i class="bi bi-water"></i>',
                t: 'Aliran lumpur dan batu dari endapan abu yang terbawa hujan. Bisa terjadi berbulan-bulan hingga bertahun-tahun setelah letusan.'
            },
            {
                j: 'Lontaran material',
                i: '<i class="bi bi-fire"></i>',
                t: 'Batu pijar dan bom vulkanik terlempar dari kawah dan jatuh di sekitar puncak.'
            },
            {
                j: 'Hujan abu',
                i: '<i class="bi bi-cloud-haze2"></i>',
                t: 'Mengganggu pernapasan dan mata, merusak atap, mencemari air, dan menutup bandara serta jalan.'
            },
            {
                j: 'Gas beracun',
                i: '<i class="bi bi-wind"></i>',
                t: 'CO2 dan SO2 dapat menumpuk di cekungan atau lembah dan berbahaya bagi pendaki dan warga.'
            }
        ]
    },
    levels: [
        {
            n: 'Level I – Normal',
            w: 'Hijau',
            c: '#4caf50',
            arti: 'Aktivitas gunung berapi masih dalam kondisi normal dan belum menunjukkan peningkatan aktivitas yang signifikan.',
            aksi: 'Masyarakat dapat melakukan kegiatan sehari-hari dengan tetap memperhatikan informasi resmi.'
        },
        {
            n: 'Level II – Waspada',
            w: 'Kuning',
            c: '#ffd600',
            arti: 'Mulai terlihat peningkatan aktivitas gunung berapi, misalnya peningkatan gempa vulkanik atau perubahan kondisi kawah.',
            aksi: 'Masyarakat meningkatkan kewaspadaan dan menghindari area yang dilarang, terutama sekitar kawah.'
        },
        {
            n: 'Level III – Siaga',
            w: 'Oranye',
            c: '#FF6A00',
            arti: 'Aktivitas gunung meningkat semakin nyata dan potensi erupsi dapat mengancam kawasan di sekitar pusat erupsi.',
            aksi: 'Masyarakat meningkatkan kesiapsiagaan, menyiapkan kebutuhan evakuasi, dan mengikuti pembatasan aktivitas serta arahan petugas.'
        },
        {
            n: 'Level IV – Awas',
            w: 'Merah',
            c: '#e53935',
            arti: 'Aktivitas gunung meningkat sangat nyata atau telah terjadi erupsi yang mengancam permukiman di sekitarnya.',
            aksi: 'Masyarakat yang berada di wilayah evakuasi harus segera mengungsi sesuai rekomendasi dan perintah pemerintah daerah.'
        }
    ],
    levelCatatan: [
        'Status aktivitas ditentukan oleh PVMBG berdasarkan karakteristik masing-masing gunung.',
        'Warna hijau, kuning, oranye, dan merah merupakan penanda tingkat peringatan yang juga digunakan dalam standar umum peringatan dini bencana BNPB.',
        'Status Awas tidak berarti seluruh wilayah di sekitar gunung harus dievakuasi. Wilayah yang harus dikosongkan ditentukan berdasarkan peta kawasan rawan bencana dan rekomendasi resmi.',
        'Tindakan masyarakat tidak hanya bergantung pada status gunung, tetapi juga lokasi tempat tinggal dan jenis ancaman yang mungkin terjadi.'
    ],
    lapisan: {
        img: 'images/ilustrasi/lapisan.jpg',
        sumber: 'https://roboguru.ruangguru.com/question/jelaskan-proses-pembentukan-dan-bagian-bagian-gunung-api-_QU-KUN0CYGE',
        bagian: [
            {
                j: 'Kaldera',
                t: 'Kepundan yang sangat besar, luas, dan memiliki tebing yang curam. Kaldera terbentuk ketika gunung api meletus hebat sehingga puncak gunung api itu gugur ke dalam pipa kawah.'
            },
            {
                j: 'Kepundan',
                t: 'Tempat keluarnya magma, gas, atau cairan lainnya ke permukaan bumi.'
            },
            {
                j: 'Leleran lava',
                t: 'Lava yang mengalir dari lubang kawah sebagai akibat keluarnya magma ke permukaan bumi.'
            },
            {
                j: 'Pipa kepundan',
                t: 'Saluran keluarnya magma ke permukaan bumi.'
            },
            {
                j: 'Dapur magma',
                t: 'Ruang bawah tanah besar yang berisi batuan mencair yang berada di bawah permukaan kerak bumi.'
            },
            {
                j: 'Sill',
                t: 'Magma yang masuk di antara dua lapisan bahan sedimen dan membeku (intrusi datar).'
            },
            {
                j: 'Lakolit',
                t: 'Magma yang masuk di antara batuan sedimen dan menekan ke atas sehingga bagian di atasnya cembung dan bagian bawahnya datar.'
            },
            {
                j: 'Batolit',
                t: 'Magma yang menembus lapisan-lapisan batuan dan membeku di tengah jalan.'
            }
        ]
    },
    mitigasi: [
        {
            k: 'pra',
            j: 'Pra-Bencana (Sebelum Erupsi)',
            i: '<i class="bi bi-backpack2"></i>',
            img: 'images/ilustrasi/tas-siaga.jpg',
            item: [
                'Kenali Jalur Evakuasi: pahami peta Kawasan Rawan Bencana (KRB) dan tentukan lokasi pengungsian terdekat.',
                'Mengenali tanda-tanda erupsi: perhatikan suhu meningkat, mata air mengering, sering terjadi gempa vulkanik lokal, dan hewan turun gunung.',
                'Menyiapkan Tas Siaga Bencana (TSB): tas tahan air berisi kebutuhan darurat keluarga untuk minimal 3 hari.',
                'Isi tas: dokumen penting (KTP, Kartu Keluarga, ijazah, surat berharga dalam kantong plastik).',
                'Obat-obatan pribadi, kotak P3K, dan pakaian pengganti lengkap untuk 3 hari.',
                'Makanan siap saji, air minum, senter, dan baterai cadangan.',
                'Masker (minimal N95) dan kacamata pelindung (goggles) untuk antisipasi abu vulkanik, serta uang tunai secukupnya.'
            ]
        },
        {
            k: 'saat',
            j: 'Saat Terjadi Bencana (Erupsi)',
            i: '<i class="bi bi-exclamation-octagon-fill"></i>',
            img: 'images/ilustrasi/evakuasi.jpg',
            item: [
                'Segera evakuasi: jika ada perintah mengungsi dari pihak berwenang (BPBD/PVMBG), segera tinggalkan area bahaya menuju titik kumpul.',
                'Gunakan APD lengkap: masker dan kacamata pelindung untuk mencegah bahaya abu vulkanik pada saluran pernapasan dan mata.',
                'Gunakan pakaian panjang: baju lengan panjang dan celana panjang untuk melindungi kulit dari hujan abu hangat atau iritasi.',
                'Hindari lembah dan sungai: tetap di tempat tinggi dan jauh dari aliran sungai untuk menghindari lahar dingin dan awan panas (wedhus gembel).',
                'Tetap di dalam ruangan: jika terjebak di rumah, tutup semua pintu, jendela, dan celah dengan kain basah agar abu tidak masuk.'
            ]
        },
        {
            k: 'pasca',
            j: 'Pasca-Bencana (Setelah Erupsi)',
            i: '<i class="bi bi-houses"></i>',
            img: 'images/ilustrasi/pemulihan.jpg',
            item: [
                'Pantau informasi resmi: dengarkan pengumuman BPBD atau pemerintah daerah sebelum memutuskan kembali ke rumah.',
                'Bersihkan atap rumah: bersihkan endapan abu tebal segera setelah situasi aman agar bangunan tidak roboh.',
                'Gunakan masker saat membersihkan abu: siram abu dengan air terlebih dahulu sebelum disapu agar tidak beterbangan dan terhirup.',
                'Waspadai lahar susulan: tetap jauhi alur sungai yang berhulu di puncak gunung, terutama saat hujan deras.'
            ]
        }
    ],
    evakuasi: {
        kartun: [
            {
                i: '<i class="bi bi-phone-fill"></i>',
                j: 'Pantau informasi resmi',
                t: 'Ikuti status gunung lewat MAGMA Indonesia, BNPB, BPBD, dan pengumuman aparat desa. Abaikan kabar yang belum jelas sumbernya. Begitu status naik ke Waspada atau Siaga, mulailah bersiap.'
            },
            {
                i: '<i class="bi bi-backpack2"></i>',
                j: 'Siapkan tas siaga',
                t: 'Isi tas dengan dokumen penting, obat pribadi, air minum, makanan tahan lama, senter, radio, masker, dan pakaian. Letakkan di dekat pintu agar bisa dibawa dalam hitungan detik.'
            },
            {
                i: '<i class="bi bi-lungs"></i>',
                j: 'Lindungi diri dari abu',
                t: 'Pakai masker N95 atau kain basah berlapis, kacamata pelindung, baju lengan panjang, dan topi. Jangan memakai lensa kontak. Saat hujan abu, tutup sumber air dan makanan.'
            },
            {
                i: '<i class="bi bi-person-walking"></i>',
                j: 'Tinggalkan zona bahaya',
                t: 'Berangkat saat diperintahkan, jangan menunggu letusan. Gunakan jalur evakuasi resmi, jauhi lembah dan bantaran sungai karena lahar dan awan panas mengalir di sana. Utamakan lansia, anak, dan ibu hamil.'
            },
            {
                i: '<i class="bi bi-geo-alt-fill"></i>',
                j: 'Menuju titik kumpul dan pengungsian',
                t: 'Lapor ke petugas di titik kumpul agar terdata. Gunakan hanya lokasi pengungsian yang ditetapkan BPBD. Jaga keluarga tetap bersama dan catat nomor kontak untuk anggota yang terpisah.'
            },
            {
                i: '<i class="bi bi-check-circle-fill"></i>',
                j: 'Tunggu pengumuman aman',
                t: 'Tetap di pengungsian sampai PVMBG dan BPBD menyatakan aman dan status turun. Jangan kembali hanya untuk mengambil barang. Saat pulang, waspadai abu licin di atap, air tercemar, dan lahar susulan saat hujan.'
            }
        ],
        foto: [
            {
                j: 'Peringatan dini dan pemantauan',
                t: 'Petugas pos pengamatan memantau gempa dan deformasi gunung sepanjang waktu. Peringatan sampai ke warga lewat sirene, pengeras suara masjid, relawan, dan pesan singkat.'
            },
            {
                j: 'Berangkat dengan kendaraan evakuasi',
                t: 'Warga biasanya dijemput truk TNI/Polri, bus, atau kendaraan desa di titik jemput. Bawa barang secukupnya agar perjalanan cepat.'
            },
            {
                j: 'Bergerak di tengah hujan abu',
                t: 'Dalam abu tebal, jarak pandang pendek dan jalan licin. Pakai masker dan kacamata, kendarai kendaraan perlahan, dan ikuti arahan petugas.'
            },
            {
                j: 'Kelompok rentan didahulukan',
                t: 'Lansia, anak, ibu hamil, dan penyandang disabilitas butuh bantuan ekstra dan menjadi prioritas dibantu relawan dan tim medis.'
            },
            {
                j: 'Pendataan di posko',
                t: 'Setibanya di lokasi, setiap pengungsi didata, diberi tempat, dan dicek kesehatannya. Pendataan memudahkan pencarian anggota keluarga yang terpisah.'
            },
            {
                j: 'Hidup di pengungsian',
                t: 'Pengungsian menyediakan dapur umum, air bersih, layanan kesehatan, dan ruang aman untuk anak. Jaga kebersihan dan patuhi aturan bersama.'
            }
        ],
        tas: {
            'Dokumen dan uang': [
                'KTP, KK, akta, ijazah (fotokopi)',
                'Uang tunai dan kartu ATM',
                'Catatan nomor darurat'
            ],
            'Kesehatan': [
                'Masker N95 cadangan dan kacamata',
                'Obat pribadi dan P3K',
                'Perlengkapan bayi bila perlu'
            ],
            'Logistik': [
                'Air minum dan makanan siap saji',
                'Senter, baterai, radio, power bank',
                'Pakaian dan selimut'
            ]
        },
        kontak: [
            {
                n: 'Darurat',
                v: '112'
            },
            {
                n: 'BNPB',
                v: '117'
            },
            {
                n: 'Basarnas',
                v: '115'
            },
            {
                n: 'BPBD',
                v: 'Hubungi BPBD setempat'
            }
        ],
        kontakCatatan: 'Pantau status gunung di aplikasi MAGMA Indonesia.'
    },
    peringatan: {
        alur: [
            {
                j: 'Pemantauan aktivitas gunung berapi',
                s: 'Sensor, kamera, satelit, dan pengamatan petugas',
                t: 'Petugas mengamati perubahan aktivitas gunung berapi menggunakan berbagai peralatan secara berkelanjutan untuk mengetahui apakah gunung dalam kondisi normal atau meningkat.'
            },
            {
                j: 'Pengumpulan dan pengolahan data',
                s: 'Data aktivitas gunung dikirim dan dianalisis',
                t: 'Data dari berbagai alat dikumpulkan di pos pengamatan atau pusat pemantauan lalu diolah untuk melihat perubahan aktivitas.'
            },
            {
                j: 'Analisis dan penentuan status',
                s: 'PVMBG menilai perkembangan aktivitas vulkanik',
                t: 'Petugas ahli menganalisis data untuk mengetahui tingkat aktivitas dan potensi bahaya. Hasilnya menjadi dasar penentuan status serta rekomendasi wilayah yang perlu dihindari.'
            },
            {
                j: 'Penyampaian peringatan dini',
                s: 'Informasi dikirim kepada pemerintah dan masyarakat',
                t: 'Informasi disampaikan melalui aplikasi, website resmi, media sosial, radio, televisi, sirene, dan pemberitahuan petugas setempat.'
            },
            {
                j: 'Tindakan masyarakat dan pemerintah',
                s: 'Persiapan, perlindungan diri, dan evakuasi sesuai arahan',
                t: 'Masyarakat mengikuti rekomendasi. Jika ada perintah evakuasi, segera menuju tempat pengungsian melalui jalur yang ditentukan.'
            }
        ],
        alat: [
            {
                i: '<i class="bi bi-activity"></i>',
                j: 'Seismograf (seismometer)',
                t: 'Mendeteksi dan merekam getaran atau gempa di dalam gunung berapi. Peningkatan gempa vulkanik dapat menjadi tanda pergerakan magma.'
            },
            {
                i: '<i class="bi bi-crosshair"></i>',
                j: 'GPS dan tiltmeter',
                t: 'Mengukur perubahan bentuk permukaan gunung, seperti penggelembungan atau kemiringan tubuh gunung akibat tekanan magma.'
            },
            {
                i: '<i class="bi bi-moisture"></i>',
                j: 'Sensor gas vulkanik',
                t: 'Mengukur kandungan dan perubahan jumlah gas seperti sulfur dioksida (SO₂) dan karbon dioksida (CO₂).'
            },
            {
                i: '<i class="bi bi-camera-video"></i>',
                j: 'Kamera CCTV dan kamera termal',
                t: 'Memantau kawah, asap, lava, dan perubahan suhu. Kamera termal membantu mengidentifikasi kenaikan suhu.'
            },
            {
                i: '<i class="bi bi-globe-asia-australia"></i>',
                j: 'Satelit pengamatan',
                t: 'Memantau suhu, sebaran abu vulkanik, dan perubahan kondisi permukaan gunung dari jarak jauh.'
            },
            {
                i: '<i class="bi bi-cloud-sun"></i>',
                j: 'Radar cuaca dan pemantauan atmosfer',
                t: 'Membantu mengamati penyebaran abu vulkanik. Informasi angin membantu memperkirakan arah sebaran abu.'
            }
        ],
        alatCatatan: 'Tidak semua gunung berapi menggunakan seluruh peralatan tersebut. Jenis alat disesuaikan dengan karakteristik, tingkat aktivitas, dan kebutuhan pemantauan masing-masing gunung.',
        media: [
            {
                i: '<i class="bi bi-phone"></i>',
                j: 'Aplikasi dan website',
                t: 'Menyampaikan status gunung, laporan aktivitas, peta kawasan rawan bencana, dan rekomendasi keselamatan.'
            },
            {
                i: '<i class="bi bi-bell-fill"></i>',
                j: 'Sirene peringatan',
                t: 'Tanda bahaya melalui suara keras agar warga di kawasan terdampak segera memperhatikan peringatan.'
            },
            {
                i: '<i class="bi bi-broadcast"></i>',
                j: 'Radio dan televisi',
                t: 'Menyebarkan informasi resmi, termasuk kepada mereka yang tidak memiliki akses internet.'
            },
            {
                i: '<i class="bi bi-megaphone"></i>',
                j: 'Pengeras suara dan petugas lapangan',
                t: 'Petugas BPBD, pemerintah desa, dan relawan memberi tahu langsung tentang ancaman dan prosedur evakuasi.'
            },
            {
                i: '<i class="bi bi-chat-dots"></i>',
                j: 'Media sosial dan pesan singkat',
                t: 'Menyebarkan peringatan dan pembaruan kondisi gunung lewat kanal komunikasi resmi.'
            }
        ],
        mediaCatatan: 'Idealnya sistem tidak hanya mengandalkan satu media. Jika internet atau listrik terganggu, sirene, radio, dan petugas lapangan tetap dapat menyampaikan peringatan.',
        aplikasi: {
            n: 'MAGMA Indonesia',
            s: 'Multiplatform Application for Geohazard Mitigation and Assessment in Indonesia',
            t: 'Platform digital yang dikembangkan PVMBG, Badan Geologi, Kementerian ESDM untuk menyampaikan informasi kebencanaan geologi kepada masyarakat.',
            fitur: [
                'Informasi status aktivitas gunung berapi',
                'Laporan aktivitas gunung berapi (Volcanic Activity Report)',
                'Data pengamatan visual dan instrumental',
                'Peta lokasi gunung berapi dan kawasan rawan bencana',
                'Rekomendasi keselamatan bagi masyarakat dan pengunjung',
                'Pemantauan CCTV dan seismogram',
                'Informasi kebencanaan geologi lainnya'
            ],
            upd: 'Pada 22 Oktober 2026, Badan Geologi mengumumkan pembaruan MAGMA Indonesia dengan dukungan berbagai perangkat, integrasi API, dan standar Common Alert Protocol (CAP) untuk penyebaran peringatan yang lebih terintegrasi.',
            url: 'https://magma.esdm.go.id',
            lain: [
                'BPPTKG – informasi dan pemantauan aktivitas Gunung Merapi',
                'BNPB – informasi penanggulangan bencana nasional',
                'BPBD – informasi kebencanaan dan evakuasi di tingkat daerah'
            ]
        }
    },
    penanggulangan: [
        {
            i: '<i class="bi bi-broadcast-pin"></i>',
            j: 'Pemantauan aktivitas vulkanik terus-menerus',
            t: 'Memasang seismograf, GPS, dan sensor gas untuk mendeteksi peningkatan aktivitas magma. Data dipantau PVMBG sebagai dasar peringatan dini.'
        },
        {
            i: '<i class="bi bi-bell-fill"></i>',
            j: 'Pembangunan sistem peringatan dini',
            t: 'Menyebarkan status gunung (Normal, Waspada, Siaga, Awas) melalui sirene, radio, SMS, dan media sosial agar masyarakat segera bertindak.'
        },
        {
            i: '<i class="bi bi-pin-map"></i>',
            j: 'Penataan kawasan rawan bencana',
            t: 'Menetapkan Kawasan Rawan Bencana (KRB) I, II, dan III serta membatasi pembangunan permukiman di zona berbahaya.'
        },
        {
            i: '<i class="bi bi-bricks"></i>',
            j: 'Pembangunan sabo dam',
            t: 'Bendungan penahan lahar di sungai yang berhulu di gunung berapi, untuk mengurangi aliran lahar yang membawa batu dan pasir saat hujan setelah erupsi.'
        },
        {
            i: '<i class="bi bi-tree-fill"></i>',
            j: 'Reboisasi di lereng gunung',
            t: 'Menanam kembali vegetasi untuk mengurangi erosi dan membantu menahan material vulkanik agar tidak mudah terbawa air.'
        }
    ],
    referensi: [
        {
            n: 'Daftar gunung berapi di Indonesia (Wikipedia)',
            u: 'https://id.wikipedia.org/wiki/Daftar_gunung_berapi_di_Indonesia'
        },
        {
            n: 'MAGMA Indonesia (PVMBG)',
            u: 'https://magma.esdm.go.id'
        },
        {
            n: 'Smithsonian Global Volcanism Program',
            u: 'https://volcano.si.edu'
        },
        {
            n: 'BNPB',
            u: 'https://bnpb.go.id'
        },
        {
            n: 'Roboguru: bagian-bagian gunung api',
            u: 'https://roboguru.ruangguru.com/question/jelaskan-proses-pembentukan-dan-bagian-bagian-gunung-api-_QU-KUN0CYGE'
        }
    ],
};