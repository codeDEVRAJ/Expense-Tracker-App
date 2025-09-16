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
  Future<Map<String, int>?> getMonthExp() async {
    FirebaseFirestore db = FirebaseFirestore.instance;
    QuerySnapshot snapshot = await db.collection("Expense").get();
    DateTime now = DateTime.now();
    int currentMonth = now.month;
    int currentYear = now.year;
    Map<String, int> monthExp = {};

    for (var doc in snapshot.docs) {
      var data = doc.data() as Map<String, dynamic>;

      // Debug: Print the document data to see what's actually there
      print("Document data: $data");

      String category = data['typeCat'] ?? "Uncategorized";
      int amount = data['price'] ?? 0; // Make sure this matches your field name

      // Handle date parsing
      DateTime date;
      try {
        if (data['date'] is Timestamp) {
          date = (data['date'] as Timestamp).toDate();
        } else if (data['date'] is String) {
          date = DateTime.parse(data['date'] as String);
        } else {
          continue; // skip if invalid date format
        }
      } catch (e) {
        print("Error parsing date: $e");
        continue; // skip this document if date parsing fails
      }

      // Check if this expense is from the current month and year
      if (date.month == currentMonth && date.year == currentYear) {
        if (monthExp.containsKey(category)) {
          monthExp[category] = monthExp[category]! + amount;
        } else {
          monthExp[category] = amount;
        }

        // Debug: Print what we're adding
        print("Adding $category: $amount (Date: ${date.toString()})");
      }
    }

    // Debug: Print the final result
    print("Monthly expenses result: $monthExp");

    return monthExp;
  }
  Future<List<Map<String, dynamic>>> getRecentTransactions() async {
    FirebaseFirestore db = FirebaseFirestore.instance;

    // 🔥 Query Firestore, order by date (descending), take top 5
    QuerySnapshot snapshot = await db
        .collection("Expense")
        .orderBy("date", descending: true)
        .limit(5)
        .get();

    // Convert to a list of Maps
    List<Map<String, dynamic>> recentTrans = snapshot.docs.map((doc) {
      var data = doc.data() as Map<String, dynamic>;
      return {
        "name": data['name'] ?? 'No Name',
        "category": data['typeCat'] ?? 'Unknown',
        "method": data['TypeCat2'] ?? 'N/A',
        "price": data['price'] ?? 0,
        "date": data['date'] is Timestamp
            ? (data['date'] as Timestamp).toDate()
            : DateTime.tryParse(data['date'].toString()),
      };
    }).toList();

    return recentTrans;
  }
}

