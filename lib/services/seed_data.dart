import '../models/quest.dart';

class SeedData {
  SeedData._();

  static final List<Map<String, dynamic>> sahurFoods = [
    {
      'name': 'Nasi Goreng Telur',
      'category': 'sahur',
      'description':
          'Nasi goreng rumahan yang cepat dibuat saat dini hari, gurih, dan mengenyangkan untuk bekal puasa.',
      'ingredients': '2 piring nasi putih dingin\n'
          '2 butir telur ayam\n'
          '3 siung bawang merah, iris tipis\n'
          '2 siung bawang putih, cincang\n'
          '1 sdm kecap manis\n'
          '1/2 sdt garam dan 1/4 sdt merica\n'
          '2 sdm minyak goreng',
      'steps': 'Panaskan minyak goreng di wajan dengan api sedang.\n'
          'Tumis bawang merah dan bawang putih hingga harum.\n'
          'Geser bumbu, masukkan 1 telur lalu buat orak-arik; goreng 1 telur sisanya sebagai telur mata sapi.\n'
          'Masukkan nasi putih, kecap manis, garam, dan merica.\n'
          'Aduk cepat selama 4-5 menit hingga bumbu merata dan nasi panas.\n'
          'Sajikan hangat bersama telur mata sapi dan irisan timun.',
      'prep_time': 15,
      'image': 'assets/images/foods/sahur/nasi_goreng_telur.png',
      'difficulty': 'Mudah',
      'servings': 2,
      'estimated_cost': 'Rp12.000 - Rp18.000',
      'cooking_tips':
          'Gunakan nasi sisa semalam yang lebih pera agar tekstur nasi goreng tidak lembek.',
      'storage_info':
          'Paling nikmat disantap langsung selagi hangat saat sahur.',
      'tags': 'praktis,hemat,cepat,populer',
    },
    {
      'name': 'Oatmeal Pisang',
      'category': 'sahur',
      'description':
          'Menu sahur praktis tinggi serat dengan perpaduan manis alami pisang dan madu untuk energi tahan lama.',
      'ingredients': '6 sdm rolled oats\n'
          '250 ml susu cair rendah lemak atau susu almond\n'
          '1 buah pisang matang, iris\n'
          '1 sdm madu murni\n'
          '1/4 sdt kayu manis bubuk (opsional)\n'
          '1 sdm kacang sangrai cincang',
      'steps': 'Masukkan rolled oats dan susu ke dalam panci kecil.\n'
          'Masak dengan api kecil sambil diaduk selama 4-5 menit hingga mengental.\n'
          'Matikan api lalu tuang ke dalam mangkuk saji.\n'
          'Tata irisan pisang di atas oatmeal.\n'
          'Siram dengan madu dan taburi kayu manis serta kacang cincang.',
      'prep_time': 10,
      'image': 'assets/images/foods/sahur/oatmeal_pisang.png',
      'difficulty': 'Mudah',
      'servings': 1,
      'estimated_cost': 'Rp10.000 - Rp16.000',
      'cooking_tips':
          'Bisa direndam semalaman di kulkas (overnight oats) agar pagi tinggal dinikmati.',
      'storage_info': 'Simpan dalam wadah tertutup di kulkas maksimal 24 jam.',
      'tags': 'praktis,sehat,cepat,hemat',
    },
    {
      'name': 'Sup Ayam Sayur',
      'category': 'sahur',
      'description':
          'Sup bening hangat berisi potongan ayam dan sayuran segar yang ringan di perut dan membantu hidrasi.',
      'ingredients': '250 gram dada atau paha ayam fillet, potong dadu\n'
          '1 buah wortel, potong bulat\n'
          '1 buah kentang, potong dadu\n'
          '1 batang daun bawang dan seledri\n'
          '3 siung bawang putih, memarkan\n'
          '800 ml air bersih\n'
          '1 sdt garam, 1/2 sdt gula, dan 1/2 sdt lada putih',
      'steps': 'Didihkan air lalu rebus potongan ayam selama 5 menit dan buang buihnya.\n'
          'Tumis bawang putih memar dengan 1 sdt minyak hingga harum, lalu masukkan ke panci.\n'
          'Masukkan wortel dan kentang, masak selama 12 menit hingga empuk.\n'
          'Bumbui dengan garam, gula, dan lada putih lalu koreksi rasa.\n'
          'Masukkan irisan daun bawang dan seledri, masak 1 menit lalu angkat.',
      'prep_time': 30,
      'image': 'assets/images/foods/sahur/sup_ayam_sayur.png',
      'difficulty': 'Mudah',
      'servings': 3,
      'estimated_cost': 'Rp22.000 - Rp30.000',
      'cooking_tips':
          'Rebus ayam dengan api kecil agar kaldu tetap bening dan gurih alami.',
      'storage_info':
          'Dapat dimasak malam hari dan dipanaskan kembali dalam wadah tertutup di kulkas hingga 2 hari.',
      'tags': 'sehat,keluarga,berkuah',
    },
    {
      'name': 'Nasi Ayam Teriyaki',
      'category': 'sahur',
      'description':
          'Tumisan ayam fillet lembut berbalut saus teriyaki manis gurih yang cepat matang dan disukai keluarga.',
      'ingredients': '250 gram ayam fillet, potong kecil\n'
          '2 sdm saus teriyaki\n'
          '2 siung bawang putih, cincang halus\n'
          '1/2 buah bawang bombay, iris memanjang\n'
          '1 sdm kecap manis\n'
          '1 sdm minyak goreng\n'
          '2 porsi nasi putih hangat dan wijen secukupnya',
      'steps': 'Potong ayam menjadi bagian kecil agar cepat matang.\n'
          'Cincang bawang putih dan iris bawang bombay.\n'
          'Tumis bawang putih dan separuh bawang bombay hingga harum.\n'
          'Masukkan ayam lalu masak hingga berubah warna.\n'
          'Tambahkan saus teriyaki, kecap manis, dan sedikit air.\n'
          'Masak 5-7 menit hingga bumbu meresap dan mengental, masukkan sisa bombay.\n'
          'Sajikan di atas nasi hangat dengan taburan wijen.',
      'prep_time': 20,
      'image': 'assets/images/foods/sahur/nasi_ayam_teriyaki.png',
      'difficulty': 'Mudah',
      'servings': 2,
      'estimated_cost': 'Rp22.000 - Rp30.000',
      'cooking_tips':
          'Marinasi ayam dengan saus teriyaki 15 menit sebelumnya di kulkas agar bumbu lebih meresap.',
      'storage_info':
          'Ayam teriyaki yang sudah matang tahan 2 hari di kulkas dalam wadah kedap udara.',
      'tags': 'praktis,keluarga,populer,cepat',
    },
    {
      'name': 'Nasi Goreng Kampung',
      'category': 'sahur',
      'description':
          'Nasi goreng tradisional berbumbu bawang, cabai, dan terasi ringan dengan cita rasa autentik.',
      'ingredients': '2 piring nasi putih dingin\n'
          '4 siung bawang merah\n'
          '2 siung bawang putih\n'
          '2 buah cabai merah keriting\n'
          '1/2 sdt terasi bakar\n'
          '1 butir telur dan 50 gram ayam suwir\n'
          '1 sdt garam dan 2 sdm minyak goreng',
      'steps': 'Haluskan bawang merah, bawang putih, cabai merah, dan terasi.\n'
          'Tumis bumbu halus hingga matang dan harum.\n'
          'Masukkan telur dan ayam suwir, aduk hingga telur matang.\n'
          'Tambahkan nasi putih dan garam, besarkan api sedikit.\n'
          'Aduk rata selama 5 menit hingga berasap dan harum, lalu sajikan.',
      'prep_time': 18,
      'image': 'assets/images/foods/sahur/nasi_goreng_kampung.png',
      'difficulty': 'Mudah',
      'servings': 2,
      'estimated_cost': 'Rp14.000 - Rp20.000',
      'cooking_tips':
          'Gunakan bumbu halus yang dibuat malam hari agar waktu masak sahur lebih singkat.',
      'storage_info': 'Bumbu halus tahan 4 hari di kulkas dalam jar kaca.',
      'tags': 'praktis,hemat,cepat,tradisional',
    },
    {
      'name': 'Telur Balado',
      'category': 'sahur',
      'description':
          'Telur rebus goreng yang dibalut sambal balado merah gurih, ekonomis dan tahan disimpan.',
      'ingredients': '4 butir telur ayam, rebus dan kupas\n'
          '6 buah cabai merah keriting\n'
          '4 siung bawang merah\n'
          '2 siung bawang putih\n'
          '1 buah tomat merah kecil\n'
          '1/2 sdt garam, 1 sdt gula pasir, dan minyak secukupnya',
      'steps': 'Goreng telur rebus sebentar hingga berkulit tipis keemasan, tiriskan.\n'
          'Haluskan cabai merah, bawang merah, bawang putih, dan tomat.\n'
          'Tumis bumbu balado dengan 3 sdm minyak hingga tanak dan tidak langu.\n'
          'Bumbui dengan garam dan gula pasir, aduk rata.\n'
          'Masukkan telur, aduk perlahan agar sambal menyelimuti telur, lalu sajikan.',
      'prep_time': 20,
      'image': 'assets/images/foods/sahur/telur_balado.png',
      'difficulty': 'Mudah',
      'servings': 2,
      'estimated_cost': 'Rp12.000 - Rp16.000',
      'cooking_tips':
          'Tusuk ringan telur rebus dengan garpu sebelum digoreng agar tidak meletup.',
      'storage_info': 'Tahan 2-3 hari di kulkas dan mudah dihangatkan.',
      'tags': 'hemat,praktis,cepat,tradisional',
    },
    {
      'name': 'Tumis Buncis Ayam',
      'category': 'sahur',
      'description':
          'Perpaduan buncis renyah dan daging ayam cincang berbumbu saus tiram yang sehat dan cepat dimasak.',
      'ingredients': '150 gram buncis segar, iris serong\n'
          '150 gram daging ayam cincang\n'
          '3 siung bawang putih, cincang\n'
          '1 sdm saus tiram\n'
          '1/2 sdt kecap asin dan 1/4 sdt merica\n'
          '50 ml air dan 1 sdm minyak goreng',
      'steps': 'Tumis bawang putih hingga harum keemasan.\n'
          'Masukkan ayam cincang, aduk hingga berubah warna dan matang.\n'
          'Tambahkan irisan buncis, saus tiram, kecap asin, dan merica.\n'
          'Tuang sedikit air lalu masak cepat 3-4 menit agar buncis tetap renyah hijau.\n'
          'Angkat dan sajikan bersama nasi hangat.',
      'prep_time': 15,
      'image': 'assets/images/foods/sahur/tumis_buncis_ayam.png',
      'difficulty': 'Mudah',
      'servings': 2,
      'estimated_cost': 'Rp16.000 - Rp22.000',
      'cooking_tips':
          'Jangan memasak buncis terlalu lama agar teksturnya tetap renyah dan nutrisinya terjaga.',
      'storage_info': 'Konsumsi segera atau simpan maksimal 1 hari di kulkas.',
      'tags': 'sehat,praktis,cepat',
    },
    {
      'name': 'Nasi Uduk',
      'category': 'sahur',
      'description':
          'Nasi gurih dimasak dengan santan, serai, dan daun salam yang wangi, nikmat disantap bersama lauk sederhana.',
      'ingredients': '2 cup beras, cuci bersih\n'
          '65 ml santan instan ditambah air hingga takaran masak nasi biasa\n'
          '1 batang serai, memarkan\n'
          '2 lembar daun salam\n'
          '1/2 sdt garam\n'
          'Pelengkap: telur dadar iris, tempe goreng, dan bawang goreng',
      'steps': 'Masukkan beras ke dalam panci rice cooker.\n'
          'Tuang campuran santan dan air sesuai takaran rice cooker.\n'
          'Tambahkan serai memar, daun salam, dan garam lalu aduk rata.\n'
          'Nyalakan rice cooker dan masak hingga tombol berpindah ke warm.\n'
          'Aduk nasi agar uap merata, sajikan dengan lauk pelengkap dan bawang goreng.',
      'prep_time': 30,
      'image': 'assets/images/foods/sahur/nasi_uduk.png',
      'difficulty': 'Mudah',
      'servings': 4,
      'estimated_cost': 'Rp18.000 - Rp25.000',
      'cooking_tips':
          'Atur timer rice cooker sebelum tidur agar nasi uduk hangat tepat saat sahur.',
      'storage_info': 'Tahan di mode warm 6-8 jam atau kulkas 2 hari.',
      'tags': 'keluarga,tradisional,populer',
    },
    {
      'name': 'Ayam Kecap',
      'category': 'sahur',
      'description':
          'Potongan ayam berbumbu kecap manis, bawang bombay, dan sedikit jahe yang ramah di lambung saat sahur.',
      'ingredients': '300 gram ayam potong, bersihkan\n'
          '3 sdm kecap manis\n'
          '3 siung bawang putih, memarkan\n'
          '1/2 buah bawang bombay, iris\n'
          '1 cm jahe memar dan 150 ml air\n'
          '1/2 sdt garam dan 1/4 sdt merica\n'
          '2 sdm minyak goreng',
      'steps': 'Goreng ayam setengah matang lalu tiriskan.\n'
          'Tumis bawang putih, jahe, dan bawang bombay hingga harum.\n'
          'Masukkan ayam, kecap manis, garam, merica, dan air.\n'
          'Masak dengan api sedang hingga kuah menyusut dan mengental.\n'
          'Koreksi rasa lalu sajikan selagi hangat.',
      'prep_time': 25,
      'image': 'assets/images/foods/sahur/ayam_kecap.png',
      'difficulty': 'Mudah',
      'servings': 3,
      'estimated_cost': 'Rp22.000 - Rp30.000',
      'cooking_tips':
          'Tambahkan 1 sdm mentega di akhir memasak untuk aroma yang lebih kaya.',
      'storage_info': 'Tahan 2-3 hari di kulkas dalam wadah tertutup.',
      'tags': 'keluarga,populer,tradisional',
    },
    {
      'name': 'Ikan Panggang',
      'category': 'sahur',
      'description':
          'Ikan berbumbu kunyit dan jeruk nipis yang dipanggang di teflon, rendah minyak namun kaya protein.',
      'ingredients': '2 ekor ikan kembung atau nila bersih\n'
          '1 buah jeruk nipis\n'
          '2 siung bawang putih, haluskan\n'
          '1/2 sdt kunyit bubuk\n'
          '1/2 sdt ketumbar bubuk dan 1/2 sdt garam\n'
          '1 sdm minyak goreng atau margarin untuk olesan',
      'steps': 'Lumuri ikan dengan air jeruk nipis selama 10 menit lalu bilas.\n'
          'Baluri ikan dengan bawang putih halus, kunyit, ketumbar, dan garam.\n'
          'Panaskan teflon anti lengket yang diolesi tipis minyak.\n'
          'Panggang ikan 6-7 menit per sisi dengan api sedang hingga matang kecokelatan.\n'
          'Angkat dan sajikan dengan nasi hangat serta irisan tomat.',
      'prep_time': 25,
      'image': 'assets/images/foods/sahur/ikan_panggang.png',
      'difficulty': 'Mudah',
      'servings': 2,
      'estimated_cost': 'Rp20.000 - Rp28.000',
      'cooking_tips':
          'Sayat bagian badan ikan agar bumbu marinasi meresap sempurna.',
      'storage_info':
          'Ikan yang sudah dimarinasi dapat disimpan di kulkas sejak malam.',
      'tags': 'sehat,keluarga',
    },
    {
      'name': 'Tumis Kangkung Telur',
      'category': 'sahur',
      'description':
          'Tumis kangkung hijau dipadukan telur orak-arik untuk menu sahur kilat penuh serat dan protein.',
      'ingredients': '1 ikat kangkung segar, siangi\n'
          '2 butir telur ayam\n'
          '3 siung bawang merah, iris\n'
          '2 siung bawang putih, cincang\n'
          '1 sdm saus tiram dan 1/4 sdt garam\n'
          '2 sdm minyak goreng',
      'steps': 'Kocok lepas telur dengan sedikit garam.\n'
          'Panaskan 1 sdm minyak, buat telur orak-arik lalu sisihkan.\n'
          'Tumis bawang merah dan bawang putih dengan sisa minyak hingga wangi.\n'
          'Masukkan kangkung, saus tiram, dan garam, masak dengan api besar selama 2 menit.\n'
          'Masukkan kembali telur orak-arik, aduk rata sebentar lalu sajikan.',
      'prep_time': 12,
      'image': 'assets/images/foods/sahur/tumis_kangkung_telur.png',
      'difficulty': 'Mudah',
      'servings': 2,
      'estimated_cost': 'Rp10.000 - Rp15.000',
      'cooking_tips':
          'Gunakan api besar saat menumis kangkung agar warnanya tetap hijau cerah.',
      'storage_info': 'Sebaiknya langsung dihabiskan saat sahur.',
      'tags': 'hemat,cepat,praktis,sehat',
    },
    {
      'name': 'Nasi Tim Ayam',
      'category': 'sahur',
      'description':
          'Nasi kukus lembut dengan topping tumisan ayam jamur berbumbu kecap asin, nyaman untuk perut di pagi hari.',
      'ingredients': '200 gram dada ayam fillet, potong dadu kecil\n'
          '2 porsi nasi putih hangat\n'
          '2 siung bawang putih, cincang\n'
          '1 sdm kecap manis dan 1 sdm kecap asin\n'
          '1 sdm saus tiram dan 100 ml air kaldu\n'
          '1/2 sdt minyak wijen',
      'steps': 'Tumis bawang putih dengan sedikit minyak hingga harum.\n'
          'Masukkan ayam dadu, aduk hingga berubah warna.\n'
          'Tambahkan kecap manis, kecap asin, saus tiram, minyak wijen, dan air kaldu.\n'
          'Masak 6 menit hingga bumbu meresap dan agak menyusut.\n'
          'Tata tumisan ayam di dasar mangkuk tahan panas, padatkan nasi di atasnya.\n'
          'Kukus 10 menit lalu balikkan mangkuk di atas piring saji.',
      'prep_time': 25,
      'image': 'assets/images/foods/sahur/nasi_tim_ayam.png',
      'difficulty': 'Sedang',
      'servings': 2,
      'estimated_cost': 'Rp20.000 - Rp28.000',
      'cooking_tips':
          'Susun di mangkuk sejak malam dan kukus 10 menit saat sahur.',
      'storage_info': 'Tahan 1-2 hari di kulkas sebelum dikukus ulang.',
      'tags': 'sehat,keluarga',
    },
    {
      'name': 'Telur Dadar Sayur',
      'category': 'sahur',
      'description':
          'Telur dadar tebal berisi wortel parut, daun bawang, dan kol iris yang sangat hemat dan praktis.',
      'ingredients': '3 butir telur ayam\n'
          '1/2 buah wortel, parut halus\n'
          '2 lembar kol, iris tipis\n'
          '1 batang daun bawang, iris halus\n'
          '1/2 sdt garam dan 1/4 sdt merica\n'
          '2 sdm minyak goreng',
      'steps': 'Kocok telur bersama garam dan merica hingga berbusa ringan.\n'
          'Masukkan wortel parut, kol iris, dan daun bawang lalu aduk rata.\n'
          'Panaskan minyak di wajan anti lengket dengan api kecil.\n'
          'Tuang adonan telur, tutup wajan selama 3-4 menit agar bagian dalam matang.\n'
          'Balik perlahan dan masak 2 menit hingga kedua sisi kecokelatan.',
      'prep_time': 10,
      'image': 'assets/images/foods/sahur/telur_dadar_sayur.png',
      'difficulty': 'Mudah',
      'servings': 2,
      'estimated_cost': 'Rp10.000 - Rp14.000',
      'cooking_tips':
          'Gunakan api kecil agar telur tebal matang merata tanpa gosong.',
      'storage_info': 'Nikmat disantap hangat langsung setelah dimasak.',
      'tags': 'hemat,cepat,praktis,sehat',
    },
    {
      'name': 'Nasi Kuning',
      'category': 'sahur',
      'description':
          'Nasi harum kunyit dan santan yang dimasak praktis dengan rice cooker, cocok untuk sahur spesial keluarga.',
      'ingredients': '2 cup beras, cuci bersih\n'
          '65 ml santan instan dan air secukupnya\n'
          '1 sdt kunyit bubuk\n'
          '1 batang serai memar dan 2 lembar daun salam\n'
          '1/2 sdt garam\n'
          'Pelengkap: telur dadar iris dan abon atau tempe orek',
      'steps': 'Larutkan kunyit bubuk bersama santan, garam, dan air.\n'
          'Tuang ke dalam panci rice cooker berisi beras bersih.\n'
          'Masukkan serai dan daun salam lalu aduk rata.\n'
          'Masak di rice cooker hingga matang sempurna.\n'
          'Aduk nasi agar warna merata dan sajikan bersama lauk pelengkap.',
      'prep_time': 30,
      'image': 'assets/images/foods/sahur/nasi_kuning.png',
      'difficulty': 'Mudah',
      'servings': 4,
      'estimated_cost': 'Rp18.000 - Rp25.000',
      'cooking_tips':
          'Tambahkan 1/2 sdt perasan jeruk nipis agar warna kuning lebih cerah.',
      'storage_info': 'Tahan 1-2 hari di kulkas dan mudah dikukus kembali.',
      'tags': 'keluarga,tradisional',
    },
    {
      'name': 'Ayam Suwir Pedas',
      'category': 'sahur',
      'description':
          'Dada ayam suwir berbumbu cabai dan daun jeruk yang praktis dijadikan lauk stok sahur anak kos.',
      'ingredients': '250 gram dada ayam, rebus lalu suwir halus\n'
          '5 buah cabai merah keriting\n'
          '3 siung bawang merah dan 2 siung bawang putih\n'
          '3 lembar daun jeruk, buang tulangnya\n'
          '1/2 sdt garam, 1/2 sdt gula, dan 2 sdm minyak goreng',
      'steps': 'Haluskan cabai merah, bawang merah, dan bawang putih.\n'
          'Tumis bumbu halus bersama daun jeruk hingga harum dan matang.\n'
          'Masukkan ayam suwir, garam, dan gula pasir.\n'
          'Tambahkan 3 sdm air kaldu sisa rebusan ayam.\n'
          'Masak sambil diaduk hingga bumbu meresap dan agak kering.',
      'prep_time': 20,
      'image': 'assets/images/foods/sahur/ayam_suwir_pedas.png',
      'difficulty': 'Mudah',
      'servings': 3,
      'estimated_cost': 'Rp18.000 - Rp25.000',
      'cooking_tips':
          'Buat dalam jumlah agak banyak karena awet disimpan sebagai stok lauk sahur.',
      'storage_info': 'Tahan hingga 4 hari di kulkas dalam wadah kedap udara.',
      'tags': 'hemat,praktis,populer',
    },
    {
      'name': 'Tahu Tempe Bacem',
      'category': 'sahur',
      'description':
          'Tahu dan tempe ungkep gula merah ketumbar yang manis gurih, siap goreng cepat saat sahur.',
      'ingredients': '4 potong tempe dan 4 potong tahu putih\n'
          '50 gram gula merah, sisir\n'
          '2 sdm kecap manis\n'
          '3 siung bawang putih dan 4 siung bawang merah, haluskan\n'
          '1 sdt ketumbar sangrai dan 2 lembar daun salam\n'
          '400 ml air kelapa atau air biasa dan 1 sdt garam',
      'steps': 'Susun tahu dan tempe di dalam panci lebar.\n'
          'Masukkan bumbu halus, ketumbar, daun salam, gula merah, kecap, dan garam.\n'
          'Tuang air hingga tahu tempe terendam sebagian.\n'
          'Ungkep dengan api kecil hingga air menyusut dan bumbu meresap.\n'
          'Dinginkan untuk stok, lalu goreng sebentar sebelum disajikan saat sahur.',
      'prep_time': 25,
      'image': 'assets/images/foods/sahur/tahu_tempe_bacem.png',
      'difficulty': 'Mudah',
      'servings': 4,
      'estimated_cost': 'Rp12.000 - Rp18.000',
      'cooking_tips':
          'Goreng bacem sebentar saja dengan api kecil agar gula tidak cepat gosong.',
      'storage_info':
          'Bacem ungkep tahan 5 hari di kulkas dan siap digoreng kapan saja.',
      'tags': 'hemat,tradisional,keluarga',
    },
    {
      'name': 'Bubur Ayam',
      'category': 'sahur',
      'description':
          'Bubur nasi lembut dengan suwiran ayam, kaldu gurih, cakwe, dan kacang kedelai untuk sahur yang ringan.',
      'ingredients': '1 cup beras, cuci bersih\n'
          '1 liter air atau kaldu ayam\n'
          '150 gram dada ayam rebus, suwir\n'
          '1 lembar daun salam dan 1 sdt garam\n'
          'Pelengkap: kecap asin, daun bawang, bawang goreng, dan kerupuk',
      'steps': 'Masak beras bersama air kaldu, daun salam, dan garam.\n'
          'Aduk sesekali dengan api kecil hingga beras pecah dan menjadi bubur lembut.\n'
          'Tuang bubur ke dalam mangkuk saji.\n'
          'Tambahkan suwiran ayam, daun bawang, bawang goreng, dan sedikit kecap asin.\n'
          'Sajikan hangat bersama kerupuk.',
      'prep_time': 30,
      'image': 'assets/images/foods/sahur/bubur_ayam.png',
      'difficulty': 'Mudah',
      'servings': 3,
      'estimated_cost': 'Rp16.000 - Rp24.000',
      'cooking_tips':
          'Gunakan nasi putih sisa yang dimasak bersama kaldu agar bubur matang dalam 15 menit.',
      'storage_info': 'Tahan 1 hari di kulkas; tambahkan sedikit air saat dipanaskan.',
      'tags': 'sehat,keluarga,berkuah',
    },
    {
      'name': 'Nasi Ayam Lada Hitam',
      'category': 'sahur',
      'description':
          'Tumis ayam fillet dengan saus lada hitam hangat dan paprika yang menggugah selera makan sahur.',
      'ingredients': '250 gram dada ayam fillet, potong dadu\n'
          '1 sdm saus lada hitam\n'
          '1 sdm saus tiram dan 1 sdt kecap manis\n'
          '1/2 buah bawang bombay dan 1/2 paprika, iris\n'
          '2 siung bawang putih, cincang\n'
          '2 porsi nasi putih hangat',
      'steps': 'Tumis bawang putih hingga harum dengan 1 sdm minyak.\n'
          'Masukkan potongan ayam, masak hingga berubah warna.\n'
          'Tuang saus lada hitam, saus tiram, kecap manis, dan sedikit air.\n'
          'Masukkan bawang bombay dan paprika, aduk 3 menit hingga saus mengental.\n'
          'Sajikan hangat di atas nasi putih.',
      'prep_time': 18,
      'image': 'assets/images/foods/sahur/nasi_ayam_lada_hitam.png',
      'difficulty': 'Mudah',
      'servings': 2,
      'estimated_cost': 'Rp22.000 - Rp30.000',
      'cooking_tips':
          'Tambahkan 1/2 sdt tepung maizena larut jika ingin saus lebih mengilap.',
      'storage_info': 'Simpan di kulkas hingga 2 hari dalam wadah tertutup.',
      'tags': 'praktis,cepat,populer',
    },
    {
      'name': 'Sup Telur Jagung',
      'category': 'sahur',
      'description':
          'Sup hangat kuah kental ringan dengan manisnya jagung pipil dan serabut telur yang lembut.',
      'ingredients': '1 buah jagung manis, pipil\n'
          '2 butir telur ayam, kocok lepas\n'
          '700 ml kaldu ayam atau air\n'
          '2 siung bawang putih, cincang\n'
          '1 sdm tepung maizena larutkan dengan 2 sdm air\n'
          '1 batang daun bawang, 1 sdt garam, dan 1/2 sdt merica',
      'steps': 'Tumis bawang putih dengan sedikit minyak hingga harum.\n'
          'Tuang air kaldu dan masukkan jagung pipil, didihkan 8 menit.\n'
          'Tambahkan garam dan merica lalu masukkan larutan maizena sambil diaduk.\n'
          'Tuang kocokan telur perlahan sambil diaduk memutar agar membentuk serabut.\n'
          'Taburi daun bawang dan sajikan hangat.',
      'prep_time': 15,
      'image': 'assets/images/foods/sahur/sup_telur_jagung.png',
      'difficulty': 'Mudah',
      'servings': 3,
      'estimated_cost': 'Rp12.000 - Rp18.000',
      'cooking_tips':
          'Aduk kuah perlahan searah jarum jam saat menuang telur agar serabutnya halus.',
      'storage_info': 'Paling baik disantap segar selagi hangat.',
      'tags': 'hemat,cepat,sehat,berkuah',
    },
    {
      'name': 'Orak-Arik Telur Wortel',
      'category': 'sahur',
      'description':
          'Menu hemat anak kos super kilat berisi orak-arik telur, wortel, dan kol berbumbu sederhana.',
      'ingredients': '2 butir telur ayam\n'
          '1 buah wortel kecil, iris korek api\n'
          '50 gram kol, iris tipis\n'
          '2 siung bawang putih, cincang\n'
          '1/2 sdt garam, 1/4 sdt lada, dan 1/2 sdt kaldu bubuk\n'
          '2 sdm minyak goreng',
      'steps': 'Tumis bawang putih hingga harum lalu masukkan wortel dan kol.\n'
          'Tambahkan 2 sdm air dan masak 3 menit hingga sayuran layu.\n'
          'Geser sayuran ke pinggir wajan, masukkan telur dan buat orak-arik.\n'
          'Aduk rata bersama sayuran, bumbui garam, lada, dan kaldu bubuk.\n'
          'Masak 1 menit lalu sajikan dengan nasi hangat.',
      'prep_time': 10,
      'image': 'assets/images/foods/sahur/orak_arik_telur_wortel.png',
      'difficulty': 'Mudah',
      'servings': 2,
      'estimated_cost': 'Rp8.000 - Rp13.000',
      'cooking_tips':
          'Iris wortel tipis agar cepat empuk dalam hitungan menit.',
      'storage_info': 'Konsumsi langsung saat sahur agar tekstur tetap segar.',
      'tags': 'hemat,cepat,praktis,sehat',
    },
  ];

