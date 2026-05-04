class BookModel {
  final String id;
  final String title;
  final String author;
  final String subject;
  final double price;
  final String condition;
  final String sellerName;
  final String school;
  final int year;
  final String? imageUrl;
  final DateTime publishedAt;
  final String description;

  const BookModel({
    required this.id,
    required this.title,
    required this.author,
    required this.subject,
    required this.price,
    required this.condition,
    required this.sellerName,
    required this.school,
    required this.year,
    this.imageUrl,
    required this.publishedAt,
    required this.description,
  });
}

// --- Demo data ---
final List<BookModel> demoBooks = [
  BookModel(
    id: '1',
    title: 'Matematica.blu 2.0 - Vol. 4',
    author: 'Massimo Bergamini',
    subject: 'Matematica',
    price: 12.00,
    condition: 'Ottimo',
    sellerName: 'Marco R.',
    school: 'Liceo Scientifico Galilei',
    year: 4,
    publishedAt: DateTime(2024, 9, 5),
    description: 'Libro in ottime condizioni, poche annotazioni a matita facilmente cancellabili.',
  ),
  BookModel(
    id: '2',
    title: 'Fisica Concetti e Modelli - Vol. 2',
    author: 'David Halliday',
    subject: 'Fisica',
    price: 15.00,
    condition: 'Buono',
    sellerName: 'Giulia T.',
    school: 'Liceo Scientifico Galilei',
    year: 3,
    publishedAt: DateTime(2024, 9, 10),
    description: 'Qualche sottolineatura con penna, nessuna pagina mancante.',
  ),
  BookModel(
    id: '3',
    title: 'Letteratura italiana - Il Novecento',
    author: 'Romano Luperini',
    subject: 'Italiano',
    price: 10.00,
    condition: 'Discreto',
    sellerName: 'Luca B.',
    school: 'Liceo Classico Manzoni',
    year: 5,
    publishedAt: DateTime(2024, 9, 12),
    description: 'Qualche pagina con evidenziature, testo perfettamente leggibile.',
  ),
  BookModel(
    id: '4',
    title: 'Chimica Organica',
    author: 'Paula Y. Bruice',
    subject: 'Chimica',
    price: 18.00,
    condition: 'Ottimo',
    sellerName: 'Sara M.',
    school: 'Liceo Scientifico Galilei',
    year: 4,
    publishedAt: DateTime(2024, 9, 14),
    description: 'Come nuovo, usato solo un anno.',
  ),
  BookModel(
    id: '5',
    title: 'Storia Medievale',
    author: 'Giacomo Todeschini',
    subject: 'Storia',
    price: 8.00,
    condition: 'Buono',
    sellerName: 'Andrea P.',
    school: 'Liceo Classico Manzoni',
    year: 2,
    publishedAt: DateTime(2024, 9, 20),
    description: 'Libro in buone condizioni, alcune sottolineature.',
  ),
  BookModel(
    id: '6',
    title: 'Lingua Inglese - New Headway Advanced',
    author: 'Liz Soars',
    subject: 'Inglese',
    price: 14.00,
    condition: 'Ottimo',
    sellerName: 'Valentina C.',
    school: 'Liceo Linguistico Dante',
    year: 3,
    publishedAt: DateTime(2024, 9, 22),
    description: 'Mai usato, ancora con il CD allegato.',
  ),
];

const List<String> demoSchools = [
  'Liceo Scientifico Galilei',
  'Liceo Classico Manzoni',
  'Liceo Linguistico Dante',
  'ITIS Marconi',
  'ITC Bocconi',
];

const List<int> demoYears = [1, 2, 3, 4, 5];
