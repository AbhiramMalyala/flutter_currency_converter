import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'api_call.dart';

class Currency_con extends StatefulWidget {
  // const Currency_con({super.key});
  State createState() => _Curreny_converter();
}

class _Curreny_converter extends State {
  final TextEditingController textEditingController = TextEditingController();

  double val = 0;
  @override
  Widget build(BuildContext context) {
    final out = OutlineInputBorder(
      borderSide: BorderSide(
        width: 2.0,
        strokeAlign: BorderSide.strokeAlignCenter,
      ),
      borderRadius: BorderRadius.all(Radius.circular(10)),
    );
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'CURRENCY CONVERTER',
          style: TextStyle(color: Colors.white),
        ),
        elevation: 0,
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
      ),
      backgroundColor: Colors.blueGrey,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // mainAxisA;
            Text(
              val.toString(),
              style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),

            Padding(
              padding: EdgeInsets.all(8.0),
              child: TextField(
                controller: textEditingController,
                style: TextStyle(
                  color: Colors.black,
                ),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  hintText: 'enter the amount in USD: ',
                  hintStyle: TextStyle(color: Colors.black),
                  prefixIcon: Icon(
                    Icons.attach_money,
                    color: Colors.black,
                  ),
                  prefixIconColor: Colors.white,
                  focusedBorder: out,
                  enabledBorder: out,
                ),
                keyboardType: TextInputType.numberWithOptions(decimal: true),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8.0),
              child: ElevatedButton(
                onPressed: () async {
                  Api_call api_call = Api_call();
                  double rate = await api_call.Currency_val();
                  setState(() {
                    val = double.parse(textEditingController.text) * rate;
                  });
                },
                style: ButtonStyle(
                  elevation: MaterialStatePropertyAll(40),
                  backgroundColor: MaterialStatePropertyAll(Colors.black),
                  foregroundColor: MaterialStatePropertyAll(Colors.white),
                  minimumSize: MaterialStatePropertyAll(
                    Size(double.infinity, 50),
                  ),
                  shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(10),
                    ),
                  )),
                ),
                child: const Text(
                  'CLICK ME',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
