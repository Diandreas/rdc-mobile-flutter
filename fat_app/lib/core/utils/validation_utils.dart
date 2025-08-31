class ValidationUtils {
  static String? validateEmail(String? email) {
    if (email == null || email.isEmpty) {
      return 'L\'email est requis';
    }
    
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(email)) {
      return 'Format d\'email invalide';
    }
    
    return null;
  }

  static String? validateName(String? name) {
    if (name == null || name.isEmpty) {
      return 'Le nom est requis';
    }
    
    if (name.length < 2) {
      return 'Le nom doit contenir au moins 2 caractères';
    }
    
    if (name.length > 50) {
      return 'Le nom ne peut pas dépasser 50 caractères';
    }
    
    return null;
  }

  static String? validatePhone(String? phone) {
    if (phone == null || phone.isEmpty) {
      return null; // Optionnel
    }
    
    final cleanPhone = phone.replaceAll(RegExp(r'[^\d+]'), '');
    if (cleanPhone.length < 8) {
      return 'Numéro de téléphone invalide';
    }
    
    return null;
  }

  static String? validateSubject(String? subject) {
    if (subject == null || subject.isEmpty) {
      return 'Le sujet est requis';
    }
    
    if (subject.length < 5) {
      return 'Le sujet doit contenir au moins 5 caractères';
    }
    
    if (subject.length > 100) {
      return 'Le sujet ne peut pas dépasser 100 caractères';
    }
    
    return null;
  }

  static String? validateMessage(String? message) {
    if (message == null || message.isEmpty) {
      return 'Le message est requis';
    }
    
    if (message.length < 10) {
      return 'Le message doit contenir au moins 10 caractères';
    }
    
    if (message.length > 5000) {
      return 'Le message ne peut pas dépasser 5000 caractères';
    }
    
    return null;
  }

  static String? validateSearchQuery(String? query) {
    if (query == null || query.isEmpty) {
      return 'Veuillez saisir un terme de recherche';
    }
    
    if (query.length < 2) {
      return 'Le terme de recherche doit contenir au moins 2 caractères';
    }
    
    if (query.length > 100) {
      return 'Le terme de recherche ne peut pas dépasser 100 caractères';
    }
    
    return null;
  }

  static bool isValidUrl(String? url) {
    if (url == null || url.isEmpty) return false;
    
    try {
      final uri = Uri.parse(url);
      return uri.hasScheme && (uri.scheme == 'http' || uri.scheme == 'https');
    } catch (e) {
      return false;
    }
  }
}
