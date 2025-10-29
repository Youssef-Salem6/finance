import 'package:bloc/bloc.dart';
import 'package:finance/model/financeModel.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:meta/meta.dart';

part 'add_data_state.dart';

class AddDataCubit extends Cubit<AddDataState> {
  AddDataCubit() : super(AddDataInitial());

  addData(FinanceModel? financeModel) async {
    emit(AddDataLoading());
    try {
      await Hive.box<FinanceModel>("financeBox").add(financeModel!);
      emit(AddDataSuccess());
      // ignore: unused_catch_clause
    } on Exception catch (e) {
      emit(AddDataFail());
    }
  }
}
