 import 'dart:core';

class trackName{
  static const String uid = "uid";
  static const String name = "name";
  static const String price = "price";
  static const String date = "date";
  static const String typeCat = "typeCat";
  static const String TypeCat2 = "TypeCat2";

  static const String Source = "Source";
  static const String income = "income";
  static const String tableName = "tableName";
  static const List<String> values = [uid , name , price , date , typeCat , TypeCat2 , Source  , income];
 }
 class track{
  late final int? uid;
  late final String name;
  late final int? price;
  late final DateTime? date;
  late final String typeCat;
  late final String TypeCat2;
  late final String Source;
  late final String income;

  track({
    this.uid,
    required this.name,
    required this.price,
    required this.date,
    required this.typeCat,
    required this.TypeCat2,
    required this.Source,
    required this.income
 });


  track copy({
    int? id,
    String? name ,
    int? price,
    DateTime? date,
    String? typeCat,
    String? TypeCat2,
    String? source,
    String? income
 }){
    return track(
      uid:  uid?? this.uid,
        name: name ?? this.name,
        price: price ?? this.price,
        date: date ?? this.date,
        typeCat: typeCat ?? this.typeCat,
        TypeCat2: TypeCat2 ?? this.TypeCat2,
        Source: Source ?? this.Source,
        income: income ?? this.income
    );
  }

  static track fromJson(Map<String , Object?> json){
    return track(
      uid: json[trackName.uid] as int?,
        name: json[trackName.name] as String? ?? '',
        price: json[trackName.price] as int?,
        date: json[trackName.date] as DateTime?,
        typeCat: json[trackName.typeCat] as String? ?? '',
        TypeCat2: json[trackName.TypeCat2] as String? ?? '',
        Source: json[trackName.Source] as String? ?? '',
        income: json[trackName.income] as String? ?? ''
    );
  }
  Map<String , Object?> toJson(){
    return{
      trackName.uid : uid,
      trackName.name : name,
      trackName.price : price,
      trackName.date : date?.toIso8601String(),
      trackName.typeCat : typeCat,
      trackName.TypeCat2 : TypeCat2,
      trackName.Source : Source,
      trackName.income : income,

    };
  }

 }