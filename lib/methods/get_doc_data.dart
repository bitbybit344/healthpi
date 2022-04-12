
import 'package:healthpi/screens/search_doc_res.dart';

import '../data_sample/doc_list.dart';
import '../model/doctor.dart';

List<Doctor> dataList = [];
final List data = doc_mock_data;

getDocData() {
  // final data = jsonDecode(responseData.body);

  // print(data);
  for (Map<String, dynamic> i in data) {
    dataList.add(Doctor.fromJson(i));
  }
  IsLoading = false;
  return dataList;
}