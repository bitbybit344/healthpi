import 'package:flutter/material.dart';
import 'package:healthpi/model/doctor.dart';

import '../methods/get_doc_data.dart';

class SearchResult extends StatefulWidget {
  const SearchResult({Key? key}) : super(key: key);

  @override
  State<SearchResult> createState() => _SearchResultState();
}

bool IsLoading = true;

List<Doctor> docList = [];

class _SearchResultState extends State<SearchResult> {
  @override
  initState() {
    super.initState();
    IsLoading = true;
    docList = getDocData();

    IsLoading = false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: const Text('doctors'),
      //   centerTitle: true,
      // ),
      body: Container(
        child: IsLoading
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
                    return doctor_ListTile(index: index);
                  },
                ),
              ),
      ),
    );
  }
}

class doctor_ListTile extends StatelessWidget {
  doctor_ListTile({
    Key? key,
    required this.index,
  }) : super(key: key);
  final int index;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(2),
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.grey,
          width: 1,
        ),
        borderRadius: BorderRadius.circular(10),
        color: Color.fromARGB(255, 211, 208, 208),
      ),
      // color: Color.fromARGB(255, 211, 208, 208),
      child: ListTile(
        title: Text(
          docList[index].name,
          style: const TextStyle(fontSize: 20),
        ),
        subtitle: Text(
          docList[index].qualification,
          style: const TextStyle(fontSize: 15),
        ),
        leading: CircleAvatar(
          backgroundImage: NetworkImage(
            docList[index].image,
          ),
        ),
      ),
    );
  }
}
