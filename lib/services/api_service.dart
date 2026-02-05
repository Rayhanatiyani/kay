import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import '../models/leave_model.dart';
import '../models/mission_model.dart';
import '../models/loan_model.dart';
import '../models/payslip_model.dart';
import '../models/personal_info_model.dart';
import '../models/exit_request_model.dart';
import '../models/complaint_model.dart';
import '../models/planning_model.dart';

class ApiService {
  static const String baseUrl = 'https://my.hrperfect.ma:3746/HRPERFECT/';
  static const String apiPath = 'rhapi.do';
  
  final http.Client _httpClient = http.Client();

  // ============= AUTHENTICATION =============
  Future<User> login(String login, String password) async {
    try {
      final response = await _httpClient.post(
        Uri.parse('$baseUrl$apiPath?do=authentificationMobile'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'login': login, 'pwd': password}),
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        final user = User.fromJson(jsonResponse);
        
        // Save auth token or session
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('user', jsonEncode(user.toJson()));
        await prefs.setString('login', login);
        
        return user;
      } else {
        throw Exception('Failed to login');
      }
    } catch (e) {
      throw Exception('Login error: $e');
    }
  }

  // ============= LEAVE / CONGÉS =============
  Future<List<Leave>> getMyLeaves() async {
    try {
      final response = await _httpClient.get(
        Uri.parse('$baseUrl$apiPath?do=mesConges'),
      );

      if (response.statusCode == 200) {
        try {
          final decoded = jsonDecode(response.body);

          // If API returns a list directly
          if (decoded is List) {
            return decoded.map((json) => Leave.fromJson(json)).toList();
          }

          // If API returns an object containing the list under a key
          if (decoded is Map<String, dynamic>) {
            // common keys that might hold the list
            final possibleKeys = ['data', 'mesConges', 'MESCONGES', 'result', 'items'];
            for (final k in possibleKeys) {
              if (decoded.containsKey(k) && decoded[k] is List) {
                return (decoded[k] as List).map((j) => Leave.fromJson(j)).toList();
              }
            }

            // fallback: find first value that is a List
            final listCandidate = decoded.values.firstWhere(
              (v) => v is List,
              orElse: () => null,
            );
            if (listCandidate is List) {
              return listCandidate.map((j) => Leave.fromJson(j)).toList();
            }
          }

          // If we reach here, decoding succeeded but format is unexpected — return empty list
          print('ApiService.getMyLeaves: unexpected response format: ${response.body}');
          return <Leave>[];
        } catch (e) {
          // Decoding failed (invalid JSON). Log body for debugging and return empty list.
          print('ApiService.getMyLeaves: failed to decode body: ${response.body}');
          return <Leave>[];
        }
      } else {
        // Non-200: log and return empty list instead of throwing to keep UI stable
        print('ApiService.getMyLeaves: HTTP ${response.statusCode} - ${response.body}');
        return <Leave>[];
      }
    } catch (e) {
      // Network or other error: log and return empty list
      print('ApiService.getMyLeaves error: $e');
      return <Leave>[];
    }
  }

  Future<Map<String, dynamic>> addLeave({
    required String dateDebut,
    required String dateFin,
    String libelle = '',
    String ttjourneDebut = 'tout',
    String ttjourneFin = 'tout',
  }) async {
    try {
      final response = await _httpClient.post(
        Uri.parse('$baseUrl$apiPath?do=addConges'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'libelle': libelle,
          'dateDebut': dateDebut,
          'dateFin': dateFin,
          'ttjourneDebut': ttjourneDebut,
          'ttjourneFin': ttjourneFin,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 400) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList[0];
      } else {
        throw Exception('Failed to add leave');
      }
    } catch (e) {
      throw Exception('Add leave error: $e');
    }
  }

  // ============= MISSIONS =============
  Future<List<Mission>> getMissions() async {
    try {
      final response = await _httpClient.get(
        Uri.parse('$baseUrl$apiPath?do=missions'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList.map((json) => Mission.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load missions');
      }
    } catch (e) {
      throw Exception('Get missions error: $e');
    }
  }

  Future<Map<String, dynamic>> addMission({
    required String accompagnateur,
    required String carburant,
    required String dateDepart,
    required String heureDepart,
    required String minDepart,
    required String dateRetour,
    required String heureRetour,
    required String minRetour,
    required String destination,
    required String etrange,
    required String marque,
    required String nbCheveaux,
    required String moyenTransport,
    required int nbJour,
    required String objet,
    required String matricule,
  }) async {
    try {
      final response = await _httpClient.post(
        Uri.parse('$baseUrl$apiPath?do=addMissions'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'accompagnateur': accompagnateur,
          'carburant': carburant,
          'dateDepart': dateDepart,
          'heureDepart': heureDepart,
          'minDepart': minDepart,
          'dateRetour': dateRetour,
          'heureRetour': heureRetour,
          'minRetour': minRetour,
          'destination': destination,
          'etrange': etrange,
          'marque': marque,
          'nbCheveaux': nbCheveaux,
          'moyenTransport': moyenTransport,
          'nbJour': nbJour,
          'objet': objet,
          'matricule': matricule,
        }),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList[0];
      } else {
        throw Exception('Failed to add mission');
      }
    } catch (e) {
      throw Exception('Add mission error: $e');
    }
  }

  // ============= LOANS / PRÊTS =============
  Future<List<Loan>> getLoanRequests() async {
    try {
      final response = await _httpClient.get(
        Uri.parse('$baseUrl$apiPath?do=listDemandesPrets'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList.map((json) => Loan.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load loan requests');
      }
    } catch (e) {
      throw Exception('Get loan requests error: $e');
    }
  }

  Future<Map<String, dynamic>> addLoanRequest({
    required String motifPret,
    required String datePret,
    required int montantPret,
  }) async {
    try {
      final response = await _httpClient.post(
        Uri.parse('$baseUrl$apiPath?do=addDemandesPrets'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'motifPret': motifPret,
          'datePret': datePret,
          'montantPret': montantPret,
        }),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList[0];
      } else {
        throw Exception('Failed to add loan request');
      }
    } catch (e) {
      throw Exception('Add loan request error: $e');
    }
  }

  Future<List<LoanDetail>> getLoans() async {
    try {
      final response = await _httpClient.get(
        Uri.parse('$baseUrl$apiPath?do=listPrets'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList.map((json) => LoanDetail.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load loans');
      }
    } catch (e) {
      throw Exception('Get loans error: $e');
    }
  }

  Future<List<LoanAmortization>> getLoanAmortization(String encryptedId) async {
    try {
      final response = await _httpClient.get(
        Uri.parse('$baseUrl$apiPath?do=detailPret&encryptedId=$encryptedId'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList.map((json) => LoanAmortization.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load loan amortization');
      }
    } catch (e) {
      throw Exception('Get loan amortization error: $e');
    }
  }

  // ============= PAYROLL / PAIES =============
  Future<List<Payslip>> getPayslips() async {
    try {
      final response = await _httpClient.get(
        Uri.parse('$baseUrl$apiPath?do=mesPaies'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList.map((json) => Payslip.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load payslips');
      }
    } catch (e) {
      throw Exception('Get payslips error: $e');
    }
  }

  // ============= PERSONAL INFO =============
  Future<List<Dependent>> getDependents() async {
    try {
      final response = await _httpClient.get(
        Uri.parse('$baseUrl$apiPath?do=mesPaersonnesAcharges'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList.map((json) => Dependent.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load dependents');
      }
    } catch (e) {
      throw Exception('Get dependents error: $e');
    }
  }

  Future<List<Benefit>> getBenefits() async {
    try {
      final response = await _httpClient.get(
        Uri.parse('$baseUrl$apiPath?do=mesAvantagesNatures'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList.map((json) => Benefit.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load benefits');
      }
    } catch (e) {
      throw Exception('Get benefits error: $e');
    }
  }

  Future<List<Sanction>> getSanctions() async {
    try {
      final response = await _httpClient.get(
        Uri.parse('$baseUrl$apiPath?do=mesSanctions'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList.map((json) => Sanction.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load sanctions');
      }
    } catch (e) {
      throw Exception('Get sanctions error: $e');
    }
  }

  Future<List<Formation>> getFormations() async {
    try {
      final response = await _httpClient.get(
        Uri.parse('$baseUrl$apiPath?do=mesFormations'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList.map((json) => Formation.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load formations');
      }
    } catch (e) {
      throw Exception('Get formations error: $e');
    }
  }

  Future<List<Diploma>> getDiplomas() async {
    try {
      final response = await _httpClient.get(
        Uri.parse('$baseUrl$apiPath?do=mesDiplomes'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList.map((json) => Diploma.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load diplomas');
      }
    } catch (e) {
      throw Exception('Get diplomas error: $e');
    }
  }

  Future<List<Experience>> getExperiences() async {
    try {
      final response = await _httpClient.get(
        Uri.parse('$baseUrl$apiPath?do=mesExperiences'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList.map((json) => Experience.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load experiences');
      }
    } catch (e) {
      throw Exception('Get experiences error: $e');
    }
  }

  // ============= EXIT REQUESTS / DEMANDES DE SORTIES =============
  Future<List<ExitRequest>> getExitRequests() async {
    try {
      final response = await _httpClient.get(
        Uri.parse('$baseUrl$apiPath?do=demandesSorties'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList.map((json) => ExitRequest.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load exit requests');
      }
    } catch (e) {
      throw Exception('Get exit requests error: $e');
    }
  }

  Future<Map<String, dynamic>> addExitRequest({
    required String libelle,
    required String dateSortie,
    required String heureDebut,
    required String heureFin,
  }) async {
    try {
      final response = await _httpClient.post(
        Uri.parse('$baseUrl$apiPath?do=demandesSorties'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'libelle': libelle,
          'dateSortie': dateSortie,
          'heureDebut': heureDebut,
          'heureFin': heureFin,
        }),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList[0];
      } else {
        throw Exception('Failed to add exit request');
      }
    } catch (e) {
      throw Exception('Add exit request error: $e');
    }
  }

  // ============= COMPLAINTS / RÉCLAMATIONS =============
  Future<List<Complaint>> getComplaints() async {
    try {
      final response = await _httpClient.get(
        Uri.parse('$baseUrl$apiPath?do=reclamations'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList.map((json) => Complaint.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load complaints');
      }
    } catch (e) {
      throw Exception('Get complaints error: $e');
    }
  }

  Future<Map<String, dynamic>> addComplaint(String reclamation) async {
    try {
      final response = await _httpClient.post(
        Uri.parse('$baseUrl$apiPath?do=addReclamations'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'reclamation': reclamation}),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList[0];
      } else {
        throw Exception('Failed to add complaint');
      }
    } catch (e) {
      throw Exception('Add complaint error: $e');
    }
  }

  // ============= PLANNING / SCHEDULING =============
  Future<List<PlanningType>> getPlanningTypes() async {
    try {
      final response = await _httpClient.get(
        Uri.parse('$baseUrl$apiPath?do=getTypesPlannings'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList.map((json) => PlanningType.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load planning types');
      }
    } catch (e) {
      throw Exception('Get planning types error: $e');
    }
  }

  Future<List<Planning>> getPlannings({String dateDebut = '', String dateFin = ''}) async {
    try {
      final response = await _httpClient.post(
        Uri.parse('$baseUrl$apiPath?do=listPlannings'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'date_debut': dateDebut,
          'date_fin': dateFin,
        }),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList.map((json) => Planning.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load plannings');
      }
    } catch (e) {
      throw Exception('Get plannings error: $e');
    }
  }

  Future<Map<String, dynamic>> addPlanning({
    required String idTypeVisite,
    required String client,
    required String objet,
    required String datePrevu,
  }) async {
    try {
      final response = await _httpClient.post(
        Uri.parse('$baseUrl$apiPath?do=addPlannings'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'idTypeVisite': idTypeVisite,
          'client': client,
          'objet': objet,
          'datePrevu': datePrevu,
        }),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList[0];
      } else {
        throw Exception('Failed to add planning');
      }
    } catch (e) {
      throw Exception('Add planning error: $e');
    }
  }

  Future<Map<String, dynamic>> executePlanning(int idPlanning, String pv) async {
    try {
      final response = await _httpClient.post(
        Uri.parse('$baseUrl$apiPath?do=executerPlannings'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'idPlanning': idPlanning, 'pv': pv}),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList[0];
      } else {
        throw Exception('Failed to execute planning');
      }
    } catch (e) {
      throw Exception('Execute planning error: $e');
    }
  }

  Future<Map<String, dynamic>> cancelPlanning(int idPlanning, String pv) async {
    try {
      final response = await _httpClient.post(
        Uri.parse('$baseUrl$apiPath?do=annulerPlannings'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'idPlanning': idPlanning, 'pv': pv}),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList[0];
      } else {
        throw Exception('Failed to cancel planning');
      }
    } catch (e) {
      throw Exception('Cancel planning error: $e');
    }
  }

  // ============= UTILITY METHODS =============
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user');
    await prefs.remove('login');
  }

  Future<User?> getSavedUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString('user');
      if (userJson != null) {
        return User.fromJson(jsonDecode(userJson));
      }
    } catch (e) {
      return null;
    }
    return null;
  }
}