  static final List<Map<String, dynamic>> iftarFoods = [
    {
      'name': 'Ayam Bakar Madu',
      'category': 'iftar',
      'description':
          'Ayam bakar berbumbu rempah dengan olesan madu dan kecap yang menghasilkan karamelisasi manis gurih.',
      'ingredients': '500 gram paha atau dada ayam\n'
          '3 sdm madu murni\n'
          '2 sdm kecap manis\n'
          '4 siung bawang putih dan 5 siung bawang merah, haluskan\n'
          '1 sdt ketumbar, 1 cm jahe, dan 1 sdt garam\n'
          '200 ml air kelapa atau air biasa',
      'steps': 'Tumis bumbu halus hingga harum, masukkan ayam dan air.\n'
          'Tambahkan 1 sdm kecap manis dan garam, ungkep hingga empuk dan air menyusut.\n'
          'Campurkan madu dan sisa kecap manis sebagai bahan olesan.\n'
          'Bakar ayam di atas teflon atau panggangan sambil diolesi bumbu madu.\n'
          'Bolak-balik hingga permukaan kecokelatan mengilap, lalu sajikan.',
      'prep_time': 40,
      'image': 'assets/images/foods/iftar/ayam_bakar_madu.png',
      'difficulty': 'Sedang',
      'servings': 4,
      'estimated_cost': 'Rp32.000 - Rp45.000',
      'cooking_tips':
          'Oleskan campuran madu menjelang akhir pembakaran agar tidak cepat gosong.',
      'storage_info':
          'Ayam ungkep dapat disimpan 3 hari di kulkas sebelum dibakar.',
      'tags': 'keluarga,populer,spesial',
    },
    {
      'name': 'Soto Ayam',
      'category': 'iftar',
      'description':
          'Hidangan berkuah kuning harum serai dan daun jeruk lengkap dengan bihun, kol, dan telur rebus.',
      'ingredients': '500 gram ayam kampung atau broiler\n'
          '1 liter air\n'
          '5 siung bawang merah, 3 siung bawang putih, 2 cm kunyit, 2 butir kemiri\n'
          '1 batang serai, 3 lembar daun jeruk, 2 lembar daun salam\n'
          'Pelengkap: bihun seduh, kol iris, telur rebus, dan jeruk nipis',
      'steps': 'Haluskan bawang merah, bawang putih, kunyit, dan kemiri lalu tumis bersama serai dan daun aromatik.\n'
          'Didihkan air, masukkan ayam dan bumbu tumis, masak 25 menit.\n'
          'Angkat ayam, goreng sebentar lalu suwir-suwir.\n'
          'Bumbui kuah dengan garam dan gula, koreksi rasa.\n'
          'Tata bihun, kol, ayam suwir, dan telur di mangkuk lalu siram kuah panas.',
      'prep_time': 35,
      'image': 'assets/images/foods/iftar/soto_ayam.png',
      'difficulty': 'Sedang',
      'servings': 4,
      'estimated_cost': 'Rp30.000 - Rp42.000',
      'cooking_tips':
          'Sangrai kemiri dan kunyit sebelum dihaluskan agar kuah soto lebih harum dan tidak langu.',
      'storage_info':
          'Pisahkan kuah dan isian saat disimpan di kulkas agar bihun tidak mengembang.',
      'tags': 'tradisional,keluarga,berkuah,populer',
    },
    {
      'name': 'Capcay Kuah',
      'category': 'iftar',
      'description':
          'Tumisan aneka sayuran segar, bakso, dan udang dalam kuah kental gurih yang menyegarkan untuk berbuka.',
      'ingredients': '1 buah wortel, iris serong\n'
          '100 gram brokoli dan sawi hijau, potong\n'
          '5 butir bakso sapi, iris\n'
          '3 siung bawang putih, geprek\n'
          '1 sdm saus tiram dan 1 sdt kecap asin\n'
          '250 ml air dan 1 sdt maizena larut',
      'steps': 'Tumis bawang putih hingga harum keemasan.\n'
          'Masukkan bakso dan wortel, aduk 2 menit.\n'
          'Tambahkan air, saus tiram, kecap asin, garam, dan merica.\n'
          'Masukkan brokoli dan sawi hijau, masak 3 menit.\n'
          'Tuang larutan maizena sambil diaduk hingga kuah sedikit mengental.',
      'prep_time': 20,
      'image': 'assets/images/foods/iftar/capcay_kuah.png',
      'difficulty': 'Mudah',
      'servings': 3,
      'estimated_cost': 'Rp18.000 - Rp25.000',
      'cooking_tips':
          'Masukkan sayuran yang keras terlebih dahulu seperti wortel baru disusul sayuran daun.',
      'storage_info': 'Nikmati hangat agar sayuran tetap renyah dan segar.',
      'tags': 'sehat,cepat,praktis,berkuah',
    },
    {
      'name': 'Rendang',
      'category': 'iftar',
      'description':
          'Olahan daging sapi khas Minang yang dimasak perlahan bersama santan dan rempah hingga kering dan kaya rasa.',
      'ingredients': '500 gram daging sapi sandung lamur, potong dadu besar\n'
          '500 ml santan kental dan 500 ml santan encer\n'
          '8 siung bawang merah, 4 siung bawang putih, 8 cabai merah keriting\n'
          '2 cm jahe, 3 cm lengkuas, 1 batang serai, 3 lembar daun jeruk, 1 lembar daun kunyit\n'
          '1 sdt ketumbar dan garam secukupnya',
      'steps': 'Haluskan bawang merah, bawang putih, cabai, jahe, dan ketumbar.\n'
          'Didihkan santan encer bersama bumbu halus, serai, lengkuas, dan daun aromatik.\n'
          'Masukkan potongan daging sapi dan masak dengan api sedang.\n'
          'Setelah santan menyusut separuh, tuang santan kental dan kecilkan api.\n'
          'Masak sambil sesekali diaduk selama 1,5-2 jam hingga bumbu mengering cokelat pekat.',
      'prep_time': 120,
      'image': 'assets/images/foods/iftar/rendang.png',
      'difficulty': 'Cukup Rumit',
      'servings': 6,
      'estimated_cost': 'Rp75.000 - Rp95.000',
      'cooking_tips':
          'Gunakan api kecil saat santan mulai berminyak agar rendang matang merata dan tidak gosong.',
      'storage_info':
          'Tahan hingga 1 minggu di kulkas atau 1 bulan di freezer.',
      'tags': 'tradisional,spesial,keluarga,populer',
    },
    {
      'name': 'Soto Betawi',
      'category': 'iftar',
      'description':
          'Soto khas Jakarta berkuah santan susu yang gurih dan lembut dengan daging sapi serta emping renyah.',
      'ingredients': '400 gram daging sapi, rebus hingga empuk dan potong dadu\n'
          '200 ml santan dan 200 ml susu cair\n'
          '500 ml air kaldu daging\n'
          '6 bawang merah, 3 bawang putih, 3 kemiri, 1/2 sdt jintan\n'
          '2 batang serai, 3 daun salam, 2 cengkeh, 2 cm kayu manis\n'
          'Pelengkap: kentang goreng dadu, tomat, daun bawang, dan emping',
      'steps': 'Tumis bumbu halus bersama serai, daun salam, cengkeh, dan kayu manis hingga harum.\n'
          'Masukkan bumbu ke dalam panci berisi air kaldu dan daging sapi.\n'
          'Tuang santan dan susu cair sambil diaduk perlahan agar santan tidak pecah.\n'
          'Bumbui dengan garam dan gula secukupnya.\n'
          'Sajikan di mangkuk bersama kentang goreng, irisan tomat, dan emping.',
      'prep_time': 50,
      'image': 'assets/images/foods/iftar/soto_betawi.png',
      'difficulty': 'Sedang',
      'servings': 4,
      'estimated_cost': 'Rp55.000 - Rp75.000',
      'cooking_tips':
          'Aduk perlahan setelah santan dan susu masuk agar kuah tetap mulus dan tidak pecah.',
      'storage_info': 'Simpan kuah di kulkas maksimal 2 hari.',
      'tags': 'tradisional,spesial,keluarga,berkuah',
    },
    {
      'name': 'Rawon',
      'category': 'iftar',
      'description':
          'Sup daging sapi berkuah hitam khas Jawa Timur dari kluwek aromatik, disajikan dengan tauge pendek dan telur asin.',
      'ingredients': '400 gram daging sapi has atau sandung lamur\n'
          '3 buah kluwek tua, ambil isinya dan rendam air panas\n'
          '6 bawang merah, 3 bawang putih, 2 cm kunyit, 1 sdt ketumbar\n'
          '2 batang serai, 4 lembar daun jeruk, 2 cm lengkuas\n'
          '1 liter air kaldu dan pelengkap tauge pendek serta telur asin',
      'steps': 'Haluskan daging kluwek bersama bawang merah, bawang putih, kunyit, dan ketumbar.\n'
          'Tumis bumbu halus bersama serai, lengkuas, dan daun jeruk hingga harum matang.\n'
          'Rebus daging sapi hingga empuk lalu potong dadu.\n'
          'Masukkan tumisan bumbu ke dalam rebusan daging dan masak 20 menit hingga kuah meresap.\n'
          'Sajikan panas bersama nasi, tauge pendek, dan telur asin.',
      'prep_time': 55,
      'image': 'assets/images/foods/iftar/rawon.png',
      'difficulty': 'Sedang',
      'servings': 4,
      'estimated_cost': 'Rp55.000 - Rp70.000',
      'cooking_tips':
          'Cicipi isi kluwek terlebih dahulu untuk memastikan rasanya tidak pahit.',
      'storage_info':
          'Rawon justru terasa makin sedap keesokan harinya bila disimpan di kulkas.',
      'tags': 'tradisional,spesial,berkuah',
    },
    {
      'name': 'Bakso',
      'category': 'iftar',
      'description':
          'Semangkuk bakso sapi kenyal dengan kuah kaldu gurih hangat, mie kuning, dan sayuran sawi.',
      'ingredients': '15 butir bakso sapi siap pakai atau buatan sendiri\n'
          '1 liter air kaldu tulang atau daging\n'
          '4 siung bawang putih, goreng lalu haluskan\n'
          '1/2 sdt merica bubuk dan 1 sdt garam\n'
          'Mie kuning, bihun, sawi hijau, dan bawang goreng secukupnya',
      'steps': 'Didihkan air kaldu dalam panci.\n'
          'Tumis bawang putih halus hingga harum dan masukkan ke dalam kuah.\n'
          'Tambahkan garam dan merica bubuk, koreksi rasa.\n'
          'Masukkan bakso sapi dan masak hingga mengapung matang.\n'
          'Tata mie dan sawi rebus di mangkuk, siram kuah panas dan taburi bawang goreng.',
      'prep_time': 20,
      'image': 'assets/images/foods/iftar/bakso.png',
      'difficulty': 'Mudah',
      'servings': 3,
      'estimated_cost': 'Rp25.000 - Rp35.000',
      'cooking_tips':
          'Tambahkan sedikit lemak atau tetelan sapi ke rebusan kuah agar rasa kaldu makin autentik.',
      'storage_info': 'Simpan bakso dan kuah terpisah di kulkas hingga 3 hari.',
      'tags': 'praktis,populer,cepat,berkuah',
    },
    {
      'name': 'Mie Ayam',
      'category': 'iftar',
      'description':
          'Mie kenyal berbalut minyak bawang dengan topping tumisan ayam kecap manis dan sawi hijau.',
      'ingredients': '3 porsi mie telur basah atau kering\n'
          '250 gram ayam fillet, potong dadu kecil\n'
          '3 siung bawang putih, 3 sdm kecap manis, 1 sdm saus tiram\n'
          '2 sdm minyak bawang (minyak bekas goreng kulit/bawang putih)\n'
          '1 ikat sawi hijau dan daun bawang iris',
      'steps': 'Tumis bawang putih, masukkan ayam, kecap manis, saus tiram, dan sedikit air hingga bumbu meresap.\n'
          'Rebus mie dan sawi hijau hingga matang lalu tiriskan.\n'
          'Siapkan mangkuk, beri 1 sdm minyak bawang dan 1/2 sdt kecap asin.\n'
          'Masukkan mie, aduk rata dengan minyak bumbu.\n'
          'Beri topping ayam kecap, sawi, dan daun bawang.',
      'prep_time': 25,
      'image': 'assets/images/foods/iftar/mie_ayam.png',
      'difficulty': 'Mudah',
      'servings': 3,
      'estimated_cost': 'Rp22.000 - Rp30.000',
      'cooking_tips':
          'Gunakan minyak bawang dari kulit ayam yang digoreng pelan agar aroma mie ayam sangat sedap.',
      'storage_info': 'Topping ayam kecap tahan 3 hari di kulkas.',
      'tags': 'populer,keluarga,hemat',
    },
    {
      'name': 'Nasi Liwet',
      'category': 'iftar',
      'description':
          'Nasi gurih wangi teri medan, serai, dan daun salam khas Sunda yang nikmat disantap ramai-ramai saat buka.',
      'ingredients': '3 cup beras, cuci bersih\n'
          '50 gram teri medan, goreng kering\n'
          '5 siung bawang merah, 3 siung bawang putih, iris dan tumis\n'
          '2 batang serai, 3 lembar daun salam, 5 cabai rawit utuh\n'
          '1/2 sdt garam dan air secukupnya',
      'steps': 'Tumis bawang merah, bawang putih, serai, dan daun salam hingga harum.\n'
          'Masukkan beras ke rice cooker bersama tumisan bumbu, garam, dan air.\n'
          'Tambahkan separuh teri goreng dan cabai rawit utuh di atasnya.\n'
          'Masak hingga matang lalu aduk perlahan.\n'
          'Sajikan hangat dengan taburan sisa teri medan dan lauk pendamping.',
      'prep_time': 35,
      'image': 'assets/images/foods/iftar/nasi_liwet.png',
      'difficulty': 'Mudah',
      'servings': 5,
      'estimated_cost': 'Rp25.000 - Rp35.000',
      'cooking_tips':
          'Sisakan separuh teri untuk ditabur saat disajikan agar tetap renyah.',
      'storage_info': 'Tahan 1-2 hari di kulkas.',
      'tags': 'keluarga,tradisional,spesial',
    },
    {
      'name': 'Ayam Geprek',
      'category': 'iftar',
      'description':
          'Ayam goreng tepung renyah yang digeprek bersama sambal bawang pedas gurih, favorit semua kalangan.',
      'ingredients': '4 potong ayam\n'
          '150 gram tepung bumbu serbaguna\n'
          '10 buah cabai rawit merah\n'
          '4 siung bawang putih\n'
          '1/2 sdt garam dan 3 sdm minyak panas\n'
          'Nasi putih hangat dan lalapan timun',
      'steps': 'Balur ayam dengan adonan basah lalu tepung kering sambil dicubit.\n'
          'Goreng dalam minyak panas hingga keemasan dan renyah, tiriskan.\n'
          'Ulek kasar cabai rawit, bawang putih, dan garam di cobek.\n'
          'Siram sambal dengan 3 sdm minyak goreng panas.\n'
          'Letakkan ayam crispy di atas cobek lalu geprek perlahan hingga sambal merata.',
      'prep_time': 30,
      'image': 'assets/images/foods/iftar/ayam_geprek.png',
      'difficulty': 'Mudah',
      'servings': 4,
      'estimated_cost': 'Rp28.000 - Rp38.000',
      'cooking_tips':
          'Atur jumlah cabai sesuai toleransi perut saat berbuka puasa.',
      'storage_info': 'Sajikan segera agar ayam tetap renyah.',
      'tags': 'populer,hemat,praktis',
    },
    {
      'name': 'Ikan Bakar',
      'category': 'iftar',
      'description':
          'Ikan gurame atau nila bakar berbumbu kecap jeruk limau dengan sambal dabu-dabu segar.',
      'ingredients': '2 ekor ikan nila atau 1 ekor ikan gurame besar\n'
          '3 sdm kecap manis dan 1 sdm margarin cair\n'
          '4 bawang merah, 3 bawang putih, 2 cm kunyit, 1 sdt ketumbar\n'
          '1 buah jeruk limau atau nipis\n'
          'Pelengkap: sambal kecap atau sambal dabu-dabu',
      'steps': 'Bersihkan ikan, kerat kedua sisinya, dan lumuri air jeruk nipis.\n'
          'Tumis bumbu halus hingga harum lalu campur dengan kecap manis dan margarin.\n'
          'Oleskan bumbu ke seluruh permukaan ikan dan diamkan 15 menit.\n'
          'Bakar ikan di atas panggangan atau teflon sambil sesekali diolesi sisa bumbu.\n'
          'Sajikan dengan perasan jeruk limau dan sambal segar.',
      'prep_time': 35,
      'image': 'assets/images/foods/iftar/ikan_bakar.png',
      'difficulty': 'Sedang',
      'servings': 3,
      'estimated_cost': 'Rp35.000 - Rp50.000',
      'cooking_tips':
          'Alasi teflon dengan daun pisang agar ikan tidak lengket dan beraroma sedap.',
      'storage_info': 'Paling nikmat disantap hangat langsung setelah dibakar.',
      'tags': 'keluarga,spesial,sehat',
    },
    {
      'name': 'Sop Iga',
      'category': 'iftar',
      'description':
          'Sup iga sapi empuk dengan kuah kaldu bening beraroma pala dan cengkeh yang menghangatkan tubuh.',
      'ingredients': '500 gram iga sapi, potong\n'
          '1,2 liter air bersih\n'
          '2 buah wortel dan 2 buah kentang, potong\n'
          '4 bawang putih memar, 1/4 biji pala, 3 butir cengkeh, 2 cm kayu manis\n'
          '1 batang daun bawang, seledri, garam, dan merica',
      'steps': 'Rebus iga sapi selama 10 menit, buang air pertama lalu rebus ulang dengan 1,2 liter air.\n'
          'Masukkan bawang putih, pala, cengkeh, dan kayu manis, masak 45 menit hingga empuk.\n'
          'Masukkan wortel dan kentang, lanjut masak 12 menit.\n'
          'Bumbui dengan garam dan merica.\n'
          'Taburi daun bawang, seledri, dan bawang goreng sebelum disajikan.',
      'prep_time': 65,
      'image': 'assets/images/foods/iftar/sop_iga.png',
      'difficulty': 'Sedang',
      'servings': 4,
      'estimated_cost': 'Rp60.000 - Rp80.000',
      'cooking_tips':
          'Gunakan panci presto selama 20 menit jika ingin daging iga empuk lebih cepat.',
      'storage_info': 'Tahan 2-3 hari di kulkas dalam wadah tertutup.',
      'tags': 'spesial,keluarga,berkuah',
    },
    {
      'name': 'Nasi Goreng Spesial',
      'category': 'iftar',
      'description':
          'Nasi goreng lengkap dengan udang, ayam suwir, bakso, telur mata sapi, dan kerupuk udang.',
      'ingredients': '2 piring nasi putih pera\n'
          '100 gram udang kupas dan 100 gram ayam suwir\n'
          '3 butir bakso iris dan 2 butir telur\n'
          '3 bawang putih, 4 bawang merah, 2 sdm kecap manis, 1 sdm saus tiram\n'
          'Garam, lada, irisan timun, dan kerupuk',
      'steps': 'Tumis bawang merah dan bawang putih iris hingga wangi.\n'
          'Masukkan udang, ayam suwir, dan bakso lalu tumis hingga matang.\n'
          'Masukkan 1 butir telur untuk orak-arik; sisanya goreng terpisah.\n'
          'Tambahkan nasi, kecap manis, saus tiram, garam, dan lada.\n'
          'Aduk cepat dengan api sedang-besar hingga merata, sajikan dengan pelengkap.',
      'prep_time': 20,
      'image': 'assets/images/foods/iftar/nasi_goreng_spesial.png',
      'difficulty': 'Mudah',
      'servings': 2,
      'estimated_cost': 'Rp24.000 - Rp34.000',
      'cooking_tips':
          'Jangan menumis udang terlalu lama agar teksturnya tetap juicy.',
      'storage_info': 'Sajikan selagi hangat.',
      'tags': 'populer,praktis,cepat',
    },
    {
      'name': 'Pempek',
      'category': 'iftar',
      'description':
          'Pempek ikan tenggiri kenyal disajikan dengan kuah cuko gula batok pedas manis asam khas Palembang.',
      'ingredients': '250 gram pempek lenjer dan kapal selam\n'
          '150 gram gula aren batok\n'
          '300 ml air, 2 sdm air asam jawa\n'
          '4 siung bawang putih, 6 cabai rawit hijau, 1/2 sdt garam\n'
          'Pelengkap: irisan timun dan mie kuning',
      'steps': 'Rebus gula aren bersama air hingga larut lalu saring.\n'
          'Masukkan bawang putih dan cabai rawit yang telah dihaluskan, air asam jawa, dan garam.\n'
          'Masak cuko hingga sedikit mengental lalu sisihkan.\n'
          'Goreng pempek hingga kuning keemasan lalu potong sesuai selera.\n'
          'Sajikan bersama irisan timun, mie kuning, dan siraman kuah cuko.',
      'prep_time': 25,
      'image': 'assets/images/foods/iftar/pempek.png',
      'difficulty': 'Mudah',
      'servings': 3,
      'estimated_cost': 'Rp28.000 - Rp40.000',
      'cooking_tips':
          'Biarkan cuko dingin beberapa jam sebelum disajikan agar rasanya lebih menyatu.',
      'storage_info': 'Pempek rebus dan cuko tahan 5 hari di kulkas.',
      'tags': 'tradisional,populer',
    },
    {
      'name': 'Sate Ayam',
      'category': 'iftar',
      'description':
          'Tusukan daging ayam panggang berbumbu kacang gurih manis dan kecap, cocok untuk buka puasa bersama.',
      'ingredients': '400 gram dada/paha ayam fillet, potong dadu\n'
          '150 gram kacang tanah goreng, haluskan\n'
          '3 bawang merah, 2 bawang putih, 2 kemiri\n'
          '3 sdm kecap manis, 200 ml air, dan 1 sdm gula merah\n'
          'Tusuk sate secukupnya dan irisan bawang merah segar',
      'steps': 'Tumis bawang dan kemiri halus, masukkan kacang tanah, air, gula merah, dan kecap.\n'
          'Masak bumbu kacang hingga berminyak dan mengental.\n'
          'Tusuk potongan ayam dengan tusuk sate lalu celupkan ke campuran kecap dan sedikit bumbu kacang.\n'
          'Bakar di atas teflon grill sambil dibolak-balik hingga matang.\n'
          'Sajikan dengan siraman bumbu kacang, kecap manis, dan irisan bawang merah.',
      'prep_time': 35,
      'image': 'assets/images/foods/iftar/sate_ayam.png',
      'difficulty': 'Sedang',
      'servings': 4,
      'estimated_cost': 'Rp32.000 - Rp45.000',
      'cooking_tips':
          'Rendam tusuk sate bambu dalam air 15 menit sebelumnya agar tidak mudah gosong saat dibakar.',
      'storage_info': 'Bumbu kacang dapat disimpan hingga 5 hari di kulkas.',
      'tags': 'tradisional,keluarga,populer,spesial',
    },
    {
      'name': 'Gulai Ayam',
      'category': 'iftar',
      'description':
          'Ayam berkuah santan kuning kaya rempah ketumbar, kunyit, dan kapulaga yang lezat dimakan dengan nasi hangat.',
      'ingredients': '500 gram ayam potong\n'
          '400 ml santan sedang dan 150 ml santan kental\n'
          '6 bawang merah, 3 bawang putih, 3 cabai merah, 2 cm kunyit, 1 cm jahe\n'
          '1 batang serai, 2 daun jeruk, 1 daun kunyit, 2 butir kapulaga\n'
          '1 sdt garam dan 1/2 sdt gula',
      'steps': 'Haluskan bumbu lalu tumis bersama serai, daun jeruk, daun kunyit, dan kapulaga.\n'
          'Masukkan potongan ayam, aduk hingga berubah warna.\n'
          'Tuang santan sedang dan masak 20 menit sambil sesekali diaduk.\n'
          'Tuang santan kental, bumbui garam dan gula, masak 10 menit hingga berminyak.\n'
          'Sajikan hangat bersama nasi putih atau lontong.',
      'prep_time': 40,
      'image': 'assets/images/foods/iftar/gulai_ayam.png',
      'difficulty': 'Sedang',
      'servings': 4,
      'estimated_cost': 'Rp32.000 - Rp42.000',
      'cooking_tips':
          'Aduk kuah santan secara berkala agar santan tidak pecah.',
      'storage_info': 'Tahan 2-3 hari di kulkas dalam wadah tertutup.',
      'tags': 'tradisional,keluarga,berkuah',
    },
    {
      'name': 'Tongseng',
      'category': 'iftar',
      'description':
          'Olahan daging berkuah manis gurih dengan irisan kol, tomat, dan aroma rempah yang menggoda selera.',
      'ingredients': '350 gram daging sapi atau kambing, potong tipis\n'
          '150 gram kol, potong kasar dan 1 buah tomat, potong\n'
          '500 ml santan encer atau kaldu\n'
          '5 bawang merah, 3 bawang putih, 2 cm kunyit, 3 sdm kecap manis\n'
          '1 batang serai, 2 daun salam, dan cabai rawit utuh',
      'steps': 'Tumis bumbu halus bersama serai dan daun salam hingga matang.\n'
          'Masukkan daging lalu aduk hingga berubah warna.\n'
          'Tuang santan encer dan kecap manis, masak hingga daging empuk.\n'
          'Masukkan irisan kol, tomat, dan cabai rawit, masak sebentar 3 menit.\n'
          'Angkat dan sajikan selagi kuah mengepul hangat.',
      'prep_time': 40,
      'image': 'assets/images/foods/iftar/tongseng.png',
      'difficulty': 'Sedang',
      'servings': 3,
      'estimated_cost': 'Rp45.000 - Rp65.000',
      'cooking_tips':
          'Masukkan kol menjelang diangkat agar teksturnya masih sedikit renyah.',
      'storage_info': 'Tahan 2 hari di kulkas dalam wadah tertutup.',
      'tags': 'tradisional,spesial,berkuah',
    },
    {
      'name': 'Mie Goreng Jawa',
      'category': 'iftar',
      'description':
          'Mie goreng manis gurih khas Jawa dengan kemiri, ebi ringan, kol, sawi, dan suwiran ayam.',
      'ingredients': '200 gram mie telur kering, rebus setengah matang\n'
          '100 gram ayam suwir dan 1 butir telur\n'
          '50 gram kol dan sawi hijau, potong\n'
          '3 bawang putih, 4 bawang merah, 2 butir kemiri, haluskan\n'
          '3 sdm kecap manis, 1/2 sdt merica, dan garam secukupnya',
      'steps': 'Tumis bumbu halus hingga harum matang.\n'
          'Masukkan telur dan buat orak-arik lalu tambahkan ayam suwir.\n'
          'Masukkan kol dan sawi, aduk sebentar hingga layu.\n'
          'Tambahkan mie rebus, kecap manis, garam, dan merica.\n'
          'Aduk merata selama 4 menit dengan api sedang hingga bumbu meresap.',
      'prep_time': 20,
      'image': 'assets/images/foods/iftar/mie_goreng_jawa.png',
      'difficulty': 'Mudah',
      'servings': 3,
      'estimated_cost': 'Rp16.000 - Rp24.000',
      'cooking_tips':
          'Campurkan 1 sdt minyak goreng ke mie yang baru ditiriskan agar tidak lengket.',
      'storage_info': 'Paling nikmat dimakan selagi hangat saat berbuka.',
      'tags': 'tradisional,praktis,hemat,cepat',
    },
    {
      'name': 'Nasi Kebuli',
      'category': 'iftar',
      'description':
          'Nasi aromatik khas Timur Tengah dengan kapulaga, cengkeh, kayu manis, kismis, dan potongan daging empuk.',
      'ingredients': '3 cup beras basmati atau beras pulen\n'
          '300 gram daging sapi atau ayam\n'
          '200 ml susu cair atau santan encer dan 300 ml air\n'
          '4 bawang merah, 3 bawang putih, 1/2 bawang bombay, 2 sdm margarin/minyak samin\n'
          '3 kapulaga, 3 cengkeh, 3 cm kayu manis, 1 sdt ketumbar, 1/2 sdt jintan\n'
          '2 sdm kismis dan bawang goreng',
      'steps': 'Tumis bawang bombay dan bumbu halus dengan margarin bersama kapulaga, cengkeh, dan kayu manis.\n'
          'Masukkan daging, masak hingga berubah warna lalu tuang air dan susu.\n'
          'Setelah daging empuk, pindahkan beras dan seluruh kuah rempah ke rice cooker.\n'
          'Masak hingga matang lalu taburi kismis dan diamkan 10 menit.\n'
          'Sajikan hangat dengan bawang goreng dan acar timun.',
      'prep_time': 45,
      'image': 'assets/images/foods/iftar/nasi_kebuli.png',
      'difficulty': 'Sedang',
      'servings': 5,
      'estimated_cost': 'Rp50.000 - Rp70.000',
      'cooking_tips':
          'Rendam beras basmati 20 menit sebelum dimasak agar butir nasi lebih panjang dan lembut.',
      'storage_info': 'Tahan 2 hari di kulkas dalam wadah tertutup.',
      'tags': 'spesial,keluarga',
    },
    {
      'name': 'Sup Ikan',
      'category': 'iftar',
      'description':
          'Sup ikan kuah bening segar dengan kemangi, tomat hijau, jahe, dan serai yang bebas amis.',
      'ingredients': '400 gram fillet ikan kakap atau patin, potong\n'
          '800 ml air bersih\n'
          '1 buah tomat merah/hijau, potong\n'
          '1 genggam daun kemangi dan 1 batang serai memar\n'
          '2 cm jahe iris, 3 bawang putih, 4 bawang merah\n'
          '1 buah jeruk nipis dan 1 sdt garam',
      'steps': 'Lumuri ikan dengan air jeruk nipis 10 menit lalu bilas bersih.\n'
          'Didihkan air bersama jahe, serai, serta irisan bawang merah dan bawang putih.\n'
          'Masukkan potongan ikan dan masak dengan api kecil 8 menit.\n'
          'Tambahkan tomat, garam, dan sedikit gula lalu koreksi rasa.\n'
          'Masukkan daun kemangi tepat sebelum api dimatikan dan sajikan hangat.',
      'prep_time': 25,
      'image': 'assets/images/foods/iftar/sup_ikan.png',
      'difficulty': 'Mudah',
      'servings': 3,
      'estimated_cost': 'Rp30.000 - Rp45.000',
      'cooking_tips':
          'Jangan terlalu sering mengaduk setelah ikan masuk agar daging ikan tidak hancur.',
      'storage_info': 'Sebaiknya dikonsumsi segar di hari yang sama.',
      'tags': 'sehat,berkuah,keluarga',
    },
  ];

