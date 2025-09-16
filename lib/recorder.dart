import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:expense_tracker_app/Home.dart';
import 'package:expense_tracker_app/Services/model.dart';
import 'package:expense_tracker_app/Services/model2.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:expense_tracker_app/Services/db.dart';

class Recorder extends StatefulWidget {
  const Recorder({super.key});

  @override
  State<Recorder> createState() => _RecorderState();
}

class _RecorderState extends State<Recorder> {
  int _selectedIndex = 1; // 0 = none, 1 = expense, 2 = income
  DateTime _selectedDate = DateTime.now();
  DateTime _IselectDate = DateTime.now();
  final List<String> _catergories = ["Select Category", "Food", "Travel", "Bills", "Shopping", "Other"];
  String? _selectedCategory = "Select Category";
  final List<String> _payCate = ["Select Payment" , "cash", "Online Payment", "Card", "cheque"];
  String? _PaySelecCat = "Select Payment";
  String? type1;
  String? type2;

  var nameC = new TextEditingController();
  var priceC = new TextEditingController();

  var SourceC = new TextEditingController();
  var InComeC = new TextEditingController();


  Future<void> _pickdate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _iPickedDate(BuildContext context) async{
    final DateTime? Ipicked = await showDatePicker(context: context,
        initialDate: _IselectDate,
        firstDate: DateTime(2000), lastDate: DateTime(2100));
    if(Ipicked != null && Ipicked != _IselectDate){
      setState(() {
        _IselectDate = Ipicked;
      });
    }
  }

