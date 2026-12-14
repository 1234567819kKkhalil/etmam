import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/features/projects/domain/entities/project_category.dart';
import 'package:etmam/features/projects/domain/entities/projects_query.dart';
import 'package:etmam/features/projects/presentation/projects_market.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('every market opens its own details screen', () {
    expect(ProjectsMarket.sale.details('p-1'), AppRoutes.projectDetails('p-1'));
    expect(ProjectsMarket.auction.details('p-1'), AppRoutes.auctionDetails('p-1'));
    expect(ProjectsMarket.privateDeal.details('p-1'), AppRoutes.privateProjectDetails('p-1'));
    expect(ProjectsMarket.sold.details('p-1'), AppRoutes.soldProjectDetails('p-1'));
  });

  test('auction has 32 categories and sorts by ending soon by default', () {
    expect(ProjectsMarket.auction.categories, contains(ProjectCategory.carWash));
    expect(ProjectsMarket.auction.defaultSort, ProjectSort.endingSoon);
    expect(ProjectsMarket.auction.hasEndingSoon, isTrue);
    for (final market in [ProjectsMarket.sale, ProjectsMarket.privateDeal, ProjectsMarket.sold]) {
      expect(market.categories, hasLength(34));
      expect(market.categories, containsAll([ProjectCategory.cars, ProjectCategory.electronics, ProjectCategory.animals]));
      expect(market.defaultSort, ProjectSort.newest);
      expect(market.hasEndingSoon, isFalse);
    }
  });
}
