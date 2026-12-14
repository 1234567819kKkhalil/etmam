/// مسارات الأيقونات والصور. كلها مصدّرة من فيجما كـ SVG.
abstract final class AppIcons {
  static const String _path = 'assets/icons';

  // الشعار (ألوانه ثابتة، ما بينصبغ)
  static const String logoMark = '$_path/logo_mark.svg';
  static const String logoMarkWhite = '$_path/logo_mark_white.svg';

  // أيقونات بخط واحد (بتنصبغ بأي لون عن طريق AppIcon)
  static const String arrowBack = '$_path/arrow_back.svg';
  static const String arrowNext = '$_path/arrow_next.svg';
  static const String briefcase = '$_path/briefcase.svg';
  static const String building = '$_path/building.svg';
  static const String camera = '$_path/camera.svg';
  static const String check = '$_path/check.svg';
  static const String chevronDown = '$_path/chevron_down.svg';
  static const String coins = '$_path/coins.svg';
  static const String eye = '$_path/eye.svg';
  static const String eyeOff = '$_path/eye_off.svg';
  static const String factory = '$_path/factory.svg';
  static const String gavel = '$_path/gavel.svg';
  static const String handshake = '$_path/handshake.svg';
  static const String lock = '$_path/lock.svg';
  static const String phone = '$_path/phone.svg';
  static const String plus = '$_path/plus.svg';
  static const String search = '$_path/search.svg';
  static const String store = '$_path/store.svg';
  static const String truck = '$_path/truck.svg';
  static const String user = '$_path/user.svg';
  static const String star = '$_path/star.svg';
  static const String file = '$_path/file.svg';
  static const String x = '$_path/x.svg';
  static const String clock = '$_path/clock.svg';
  static const String list = '$_path/list.svg';
  static const String info = '$_path/info.svg';
  static const String share = '$_path/share.svg';
  static const String starFilled = '$_path/star_filled.svg';
  static const String flag = '$_path/flag.svg';
  static const String copy = '$_path/copy.svg';
  static const String userPlus = '$_path/user_plus.svg';

  // تطبيقات المشاركة (شيت «مشاركة بروفايل البائع»)
  static const String send = '$_path/send.svg';
  static const String mail = '$_path/mail.svg';
  static const String message = '$_path/message.svg';
  static const String instagram = '$_path/instagram.svg';

  // الشات (CH01–CH16)
  static const String pin = '$_path/pin.svg';
  static const String archive = '$_path/archive.svg';
  static const String bellOff = '$_path/bell_off.svg';
  static const String trash = '$_path/trash.svg';
  static const String ban = '$_path/ban.svg';
  static const String mic = '$_path/mic.svg';
  static const String play = '$_path/play.svg';
  static const String checkDouble = '$_path/check_double.svg';
  static const String chevronUp = '$_path/chevron_up.svg';
  static const String image = '$_path/image.svg';
  static const String link = '$_path/link.svg';

  // الإشعارات (NT01–NT02)
  static const String settings = '$_path/settings.svg';
  static const String trophy = '$_path/trophy.svg';

  // المتابَعين (FO01–FO04)
  static const String users = '$_path/users.svg';

  // صفقاتي (DL01–DL04)
  static const String arrowUp = '$_path/arrow_up.svg';
  static const String chevronLeft = '$_path/chevron_left.svg';
  static const String chevronRight = '$_path/chevron_right.svg';

  // الإعدادات · حسابي (ST01–ST19)
  static const String edit = '$_path/edit.svg';
  static const String globe = '$_path/globe.svg';
  static const String moon = '$_path/moon.svg';
  static const String sun = '$_path/sun.svg';
  static const String contrast = '$_path/contrast.svg';
  static const String helpCircle = '$_path/help_circle.svg';
  static const String logOut = '$_path/log_out.svg';
  static const String idCard = '$_path/id_card.svg';
  static const String laptop = '$_path/laptop.svg';
  static const String thumbsUp = '$_path/thumbs_up.svg';

