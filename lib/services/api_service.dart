import '../models/user.dart';

class InscriptionService {
  Future<bool> inscrireUtilisateur(User user) async {
    // Implémenter logique d'enregistrement, appel API, etc.
    await Future.delayed(const Duration(seconds: 1));
    return true; // succès fictif
  }
}
