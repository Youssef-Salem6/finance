part of 'fetch_data_cubit.dart';

@immutable
sealed class FetchDataState {}

final class FetchDataInitial extends FetchDataState {}

final class FetchDataLoading extends FetchDataState {}

final class FetchDataSuccess extends FetchDataState {}

// ignore: must_be_immutable
final class FetchDataFail extends FetchDataState {
  String error;
  FetchDataFail(this.error);
}