  static List<Map<String, dynamic>> get allFoods => [
        ...sahurFoods,
        ...iftarFoods,
      ];

  static final List<Map<String, dynamic>> takjils = [
    {
      'name': 'Kolak Pisang',
      'description':
          'Pisang kepok dan kolang-kaling yang dimasak dalam kuah santan hangat gula merah beraroma pandan.',
      'category': 'Manis',
      'image': 'assets/images/foods/takjil/kolak_pisang.png',
      'points': 10,
    },
    {
      'name': 'Es Buah',
      'description':
          'Campuran melon, semangka, nanas, dan nata de coco segar dengan sirup cocopandan dan es serut.',
      'category': 'Minuman',
      'image': 'assets/images/foods/takjil/es_buah.png',
      'points': 10,
    },
    {
      'name': 'Risoles',
      'description':
          'Gorengan renyah berbalut tepung panir dengan isian ragout ayam dan sayuran lembut.',
      'category': 'Gurih',
      'image': 'assets/images/foods/takjil/risoles.png',
      'points': 10,
    },
    {
      'name': 'Klepon',
      'description':
          'Kue kenyal beraroma pandan berisi lelehan gula merah cair dengan taburan kelapa parut gurih.',
      'category': 'Manis',
      'image': 'assets/images/foods/takjil/klepon.png',
      'points': 10,
    },
    {
      'name': 'Lumpia',
      'description':
          'Kulit lumpia tipis renyah dengan isian rebung atau wortel bengkuang gurih khas Semarang.',
      'category': 'Gurih',
      'image': 'assets/images/foods/takjil/lumpia.png',
      'points': 10,
    },
    {
      'name': 'Kolak Ubi',
      'description':
          'Potongan ubi kuning dan ungu manis yang dimasak lembut dalam kuah santan gula aren.',
      'category': 'Manis',
      'image': 'assets/images/foods/takjil/kolak_ubi.png',
      'points': 10,
    },
    {
      'name': 'Es Campur',
      'description':
          'Minuman es klasik berisi cincau, alpukat, nangka, kelapa muda, dan susu kental manis.',
      'category': 'Minuman',
      'image': 'assets/images/foods/takjil/es_campur.png',
      'points': 15,
    },
    {
      'name': 'Es Cendol',
      'description':
          'Cendol pandan kenyal berpadu santan gurih dan siraman gula merah cair dingin yang menyegarkan.',
      'category': 'Minuman',
      'image': 'assets/images/foods/takjil/es_cendol.png',
      'points': 15,
    },
    {
      'name': 'Es Pisang Ijo',
      'description':
          'Hidangan khas Makassar berupa pisang berlapis adonan pandan dengan bubur sumsum dan sirup merah.',
      'category': 'Minuman',
      'image': 'assets/images/foods/takjil/es_pisang_ijo.png',
      'points': 15,
    },
    {
      'name': 'Bubur Sumsum',
      'description':
          'Bubur tepung beras lembut berpadu kuah santan gurih dan kinca gula merah yang lumer di mulut.',
      'category': 'Manis',
      'image': 'assets/images/foods/takjil/bubur_sumsum.png',
      'points': 10,
    },
    {
      'name': 'Dadar Gulung',
      'description':
          'Kulit dadar pandan lembut yang digulung bersama unti kelapa parut manis gula merah.',
      'category': 'Manis',
      'image': 'assets/images/foods/takjil/dadar_gulung.png',
      'points': 10,
    },
    {
      'name': 'Onde-onde',
      'description':
          'Bola ketan goreng berlapis wijen sangrai renyah dengan isian kacang hijau manis yang lembut.',
      'category': 'Manis',
      'image': 'assets/images/foods/takjil/onde_onde.png',
      'points': 10,
    },
    {
      'name': 'Risol Mayo',
      'description':
          'Risoles renyah berisi smoked beef, telur rebus, dan saus mayones creamy yang digemari.',
      'category': 'Gurih',
      'image': 'assets/images/foods/takjil/risol_mayo.png',
      'points': 15,
    },
    {
      'name': 'Pastel',
      'description':
          'Pastry goreng bertepi pilin renyah dengan isian bihun, wortel, kentang, dan irisan telur.',
      'category': 'Gurih',
      'image': 'assets/images/foods/takjil/pastel.png',
      'points': 10,
    },
    {
      'name': 'Martabak Mini',
      'description':
          'Martabak manis ukuran pas dengan topping cokelat meses, keju parut, dan kacang.',
      'category': 'Manis',
      'image': 'assets/images/foods/takjil/martabak_mini.png',
      'points': 15,
    },
    {
      'name': 'Puding Cokelat',
      'description':
          'Puding cokelat dingin lembut yang disiram saus vla vanila manis sebagai pembuka ringan.',
      'category': 'Manis',
      'image': 'assets/images/foods/takjil/puding_cokelat.png',
      'points': 10,
    },
    {
      'name': 'Kurma',
      'description':
          'Buah kurma manis alami yang disunnahkan untuk mengawali berbuka puasa dan memulihkan energi.',
      'category': 'Manis',
      'image': 'assets/images/foods/takjil/kurma.png',
      'points': 10,
    },
    {
      'name': 'Tahu Isi',
      'description':
          'Tahu goreng balut tepung renyah berisi tumisan tauge, kol, dan wortel gurih hangat.',
      'category': 'Gurih',
      'image': 'assets/images/foods/takjil/tahu_isi.png',
      'points': 10,
    },
    {
      'name': 'Serabi',
      'description':
          'Kue tradisional panggang berpori lembut dengan siraman kuah santan gula merah harum pandan.',
      'category': 'Manis',
      'image': 'assets/images/foods/takjil/serabi.png',
      'points': 10,
    },
    {
      'name': 'Kue Lapis',
      'description':
          'Kue kukus berlapis warna-warni kenyal manis yang bisa dinikmati selapis demi selapis.',
      'category': 'Manis',
      'image': 'assets/images/foods/takjil/kue_lapis.png',
      'points': 10,
    },
  ];

