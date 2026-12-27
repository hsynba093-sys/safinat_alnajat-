class WorkLink {
  final String title;
  final String url;
  WorkLink({required this.title, required this.url});

  Map<String, dynamic> toJson() => {'title': title, 'url': url};
  factory WorkLink.fromJson(Map<String, dynamic> j) =>
      WorkLink(title: j['title'], url: j['url']);
}

class Work {
  final String id;
  String title;
  String category;
  String date;
  String time;
  String details;
  String notes;
  String status; // 'completed' | 'in-progress'
  bool saved;
  bool loved;
  List<WorkLink> links;
  String? deletedDate;

  Work({
    required this.id,
    required this.title,
    required this.category,
    required this.date,
    required this.time,
    this.details = '',
    this.notes = '',
    this.status = 'in-progress',
    this.saved = false,
    this.loved = false,
    this.links = const [],
    this.deletedDate,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'category': category,
        'date': date,
        'time': time,
        'details': details,
        'notes': notes,
        'status': status,
        'saved': saved,
        'loved': loved,
        'links': links.map((e) => e.toJson()).toList(),
        'deletedDate': deletedDate,
      };

  factory Work.fromJson(Map<String, dynamic> j) => Work(
        id: j['id'],
        title: j['title'],
        category: j['category'],
        date: j['date'],
        time: j['time'],
        details: j['details'] ?? '',
        notes: j['notes'] ?? '',
        status: j['status'] ?? 'in-progress',
        saved: j['saved'] ?? false,
        loved: j['loved'] ?? false,
        links: (j['links'] as List?)
                ?.map((e) => WorkLink.fromJson(e))
                .toList() ??
            [],
        deletedDate: j['deletedDate'],
      );
}
