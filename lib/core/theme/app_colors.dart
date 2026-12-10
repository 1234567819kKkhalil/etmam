import 'package:flutter/material.dart';

/// ألوان إتمام = متغيرات الألوان بفيجما (صفحة 🎨 الأساسيات) بالزبط.
/// ممنوع تكتب لون مباشرة بالشاشات، استعمل هاي.
abstract final class AppColors {
  // brand/*
  static const Color primary = Color(0xFF4B0F8C);
  static const Color primaryDark = Color(0xFF360A66);
  static const Color primarySoft = Color(0xFFF2ECF9);
  static const Color secondary = Color(0xFFFF6A39);
  static const Color secondarySoft = Color(0xFFFFF0EA);

  /// البرتقالي الفاتح (أيقونة شارة الحساب التجاري بالرئيسية، وأول التدرّج البرتقالي).
  static const Color secondaryLight = Color(0xFFFF9E52);

  /// التدرّج البنفسجي (أزرار الـ CTA وكرت النوع المختار).
  static const Color primaryGradientStart = Color(0xFF7833C7);
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryGradientStart, primary],
    begin: AlignmentDirectional.centerStart,
    end: AlignmentDirectional.centerEnd,
  );

  /// بنفسجي غامق للعناوين بالكروت والأسعار (#3B1C7A).
  static const Color primaryInk = Color(0xFF3B1C7A);

  /// الشيب المختار وزر «تطبيق الفلتر» (#4B1E92).
  static const Color primaryDeep = Color(0xFF4B1E92);

  /// شارة «جديد» وشيب «تم البيع» (#611FA8).
  static const Color primaryVivid = Color(0xFF611FA8);

  /// شيب «سوم» على كرت الإعلان (#9448E5).
  static const Color violet = Color(0xFF9448E5);

  /// نص برتقالي غامق على خلفيات فاتحة («عرض الكل»، «زايد الحين»).
  static const Color secondaryDeep = Color(0xFFE8590C);

  /// تدرّج حلقة الستوري (برتقالي ← بنفسجي)، والستوري المشافة بتصير [storySeen].
  static const LinearGradient storyRing = LinearGradient(
    colors: [secondary, Color(0xFF7B2FE0)],
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
  );
  static const Color storySeen = Color(0xFFDCD2F0);

  // ---------- مشاريع البيع والتقبيل (فيجما SP01–SP03 و D01–D31) ----------
  /// نص الكروت الغامق بصفحات المشاريع (#1F1535).
  static const Color ink = Color(0xFF1F1535);

  /// النص الرمادي بتفاصيل الإعلان (التسميات، التاريخ، الحجم) (#8C859E).
  static const Color textMuted = Color(0xFF8C859E);

  /// خلفية شيب القسم وصندوق «سبب البيع» وأيقونة الملف (#F1EBF9).
  static const Color lavender = Color(0xFFF1EBF9);

  /// شيب «قابل للتفاوض» و«يشمل البيع» (#EFE7F7)، ونصها [primaryVivid].
  static const Color lilac = Color(0xFFEFE7F7);

  /// حدود البحث وكروت الفلتر (#ECE9F1) وخلفية الشيبس (#F4F1F8).
  static const Color borderFaint = Color(0xFFECE9F1);
  static const Color chipSurface = Color(0xFFF4F1F8);

  /// حدود زر الاتصال و«بروفايل البائع» (#DBD4ED).
  static const Color borderLilac = Color(0xFFDBD4ED);

  /// كرت سقف السعر بالفلتر (خلفية #FFF7F4 وحدود #FFD8CB).
  static const Color peach = Color(0xFFFFF7F4);
  static const Color peachBorder = Color(0xFFFFD8CB);

  /// ترخيص منتهي: خلفية #FDF1EC ونص #DB5D33.
  static const Color expiredSoft = Color(0xFFFDF1EC);
  static const Color expired = Color(0xFFDB5D33);

  /// ختم «تم البيع» وشارة «مباع» (#58169E).
  static const Color seal = Color(0xFF58169E);

  /// خلفية الخريطة المصغّرة (#ECE8F4).
  static const Color mapSurface = Color(0xFFECE8F4);

  // text/*
  static const Color textPrimary = Color(0xFF1C1530);
  static const Color textSecondary = Color(0xFF5E5873);
  static const Color textTertiary = Color(0xFF9089A3);
  static const Color textOnBrand = Color(0xFFFFFFFF);

  /// النص الرمادي بشاشات الدخول («ما عندك حساب؟») (#8E8E98).
  static const Color textGrey = Color(0xFF8E8E98);

  /// النص التوضيحي جوا الحقول الفاضية («اختر») (#A8A8B0).
  static const Color textPlaceholder = Color(0xFFA8A8B0);

  // surface/*
  static const Color background = Color(0xFFFFFFFF);
  static const Color scaffold = Color(0xFFFAFAFC);
  static const Color surfaceSoft = Color(0xFFF6F4FA);
  static const Color surfaceSunken = Color(0xFFEEEAF5);

  // border/*
  static const Color border = Color(0xFFDDD8E8);
  static const Color borderStrong = Color(0xFFA9A2BC);
  static const Color borderFocus = primary;

  /// إطار حقول إنشاء الحساب الرفيع (بنفسجي الشعار بشفافية 40%).
  static const Color signUpFieldBorder = Color(0x664B0F8C);

  /// إطار الكروت الخفيف (كروت اختيار نوع الحساب).
  static const Color borderSubtle = Color(0xFFE8E3F2);

  /// إطار كروت الرئيسية والشيبس (#EFEAF6).
  static const Color borderCard = Color(0xFFEFEAF6);

  /// نقاط الكاروسيل وحدود «أضف قصتك» (#D3D1D9).
  static const Color borderMuted = Color(0xFFD3D1D9);

  /// ظل الصور (تدرّج أسود بنفسجي تحت الكروت والستوري).
  static const Color shade = Color(0xFF0F0A1A);

  // status/*
  static const Color error = Color(0xFFC0392B);
  static const Color errorSoft = Color(0xFFFBECEA);
  static const Color success = Color(0xFF2F8A57);
  static const Color successSoft = Color(0xFFE7F4EC);
  static const Color warning = Color(0xFFB5772F);

  // ---------- بروفايل البائع والشيتات (فيجما SP01–SP10) ----------
  /// مقبض الشيتات وحدود الشيبس والحقول الفاتحة (#E5E0F0).
  static const Color borderInput = Color(0xFFE5E0F0);

  /// خطوط الفواصل ومسار أشرطة التقييم (#EDE8F5).
  static const Color divider = Color(0xFFEDE8F5);

  /// نص الشيبس غير المختارة (#59526B).
  static const Color chipText = Color(0xFF59526B);

  /// شيب التقييم وخلفية «جيد جداً» (#FDE9E3)، ونصها [ratingInk].
  static const Color ratingSoft = Color(0xFFFDE9E3);
  static const Color ratingInk = Color(0xFFB6380F);

  /// النجوم وأشرطة التقييم (#EE5B2B).
  static const Color star = Color(0xFFEE5B2B);

  /// النجمة الفاضية بشيت التقييم (#E5E0F0 أفتح).
  static const Color starEmpty = Color(0xFFE6E1F0);

  /// شارة التوثيق ودائرة نجاح الديالوجات (#6122A4).
  static const Color verifiedBadge = Color(0xFF6122A4);

  /// شارة «إيجار» على كروت بروفايل البائع (#892BEE).
  static const Color rentBadge = Color(0xFF892BEE);

  /// التوست الغامق (#1C1230).
  static const Color toast = Color(0xFF1C1230);

  /// دواير تطبيقات المشاركة بشيت «مشاركة بروفايل البائع».
  static const Color shareSnapchat = Color(0xFFEC4913);
  static const Color shareX = Color(0xFF111111);
  static const Color shareTelegram = Color(0xFF7A22D9);
  static const Color shareMessages = Color(0xFF7B34C7);
  static const Color shareInstagram = Color(0xFF8630E1);

  /// ظل الكروت الناعم بالبروفايل (#3B1C7A بشفافية 7%).
  static const Color cardShadow = Color(0x123B1C7A);

  // ---------- الشات (فيجما CH01–CH16 و CHD01–CHD02) ----------
  /// نقطة «متصل الآن» الخضرا على الصورة.
  static const Color online = Color(0xFF2FBF71);

  /// الوقت والتفاصيل الفاتحة جوا الفقاعة البنفسجية (#E0D6F7).
  static const Color onBrandMuted = Color(0xFFE0D6F7);

  /// أعمدة الموجة بالرسالة الصوتية الواردة (#BFADE5).
  static const Color voiceWave = Color(0xFFBFADE5);

  /// خلفية المحادثة (#F4F2F9) تحت النقاط.
  static const Color chatBackground = Color(0xFFF4F2F9);

  /// ظل مربع الكتابة لفوق (#3B1C7A بشفافية 8%).
  static const Color composerShadow = Color(0x143B1C7A);

  /// نقاط خلفية المحادثة (البنفسجي بشفافية 6%).
  static const Color chatDots = Color(0x0F4B0F8C);

  /// تدرّج الفقاعة الصادرة ودايرة الإرسال (من فوق اليسار لتحت اليمين).
  static const LinearGradient bubbleGradient = LinearGradient(
    colors: [primaryGradientStart, primary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ---------- الإشعارات (فيجما NT01–NT02) ----------
  /// خلفية الإشعار المقروء (#FBFAFE)، والجديد أبيض مع [softShadow].
  static const Color surfaceRead = Color(0xFFFBFAFE);

  /// ظل كروت الإشعارات (#3B1C7A بشفافية 6%).
  static const Color softShadow = Color(0x0F3B1C7A);

  /// خلفية أيقونة «بدأ سوم على مشروع بتتابعه» (#F3EAFD).
  static const Color violetSoft = Color(0xFFF3EAFD);

  /// شارة «نزّل مشروع جديد» على صورة المعلن (#933EEF).
  static const Color newListingBadge = Color(0xFF933EEF);

  // ---------- صفقاتي (DL01–DL04) ----------
  /// نص الملاحظة البرتقالية («لما تقبل سوم بينتهي السوم فوراً...»).
  static const Color noteInk = Color(0xFF99401A);

  /// الإعلان الموقف مؤقتاً (البانر والشيب).
  static const Color paused = Color(0xFFD44211);

  /// نص ملاحظة الإيقاف المؤقت.
  static const Color pausedInk = Color(0xFF862A0B);

  /// سطر الإحصائيات على البانر البنفسجي.
  static const Color onBrandSoft = Color(0xFFEBE0FF);

  // ---------- الوكالات والتوزيع والصناعات السعودية (VD01–VD-PD01 و SI01–SI02) ----------
  /// خلفية أيقونة الصفوف البرتقالية («رأس المال المطلوب»، «مدة التوريد») (#FFEDE5).
  static const Color coinSoft = Color(0xFFFFEDE5);

  /// صندوق السعر بتفاصيل منتج الجملة (#FFF5F0).
  static const Color priceSurface = Color(0xFFFFF5F0);

  /// وصف المصنع على الكرت (#665E7A).
  static const Color textBody = Color(0xFF665E7A);

  /// مقبض الشيتات (#E4E3E8).
  static const Color grabber = Color(0xFFE4E3E8);

  /// إطار الراديو الفاضي بشيت الأقسام (#CCC7DB).
  static const Color radioBorder = Color(0xFFCCC7DB);

  /// ظل زر الواتساب الأخضر (#25994D بشفافية 30%).
  static const Color whatsappShadow = Color(0x4D25994D);

  // ألوان ما بتتغيّر مع الهوية
  static const Color white = Color(0xFFFFFFFF);
  static const Color whatsapp = Color(0xFF25D366);
}
