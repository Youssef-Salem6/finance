part of 'add_data_cubit.dart';

@immutable
sealed class AddDataState {}

final class AddDataInitial extends AddDataState {}

final class AddDataLoading extends AddDataState {}

final class AddDataSuccess extends AddDataState {}

// ignore: must_be_immutable
final class AddDataFail extends AddDataState {}
