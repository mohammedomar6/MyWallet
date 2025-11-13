import 'package:hive/hive.dart';
part 'wellat_model.g.dart';
@HiveType(typeId: 0)
class WellatModel {
  @HiveField(0)
  int amount;
  @HiveField(1)
  String name ;
  @HiveField(2)
  DateTime date ;
  @HiveField(3)
  String category ;

  WellatModel({
    required this.amount,
    required this.name,
    required this.date,
    required this.category,
  });
}