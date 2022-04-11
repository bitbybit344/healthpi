import 'package:flutter/material.dart';
import 'package:healthpi/screens/search_doc_res.dart';

class DoctorListTile extends StatelessWidget {
  DoctorListTile({
    Key? key,
    required this.index,
  }) : super(key: key);
  final int index;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(2),
      margin: const EdgeInsets.all(8),
      child: ListTile(
        title: Text(
          docList[index].name,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          docList[index].department,
          style: const TextStyle(fontSize: 15),
        ),
        trailing: CircleAvatar(
          backgroundImage: NetworkImage(
            docList[index].image,
          ),
        ),
      ),
    );
  }
}
