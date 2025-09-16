import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:expense_tracker_app/Services/model.dart';
import 'package:expense_tracker_app/Services/model2.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FireDB {
  Future<void> addExpense(track trck, BuildContext context) async {
    FirebaseFirestore db = FirebaseFirestore.instance;
    String uid = FirebaseAuth.instance.currentUser!.uid;
    await db.collection("users").doc(uid).collection("Expense").doc(DateTime.now().toString()).set(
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

  Future<void> addIncome(income inc, BuildContext context) async {
    FirebaseFirestore db = FirebaseFirestore.instance;
    String uid = FirebaseAuth.instance.currentUser!.uid;
    try {
      await db.collection("users").doc(uid).collection("incomE").doc(DateTime.now().toString()).set(
        inc.toJson(),
      ).then((value) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Income Added Successfully")),
        );
      });
    } catch (e) {
      print(e);
    }
  }

  Future<List<track>?> ReadAllExpense() async {
    FirebaseFirestore db = FirebaseFirestore.instance;
    String uid = FirebaseAuth.instance.currentUser!.uid;
    QuerySnapshot snapshot = await db.collection("users").doc(uid).collection("Expense").get();
    return snapshot.docs.map((doc) {
      return track.fromJson(doc.data() as Map<String, dynamic>);
    }).toList();
  }

  Future<List<income>?> readAllIcnome() async {
    FirebaseFirestore db = FirebaseFirestore.instance;
    String uid = FirebaseAuth.instance.currentUser!.uid;
    QuerySnapshot snapshot = await db.collection("users").doc(uid).collection("incomE").get();
    return snapshot.docs.map((doc) {
      return income.fromJson(doc.data() as Map<String, dynamic>);
    }).toList();
  }

  Future<int?> getTotalExpense() async {
    FirebaseFirestore db = FirebaseFirestore.instance;
    String uid = FirebaseAuth.instance.currentUser!.uid;
    QuerySnapshot snapshot = await db.collection("users").doc(uid).collection("Expense").get();
    int total = 0;
    for (var doc in snapshot.docs) {
      total += (doc["price"] as int);
    }
    return total;
  }

  Future<int?> getTotalIncome() async {
    FirebaseFirestore db = FirebaseFirestore.instance;
    String uid = FirebaseAuth.instance.currentUser!.uid;
    QuerySnapshot snapshot = await db.collection("users").doc(uid).collection("incomE").get();
    int totalI = 0;
    for (var doc in snapshot.docs) {
      totalI += (doc["inCome"] as int);  // Assuming field is "inCome"—confirm in model
    }
    return totalI;
  }

  Future<Map<String, int>?> getMonthExp() async {
    FirebaseFirestore db = FirebaseFirestore.instance;
    String uid = FirebaseAuth.instance.currentUser!.uid;
    QuerySnapshot snapshot = await db.collection("users").doc(uid).collection("Expense").get();
    DateTime now = DateTime.now();
    int currentMonth = now.month;
    int currentYear = now.year;
    Map<String, int> monthExp = {};

    for (var doc in snapshot.docs) {
      var data = doc.data() as Map<String, dynamic>;

      String category = data['typeCat'] ?? "Uncategorized";
      int amount = data['price'] ?? 0;

      DateTime date;
      try {
        if (data['date'] is Timestamp) {
          date = (data['date'] as Timestamp).toDate();
        } else if (data['date'] is String) {
          date = DateTime.parse(data['date'] as String);
        } else {
          continue;
        }
      } catch (e) {
        print("Error parsing date: $e");
        continue;
      }

      if (date.month == currentMonth && date.year == currentYear) {
        if (monthExp.containsKey(category)) {
          monthExp[category] = monthExp[category]! + amount;
        } else {
          monthExp[category] = amount;
        }
       ;
      }
    }


    return monthExp;
  }

  Future<List<Map<String, dynamic>>> getRecentTransactions() async {
    FirebaseFirestore db = FirebaseFirestore.instance;
    String uid = FirebaseAuth.instance.currentUser!.uid;
    QuerySnapshot snapshot = await db.collection("users").doc(uid).collection("Expense")
        .orderBy("date", descending: true)
        .limit(5)
        .get();

    List<Map<String, dynamic>> recentTrans = snapshot.docs.map((doc) {
      var data = doc.data() as Map<String, dynamic>;
      return {
        "name": data['name'] ?? 'No Name',
        "category": data['typeCat'] ?? 'Unknown',
        "method": data['TypeCat2'] ?? 'N/A',  // Note: "TypeCat2" vs "typeCat"—confirm casing
        "price": data['price'] ?? 0,
        "date": data['date'] is Timestamp
            ? (data['date'] as Timestamp).toDate()
            : DateTime.tryParse(data['date'].toString()),
      };
    }).toList();

    return recentTrans;
  }
}