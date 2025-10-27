import '../models/destination.dart';
import '../models/category.dart';

final mockCategories = [
  Category(id: 'beach', title: 'Beach', icon: '🏖️'),
  Category(id: 'mountain', title: 'Mountains', icon: '⛰️'),
  Category(id: 'city', title: 'City', icon: '🏙️'),
  Category(id: 'nature', title: 'Nature', icon: '🌲'),
  Category(id: 'historic', title: 'Historical', icon: '🏛️'),
];

final mockDestinations = () {
  // A small set of Unsplash images to reuse for demo purposes.
  const imgs = [
    'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800',
    'https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=800',
    'https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=800',
    'https://images.unsplash.com/photo-1493558103817-58b2924bce98?w=800',
    'https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=800',
  ];

  final List<Destination> list = [];
  for (var i = 1; i <= 100; i++) {
    final cat = (i % 5 == 0)
        ? 'historic'
        : (i % 4 == 0)
            ? 'nature'
            : (i % 3 == 0)
                ? 'mountain'
                : (i % 2 == 0)
                    ? 'city'
                    : 'beach';
    String name;
    if (cat == 'beach') {
      name = 'Beach Paradise $i';
    } else if (cat == 'mountain') {
      name = 'Mountain Peak $i';
    } else if (cat == 'city') {
      name = 'City Lights $i';
    } else if (cat == 'nature') {
      name = 'Forest Trail $i';
    } else {
      name = 'Historic Site $i';
    }
    final lat = -40 + i * 0.8; // varied coords for demo
    final lng = -10 + i * 0.6;
    list.add(Destination(
      id: 'dest_$i',
      name: name,
      country: 'Country ${i % 50 + 1}',
      categoryId: cat,
      image: imgs[i % imgs.length],
      rating: (4.0 + (i % 10) * 0.05),
      description:
          'Description for $name. A beautiful place to explore and enjoy.',
      lat: lat,
      lng: lng,
    ));
  }
  return list;
}();
