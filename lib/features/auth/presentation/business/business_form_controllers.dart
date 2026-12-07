import 'package:etmam/features/auth/presentation/business/cubit/business_register_cubit.dart';
import 'package:flutter/widgets.dart';

/// كل حقول النص بالخطوات. عايشين بالصفحة عشان القيم ما تضيع لما يتنقّل بين الخطوات.
class BusinessFormControllers {
  final fullName = TextEditingController();
  final phone = TextEditingController();
  final password = TextEditingController();
  final companyName = TextEditingController();
  final brandName = TextEditingController();
  final establishedYear = TextEditingController();
  final fleetSize = TextEditingController();
  final pointsOfSale = TextEditingController();
  final crNumber = TextEditingController();

  BusinessTextValues get values => (
    fullName: fullName.text,
    phone: phone.text,
    password: password.text,
    companyName: companyName.text,
    brandName: brandName.text,
    establishedYear: establishedYear.text,
    fleetSize: fleetSize.text,
    pointsOfSale: pointsOfSale.text,
    crNumber: crNumber.text,
  );

  void dispose() {
    for (final controller in [
      fullName,
      phone,
      password,
      companyName,
      brandName,
      establishedYear,
      fleetSize,
      pointsOfSale,
      crNumber,
    ]) {
      controller.dispose();
    }
  }
}
