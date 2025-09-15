import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:expense_tracker_app/Services/model.dart';
import 'package:expense_tracker_app/Services/model2.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

class FireDB {
  Future<void> addExpense(track trck, BuildContext context) async {
    FirebaseFirestore db = await FirebaseFirestore.instance;

    await db.collection("Expense").doc(DateTime.now().toString()).set(
      trck.toJson(),
    ).then((value) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Expense added Successfully")),
      );
    }).catchError((e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    });
  }
  
  Future<void> addIncome(income inc , BuildContext context) async{
    FirebaseFirestore db =await FirebaseFirestore.instance;
    try {
      await db.collection("incomE").doc(DateTime.now().toString()).set(
        inc.toJson(),
      ).then((value) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Income Added Succesfully")));
      });
    }catch(e){
      print(e);
    }

  }


  Future<List<track>?> ReadAllExpense() async{
    FirebaseFirestore db =  FirebaseFirestore.instance;
   QuerySnapshot snapshot = await db.collection("Expense").get();
   return snapshot.docs.map((doc) {
     return track.fromJson(doc.data() as  Map<String ,dynamic>);
   }).toList();
  }
  
  Future<List<income>?> readAllIcnome() async{
    FirebaseFirestore db = FirebaseFirestore.instance;
    QuerySnapshot snapshot = await db.collection("incomE").get();
    return snapshot.docs.map((doc) {
      return income.fromJson(doc.data() as Map<String , dynamic>);
    }).toList();
  }


  Future<int?> getTotalExpense() async{
    FirebaseFirestore db = FirebaseFirestore.instance;
    QuerySnapshot snapshot = await db.collection("Expense").get();
    int total = 0 ;
    for(var doc in snapshot.docs){
      total += (doc["price"] as int);

    }
    return total;
  }

  Future<int?> getTotalIncome() async{
    FirebaseFirestore db = FirebaseFirestore.instance;
    QuerySnapshot snapshot = await db.collection("incomE").get();
    int totalI = 0;
    for(var doc in snapshot.docs) {
      totalI += (doc["inCome"]! as int);
    }
    return totalI;
  }
}

