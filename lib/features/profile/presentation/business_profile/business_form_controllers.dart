import 'package:etmam/features/profile/presentation/business_profile/cubit/business_profile_cubit.dart';
import 'package:flutter/widgets.dart';

/// كل حقول النص بالخطوات. عايشين بالصفحة عشان القيم ما تضيع لما يتنقّل بين الخطوات.
class BusinessFormControllers {
  final fullName = TextEditingController();
  final companyName = TextEditingController();
  final brandName = TextEditingController();
  final establishedYear = TextEditingController();
  final fleetSize = TextEditingController();
  final pointsOfSale = TextEditingController();
  final crNumber = TextEditingController();

  BusinessTextValues get values => (
    fullName: fullName.text,
    companyName: companyName.text,
    brandName: brandName.text,
    establishedYear: establishedYear.text,
    fleetSize: fleetSize.text,
    pointsOfSale: pointsOfSale.text,
    crNumber: crNumber.text,
  );

  void dispose() {
    for (final controller in [fullName, companyName, brandName, establishedYear, fleetSize, pointsOfSale, crNumber]) {
      controller.dispose();
    }
  }
}
