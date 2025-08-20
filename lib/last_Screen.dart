import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:corona_detector/screen_page.dart';
import 'package:corona_detector/states_service.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

class FinalScreen extends StatefulWidget {
  FinalScreen({Key? key}) : super(key: key);

  @override
  State<FinalScreen> createState() => FinalScreenState();
}

class FinalScreenState extends State<FinalScreen> {
  StatesServices statesServices = StatesServices();
  TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.black,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextFormField(
            style: TextStyle(color: Colors.white),
            controller: controller,
            onChanged: (value) {
              setState(() {});
            },
            decoration: InputDecoration(
                contentPadding: EdgeInsets.symmetric(horizontal: 20),
                hintText: 'Search with Country name',
                hintStyle: TextStyle(color: Colors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                )),
          ),
        ),
        Expanded(
            child: FutureBuilder(
          future: statesServices.countrieslist(),
          builder: (context, AsyncSnapshot<List<dynamic>> snapshot) {
            if (!snapshot.hasData) {
              return ListView.builder(
                  itemCount: 4,
                  itemBuilder: (context, index) {
                    return Shimmer.fromColors(
                      baseColor: Colors.grey.shade700,
                      highlightColor: Colors.grey.shade100,
                      child: Column(
                        children: [
                          ListTile(
                              title: Container(
                                height: 10,
                                width: 89,
                                color: Colors.white,
                              ),
                              subtitle: Container(
                                height: 10,
                                width: 89,
                                color: Colors.white,
                              ),
                              leading: Container(
                                height: 50,
                                width: 50,
                                color: Colors.white,
                              )),
                        ],
                      ),
                    );
                  });
            } else {
              return ListView.builder(
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {
                    String name = snapshot.data![index]['country'];
                    if (controller.text.isEmpty) {
                      return Column(
                        children: [
                          Card(
                            color: Colors.black,
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => ScreenPage(
                                            name: snapshot.data![index]
                                                ['country'],
                                            image: snapshot.data![index]
                                                ['countryInfo']['flag'],
                                            totalCases: snapshot.data![index]
                                                ['cases'],
                                            totalRecovered: snapshot.data![index]
                                                ['recovered'],
                                            totalDeaths: snapshot.data![index]
                                                ['deaths'],
                                            active: snapshot.data![index]
                                                ['active'],
                                            test: snapshot.data![index]
                                                ['tests'],
                                            todayRecovered: snapshot
                                                .data![index]['todayRecovered'],
                                            critical: snapshot.data![index]
                                                ['critical'])));
                              },
                              child: ListTile(
                                title: Text(
                                  snapshot.data![index]['country'],
                                  style: TextStyle(color: Colors.white),
                                ),
                                subtitle: Text(
                                    snapshot.data![index]['cases'].toString()),
                                leading: Image(
                                    height: 50,
                                    width: 50,
                                    image: NetworkImage(snapshot.data![index]
                                        ['countryInfo']['flag'])),
                              ),
                            ),
                          )
                        ],
                      );
                    } else if (name
                        .toLowerCase()
                        .contains(controller.text.toLowerCase())) {
                      return Column(
                        children: [
                          Card(
                            color: Colors.black,
                            child: ListTile(
                              title: Text(
                                snapshot.data![index]['country'],
                                style: TextStyle(color: Colors.white),
                              ),
                              subtitle: Text(
                                  snapshot.data![index]['cases'].toString()),
                              leading: Image(
                                  height: 50,
                                  width: 50,
                                  image: NetworkImage(snapshot.data![index]
                                      ['countryInfo']['flag'])),
                            ),
                          )
                        ],
                      );
                    } else {
                      return Container();
                    }
                  });
            }
          },
        ))
      ]),
    );
  }
}
