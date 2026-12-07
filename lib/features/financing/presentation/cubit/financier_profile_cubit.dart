import 'package:equatable/equatable.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/features/financing/domain/entities/financier.dart';
import 'package:etmam/features/financing/domain/repositories/financing_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final class FinancierProfileState extends Equatable {
  const FinancierProfileState({this.status = LoadStatus.loading, this.financier, this.errorMessage});

  final LoadStatus status;
  final Financier? financier;
  final String? errorMessage;

  @override
  List<Object?> get props => [status, financier, errorMessage];
}

/// F03/F04 · ملف الممول. بيفتح فوراً بالبيانات اللي جاية من الكرت، وبيحدّثها من السيرفر.
class FinancierProfileCubit extends Cubit<FinancierProfileState> {
  FinancierProfileCubit(this._repository, {required this.id, Financier? initial})
    : super(
        initial == null
            ? const FinancierProfileState()
            : FinancierProfileState(status: LoadStatus.ready, financier: initial),
      );

  final FinancingRepository _repository;
  final String id;

  Future<void> load() async {
    if (state.financier == null) emit(const FinancierProfileState());
    final result = await _repository.getFinancier(id);
    if (isClosed) return;
    result.fold(
      (failure) => emit(
        FinancierProfileState(
          // إذا عنا نسخة من الكرت بنضل نعرضها
          status: state.financier == null ? LoadStatus.failure : LoadStatus.ready,
          financier: state.financier,
          errorMessage: failure.message,
        ),
      ),
      (financier) => emit(FinancierProfileState(status: LoadStatus.ready, financier: financier)),
    );
  }
}
