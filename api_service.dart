import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:engineerswant/models/project_models.dart'; // Add this import for ProjectExperienceResponse

class ApiService {
  // Base URLs
  static const String baseUrl = 'https://api.engineerswant.com/api';
  static const String publicBaseUrl = '$baseUrl/public';
  static const String customerBaseUrl = '$baseUrl/customer';

  // Headers
  static Map<String, String> get headers => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  static Map<String, String> getAuthHeaders(String token) => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    'Authorization': 'Bearer $token',
  };

  // ============ PUBLIC GET APIs ============

  /// GET: public/states
  static Future<Map<String, dynamic>> getStates() async {
    try {
      final response = await http.get(
        Uri.parse('$publicBaseUrl/states'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load states: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching states: $e');
    }
  }

  /// GET: public/district?state_id=X
  static Future<Map<String, dynamic>> getDistricts(int stateId) async {
    try {
      final response = await http.get(
        Uri.parse('$publicBaseUrl/district?state_id=$stateId'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load districts: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching districts: $e');
    }
  }

  /// GET: public/city?state_id=X&district_id=X
  static Future<Map<String, dynamic>> getCities(int stateId, int districtId) async {
    try {
      final response = await http.get(
        Uri.parse('$publicBaseUrl/city?state_id=$stateId&district_id=$districtId'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load cities: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching cities: $e');
    }
  }

  /// GET: public/project-experience (Raw JSON response)
  static Future<Map<String, dynamic>> getProjectExperience() async {
    try {
      final response = await http.get(
        Uri.parse('$publicBaseUrl/project-experience'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load project experience: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching project experience: $e');
    }
  }

  /// GET: public/project-experience (Typed response with model)
  static Future<ProjectExperienceResponse?> getProjectExperienceTyped() async {
    try {
      var url = Uri.parse('https://api.engineerswant.com/api/public/project-experience');
      var response = await http.get(url);
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return ProjectExperienceResponse.fromJson(data);
      } else {
        throw Exception("Failed to fetch project experience");
      }
    } catch (e) {
      print("Error in getProjectExperience: $e");
      return null;
    }
  }

  /// GET: public/experties
  static Future<Map<String, dynamic>> getExperties() async {
    try {
      final response = await http.get(
        Uri.parse('$publicBaseUrl/experties'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load experties: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching experties: $e');
    }
  }

  /// GET: public/project
  static Future<Map<String, dynamic>> getProjects() async {
    try {
      final response = await http.get(
        Uri.parse('$publicBaseUrl/project'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load projects: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching projects: $e');
    }
  }

  /// GET: public/homeapi
  static Future<Map<String, dynamic>> getHomeApi() async {
    try {
      final response = await http.get(
        Uri.parse('$publicBaseUrl/homeapi'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load home data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching home data: $e');
    }
  }

  /// GET: public/project-list
  static Future<Map<String, dynamic>> getProjectList({int page = 1}) async {
    try {
      final response = await http.get(
        Uri.parse('$publicBaseUrl/project-list?page=$page'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load project list: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching project list: $e');
    }
  }

  /// GET: public/project-details/{slug}
  static Future<Map<String, dynamic>> getProjectDetails(String slug) async {
    try {
      final response = await http.get(
        Uri.parse('$publicBaseUrl/project-details/$slug'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load project details: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching project details: $e');
    }
  }

  /// GET: public/client
  static Future<Map<String, dynamic>> getClients({int page = 1}) async {
    try {
      final response = await http.get(
        Uri.parse('$publicBaseUrl/client?page=$page'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load clients: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching clients: $e');
    }
  }

  /// GET: public/client-details/{id}
  static Future<Map<String, dynamic>> getClientDetails(int clientId) async {
    try {
      final response = await http.get(
        Uri.parse('$publicBaseUrl/client-details/$clientId'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load client details: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching client details: $e');
    }
  }

  // ============ CUSTOMER GET APIs (Require Authentication) ============

  /// GET: customer/profile
  static Future<Map<String, dynamic>> getCustomerProfile(String token) async {
    try {
      final response = await http.get(
        Uri.parse('$customerBaseUrl/profile'),
        headers: getAuthHeaders(token),
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load profile: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching profile: $e');
    }
  }

  /// GET: customer/basic-info
  static Future<Map<String, dynamic>> getBasicInfo(String token) async {
    try {
      final response = await http.get(
        Uri.parse('$customerBaseUrl/basic-info'),
        headers: getAuthHeaders(token),
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load basic info: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching basic info: $e');
    }
  }

  /// GET: customer/contact-info
  static Future<Map<String, dynamic>> getContactInfo(String token) async {
    try {
      final response = await http.get(
        Uri.parse('$customerBaseUrl/contact-info'),
        headers: getAuthHeaders(token),
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load contact info: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching contact info: $e');
    }
  }

  /// GET: customer/dashboard
  static Future<Map<String, dynamic>> getDashboard(String token) async {
    try {
      final response = await http.get(
        Uri.parse('$customerBaseUrl/dashboard'),
        headers: getAuthHeaders(token),
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load dashboard: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching dashboard: $e');
    }
  }

  /// GET: customer/bank-info
  static Future<Map<String, dynamic>> getBankInfo(String token) async {
    try {
      final response = await http.get(
        Uri.parse('$customerBaseUrl/bank-info'),
        headers: getAuthHeaders(token),
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load bank info: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching bank info: $e');
    }
  }

  /// GET: customer/company-info
  static Future<Map<String, dynamic>> getCompanyInfo(String token) async {
    try {
      final response = await http.get(
        Uri.parse('$customerBaseUrl/company-info'),
        headers: getAuthHeaders(token),
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load company info: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching company info: $e');
    }
  }

  /// GET: customer/alllead
  static Future<Map<String, dynamic>> getAllLeads(String token, {int page = 1}) async {
    try {
      final response = await http.get(
        Uri.parse('$customerBaseUrl/alllead?page=$page'),
        headers: getAuthHeaders(token),
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load leads: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching leads: $e');
    }
  }

  /// GET: customer/leadhelper
  static Future<Map<String, dynamic>> getLeadHelper(String token) async {
    try {
      final response = await http.get(
        Uri.parse('$customerBaseUrl/leadhelper'),
        headers: getAuthHeaders(token),
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load lead helper: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching lead helper: $e');
    }
  }
}