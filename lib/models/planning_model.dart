class Planning {
  final String? dateCreation;
  final String? datePrevu;
  final String? employe;
  final String? pv;
  final String? typePlanning;
  final int? id;
  final String? dateRealise;
  final String? objet;
  final String? statut;

  Planning({
    this.dateCreation,
    this.datePrevu,
    this.employe,
    this.pv,
    this.typePlanning,
    this.id,
    this.dateRealise,
    this.objet,
    this.statut,
  });

  factory Planning.fromJson(Map<String, dynamic> json) {
    return Planning(
      dateCreation: json['dateCreation'],
      datePrevu: json['datePrevu'],
      employe: json['employe'],
      pv: json['pv'],
      typePlanning: json['typePlanning'],
      id: json['id'],
      dateRealise: json['dateRealise'],
      objet: json['objet'],
      statut: json['statut'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'dateCreation': dateCreation,
      'datePrevu': datePrevu,
      'employe': employe,
      'pv': pv,
      'typePlanning': typePlanning,
      'id': id,
      'dateRealise': dateRealise,
      'objet': objet,
      'statut': statut,
    };
  }

  String getStatusLabel() {
    switch (statut) {
      case '8':
        return 'Planifié';
      case '21':
        return 'Annulé';
      case '25':
        return 'Exécuté';
      case '26':
        return 'Reporté';
      default:
        return statut ?? 'Inconnu';
    }
  }
}

class PlanningType {
  final String? libelle;
  final int? id;

  PlanningType({this.libelle, this.id});

  factory PlanningType.fromJson(Map<String, dynamic> json) {
    return PlanningType(
      libelle: json['libelle'],
      id: json['id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'libelle': libelle,
      'id': id,
    };
  }
}
