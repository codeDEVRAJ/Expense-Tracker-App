import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:expense_tracker_app/Services/db.dart';
import 'package:expense_tracker_app/profile.dart';
import 'package:expense_tracker_app/recorder.dart';
import 'package:flutter/material.dart';
import 'Services/model.dart';
import 'Services/model2.dart';
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
List<String> datas = [];
  int totalIncome = 0;
  int totalExpense = 0;
  int balance = 0;

  Future<void> loadIncome() async {
 int? exp = await FireDB().getTotalExpense();
 int? inc = await FireDB().getTotalIncome();
 setState(() {
   totalExpense = exp ?? 0;
   totalIncome = inc ?? 0;
   balance = (inc ?? 0) - ( exp ?? 0) ;

 });


  }

Future<void> LoadMonthExp() async {
  Map<String, int>? dats = await FireDB().getMonthExp();
  setState(() {
    datas.clear();
    if (dats != null) {
      print("Received monthly data: $dats"); // Debug print
      dats.forEach((key, value) {
        datas.add("$key : ₹$value");
      });
    } else {
      print("No monthly data received"); // Debug print
    }
  });
}

List<Map<String , dynamic>> transactionList = [];
Future<void> getReacentTrans() async{
    List<Map<String, dynamic>> trans = await FireDB().getRecentTransactions();
    setState(() {
      transactionList.clear();
      if(trans.isNotEmpty){
          transactionList.addAll(trans);
      }
    });
}

@override
void initState() {
  super.initState();
  loadIncome();
  LoadMonthExp();
  getReacentTrans();
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: RefreshIndicator(
          onRefresh: () async {
            await loadIncome();
            await LoadMonthExp();
          },

          child: Container(

            width: MediaQuery.of(context).size.width,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.white, Colors.black],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Profile Avatar (top right)
                Container(
                  alignment: Alignment.topRight,
                  margin: const EdgeInsets.fromLTRB(0, 50, 20, 20),
                  child: InkWell(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => Profile()));
                    },
                    child: const CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.black54,
                      child: Icon(Icons.person_4, color: Colors.white ,),
                    ),
                  ),
                ),

                // Balance Row with 2 Cards (responsive)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    children: [
                      // Current Balance Card
                      Expanded(
                        child: Card(
                          elevation: 10,
                          shadowColor: Colors.black54,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Container(
                            height: 120,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              gradient: const LinearGradient(
                                colors: [Colors.white, Colors.grey],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                            ),
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Current Balance",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                    fontSize: 18,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                 balance >=0 ? "₹ $balance" : "Exceed",
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 16),

                      // Total Amount Card
                      Expanded(
                        child: Card(
                          elevation: 10,
                          shadowColor: Colors.black54,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Container(
                            height: 120,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              gradient: const LinearGradient(
                                colors: [Colors.grey, Colors.white],
                                begin: Alignment.topRight,
                                end: Alignment.bottomLeft,
                              ),
                            ),
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  "Total Amount",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  "$totalIncome",
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                Container(
                  margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                  child: Card(
                    elevation: 10,
                    shadowColor: Colors.black54,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        gradient: const LinearGradient(
                          colors: [Colors.indigoAccent, Colors.blueAccent],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title
                          const Text(
                            "Total Expenses This Month",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 22,
                            ),
                          ),
                          const SizedBox(height: 12),

                          // Expense list (later replace with ListView.builder)
                          SizedBox(// limit height so it doesn’t overflow
                            child: ListView.builder(
                              itemCount: datas.length,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                return Container(
                                  margin: const EdgeInsets.symmetric(vertical: 4),
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    datas[index],

                                    style: const TextStyle(color: Colors.white, fontSize: 16),
                                  ),
                                );
                              },
                            ),
                          )

                        ],
                      ),
                    ),
                  ),
                ),

                Container(


                  child: ListView.builder(
                    itemCount: transactionList.length,
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      padding: EdgeInsets.all(16),
                      itemBuilder: (context , index){
                        var t = transactionList[index];
                      return Container(
                        margin: EdgeInsets.symmetric(horizontal: 12 , vertical: 10),
                        padding: EdgeInsets.all(16),
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(

                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.white),
                          gradient: LinearGradient(colors: [
                            Colors.black54,
                            Colors.lightBlueAccent
                          ],
                          begin: Alignment.topRight,
                            end: Alignment.bottomLeft
                          ),
                          boxShadow: [BoxShadow(
                            blurRadius: 8,
                            spreadRadius: 17,
                            offset: Offset(4, 6),
                            color: Colors.black54.withOpacity(0.2),
                          )]
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("${t["name"]}" , style: TextStyle(color: Colors.black , fontWeight: FontWeight.bold , fontSize: 22),),
                            SizedBox(height: 6,),
                            Row(
                              children: [
                                Text("${t["category"]}" , style: TextStyle(color: Colors.white , fontSize: 18 , fontWeight: FontWeight.bold),),
                                SizedBox(width: 20,),
                                Text(" ₹ ${t["price"]}" , style: TextStyle(color: Colors.white , fontWeight: FontWeight.bold , fontSize: 18),),
                              ],
                            ),
                            SizedBox(height: 6,),
                            Text("${t["method"]}" , style: TextStyle(color: Colors.black54 , fontSize: 18 , fontWeight: FontWeight.bold), ),
                            SizedBox(height: 6,),
                            Text("${t["date"].day} - ${t["date"].month} - ${t["date"].year}" , style: TextStyle(color: Colors.black54 , fontSize: 18 , fontWeight: FontWeight.bold), ),


                          ],
                        ),
                      );
                      },
                      ),
                ),





                // Later you can add Recent Transactions / Graphs etc.
              ],
            ),
          ),
        ),

      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => Recorder()));
        },
        child: Icon(Icons.add, color: Colors.white, size: 40),
        shape: CircleBorder(),
        backgroundColor: Colors.black,
        elevation: 3,
        splashColor: Colors.white,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat, // 👈 bottom-right fix

    );
  }
}
