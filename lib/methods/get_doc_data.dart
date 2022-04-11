import 'dart:convert';

import '../data_sample/doc_list.dart';
import '../model/doctor.dart';

List<Doctor> docList = [];
final List data = doc_list;

List<Doctor> getDocData() {
  // var responseData;
  // final data = jsonDecode(responseData.body);

  print(doc_list);
  for (Map<String, dynamic> i in data) {
    docList.add(Doctor.fromJson(i));
  }
  // isloading = false;
  print(docList);
  return docList;
}
