import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/services/media_picker.dart';
import 'package:etmam/features/auth/domain/entities/otp_challenge.dart';
import 'package:flutter/foundation.dart';

enum BusinessRegisterStatus { editing, submitting, otpSent, failure }

/// كل الاختيارات بالخطوات (النصوص بالـ controllers بالصفحة).
final class BusinessRegisterState extends Equatable {
  const BusinessRegisterState({
    required this.phoneCountry,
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
    this.acceptedTerms = false,
    this.status = BusinessRegisterStatus.editing,
    this.errorMessage,
    this.challenge,
  });

  final int stepIndex;
  final String? roleId;
  final Country phoneCountry;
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
  final bool acceptedTerms;
  final BusinessRegisterStatus status;
  final String? errorMessage;
  final OtpChallenge? challenge;

  bool get isSubmitting => status == BusinessRegisterStatus.submitting;

  /// لتغيير حقل لـ null استعمل دالة: copyWith(hqCity: () => null).
  BusinessRegisterState copyWith({
    int? stepIndex,
    String? roleId,
    Country? phoneCountry,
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
    bool? acceptedTerms,
    BusinessRegisterStatus? status,
    String? errorMessage,
    OtpChallenge? challenge,
  }) {
    return BusinessRegisterState(
      stepIndex: stepIndex ?? this.stepIndex,
      roleId: roleId ?? this.roleId,
      phoneCountry: phoneCountry ?? this.phoneCountry,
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
      acceptedTerms: acceptedTerms ?? this.acceptedTerms,
      status: status ?? this.status,
      errorMessage: errorMessage,
      challenge: challenge ?? this.challenge,
    );
  }

  @override
  List<Object?> get props => [
    stepIndex,
    roleId,
    phoneCountry,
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
    acceptedTerms,
    status,
    errorMessage,
    challenge,
  ];
}
