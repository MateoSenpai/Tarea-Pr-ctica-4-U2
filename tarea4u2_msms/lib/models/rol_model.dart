class Rol {
  int? idRol;
  String? descripcionRol;
  String? estadoRol;

  Rol({this.idRol, this.descripcionRol, this.estadoRol});

  factory Rol.fromJson(Map<String, dynamic> json) {
    return Rol(
      idRol: json['idRol'],
      descripcionRol: json['descripcionRol'],
      estadoRol: json['estadoRol'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idRol': idRol,
      'descripcionRol': descripcionRol,
      'estadoRol': estadoRol,
    };
  }
}
