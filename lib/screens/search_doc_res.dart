import 'package:flutter/material.dart';
import 'package:healthpi/model/doctor.dart';
import 'package:healthpi/widgets/doctor_list_tile.dart';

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
                    return DoctorListTile(index: index);
                  },
                ),
              ),
      ),
    );
  }
}
