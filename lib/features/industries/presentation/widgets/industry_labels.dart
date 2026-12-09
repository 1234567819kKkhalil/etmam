import 'package:etmam/core/l10n/generated/app_localizations.dart';
import 'package:etmam/features/industries/domain/entities/industry.dart';

extension IndustryLabel on Industry {
  /// «المياه والمشروبات»، «التمور ومنتجاتها».
  String label(AppLocalizations l10n) => l10n.industryName(apiValue);
}
