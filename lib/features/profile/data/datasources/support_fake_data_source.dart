import 'package:etmam/features/profile/data/datasources/support_remote_data_source.dart';
import 'package:etmam/features/profile/domain/entities/support.dart';

/// الدعم والبلاغات بنفس نصوص فيجما (ST10–ST12، ST18، ST19) لحد ما يجهز الـ API.
class SupportFakeDataSource implements SupportRemoteDataSource {
  SupportFakeDataSource({this._latency = const Duration(milliseconds: 400)});

  final Duration _latency;

  Future<void> _wait() => Future<void>.delayed(_latency);

  final Map<String, bool> _ratings = {};

  static const List<FaqItem> _faq = [
    FaqItem(
      id: 'f-1',
      topic: FaqTopic.auction,
      question: 'كيف بقدم سوم على مشروع؟',
      answer: 'افتح تفاصيل المشروع واضغط «قدّم سومك». اكتب مبلغ أعلى من السوم الحالي بأقل زيادة مسموحة واضغط تأكيد.',
    ),
    FaqItem(
      id: 'f-2',
      topic: FaqTopic.auction,
      question: 'شو بيصير لما يرسى السوم علي؟',
      answer: 'بيوصلك إشعار فوراً، وبتلاقي المشروع بـ«صفقاتي ← مساوماتي» تحت «فزت بالسوم». تواصل مع البائع بالشات خلال 48 ساعة عشان تكمّلوا الصفقة.',
    ),
    FaqItem(
      id: 'f-3',
      topic: FaqTopic.security,
      question: 'كيف بتأكد إن البائع موثّق؟',
      answer: 'البائع الموثّق جنب اسمه علامة ✓ بنفسجية، يعني راجعنا هويته ورقم جواله. وبكل الأحوال لا تحوّل أي مبلغ قبل ما تعاين المشروع.',
    ),
    FaqItem(
      id: 'f-4',
      topic: FaqTopic.account,
      question: 'كيف بصير بائع؟',
      answer: 'أي حساب بائع / مشتري بيقدر ينزّل إعلان. اضغط زر ＋ بالنص تحت، واختار نوع الإعلان وعبّي التفاصيل، والإدارة بتراجعه خلال 24 ساعة.',
    ),
    FaqItem(
      id: 'f-5',
      topic: FaqTopic.buying,
      question: 'هل في رسوم على المشتري؟',
      answer: 'لا، التصفح والتواصل والسوم كلهم مجاناً للمشتري.',
    ),
    FaqItem(
      id: 'f-6',
      topic: FaqTopic.contact,
      question: 'البائع ما بيرد علي، شو أعمل؟',
      answer: 'استنى 24 ساعة، وإذا ما رد تواصل معنا من «تواصل معنا» وبنتابع معه.',
    ),
    FaqItem(
      id: 'f-7',
      topic: FaqTopic.buying,
      question: 'شو يعني «تقبيل» المشروع؟',
      answer: 'يعني بتستلم المشروع شغّال بكل معدّاته وعقده وزبائنه، وبتدفع للبائع مقابل التنازل عنه.',
    ),
  ];

  @override
  Future<List<FaqItem>> getFaq() async {
    await _wait();
    return _faq;
  }

  @override
  Future<SupportContact> getContact() async {
    await Future<void>.delayed(_latency ~/ 2);
    return const SupportContact(whatsapp: '+966920012345', email: 'support@etmam.app');
  }

  @override
  Future<LegalDocument> getLegal(LegalDocumentType type) async {
    await _wait();
    return switch (type) {
      LegalDocumentType.terms => LegalDocument(
        type: type,
        updatedAt: DateTime(2026, 11),
        sections: const [
          LegalSection(
            title: 'استخدام التطبيق',
            body: 'إتمام منصة وسيطة بتجمع بين البائع والمشتري، وما بتتحمل مسؤولية أي اتفاق بيتم خارج التطبيق.',
          ),
          LegalSection(
            title: 'السوم',
            body: 'أي سوم بتقدمه ملزم، وإذا رسى السوم عليك لازم تتواصل مع البائع خلال 48 ساعة.',
          ),
          LegalSection(title: 'الأمان', body: 'لا تحوّل أي مبلغ قبل معاينة المشروع والتأكد من الأوراق الرسمية.'),
          LegalSection(
            title: 'الحساب',
            body: 'إنت مسؤول عن صحة بياناتك، وبنقدر نوقف أي حساب بيخالف الشروط.',
          ),
        ],
      ),
      LegalDocumentType.privacy => LegalDocument(
        type: type,
        updatedAt: DateTime(2026, 11),
        sections: const [
          LegalSection(
            title: 'شو البيانات اللي بنجمعها',
            body: 'اسمك ورقم جوالك ودولتك ومدينتك، والإعلانات والسومات والرسائل اللي بتعملها بالتطبيق.',
          ),
          LegalSection(
            title: 'ليش بنستخدمها',
            body: 'عشان نشغّل حسابك، ونوصلك بالبائعين والمشترين، ونبعتلك الإشعارات اللي اخترتها.',
          ),
          LegalSection(
            title: 'وثائق التوثيق',
            body: 'صور الهوية والسيلفي مشفّرة، وبنستخدمها بس للتحقق من هويتك وما بتنعرض لحدا.',
          ),
          LegalSection(
            title: 'حذف بياناتك',
            body: 'بتقدر تحذف حسابك وكل بياناتك بأي وقت من «حسابي ← حذف الحساب».',
          ),
        ],
      ),
    };
  }

