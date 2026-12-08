import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:lms_design/model/brand_color_model.dart';

class ThemeService {
  static const _url =
      'https://lmsapi.hexalabes.com/api/Settings/branding-colors';

  Future<BrandColors?> fetchColors() async {
    final res = await http
        .get(Uri.parse(_url))
        .timeout(const Duration(seconds: 10));

    if (res.statusCode != 200) return null;

    final body = jsonDecode(res.body);
    if (body['success'] == true && body['data']?['configured'] == true) {
      return BrandColors.fromJson(
        Map<String, dynamic>.from(body['data']['colors']),
      );
    }
    return null;
  }
}
