class BaristaBio {
  final String name, title, location, about;
  final String photoAsset;
  final String? videoUrl;

  const BaristaBio({
    required this.name,
    required this.title,
    required this.location,
    required this.about,
    required this.photoAsset,
    this.videoUrl,
  });
}

const myBio = BaristaBio(
  name: 'Barista Arman',
  title: 'Head Barista',
  location: 'Doha, Qatar',
  photoAsset: 'profile.png',
  videoUrl: '', // এখানে ইউটিউব লিংক দেবে
  about: 'Specialty coffee-তে ৬ বছরের অভিজ্ঞতা। Espresso calibration, latte art, pour-over এবং team training-এ specialize।',
);
