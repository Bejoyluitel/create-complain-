import 'dart:convert';
import 'dart:io';
// ignore: depend_on_referenced_packages
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://13.232.190.230:3301/api/";

  static Future<Map<String, dynamic>> submitComplaint({
    required int userId,
    required String complaintDetails,
    required String landmark,
    required int stateId,
    required int psId,
    required int districtId,
    required int municipalityGramPanchayatId,
    required int categoryOfPollutionId,
    required String areaType,
    List<File> images = const [],
  }) async {
    final url = Uri.parse("${baseUrl}complaints/createComplaint");

    // Convert images to base64 format as per API requirement
    List<Map<String, dynamic>> imageList = [];

    for (var img in images) {
      final bytes = await img.readAsBytes();
      final base64Img = base64Encode(bytes);
      final ext = img.path.split('.').last;

      imageList.add({"image_base64": base64Img, "image_ext": ext});
    }

    final body = {
      "user_id": userId,
      "complaint_details": complaintDetails,
      "landmark": landmark,
      "state_id": stateId,
      "ps_id": psId,
      "district_id": districtId,
      "municipality_gram_panchayat_id": municipalityGramPanchayatId,
      "catagorty_of_pollution_id": categoryOfPollutionId,
      "area_type": areaType,
      "createimageDto": imageList,
    };

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(body),
    );

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return {"success": true, "data": jsonDecode(response.body)};
    } else {
      return {
        "success": false,
        "statusCode": response.statusCode,
        "error": response.body,
      };
    }
  }
}
