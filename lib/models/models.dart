class FriendshipData {
  final Friendship friendship;
  final List<TimelineEvent> timeline;
  final List<Reason> reasons;
  final ReportCard reportCard;
  final List<Memory> memories;
  final Certificate certificate;
  final List<Shayari> shayaris;
  final List<Quote> quotes;

  FriendshipData({
    required this.friendship,
    required this.timeline,
    required this.reasons,
    required this.reportCard,
    required this.memories,
    required this.certificate,
    required this.shayaris,
    required this.quotes,
  });

  factory FriendshipData.fromJson(Map<String, dynamic> json) {
    return FriendshipData(
      friendship: Friendship.fromJson(json['friendship']),
      timeline: (json['timeline'] as List).map((e) => TimelineEvent.fromJson(e)).toList(),
      reasons: (json['reasons'] as List).map((e) => Reason.fromJson(e)).toList(),
      reportCard: ReportCard.fromJson(json['report_card']),
      memories: (json['memories'] as List).map((e) => Memory.fromJson(e)).toList(),
      certificate: Certificate.fromJson(json['certificate']),
      shayaris: (json['shayaris'] as List).map((e) => Shayari.fromJson(e)).toList(),
      quotes: (json['quotes'] as List).map((e) => Quote.fromJson(e)).toList(),
    );
  }
}

class Friendship {
  final String person1, person2, college, friendshipStart, tagline;
  Friendship({required this.person1, required this.person2, required this.college, required this.friendshipStart, required this.tagline});
  factory Friendship.fromJson(Map<String, dynamic> j) => Friendship(
    person1: j['person1'], person2: j['person2'], college: j['college'],
    friendshipStart: j['friendship_start'], tagline: j['tagline'],
  );
}

class TimelineEvent {
  final int id;
  final String date, title, description, emoji, color;
  // Image asset path — replace with your actual image paths
  final String? imagePath;
  TimelineEvent({required this.id, required this.date, required this.title, required this.description, required this.emoji, required this.color, this.imagePath});
  factory TimelineEvent.fromJson(Map<String, dynamic> j) => TimelineEvent(
    id: j['id'], date: j['date'], title: j['title'],
    description: j['description'], emoji: j['emoji'], color: j['color'],
    imagePath: j['image_path'],
  );
}

class Reason {
  final int id;
  final String reason, detail, emoji;
  Reason({required this.id, required this.reason, required this.detail, required this.emoji});
  factory Reason.fromJson(Map<String, dynamic> j) => Reason(
    id: j['id'], reason: j['reason'], detail: j['detail'], emoji: j['emoji'],
  );
}

class ReportCard {
  final String title, subtitle, overallGrade, teacherRemark, principalSignature;
  final List<Grade> grades;
  ReportCard({required this.title, required this.subtitle, required this.overallGrade, required this.teacherRemark, required this.principalSignature, required this.grades});
  factory ReportCard.fromJson(Map<String, dynamic> j) => ReportCard(
    title: j['title'], subtitle: j['subtitle'], overallGrade: j['overall_grade'],
    teacherRemark: j['teacher_remark'], principalSignature: j['principal_signature'],
    grades: (j['grades'] as List).map((e) => Grade.fromJson(e)).toList(),
  );
}

class Grade {
  final String subject, grade, marks, remark;
  Grade({required this.subject, required this.grade, required this.marks, required this.remark});
  factory Grade.fromJson(Map<String, dynamic> j) => Grade(
    subject: j['subject'], grade: j['grade'], marks: j['marks'], remark: j['remark'],
  );
}

class Memory {
  final int id;
  final String title, story, date, emoji, vibe;
  // Image asset path — add your photo here, e.g. 'assets/images/memory_1.jpg'
  final String? imagePath;
  Memory({required this.id, required this.title, required this.story, required this.date, required this.emoji, required this.vibe, this.imagePath});
  factory Memory.fromJson(Map<String, dynamic> j) => Memory(
    id: j['id'], title: j['title'], story: j['story'],
    date: j['date'], emoji: j['emoji'], vibe: j['vibe'],
    imagePath: j['image_path'],
  );
}

class Certificate {
  final String title, subtitle, recipient, awardedBy, institution, date, body, seal;
  final List<String> achievements;
  Certificate({required this.title, required this.subtitle, required this.recipient, required this.awardedBy, required this.institution, required this.date, required this.body, required this.seal, required this.achievements});
  factory Certificate.fromJson(Map<String, dynamic> j) => Certificate(
    title: j['title'], subtitle: j['subtitle'], recipient: j['recipient'],
    awardedBy: j['awarded_by'], institution: j['institution'], date: j['date'],
    body: j['body'], seal: j['seal'],
    achievements: (j['achievements'] as List).map((e) => e.toString()).toList(),
  );
}

class Shayari {
  final int id;
  final String text, type, author;
  Shayari({required this.id, required this.text, required this.type, required this.author});
  factory Shayari.fromJson(Map<String, dynamic> j) => Shayari(
    id: j['id'], text: j['text'], type: j['type'], author: j['author'],
  );
}

class Quote {
  final int id;
  final String quote, context;
  Quote({required this.id, required this.quote, required this.context});
  factory Quote.fromJson(Map<String, dynamic> j) => Quote(
    id: j['id'], quote: j['quote'], context: j['context'],
  );
}
