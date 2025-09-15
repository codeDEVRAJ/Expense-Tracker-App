class IcnName{
  static const String uid2 = "uid2";
  static const String source = "source";
  static const String inCome = "inCome";
  static const String date2 = "date2";
  static const List<String> values = ["uid2" , "source" , "inCome" , "date2"];
}


class income{
late final DateTime? uid2;
late final String? source;
late final String? inCome;
late final DateTime? date2;


income({
  this.uid2,
  required this.source,
  required this.inCome,
  required this.date2,
});

static income fromJson(Map<String , Object?> json){
  return income(
   uid2:  json[IcnName.uid2] as DateTime?,
    source: json[IcnName.source] as String?,
    inCome: json[IcnName.inCome] as String?,
    date2:  json[IcnName.date2] as DateTime,

  );
}
Map<String , Object?> toJson(){
  return{
    IcnName.uid2 : uid2?.toIso8601String(),
    IcnName.source : source,
    IcnName.inCome : inCome,
    IcnName.date2 : date2?.toIso8601String()

  };
}
}