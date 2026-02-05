class User {
  final String? departement;
  final String? categorie;
  final String? matricule;
  final String? numCnss;
  final String? dateNaissance;
  final String? telephoneMobile;
  final String? situationFamilliale;
  final String? photo;
  final String? sexe;
  final String? anciente;
  final String? type;
  final String? nom;
  final String? dateRecrutement;
  final String? fonction;
  final String? adresse;
  final String? telephoneFixe;
  final String? numCin;
  final String? poste;
  final String? prenom;
  final String? age;
  final String? email;
  final List<Role>? roles;

  User({
    this.departement,
    this.categorie,
    this.matricule,
    this.numCnss,
    this.dateNaissance,
    this.telephoneMobile,
    this.situationFamilliale,
    this.photo,
    this.sexe,
    this.anciente,
    this.type,
    this.nom,
    this.dateRecrutement,
    this.fonction,
    this.adresse,
    this.telephoneFixe,
    this.numCin,
    this.poste,
    this.prenom,
    this.age,
    this.email,
    this.roles,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      departement: json['departement'],
      categorie: json['categorie'],
      matricule: json['matricule'],
      numCnss: json['numCnss'],
      dateNaissance: json['dateNaissance'],
      telephoneMobile: json['telephoneMobile'],
      situationFamilliale: json['situationFamilliale'],
      photo: json['photo'],
      sexe: json['sexe'],
      anciente: json['anciente'],
      type: json['type'],
      nom: json['nom'],
      dateRecrutement: json['dateRecrutement'],
      fonction: json['fonction'],
      adresse: json['adresse'],
      telephoneFixe: json['telephoneFixe'],
      numCin: json['numCin'],
      poste: json['poste'],
      prenom: json['prenom'],
      age: json['age'],
      email: json['email'],
      roles: json['roles'] != null
          ? (json['roles'] as List).map((r) => Role.fromJson(r)).toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'departement': departement,
      'categorie': categorie,
      'matricule': matricule,
      'numCnss': numCnss,
      'dateNaissance': dateNaissance,
      'telephoneMobile': telephoneMobile,
      'situationFamilliale': situationFamilliale,
      'photo': photo,
      'sexe': sexe,
      'anciente': anciente,
      'type': type,
      'nom': nom,
      'dateRecrutement': dateRecrutement,
      'fonction': fonction,
      'adresse': adresse,
      'telephoneFixe': telephoneFixe,
      'numCin': numCin,
      'poste': poste,
      'prenom': prenom,
      'age': age,
      'email': email,
      'roles': roles?.map((r) => r.toJson()).toList(),
    };
  }
}

class Role {
  final String role;

  Role({required this.role});

  factory Role.fromJson(Map<String, dynamic> json) {
    return Role(role: json['role']);
  }

  Map<String, dynamic> toJson() {
    return {'role': role};
  }
}
