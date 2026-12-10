import 'package:flutter_test/flutter_test.dart';
import 'package:org_flutter/org_flutter.dart';
import 'package:orgro/src/pages/document/citations.dart';
import 'package:petit_bibtex/bibtex.dart';

void main() {
  group('Citations', () {
    group('Bibliographies', () {
      test('None present', () {
        final doc = OrgDocument.parse('* foo');
        final found = extractBibliograpies(doc);
        expect(found, isEmpty);
      });
      test('Finds one', () {
        final doc = OrgDocument.parse('''#+bibliography: foo.bib''');
        final found = extractBibliograpies(doc);
        expect(found, ['foo.bib']);
      });
      test('With spaces', () {
        final doc = OrgDocument.parse('''#+bibliography: "foo bar.bib"''');
        final found = extractBibliograpies(doc);
        expect(found, ['foo bar.bib']);
      });
      test('Multiple', () {
        final doc = OrgDocument.parse('''
#+bibliography: "foo bar.bib"
#+bibliography: /bizbaz.bib
''');
        final found = extractBibliograpies(doc);
        expect(found, ['foo bar.bib', '/bizbaz.bib']);
      });
    });
    group('Presentation', () {
      test('Pretty URL', () {
        final entry = BibTeXEntry(
          type: 'book',
          key: 'key',
          fields: [
            BibTeXField('url', 'http://example.com'),
            BibTeXField('url-quoted', '"http://example.com/2"'),
            BibTeXField('url-braces', '{http://example.com/3}'),
            BibTeXField('url-markup', r'\url{http://example.com/4}'),
          ],
        );
        expect(entry.getPrettyValue('url'), 'http://example.com');
        expect(entry.getPrettyValue('url-quoted'), 'http://example.com/2');
        expect(entry.getPrettyValue('url-braces'), 'http://example.com/3');
        expect(entry.getPrettyValue('url-markup'), 'http://example.com/4');
      });
      test('Pretty DOI', () {
        final entry = BibTeXEntry(
          type: 'book',
          key: 'key',
          fields: [BibTeXField('doi', '10.1234/5678')],
        );
        expect(entry.getPrettyValue('doi'), 'doi:10.1234/5678');
      });
      group('Extract URL', () {
        test('url field', () {
          final entry = BibTeXEntry(
            type: 'book',
            key: 'key',
            fields: [BibTeXField('url', 'http://example.com')],
          );
          expect(entry.getUrl(), Uri.parse('http://example.com'));
        });
        test('howpublished field', () {
          final entry = BibTeXEntry(
            type: 'book',
            key: 'key',
            fields: [BibTeXField('howpublished', 'http://example.com')],
          );
          expect(entry.getUrl(), Uri.parse('http://example.com'));
        });
        test('howpublished field not a URL', () {
          final entry = BibTeXEntry(
            type: 'book',
            key: 'key',
            fields: [BibTeXField('howpublished', 'i dunno')],
          );
          expect(entry.getUrl(), isNull);
        });
        test('DOI', () {
          final entry = BibTeXEntry(
            type: 'book',
            key: 'key',
            fields: [BibTeXField('doi', '10.1234/5678')],
          );
          expect(entry.getUrl(), Uri.parse('https://doi.org/10.1234/5678'));
        });
        test('URL preferred over DOI or howpublished', () {
          final entry = BibTeXEntry(
            type: 'book',
            key: 'key',
            fields: [
              BibTeXField('url', 'https://example.com'),
              BibTeXField('doi', '10.1234/5678'),
            ],
          );
          expect(entry.getUrl(), Uri.parse('https://example.com'));
        });
      });
      test('Volume', () {
        final entry = BibTeXEntry(
          type: 'book',
          key: 'key',
          fields: [BibTeXField('volume', '1')],
        );
        expect(entry.getPrettyValue('volume'), 'Vol. 1');
      });
      test('Number', () {
        final entry = BibTeXEntry(
          type: 'book',
          key: 'key',
          fields: [BibTeXField('number', '1')],
        );
        expect(entry.getPrettyValue('number'), 'No. 1');
      });
      test('Month', () {
        final entry = BibTeXEntry(
          type: 'book',
          key: 'key',
          fields: [BibTeXField('month', 'jan')],
        );
        expect(entry.getPrettyValue('month'), 'January');
      });
      group('Pages', () {
        test('En dash range', () {
          final entry = BibTeXEntry(
            type: 'book',
            key: 'key',
            fields: [BibTeXField('pages', '1--2')],
          );
          expect(entry.getPrettyValue('pages'), 'pp. 1–2');
        });
        test('Dash range', () {
          final entry = BibTeXEntry(
            type: 'book',
            key: 'key',
            fields: [BibTeXField('pages', '1-2')],
          );
          expect(entry.getPrettyValue('pages'), 'pp. 1-2');
        });
        test('Comma', () {
          final entry = BibTeXEntry(
            type: 'book',
            key: 'key',
            fields: [BibTeXField('pages', '1,2')],
          );
          expect(entry.getPrettyValue('pages'), 'pp. 1,2');
        });
        test('Single', () {
          final entry = BibTeXEntry(
            type: 'book',
            key: 'key',
            fields: [BibTeXField('pages', '1')],
          );
          expect(entry.getPrettyValue('pages'), 'p. 1');
        });
      });
      test('Details', () {
        final entry = BibTeXEntry(
          type: 'book',
          key: 'key',
          fields: [
            BibTeXField('title', 'My Book'),
            BibTeXField('author', 'Foo Bar'),
            BibTeXField('publisher', 'Pseudorandom House'),
            BibTeXField('address', 'New York, NY'),
            BibTeXField('month', 'sep'),
            BibTeXField('year', '2024'),
            BibTeXField('pages', '1--10'),
            BibTeXField('doi', '10.1234/5678'),
          ],
        );
        expect(
          entry.getDetails(),
          'Foo Bar • Pseudorandom House • New York, NY • September • 2024 • pp. 1–10 • doi:10.1234/5678',
        );
      });
    });
  });
}
