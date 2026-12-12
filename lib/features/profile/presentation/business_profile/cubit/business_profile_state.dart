import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/services/media_picker.dart';
import 'package:etmam/features/profile/domain/entities/account.dart';
import 'package:flutter/foundation.dart';

enum BusinessProfileStatus { editing, submitting, submitted, failure }

/// كل الاختيارات بالخطوات (النصوص بالـ controllers بالصفحة).
final class BusinessProfileState extends Equatable {
  const BusinessProfileState({
    required this.hqCountry,
    this.stepIndex = 0,
    this.roleId,
    this.avatarPath,
    this.hqCity,
    this.sectorIds = const [],
    this.logo,
    this.coverageIds = const {},
    this.channelIds = const {},
    this.supplierTypeId,
    this.shippingIds = const {},
    this.crFile,
    this.status = BusinessProfileStatus.editing,
    this.errorMessage,
    this.verification,
  });

  final int stepIndex;
  final String? roleId;
  final String? avatarPath;
  final Country hqCountry;
  final String? hqCity;
  final List<String> sectorIds;
  final PickedFile? logo;
  final Set<String> coverageIds;
  final Set<String> channelIds;
  final String? supplierTypeId;
  final Set<String> shippingIds;
  final PickedFile? crFile;
  final BusinessProfileStatus status;
  final String? errorMessage;

  /// حالة التوثيق بعد الإرسال.
  final AccountVerification? verification;

  bool get isSubmitting => status == BusinessProfileStatus.submitting;

  /// لتغيير حقل لـ null استعمل دالة: copyWith(hqCity: () => null).
  BusinessProfileState copyWith({
    int? stepIndex,
    String? roleId,
    ValueGetter<String?>? avatarPath,
    Country? hqCountry,
    ValueGetter<String?>? hqCity,
    List<String>? sectorIds,
    ValueGetter<PickedFile?>? logo,
    Set<String>? coverageIds,
    Set<String>? channelIds,
    String? supplierTypeId,
    Set<String>? shippingIds,
    ValueGetter<PickedFile?>? crFile,
    BusinessProfileStatus? status,
    String? errorMessage,
    AccountVerification? verification,
  }) {
    return BusinessProfileState(
      stepIndex: stepIndex ?? this.stepIndex,
      roleId: roleId ?? this.roleId,
      avatarPath: avatarPath != null ? avatarPath() : this.avatarPath,
      hqCountry: hqCountry ?? this.hqCountry,
      hqCity: hqCity != null ? hqCity() : this.hqCity,
      sectorIds: sectorIds ?? this.sectorIds,
      logo: logo != null ? logo() : this.logo,
      coverageIds: coverageIds ?? this.coverageIds,
      channelIds: channelIds ?? this.channelIds,
      supplierTypeId: supplierTypeId ?? this.supplierTypeId,
      shippingIds: shippingIds ?? this.shippingIds,
      crFile: crFile != null ? crFile() : this.crFile,
      status: status ?? this.status,
      errorMessage: errorMessage,
      verification: verification ?? this.verification,
    );
  }

  @override
  List<Object?> get props => [
    stepIndex,
    roleId,
    avatarPath,
    hqCountry,
    hqCity,
    sectorIds,
    logo,
    coverageIds,
    channelIds,
    supplierTypeId,
    shippingIds,
    crFile,
    status,
    errorMessage,
    verification,
  ];
}
