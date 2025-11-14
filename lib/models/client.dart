class Client {
  final String id;
  final String name;
  final DateTime createdAt;

  Client({required this.id, required this.name, required this.createdAt});

  factory Client.fromMap(Map<String, dynamic> map) {
    final created = map['created_at'];
    DateTime createdAt;
    if (created is String) {
      createdAt = DateTime.parse(created);
    } else if (created is DateTime) {
      createdAt = created;
    } else {
      createdAt = DateTime.now();
    }
    return Client(
      id: map['id'] as String,
      name: map['name'] as String,
      createdAt: createdAt,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'created_at': createdAt.toIso8601String(),
  };

  @override
  String toString() => 'Client(id: $id, name: $name, createdAt: $createdAt)';
}
