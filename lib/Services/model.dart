 import 'dart:core';

class trackName{
  static const String uid = "uid";
  static const String name = "name";
  static const String price = "price";
  static const String date = "date";
  static const String typeCat = "typeCat";
  static const String TypeCat2 = "TypeCat2";

  static const String tableName = "tableName";
  static const List<String> values = [uid , name , price , date , typeCat , TypeCat2];
 }
 class track{
  late final DateTime? uid;
  late final String name;
  late final int? price;
  late final DateTime? date;
  late final String typeCat;
  late final String? TypeCat2;


  track({
    this.uid,
    required this.name,
    required this.price,
    required this.date,
    required this.typeCat,
    required this.TypeCat2,

 });


  track copy({
    DateTime? uid,
    String? name ,
    int? price,
    DateTime? date,
    String? typeCat,
    String? TypeCat2,
 }){
    return track(
      uid:  uid?? this.uid,
        name: name ?? this.name,
        price: price ?? this.price,
        date: date ?? this.date,
        typeCat: typeCat ?? this.typeCat,
        TypeCat2: TypeCat2 ?? this.TypeCat2,
    );
  }

  static track fromJson(Map<String , Object?> json){
    return track(
      uid: json[trackName.uid] as DateTime?,
        name: json[trackName.name] as String? ?? '',
        price: json[trackName.price] as int?,
        date: json[trackName.date] as DateTime?,
        typeCat: json[trackName.typeCat] as String? ?? '',
        TypeCat2: json[trackName.TypeCat2] as String? ?? '',

    );
  }
  Map<String , Object?> toJson(){
    return{
      trackName.uid : uid?.toIso8601String(),
      trackName.name : name,
      trackName.price : price,
      trackName.date : date?.toIso8601String(),
      trackName.typeCat : typeCat,
      trackName.TypeCat2 : TypeCat2,


    };
  }

 }



 /*

  static const String Source = "Source";
  static const String income = "income";
    late final String Source;
  late final String income;

    String? source,
    String? income
            Source: json[trackName.Source] as String? ?? '',
        income: json[trackName.income] as String? ?? ''
       trackName.Source : Source,
      trackName.income : income,

    */