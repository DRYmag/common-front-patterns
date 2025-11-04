import 'package:flutter_test/flutter_test.dart';
import 'package:quotes/core/models/quote.dart';

void main() {
  group('Quote Model', () {
    test('should create a Quote from JSON', () {
      // Arrange
      final json = {
        'id': 1,
        'quote': 'Test quote',
        'author': 'Test author',
      };

      // Act
      final quote = Quote.fromJson(json);

      // Assert
      expect(quote.id, 1);
      expect(quote.quote, 'Test quote');
      expect(quote.author, 'Test author');
    });

    test('should convert Quote to JSON', () {
      // Arrange
      const quote = Quote(
        id: 1,
        quote: 'Test quote',
        author: 'Test author',
      );

      // Act
      final json = quote.toJson();

      // Assert
      expect(json['id'], 1);
      expect(json['quote'], 'Test quote');
      expect(json['author'], 'Test author');
    });

    test('should create a copy with modified fields', () {
      // Arrange
      const quote = Quote(
        id: 1,
        quote: 'Original quote',
        author: 'Original author',
      );

      // Act
      final modifiedQuote = quote.copyWith(quote: 'Modified quote');

      // Assert
      expect(modifiedQuote.id, 1);
      expect(modifiedQuote.quote, 'Modified quote');
      expect(modifiedQuote.author, 'Original author');
    });
  });

  group('CreateQuoteRequest', () {
    test('should convert to JSON correctly', () {
      // Arrange
      const request = CreateQuoteRequest(
        quote: 'New quote',
        author: 'New author',
      );

      // Act
      final json = request.toJson();

      // Assert
      expect(json['quote'], 'New quote');
      expect(json['author'], 'New author');
      expect(json.containsKey('id'), false);
    });
  });

  group('UpdateQuoteRequest', () {
    test('should convert to JSON correctly', () {
      // Arrange
      const request = UpdateQuoteRequest(
        id: 1,
        quote: 'Updated quote',
        author: 'Updated author',
      );

      // Act
      final json = request.toJson();

      // Assert
      expect(json['quote'], 'Updated quote');
      expect(json['author'], 'Updated author');
      // L'ID n'est pas inclus dans le JSON car il est passé dans l'URL
      expect(json.containsKey('id'), false);
    });
  });
}

