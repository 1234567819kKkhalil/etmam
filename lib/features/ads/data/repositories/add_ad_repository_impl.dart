import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/features/ads/data/datasources/add_ad_remote_data_source.dart';
import 'package:etmam/features/ads/domain/entities/ad_draft.dart';
import 'package:etmam/features/ads/domain/entities/ad_form_spec.dart';
import 'package:etmam/features/ads/domain/repositories/add_ad_repository.dart';
import 'package:etmam/features/projects/domain/entities/project_category.dart';

class AddAdRepositoryImpl implements AddAdRepository {
  AddAdRepositoryImpl(this._remote);

  final AddAdRemoteDataSource _remote;

  @override
  ResultFuture<CategoryFormSpec> getCategorySpec(ProjectCategory category) =>
      safeCall(() => _remote.getCategorySpec(category));

  @override
  ResultFuture<RentFormSpec> getRentSpec(RentPropertyType type) => safeCall(() => _remote.getRentSpec(type));

  @override
  ResultFuture<SubmittedAd> submit(AdDraft draft) => safeCall(() => _remote.submit(draft));

  @override
  ResultFuture<void> saveDraft(AdDraft draft) => safeCall(() => _remote.saveDraft(draft));
}
