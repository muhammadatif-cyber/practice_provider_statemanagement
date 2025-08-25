import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_practice/screens/provider/homescreenprovider.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 229, 227, 227),
      body: Container(
        margin: EdgeInsets.only(top: 30),
        child: Padding(
          padding: const EdgeInsets.all(50.0),
          //// there is calling the changenotifier //
          child: ChangeNotifierProvider<Homepageprovider>(
            create: (context) => Homepageprovider(),

            //// there is calling the provider /// consumer
            child: Consumer<Homepageprovider>(
              builder: (context, Provider, child) {
                return Column(
                  children: [
                    Text(
                      Provider.elegiblemessage.toString(),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: (Provider.iselegible == true)
                            ? Colors.green
                            : Colors.red,
                      ),
                    ),
                    SizedBox(height: 15),
                    TextField(
                      onChanged: (val) {
                        Provider.checkelegible(int.parse(val));
                      },
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 9,
                          horizontal: 110,
                        ),
                        hintText: 'Enter Age',
                        hintStyle: TextStyle(fontWeight: FontWeight.bold),
                        fillColor: Colors.white,
                        filled: true,
                        border: OutlineInputBorder(
                          borderSide: BorderSide(width: 2),
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.black, width: 2),
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.black, width: 2),
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),

                    Text(
                      'If you Enter any integer number just you have to show that you are elegible or Not ',
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
