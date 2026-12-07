import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/home/domain/entities/listings_query.dart';
import 'package:etmam/features/rent/domain/entities/rental.dart';
import 'package:etmam/features/rent/domain/repositories/rentals_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final class RentalsFilterState extends Equatable {
  const RentalsFilterState({required this.filter, this.count, this.counting = true});

  final RentalsFilter filter;

  /// «عرض 412 إعلان». null = لسا ما وصل.
  final int? count;
  final bool counting;

  RentalsFilterState copyWith({RentalsFilter? filter, int? Function()? count, bool? counting}) => RentalsFilterState(
    filter: filter ?? this.filter,
    count: count != null ? count() : this.count,
    counting: counting ?? this.counting,
  );

  @override
  List<Object?> get props => [filter, count, counting];
}

/// RL02 · فلتر الإيجار: الأقسام والمدد، الدولة والمدينة، سقف السعر، والموثوقين.
class RentalsFilterCubit extends Cubit<RentalsFilterState> {
  RentalsFilterCubit(this._repository, {required RentalsFilter initial, required this.defaultCountry})
    : super(RentalsFilterState(filter: initial));

  final RentalsRepository _repository;
  final Country defaultCountry;

  Timer? _debounce;
  int _request = 0;

  Country get currency => state.filter.country ?? defaultCountry;

  Future<void> refreshCount() async {
    final request = ++_request;
    emit(state.copyWith(counting: true));
    final result = await _repository.countRentals(state.filter);
    if (isClosed || request != _request) return;
    result.fold(
      (_) => emit(state.copyWith(counting: false)),
      (count) => emit(state.copyWith(count: () => count, counting: false)),
    );
  }

  /// null = «الكل».
  void toggleCategory(RentCategory? category) =>
      _update(state.filter.copyWith(categories: _toggle(state.filter.categories, category)));

  void toggleDuration(RentDuration? duration) =>
      _update(state.filter.copyWith(durations: _toggle(state.filter.durations, duration)));

  void selectCountry(Country country) {
    final filter = state.filter;
    final selected = filter.country == country ? null : country;
    final cap = filter.maxPrice;
    final newCurrency = selected ?? defaultCountry;
    _update(
      filter.copyWith(
        country: () => selected,
        city: () => null,
        maxPrice: () => cap == null || cap.country == newCurrency
            ? cap
            : PriceCap(amount: PriceCap.quickPicksFor(newCurrency)[1], country: newCurrency),
      ),
    );
  }

  void selectCity(String? city) => _update(state.filter.copyWith(city: () => city));

  void togglePriceCap({required bool enabled}) => _update(
    state.filter.copyWith(
      maxPrice: () => enabled ? PriceCap(amount: PriceCap.quickPicksFor(currency)[1], country: currency) : null,
    ),
  );

  void setPriceCap(PriceCap? cap) => _update(state.filter.copyWith(maxPrice: () => cap));

  void setVerifiedOnly({required bool value}) => _update(state.filter.copyWith(verifiedOnly: value));

  void clear() => _update(const RentalsFilter());

  static Set<T> _toggle<T>(Set<T> current, T? value) {
    if (value == null) return <T>{};
    return current.contains(value) ? ({...current}..remove(value)) : {...current, value};
  }

  void _update(RentalsFilter filter) {
    if (filter == state.filter) return;
    emit(state.copyWith(filter: filter, counting: true));
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () => unawaited(refreshCount()));
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
