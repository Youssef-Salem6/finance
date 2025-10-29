import 'package:bloc/bloc.dart';
import 'package:finance/model/financeModel.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';
// ignore: depend_on_referenced_packages
import 'package:meta/meta.dart';

part 'fetch_data_state.dart';

class FetchDataCubit extends Cubit<FetchDataState> {
  FetchDataCubit() : super(FetchDataInitial());
  List<FinanceModel> financeList = [];
  List<FinanceModel> todayFinanceList = [];
  List<FinanceModel> dateFinanceList = [];
  double sum = 0, todaySum = 0;
  DateTime selectedDate = DateTime.now();
  fetchData() {
    emit(FetchDataLoading());
    try {
      financeList = Hive.box<FinanceModel>("financeBox").values.toList();
      todayFinanceList = Hive.box<FinanceModel>("financeBox")
          .values
          .toList()
          .where((element) =>
              DateFormat.yMMMEd().format(element.date) ==
              DateFormat.yMMMEd().format(DateTime.now()))
          .toList();
      fetchDataByDate(dateTime: selectedDate);
      sum = 0;
      todaySum = 0;
      for (var element in financeList) {
        sum += element.value;
      }

      for (var element in todayFinanceList) {
        todaySum += element.value;
      }

      emit(FetchDataSuccess());
    } on Exception catch (e) {
      emit(FetchDataFail(e.toString()));
    }

    return financeList;
  }

  fetchDataByDate({DateTime? dateTime}) {
    dateFinanceList = financeList
        .where(
          (element) =>
              DateFormat.yMMMEd().format(element.date) ==
              DateFormat.yMMMEd().format(
                dateTime ?? DateTime.now(),
              ),
        )
        .toList();
  }
}
