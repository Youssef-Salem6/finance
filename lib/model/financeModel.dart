import 'package:hive/hive.dart';
part 'financeModel.g.dart';

@HiveType(typeId: 1)
class FinanceModel extends HiveObject {
  @HiveField(0)
  String title;
  @HiveField(1)
  double value;
  @HiveField(2)
  DateTime date;

  FinanceModel({required this.date, required this.title, required this.value});
}
