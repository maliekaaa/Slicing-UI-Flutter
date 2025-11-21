import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // untuk mengubah warna background 1 halaman
      appBar: AppBar(
        title: Text("Carrier",
        textAlign: TextAlign.center,
        style: TextStyle(fontWeight: FontWeight.bold)),
        automaticallyImplyLeading: false,
        toolbarHeight: 90,
        backgroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Container(
            height: 300,
            width: double.infinity,
            decoration: BoxDecoration(color: Colors.blue),
            child: Center(
              child: Icon(Icons.camera_enhance, 
              color: Colors.white, size: 80,)),
          ),
          SizedBox(height: 20),
          Padding(padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              Row (
                children: [
                  Expanded(
                    child: OutlinedButton( // button favorite
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.all(25),
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        side: BorderSide(
                          color: Colors.blue, width: 3),
                      ),
                      onPressed: (){}, 
                      child: Row (
                        children: [
                          Icon(Icons.star, 
                          color: Colors.blue[100], size: 30,
                          ),
                          Text ("Favorite",
                          style: TextStyle(
                            color: Colors.blue[100],
                            fontSize: 22,
                            fontWeight: FontWeight.bold
                          ),
                          )
                        ],
                    )),
                  ),
                  SizedBox(width: 20),
                  Expanded(
                    child: OutlinedButton( // button share
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.all(25),
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        side: BorderSide(
                          color: Colors.blue, width: 3),
                      ),
                      onPressed: (){}, 
                      child: Row (
                        children: [
                          Icon(Icons.share, 
                          color: Colors.blue[100], size: 30,
                          ),
                          Text ("Share",
                          style: TextStyle(
                            color: Colors.blue[100],
                            fontSize: 22,
                            fontWeight: FontWeight.bold
                          ),
                          )
                        ],
                    )),
                  ),
                ],
              ),
              SizedBox(height: 30),
              ElevatedButton( // button share
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.all(25),
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  side: BorderSide(
                    color: Colors.blue, width: 3),
                ),
                onPressed: (){}, 
                child: Center(
                  child:Text(
                  "Save As",
                  style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold
                ),
                ))
              ),
              SizedBox(height: 10),
              OutlinedButton( // button cancel
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.all(25),
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  side: BorderSide(
                    color: Colors.blue, width: 3),
                ),
                onPressed: (){}, 
                child: Center(
                  child:Text(
                  "Cancel",
                  style: TextStyle(
                  color: Colors.blue[100],
                  fontSize: 22,
                  fontWeight: FontWeight.bold
                ),
                )),
              ),
            ],
          )
          ),
        ],
      ),
    );
  }     
}