  // الرئيسية والبوتم نفيجيشن والستوري
  static const String bell = '$_path/bell.svg';
  static const String mapPin = '$_path/map_pin.svg';
  static const String home = '$_path/home.svg';
  static const String chat = '$_path/chat.svg';
  static const String shield = '$_path/shield.svg';
  static const String more = '$_path/more.svg';

  /// قلب الستوري (فاضي / معبّى).
  static const String like = '$_path/like.svg';
  static const String likeFilled = '$_path/like_filled.svg';

  // التمويل
  static const String sliders = '$_path/sliders.svg';
  static const String whatsapp = '$_path/whatsapp.svg';

  /// شارة التوثيق البنفسجية (بألوانها، ما بتنصبغ: استعملها بـ SvgPicture).
  static const String verified = '$_path/verified.svg';

  // أيقونات القطاعات والصناعات (من نافذة «اختر القطاع» بفيجما)
  static const String apple = '$_path/apple.svg';
  static const String car = '$_path/car.svg';
  static const String construction = '$_path/construction.svg';
  static const String cosmetics = '$_path/cosmetics.svg';
  static const String cup = '$_path/cup.svg';
  static const String dairy = '$_path/dairy.svg';
  static const String dateFruit = '$_path/date_fruit.svg';
  static const String furniture = '$_path/furniture.svg';
  static const String heart = '$_path/heart.svg';
  static const String medical = '$_path/medical.svg';
  static const String restaurant = '$_path/restaurant.svg';
  static const String shirt = '$_path/shirt.svg';
  static const String smartphone = '$_path/smartphone.svg';
  static const String sparkle = '$_path/sparkle.svg';

  // ---------- أقسام «أضف إعلانك» (AD03): cat_<apiValue>.svg ----------
  /// أيقونة القسم من `ProjectCategory.apiValue` (restaurant ← cat_restaurant.svg).
  static String category(String apiValue) => '$_path/cat_$apiValue.svg';
}

/// صور ثابتة بالتطبيق (مش تجريبية).
abstract final class AppImages {
  static const String _path = 'assets/images';

  /// صورة شخص سعودي وهمي بدائرة «أضف صورتك» عشان يعرف المستخدم شو المطلوب.
  static const String avatarPlaceholder = '$_path/avatar_placeholder.jpg';
}

/// صورة بتعبّر عن كل قسم (الأقسام الرئيسية بالرئيسية وأقسام البيع والتقبيل والأقسام الفرعية).
/// اللي إله صورة بالمعارض بنستعمل نفسها ([DemoImages])، والباقي بـ assets/images/categories.
abstract final class CategoryImages {
  static const String _path = 'assets/images/categories';

  // أقسام الرئيسية
  static const String homePrivateProjects = '$_path/home_private_projects.jpg';
  static const String homeLiveAuctions = '$_path/home_live_auctions.jpg';
  static const String homeFinancing = '$_path/home_financing.jpg';
  static const String homeSold = '$_path/home_sold.jpg';
  static const String homeSale = '$_path/home_sale.jpg';
  static const String homeRent = '$_path/home_rent.jpg';
  static const String homeAgencies = '$_path/home_agencies.jpg';
  static const String homeIndustries = '$_path/home_industries.jpg';

  // أقسام السلع
  static const String electronics = '$_path/electronics.jpg';
  static const String animals = '$_path/animals.jpg';

  // أقسام البيع والتقبيل
  static const String company = '$_path/company.jpg';
  static const String project = '$_path/project.jpg';
  static const String bakery = '$_path/bakery.jpg';
  static const String centralKitchen = '$_path/central_kitchen.jpg';
  static const String platform = '$_path/platform.jpg';
  static const String flowers = '$_path/flowers.jpg';
  static const String clinic = '$_path/clinic.jpg';
  static const String license = '$_path/license.jpg';
  static const String juice = '$_path/juice.jpg';
  static const String vacantShop = '$_path/vacant_shop.jpg';
  static const String clothes = '$_path/clothes.jpg';
  static const String grocery = '$_path/grocery.jpg';
  static const String carWash = '$_path/car_wash.jpg';
  static const String contracting = '$_path/contracting.jpg';
  static const String carpentry = '$_path/carpentry.jpg';
  static const String healthInstitute = '$_path/health_institute.jpg';
  static const String produce = '$_path/produce.jpg';
  static const String refreshments = '$_path/refreshments.jpg';
  static const String other = '$_path/other.jpg';