  final List<MyReportDetails> _reports = [
    MyReportDetails(
      report: MyReport(
        id: 'r-1',
        code: 'R-20431',
        subject: ReportSubject.chat,
        targetName: 'ماجد الشهري',
        reason: 'رسائل مزعجة ومتكررة',
        status: ReportStatus.review,
        createdAt: DateTime(2026, 11, 24, 18, 40),
        outcome: 'الإدارة بتراجع بلاغك هلأ',
      ),
      description: 'بيبعتلي رسائل كل شوي عن مشاريع ما إلها علاقة بطلبي، وطلبت منه يوقف وما وقف.',
      stages: [
        ReportStage(title: 'تم إرسال البلاغ', at: DateTime(2026, 11, 24, 18, 40)),
        ReportStage(title: 'استلمته الإدارة', at: DateTime(2026, 11, 24, 19, 2)),
      ],
    ),
    MyReportDetails(
      report: MyReport(
        id: 'r-2',
        code: 'R-20418',
        subject: ReportSubject.listing,
        targetName: 'مطعم شاورما للبيع',
        reason: 'معلومات مضللة',
        status: ReportStatus.resolved,
        createdAt: DateTime(2026, 11, 18, 10, 24),
        listingNumber: 'ET-10482',
        outcome: 'ردّ جديد من الإدارة',
        hasNewReply: true,
      ),
      description: 'المساحة المكتوبة بالإعلان مش صحيحة، والإيجار السنوي أعلى من المذكور. زرت المحل وتأكدت بنفسي.',
      location: 'الرياض',
      attachments: 2,
      stages: [
        ReportStage(title: 'تم إرسال البلاغ', at: DateTime(2026, 11, 18, 10, 24)),
        ReportStage(title: 'استلمته الإدارة', at: DateTime(2026, 11, 18, 10, 31)),
        ReportStage(title: 'قيد المراجعة', at: DateTime(2026, 11, 19, 9, 5)),
        ReportStage(title: 'تم الحل وردّت الإدارة', at: DateTime(2026, 11, 20, 14, 15)),
      ],
      reply: ReportReply(
        text: 'أهلاً خالد، شكراً على بلاغك 🙏\n'
            'راجعنا الإعلان وتواصلنا مع المعلن، وتم تعديل المساحة وقيمة الإيجار حسب العقد. '
            'وفي حال تكرر الأمر رح يتم إيقاف الإعلان نهائياً.',
        at: DateTime(2026, 11, 20, 14, 15),
        action: 'تعديل الإعلان وتنبيه المعلن',
      ),
    ),
    MyReportDetails(
      report: MyReport(
        id: 'r-3',
        code: 'R-20377',
        subject: ReportSubject.seller,
        targetName: 'عقارات الملقا',
        reason: 'طلب تحويل مبلغ قبل المعاينة',
        status: ReportStatus.resolved,
        createdAt: DateTime(2026, 11, 2, 13, 10),
        outcome: 'تم إيقاف حساب البائع',
      ),
      description: 'طلب مني أحوّل عربون قبل ما أشوف المحل.',
      stages: [
        ReportStage(title: 'تم إرسال البلاغ', at: DateTime(2026, 11, 2, 13, 10)),
        ReportStage(title: 'استلمته الإدارة', at: DateTime(2026, 11, 2, 13, 25)),
        ReportStage(title: 'قيد المراجعة', at: DateTime(2026, 11, 3, 10)),
        ReportStage(title: 'تم الحل وردّت الإدارة', at: DateTime(2026, 11, 4, 16, 30)),
      ],
      reply: ReportReply(
        text: 'شكراً إنك بلّغت. تأكدنا من المخالفة وتم إيقاف حساب البائع.',
        at: DateTime(2026, 11, 4, 16, 30),
        action: 'إيقاف حساب البائع',
      ),
    ),
    MyReportDetails(
      report: MyReport(
        id: 'r-4',
        code: 'R-20302',
        subject: ReportSubject.listing,
        targetName: 'مقهى مختص للتقبيل',
        reason: 'إعلان مكرر',
        status: ReportStatus.rejected,
        createdAt: DateTime(2026, 10, 20, 11, 45),
        listingNumber: 'ET-09871',
        outcome: 'ما لقينا مخالفة، الإعلان سليم',
      ),
      description: 'نفس المقهى منزّل مرتين بأرقام مختلفة.',
      location: 'الكويت',
      stages: [
        ReportStage(title: 'تم إرسال البلاغ', at: DateTime(2026, 10, 20, 11, 45)),
        ReportStage(title: 'استلمته الإدارة', at: DateTime(2026, 10, 20, 12)),
        ReportStage(title: 'قيد المراجعة', at: DateTime(2026, 10, 21, 9, 30)),
        ReportStage(title: 'تم رفض البلاغ', at: DateTime(2026, 10, 22, 15)),
      ],
      reply: ReportReply(
        text: 'راجعنا الإعلانين، وهم لفرعين مختلفين لنفس المقهى، فما في مخالفة.',
        at: DateTime(2026, 10, 22, 15),
        action: 'ما في إجراء',
      ),
    ),
  ];

  @override
  Future<List<MyReport>> getReports() async {
    await _wait();
    return [for (final details in _reports) details.report];
  }

  @override
  Future<MyReportDetails> getReport(String id) async {
    await _wait();
    final details = _reports.firstWhere(
      (item) => item.report.id == id,
      orElse: () => throw StateError('Report $id not found'),
    );
    final helpful = _ratings[id];
    return helpful == null ? details : details.withHelpful(helpful: helpful);
  }

  @override
  Future<void> rateReply(String id, {required bool helpful}) async {
    await Future<void>.delayed(_latency ~/ 2);
    _ratings[id] = helpful;
  }
}