  @override
  void dispose() {
    nameC.dispose();
    priceC.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Record"),
        backgroundColor: Colors.white,
      ),
      body: Container(
        height: MediaQuery.of(context).size.height,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white10, Colors.white],
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
          ),
        ),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 70,
                    width: MediaQuery.of(context).size.width / 2.2,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        setState(() {
                          _selectedIndex = 1;// Expense selected

                        });
                      },
                      icon: const Icon(
                        Icons.arrow_upward_outlined,
                        color: Colors.white,
                        size: 20,
                      ),
                      label: const Text(
                        "Expense",
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                        _selectedIndex == 1 ? Colors.blueAccent : Colors.grey,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        shadowColor: Colors.black54,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    height: 70,
                    width: MediaQuery.of(context).size.width / 2.2,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        setState(() {
                          _selectedIndex = 2;// Income selected
                        });
                      },
                      icon: const Icon(
                        Icons.arrow_downward_outlined,
                        color: Colors.white,
                        size: 20,
                      ),
                      label: const Text(
                        "Income",
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                        _selectedIndex == 2 ? Colors.green : Colors.grey,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        shadowColor: Colors.black54,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.all(12),
              child: Column(
                children: [
                  _getPage()
              ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _getPage(){
    if(_selectedIndex == 1) {
      return ExpensePage();
    }else{
      return incomePage();
    }
  }



  Widget ExpensePage() {
    return Container(
      child: Column(
        children: [
          TextField(
            controller: nameC,
            decoration: InputDecoration(
              hintText: "Name of the Thing Which you buy",
              labelText: "Name",
              labelStyle: const TextStyle(color: Colors.blueGrey, fontWeight: FontWeight.w600),
              hintStyle: const TextStyle(color: Colors.grey),
              filled: true,
              fillColor: Colors.grey[100],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.blueGrey, width: 1.5),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.blueGrey, width: 1.5),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.blueAccent, width: 2),
              ),
              prefixIcon: const Icon(Icons.description, color: Colors.blueGrey),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: priceC,
            decoration: InputDecoration(
              hintText: "Price",
              labelText: "Price",
              labelStyle: const TextStyle(color: Colors.blueGrey, fontWeight: FontWeight.w600),
              hintStyle: const TextStyle(color: Colors.grey),
              filled: true,
              fillColor: Colors.grey[100],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.blueGrey, width: 1.5),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.blueGrey, width: 1.5),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.blueAccent, width: 2),
              ),
              prefixIcon: const Icon(Icons.currency_rupee, color: Colors.blueGrey),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.calendar_today, color: Colors.black54),
              const SizedBox(width: 8),
              Text(
                "${_selectedDate.day} - ${_selectedDate.month} - ${_selectedDate.year}",
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: () {
                  _pickdate(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text("Pick A Date"),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blueGrey, width: 1.5),
                color: Colors.grey[100],
              ),
              child: DropdownButton<String>(
                value: _selectedCategory,
                isExpanded: true,
                underline: const SizedBox(),
                icon: const Icon(Icons.arrow_drop_down, color: Colors.blueGrey),
                style: const TextStyle(color: Colors.black87, fontSize: 16),
                items: _catergories.map((String category) {
                  return DropdownMenuItem(
                    value: category,
                    child: Text(category),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedCategory = newValue!;
                    type1 =  newValue == "Select Category" ? null : newValue;
                  });
                },
              ),
            ),
          ),
          const SizedBox(height: 12),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blueGrey, width: 1.5),
                color: Colors.grey[100],
              ),
              child: DropdownButton(
                isExpanded: true,
                underline: const SizedBox(),
                icon: const Icon(Icons.arrow_drop_down, color: Colors.blueGrey),
                style: const TextStyle(color: Colors.black87, fontSize: 16),
                value: _PaySelecCat,
                items: _payCate.map((String patcat) {
                  return DropdownMenuItem(
                    value: patcat,
                    child: Text(patcat),
                  );
                }).toList(),
                onChanged: (String? newValued) {
                  setState(() {
                    _PaySelecCat = newValued!;
                    type2 = newValued == "Select Payment" ? null : newValued;
                  });
                },
              ),
            ),
          ),

          SizedBox(height: 12,),
          Container(
            margin: EdgeInsets.symmetric(vertical: 12 ,horizontal: 10),
            child: Column(

              crossAxisAlignment: CrossAxisAlignment.center,

              children: [
                Container(
                  height: 60,
                  width: 120,
                  child: ElevatedButton(onPressed: () async{
                    String namec = nameC.text.trim();
                    int? pricec = int.tryParse(priceC.text.trim());
                    if(pricec == null){
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("please enter a valid number for the income")));
                    }
                    String date = (_selectedDate).toIso8601String();
                    String typ1 = type1.toString();
                    String typ2 = type2.toString();

                    try{
                      if(namec.isEmpty || pricec == null || date.isEmpty || typ1.isEmpty || typ2.isEmpty){
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Enter all the fields !!")));

                      }else{
                        await FireDB().addExpense(track(uid: DateTime.now() , name: namec, price: pricec , date: _selectedDate , typeCat: typ1, TypeCat2: typ2), context);

                        Navigator.push(context, MaterialPageRoute(builder: (context) => Home()));
                      }


                    }catch(e){
                      print(e);
                    }

                  },
                    style:  ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      backgroundColor: Colors.blue,


                    ),
                    child: Text("Add" , style: TextStyle(color: Colors.white , fontWeight: FontWeight.bold , fontSize: 22),) ,
                  ),
                )
              ],
            ),
          )

        ],
      ),
    );
  }

  Widget incomePage() {
    return Container(
      child: Column(
        children: [
          SizedBox(height: 12,),
          TextField(
            controller: SourceC,
            decoration: InputDecoration(
              labelText: "Source",
              hintText: "Enter Income Source",
              labelStyle: const TextStyle(color: Colors.blueGrey, fontWeight: FontWeight.w600),
              hintStyle: const TextStyle(color: Colors.grey),
              filled: true,
              fillColor: Colors.grey[100],
              prefixIcon: const Icon(Icons.business_center, color: Colors.blueGrey),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.blueGrey, width: 1.5),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.blueGrey, width: 1.5),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.blueAccent, width: 2),
              ),
            ),
          ),
          SizedBox(height: 12,),
          TextField(
            controller: InComeC,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: "Income",
              hintText: "Enter Amount",
              labelStyle: const TextStyle(color: Colors.blueGrey, fontWeight: FontWeight.w600),
              hintStyle: const TextStyle(color: Colors.grey),
              filled: true,
              fillColor: Colors.grey[100],
              prefixIcon: const Icon(Icons.currency_rupee, color: Colors.blueGrey),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.blueGrey, width: 1.5),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.blueGrey, width: 1.5),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.green, width: 2),
              ),
            ),
          ),
          SizedBox(height: 20,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.calendar_today, color: Colors.blueGrey),
              SizedBox(width: 8,),
              Text(
                "${_IselectDate.day} - ${_IselectDate.month} - ${_IselectDate.year}",
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
              SizedBox(width: 12,),
              ElevatedButton(onPressed: (){
               _iPickedDate(context);
              },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey ,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)
                    ),

                  ),
                  child: Text("Pick Date" , style: TextStyle(color: Colors.white , fontWeight: FontWeight.bold),))


    ]),
              SizedBox(height: 26,),
              Container(
                width: 90,
                height: 60,
                margin: EdgeInsets.symmetric(horizontal: 10 , vertical: 12),

                child: ElevatedButton(
                  onPressed: () async {
                    String sourC = SourceC.text.trim();

                      int? inComC = int.tryParse(InComeC.text.trim());
                      if(inComC == null){
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please enter a valid number for income")));
                      }

                    String Date2 = (_IselectDate).toIso8601String();
                    try{
                      if(sourC.isEmpty || inComC == null || Date2.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Fill all the field")));
                      }else{
                        await FireDB().addIncome(income(
                          uid2: DateTime.now(),
                            source: sourC,
                            inCome: inComC,
                            date2: _IselectDate
                        ),
                            context);
                      Navigator.push(context, MaterialPageRoute(builder: (context) => Home()));
                      }

                    }catch(e){
                      print(e);
                    }


                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    elevation: 3,
                  ),
                  child: const Text("Add", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
            ],

      ),
    );
  }

}