  /// قسم فرعي داخل «السيارات».
  static const String distinctivePlates = '$_path/distinctive_plates.jpg';
}

/// صور تجريبية من فيجما للـ Fake data (الرئيسية والستوري).
/// بتنشال لما يركب الـ API الحقيقي.
abstract final class DemoImages {
  static const String _path = 'assets/images/demo';

  static const String grillRestaurant = '$_path/grill_restaurant.jpg';
  static const String restaurantChain = '$_path/restaurant_chain.jpg';
  static const String coffee = '$_path/coffee.jpg';
  static const String apartment = '$_path/apartment.jpg';
  static const String landCruiser = '$_path/land_cruiser.jpg';
  static const String villa = '$_path/villa.jpg';
  static const String avatarKhaled = '$_path/avatar_khaled.jpg';
  static const String avatarSara = '$_path/avatar_sara.jpg';
  static const String avatarFahad = '$_path/avatar_fahad.jpg';
  static const String avatarAbdullah = '$_path/avatar_abdullah.jpg';
  static const String financierAbdulaziz = '$_path/financier_abdulaziz.jpg';
  static const String financierSara = '$_path/financier_sara.jpg';
  static const String financierFahad = '$_path/financier_fahad.jpg';
  static const String financierMohammed = '$_path/financier_mohammed.jpg';

  // مشاريع البيع والتقبيل (معارض صور D01–D31)
  static const String kitchen = '$_path/kitchen.jpg';
  static const String sweets = '$_path/sweets.jpg';
  static const String salonWomen = '$_path/salon_women.jpg';
  static const String perfumeShop = '$_path/perfume_shop.jpg';
  static const String jewelry = '$_path/jewelry.jpg';
  static const String store = '$_path/store.jpg';
  static const String office = '$_path/office.jpg';
  static const String barber = '$_path/barber.jpg';
  static const String factory = '$_path/factory.jpg';
  static const String land = '$_path/land.jpg';
  static const String chalet = '$_path/chalet.jpg';
  static const String bedroom = '$_path/bedroom.jpg';
  static const String pilates = '$_path/pilates.jpg';
  static const String waterBottle = '$_path/water_bottle.jpg';
  static const String avatarSaeed = '$_path/avatar_saeed.jpg';

  // الوكالات والتوزيع (VD01–VD03 والتفاصيل)
  static const String agencyDiapers = '$_path/agency_diapers.jpg';
  static const String agencyWater = '$_path/agency_water.jpg';
  static const String agencySkincare = '$_path/agency_skincare.jpg';
  static const String agencyCleaning = '$_path/agency_cleaning.jpg';
  static const String distributorSahel = '$_path/distributor_sahel.jpg';
  static const String distributorDuroob = '$_path/distributor_duroob.jpg';
  static const String distributorJahra = '$_path/distributor_jahra.jpg';
  static const String distributorNajd = '$_path/distributor_najd.jpg';
  static const String productTissues = '$_path/product_tissues.jpg';
  static const String productJuice = '$_path/product_juice.jpg';
  static const String productOud = '$_path/product_oud.jpg';
  static const String productDates = '$_path/product_dates.jpg';

  // الصناعات السعودية (SI01–SI02)
  static const String factoryWater = '$_path/factory_water.jpg';
  static const String factoryDates = '$_path/factory_dates.jpg';
  static const String factoryTissues = '$_path/factory_tissues.jpg';
  static const String factoryDairy = '$_path/factory_dairy.jpg';
}