  static final List<Map<String, dynamic>> achievements = [
    {
      'code': 'first_bite',
      'title': 'First Bite',
      'description': 'Coba takjil pertamamu.',
      'icon': '🍡',
    },
    {
      'code': 'sweet_explorer',
      'title': 'Sweet Explorer',
      'description': 'Coba 5 jenis takjil.',
      'icon': '🍰',
    },
    {
      'code': 'savory_hunter',
      'title': 'Savory Hunter',
      'description': 'Coba 10 jenis takjil.',
      'icon': '🥟',
    },
    {
      'code': 'halfway_hunter',
      'title': 'Halfway Hunter',
      'description': 'Coba 15 jenis takjil.',
      'icon': '🏅',
    },
    {
      'code': 'master_hunter',
      'title': 'Master Hunter',
      'description': 'Coba 30 jenis takjil.',
      'icon': '🏆',
    },
  ];

  static List<Quest> defaultQuests({
    required String dayKey,
    required String weekKey,
  }) {
    return [
      // Daily Quests
      Quest(
        code: 'daily_try_takjil',
        title: 'Berburu Takjil Harian',
        description: 'Coba 1 takjil baru hari ini.',
        category: 'daily',
        target: 1,
        rewardPoints: 15,
        resetKey: dayKey,
      ),
      Quest(
        code: 'daily_plan_sahur',
        title: 'Rencana Sahur Hari Ini',
        description: 'Tambahkan 1 menu sahur ke Meal Planner hari ini.',
        category: 'daily',
        target: 1,
        rewardPoints: 15,
        resetKey: dayKey,
      ),
      Quest(
        code: 'daily_plan_iftar',
        title: 'Rencana Berbuka Hari Ini',
        description: 'Tambahkan 1 menu berbuka ke Meal Planner hari ini.',
        category: 'daily',
        target: 1,
        rewardPoints: 15,
        resetKey: dayKey,
      ),
      Quest(
        code: 'daily_try_food',
        title: 'Koki Harian',
        description: 'Coba atau masak 2 menu makanan berbeda hari ini.',
        category: 'daily',
        target: 2,
        rewardPoints: 25,
        resetKey: dayKey,
      ),
      Quest(
        code: 'daily_favorite',
        title: 'Koleksi Favorit',
        description: 'Tandai 1 makanan favorit hari ini.',
        category: 'daily',
        target: 1,
        rewardPoints: 10,
        resetKey: dayKey,
      ),

      // Weekly Quests
      Quest(
        code: 'weekly_takjil_5',
        title: 'Pecinta Takjil Mingguan',
        description: 'Coba 5 jenis takjil selama minggu ini.',
        category: 'weekly',
        target: 5,
        rewardPoints: 50,
        resetKey: weekKey,
      ),
      Quest(
        code: 'weekly_plan_3',
        title: 'Perencana Andal',
        description: 'Buat 3 rencana makan di Meal Planner minggu ini.',
        category: 'weekly',
        target: 3,
        rewardPoints: 40,
        resetKey: weekKey,
      ),
      Quest(
        code: 'weekly_sahur_3',
        title: 'Variasi Menu Sahur',
        description: 'Coba 3 menu sahur berbeda minggu ini.',
        category: 'weekly',
        target: 3,
        rewardPoints: 45,
        resetKey: weekKey,
      ),
      Quest(
        code: 'weekly_iftar_3',
        title: 'Variasi Menu Berbuka',
        description: 'Coba 3 menu berbuka berbeda minggu ini.',
        category: 'weekly',
        target: 3,
        rewardPoints: 45,
        resetKey: weekKey,
      ),
      Quest(
        code: 'weekly_discover_5',
        title: 'Penjelajah Resep',
        description: 'Buka dan pelajari 5 resep makanan berbeda minggu ini.',
        category: 'weekly',
        target: 5,
        rewardPoints: 30,
        resetKey: weekKey,
      ),

      // Ramadan Challenges
      const Quest(
        code: 'ramadan_takjil_10',
        title: 'Takjil Explorer',
        description: 'Mencoba 10 jenis takjil selama Ramadan.',
        category: 'ramadan',
        target: 10,
        rewardPoints: 100,
        resetKey: 'ramadan',
      ),
      const Quest(
        code: 'ramadan_sahur_10',
        title: 'Sahur Master',
        description: 'Mencoba 10 menu sahur berbeda.',
        category: 'ramadan',
        target: 10,
        rewardPoints: 100,
        resetKey: 'ramadan',
      ),
      const Quest(
        code: 'ramadan_iftar_10',
        title: 'Iftar Explorer',
        description: 'Mencoba 10 menu berbuka berbeda.',
        category: 'ramadan',
        target: 10,
        rewardPoints: 100,
        resetKey: 'ramadan',
      ),
      const Quest(
        code: 'ramadan_food_20',
        title: 'Food Adventurer',
        description: 'Mencoba 20 menu makanan berbeda.',
        category: 'ramadan',
        target: 20,
        rewardPoints: 180,
        resetKey: 'ramadan',
      ),
      const Quest(
        code: 'ramadan_master',
        title: 'Ramadan Food Master',
        description: 'Selesaikan 4 tantangan utama Ramadan.',
        category: 'ramadan',
        target: 4,
        rewardPoints: 250,
        status: 'locked',
        resetKey: 'ramadan',
      ),
    ];
  }
}
