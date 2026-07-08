class Student {
  final String id;
  String name;
  String nim;
  String major;
  String phone;
  String email;
  String status; // e.g. "Active Student"
  String semester;
  double gpa;
  String birthDate;
  String gender;

  Student({
    required this.id,
    required this.name,
    required this.nim,
    required this.major,
    this.phone = '-',
    this.email = '-',
    this.status = 'Active Student',
    this.semester = '-',
    this.gpa = 0.0,
    this.birthDate = '-',
    this.gender = '-',
  });

  /// Ikon kategori jurusan untuk chip di kartu mahasiswa.
  String get majorIconLabel {
    final m = major.toLowerCase();
    if (m.contains('computer') || m.contains('software')) return 'code';
    if (m.contains('business') || m.contains('economics')) {
      return 'account_balance';
    }
    if (m.contains('design') || m.contains('art')) return 'palette';
    if (m.contains('bio') || m.contains('science')) return 'science';
    return 'school';
  }
}
