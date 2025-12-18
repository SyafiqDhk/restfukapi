class Mahasiswa {
  final int id;
  final String nama;
  final String jurusan;

  Mahasiswa({required this.id, required this.nama, required this.jurusan});

  factory Mahasiswa.fromJson(Map<String, dynamic> json) {
    return Mahasiswa(
      id: json['id'],
      nama: json['nama'],
      jurusan: json['jurusan'],
    );
  }

  Map<String, dynamic> toJson() {
    return {"nama": nama, "jurusan": jurusan};
  }
}
