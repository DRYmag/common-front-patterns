/// Modèle représentant une citation
class Quote {
  final int id;
  final String quote;
  final String author;

  const Quote({
    required this.id,
    required this.quote,
    required this.author,
  });

  factory Quote.fromJson(Map<String, dynamic> json) {
    return Quote(
      id: json['id'] as int,
      quote: json['quote'] as String,
      author: json['author'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'quote': quote,
      'author': author,
    };
  }

  Quote copyWith({
    int? id,
    String? quote,
    String? author,
  }) {
    return Quote(
      id: id ?? this.id,
      quote: quote ?? this.quote,
      author: author ?? this.author,
    );
  }
}

/// Requête pour créer une nouvelle citation
class CreateQuoteRequest {
  final String quote;
  final String author;

  const CreateQuoteRequest({
    required this.quote,
    required this.author,
  });

  Map<String, dynamic> toJson() {
    return {
      'quote': quote,
      'author': author,
    };
  }
}

/// Requête pour mettre à jour une citation existante
class UpdateQuoteRequest {
  final int id;
  final String quote;
  final String author;

  const UpdateQuoteRequest({
    required this.id,
    required this.quote,
    required this.author,
  });

  Map<String, dynamic> toJson() {
    return {
      'quote': quote,
      'author': author,
    };
  }
}

