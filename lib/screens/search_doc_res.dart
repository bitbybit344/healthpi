import 'package:flutter/material.dart';
import 'package:healthpi/model/doctor.dart';

import '../methods/get_doc_data.dart';

class SearchResult extends StatefulWidget {
  SearchResult({Key? key}) : super(key: key);

  @override
  State<SearchResult> createState() => _SearchResultState();
}

class _SearchResultState extends State<SearchResult> {
  bool isloading = true;

  List<Doctor> docList = [];
// TODO: add doctors model
  @override
  initState() {
    // super.initState();
    isloading = true;
    docList = getDocData();

    isloading = false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('doctors'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: isloading
            ? const Center(child: CircularProgressIndicator())
            : RefreshIndicator(
                onRefresh: () {
                  return Future.delayed(Duration(seconds: 1), () {
                    setState(() {
                      docList = getDocData();
                    });
                  });
                },
                child: ListView.builder(
                  itemCount: docList.length,
                  itemBuilder: (BuildContext context, int index) {
                    return ListTile(
                      title: Text(
                        docList[index].name,
                        style: TextStyle(fontSize: 20),
                      ),
                      subtitle: Text(
                        docList[index].qualification,
                        style: TextStyle(fontSize: 15),
                      ),
                      leading: CircleAvatar(
                        backgroundImage: NetworkImage(
                          docList[index].image,
                        ),
                      ),
                    );
                  },
                ),
              ),
      ),
    );
  }
}
