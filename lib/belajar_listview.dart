import 'package:flutter/material.dart';

class CashierPage extends StatefulWidget {
  const CashierPage({super.key});

  @override
  State<CashierPage> createState() => _CashierPageState();
}

class _CashierPageState extends State<CashierPage>
  with SingleTickerProviderStateMixin {

  List <Map<String, dynamic>> product = [
    {
      "name":"Mie Samyang",
      "image":"assets/images/samyang.jpeg",
      "price":20000,
      "stock":"20",
      "qty" : "0",
    },
    {
      "name":"Fitbar",
      "image":"assets/images/fitbar.png",
      "price":5000,
      "stock":"25",
      "qty" : "0",
    },
    {
      "name":"Japota Honey Butter",
      "image":"assets/images/japota.jpeg",
      "price":11000,
      "stock":"10",
      "qty" : "0",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Padding(padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                children: [
                  Text(
                    "Cashier App",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  Text(
                    "Semoga Harimu Menyenangkan",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: "Cari Produk",
                      hintStyle: TextStyle(
                        color: Colors.grey,
                        fontSize: 15,
                        fontWeight: FontWeight.w500
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.black,
                        ),
                        borderRadius: BorderRadius.circular(10) 
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.black, width: 2,
                        ),
                        borderRadius: BorderRadius.circular(10) 
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              ),
              Expanded(
                    child:ListView.separated(
                      separatorBuilder: (context, index) { // pemisah antar item (widget pemisah)
                        return SizedBox(height: 10); // setiap item ada jarak 10
                      }, 
                      itemCount: product.length, // seberapa banyak item yang akan ditampilkan di dalam list view (= looping)
                      itemBuilder: (context, index){
                        return Container (
                          width: double.infinity,
                          height: 120,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.grey[300],
                          ),
                          child: Row (
                            children: [
                              Container (
                                height: 120,
                                width: 120,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    bottomLeft: Radius.circular(10),
                                  ),
                                  image: DecorationImage(
                                    image: AssetImage("${product[index]["image"]}"),
                                    fit: BoxFit.cover
                                  ),
                                ),
                              ),
                              SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("${product[index]["name"]}", 
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500
                                    ),
                                    ),
                                  Text("Stock : ${product[index]["stock"]}",
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: Colors.grey[700],
                                    ),
                                    ),
                                  Text("Rp. ${product[index]["price"]}",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.grey[700],
                                    ),
                                    ),
                                ],
                              )
                            ],
                          )
                        );
                      }, 
                      ),
                  ),
            ],
          )
          )
        ],
      ),
    );
  }
}